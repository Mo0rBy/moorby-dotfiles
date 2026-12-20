local function search(query)
  return function()
    vim.cmd("Octo search " .. query)
  end
end

local function prompt_search(default)
  return function()
    vim.ui.input({ prompt = "GitHub search: ", default = default }, function(query)
      if query and query ~= "" then
        vim.cmd("Octo search " .. query)
      end
    end)
  end
end

local personal_token

-- Repos cloned via the github.com-personal SSH alias use the personal gh account; anything else uses gh's active account.
local function gh_env()
  local remote = vim.system({ "git", "remote", "get-url", "origin" }, { text = true }):wait()
  if remote.code ~= 0 or not remote.stdout:find("github.com-personal", 1, true) then
    return {}
  end
  if not personal_token then
    local res = vim.system({ "gh", "auth", "token", "--user", "Mo0rBy" }, { text = true }):wait()
    if res.code ~= 0 then
      vim.notify("gh auth token --user Mo0rBy failed: " .. res.stderr, vim.log.levels.ERROR)
      return {}
    end
    personal_token = vim.trim(res.stdout)
  end
  return { GH_TOKEN = personal_token }
end

local function switch_account()
  vim.system({ "gh", "auth", "switch" }, { text = true }, function(res)
    vim.schedule(function()
      vim.notify(vim.trim(res.stderr .. res.stdout), res.code == 0 and vim.log.levels.INFO or vim.log.levels.ERROR)
    end)
  end)
end

return {
  "pwntester/octo.nvim",
  cmd = "Octo",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "folke/snacks.nvim",
    "nvim-tree/nvim-web-devicons",
  },
  keys = {
    { "<leader>gp", "<cmd>Octo pr list<CR>", mode = "n", desc = "PRs in current repo" },
    { "<leader>gi", "<cmd>Octo issue list<CR>", mode = "n", desc = "Issues in current repo" },
    { "<leader>gr", "<cmd>Octo review start<CR>", mode = "n", desc = "Start PR review" },
    { "<leader>gc", "<cmd>Octo review browse<CR>", mode = "n", desc = "Browse PR as a review (no pending review)" },
    { "<leader>gd", "<cmd>Octo pr diff<CR>", mode = "n", desc = "PR unified diff (no review)" },

    { "<leader>gP/", prompt_search("is:pr is:open "), mode = "n", desc = "PR search (any repo, GitHub syntax)" },
    { "<leader>gPm", search("is:pr is:open author:@me"), mode = "n", desc = "My open PRs (all repos)" },
    { "<leader>gPr", search("is:pr is:open review-requested:@me"), mode = "n", desc = "Review requested (all repos)" },
    { "<leader>gPa", search("is:pr is:open assignee:@me"), mode = "n", desc = "Assigned to me (all repos)" },
    { "<leader>gPi", search("is:pr is:open involves:@me"), mode = "n", desc = "Involving me (all repos)" },
    { "<leader>gPM", search("is:pr is:open mentions:@me"), mode = "n", desc = "Mentioning me (all repos)" },
    { "<leader>gI/", prompt_search("is:issue is:open "), mode = "n", desc = "Issue search (any repo, GitHub syntax)" },
    { "<leader>gIm", search("is:issue is:open assignee:@me"), mode = "n", desc = "My open issues (all repos)" },
    { "<leader>gA", switch_account, mode = "n", desc = "Toggle active gh account (work/personal)" },
  },
  opts = {
    picker = "snacks",
    enable_builtin = true,
    ssh_aliases = { ["github.com-personal"] = "github.com" },
    gh_env = gh_env,
  },
  config = function(_, opts)
    require("octo").setup(opts)

    local group = vim.api.nvim_create_augroup("OctoWrap", { clear = true })

    local function review_active()
      for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
        if vim.bo[vim.api.nvim_win_get_buf(win)].filetype == "octo_panel" then
          return true
        end
      end
      return false
    end

    local function wrap_review_diffs()
      vim.schedule(function()
        if not review_active() then
          return
        end
        for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
          if vim.wo[win].diff then
            vim.wo[win].wrap = true
          end
        end
      end)
    end

    vim.api.nvim_create_autocmd("FileType", {
      group = group,
      pattern = "octo",
      callback = function()
        vim.opt_local.wrap = true
      end,
    })

    vim.api.nvim_create_autocmd({ "WinEnter", "BufWinEnter" }, {
      group = group,
      callback = wrap_review_diffs,
    })

    vim.api.nvim_create_autocmd("OptionSet", {
      group = group,
      pattern = "diff",
      callback = wrap_review_diffs,
    })
  end,
}
