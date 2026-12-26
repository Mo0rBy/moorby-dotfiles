# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## What this repository is

Personal dotfiles, cloned directly to `~/.config` (`$XDG_CONFIG_HOME`). There is no build or test suite. Changes take effect when the relevant tool reloads its config.

## Tracking model

`.gitignore` ignores everything at the root (`/*`) and then re-includes specific directories with `!dir/` and `!dir/**`. A new top-level directory or file is invisible to git until a matching unignore entry is added to `.gitignore`. Anything matching `**/*.local` is never committed: machine-specific overrides live there (for example `zsh/.zshenv.local`, which `.zshenv` sources if present). `brewfiles/work.Brewfile` and `nvim/lazy-lock.json` are also ignored.

Third-party code is pulled in as shallow git submodules (see `.gitmodules`): oh-my-zsh, powerlevel10k, tpm, and the yazi tokyo-night flavor. Do not edit files inside them. oh-my-zsh's own auto-update is disabled; `scripts/macos/update.sh` moves every submodule to its upstream tip, and the resulting gitlink changes are committed by hand.

```sh
git submodule update --init --recursive
```

## Commands

```sh
nvim --headless "+Lazy! sync" +qa                 # install/update Neovim plugins
brew bundle install --file=brewfiles/<name>.Brewfile
scripts/macos/update.sh                            # brew, gh extensions, dotfiles submodules, Lazy sync, macOS update
scripts/linux/arch/update-system.sh                # Arch system update
pre-commit run --all-files                         # regenerates the README table of contents (markdown-toc)
```

The README has a `<!-- toc -->` block maintained by the `markdown-toc` pre-commit hook; do not edit it by hand.

## Shell bootstrap

`~/.zshenv` is a symlink to `zsh/.zshenv`, which sets `XDG_CONFIG_HOME` and points `ZDOTDIR` at `zsh/`. All other zsh config is loaded from `zsh/`. `zsh/.zshrc` uses oh-my-zsh from the submodule with the powerlevel10k theme (`zsh/.p10k.zsh`). `ZSH_CUSTOM` points at `zsh/custom`, where the powerlevel10k submodule lives, not at the custom folder inside the oh-my-zsh submodule.

Shell startup time has been deliberately optimised. Preserve these patterns when editing `.zshrc`:
- `nvm` and `pyenv` are lazy stubs that load the real tool on first call; mise (`mise/`) is the actual version manager for node and python.
- A `compinit` shim is defined before sourcing oh-my-zsh so the completion dump is reused unless it is missing or older than 24h.

## macOS and Arch Linux

The same checkout is used on macOS and on Arch Linux with Hyprland. `hypr/` and `waybar/` are Linux-only. Shared files pick OS-specific values inline, so no per-machine setup is needed:
- zsh: `[[ "$OSTYPE" == darwin* ]]` selects Homebrew paths and tmux autostart (on for macOS, off for Arch). Tools that are not installed on a machine (sdkman, mise, cargo) are skipped.
- WezTerm: `wezterm.target_triple` selects macOS fullscreen or Wayland settings.
- git: git has no OS condition, so `git/config` holds the Linux 1Password signer and `[includeIf "gitdir:/Users/"]` loads `git/macos.gitconfig` for repos under the macOS home root.

`hypr/modules/workspaces.generated.conf` is written at login by `hypr/scripts/monitor-layout.sh` (bash, no dependencies beyond hyprctl) for the connected monitors and is not committed. Rerun the script by hand after changing monitors.

## Neovim layout

`nvim/init.lua` loads `moorby.core` (keymaps, options, filetypes) and then `moorby.lazy` (lazy.nvim bootstrap). lazy.nvim defaults every plugin to `lazy = true`, so new plugin specs need an explicit trigger (`event`, `cmd`, `keys`, `ft`) or `lazy = false`.

Plugin specs are one file per plugin, returning a lazy.nvim spec table. lazy.nvim only imports these directories, so a spec in any other subdirectory will not load unless that directory is added to the `import` list in `nvim/lua/moorby/lazy.lua`:
- `moorby/plugins/` (uncategorised)
- `moorby/plugins/{appearance,explorer,git,lsp,qol}/`

`moorby/plugins/snacks/` is not imported; it holds per-module option tables that `snacks.nvim.lua` `require`s. Filetype-specific settings live in `nvim/after/ftplugin/`.

When adding or removing a Neovim plugin, update the matching category list in `README.md`.

## Theming

Tokyonight (Night variant) is the shared colourscheme across Neovim, WezTerm, tmux, k9s, yazi and Claude Code. Match it when configuring a new tool.

## Claude Code settings

`~/.claude/settings.json` is generated: `claude/apply.sh` deep-merges `claude/settings.json` (shared) with `claude/settings.local.json` (this machine, ignored by git). Edit the source files, never the generated one.

Listing a plugin in `enabledPlugins` does not install it, so `apply.sh` adds every GitHub marketplace in `extraKnownMarketplaces` and installs every enabled plugin; the tokyo-night theme only resolves once its plugin is installed. Plugin options go in `pluginConfigs` (Ponytail's webhook options stay empty on purpose, so Claude Code reports them as unset). Plugins cannot set `statusLine`, so `claude/settings.json` points it at claude-hud's launcher, and `apply.sh` copies the launcher out of the plugin cache instead of running `/hud`, which would edit the generated file. claude-hud is the only status display: `apply.sh` writes `off` to `~/.claude/.ponytail-band`, which hides Ponytail's band above the prompt and leaves its skills.

`claude/CLAUDE.md` holds the global defaults every Claude Code session follows on every machine. `apply.sh` adds an `@~/.config/claude/CLAUDE.md` import to `~/.claude/CLAUDE.md`, which otherwise stays local to the machine.

The defaults are keyed, so a workspace, repository or `CLAUDE.local.md` can override one key at a time. `claude/CLAUDE.md` explains the layers and holds the invariants. `claude/rules/` defines each key in one file, `claude/skills/` and `claude/commands/` hold the procedures, and `claude/templates/` holds skeletons for new override files. `claude/OVERRIDES.md` lists every key for people and is never loaded. When you add or change a key, update its rules file and `OVERRIDES.md` in the same change.

Claude Code reads rules, commands and skills only from `~/.claude`, so `apply.sh` links `claude/rules/`, `claude/commands/` and each skill in `claude/skills/` there, pointing at `~/.config/claude`. It moves anything else already at a target into `~/.claude/backups/dotfiles-<timestamp>/` first. Skills are linked one by one, so skills that stay local to a machine sit beside them in `~/.claude/skills/`.

### Override: git.commit-format
A plain imperative subject in lower case, with no type, scope or ticket, for example `share Claude rules across machines`. Subject line only.
