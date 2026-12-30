-- Hyprland config (Lua, Hyprland >= 0.55).
-- Each module lives in modules/ and is loaded in order below.
-- API stubs: /usr/share/hypr/stubs/hl.meta.lua

local function load(name)
    dofile(CONFIG_DIR .. "/modules/" .. name .. ".lua")
end

CONFIG_DIR = (os.getenv("XDG_CONFIG_HOME") or (os.getenv("HOME") .. "/.config")) .. "/hypr"

load("env")
load("input")
load("monitors")
load("programs")
load("keybinds")
load("windows_and_workspaces")
load("general")
load("decoration")
load("layout")
load("misc")
load("animations")
