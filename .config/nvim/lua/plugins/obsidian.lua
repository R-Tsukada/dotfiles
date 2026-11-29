-- Vault関連のパスはPCごとに環境変数で指定する。既定値は持たず、未設定ならエラーにする。
local function required_env(name)
  local value = os.getenv(name)
  if value == nil or value == "" then
    error(name .. " environment variable is not set")
  end
  return value
end

return {
  "epwalsh/obsidian.nvim",
  version = "*", -- recommended, use latest release instead of latest commit
  lazy = true,
  config = function(_, opts)
    require('config.obsidian-selection').setup()
    require('obsidian').setup(opts)
  end,
  cmd = {
    "ObsidianOpen",
    "ObsidianNew",
    "ObsidianSearch",
    "ObsidianToday",
  },
  ft = "markdown",
  -- Replace the above line with this if you only want to load obsidian.nvim for markdown files in your vault:
  -- event = {
  --   -- If you want to use the home shortcut '~' here you need to call 'vim.fn.expand'.
  --   -- E.g. "BufReadPre " .. vim.fn.expand "~" .. "/my-vault/*.md"
  --   -- refer to `:h file-pattern` for more examples
  --   "BufReadPre path/to/my-vault/*.md",
  --   "BufNewFile path/to/my-vault/*.md",
  -- },
  dependencies = {
    'folke/snacks.nvim',
    -- Required.
    "nvim-lua/plenary.nvim",
    "nvim-telescope/telescope.nvim",

    -- see below for full list of optional dependencies 👇
  },
  keys = {
    { "<leader>on", "<cmd>ObsidianNew<cr>", desc = "New Obsidian note" },
    { "<leader>oo", "<cmd>ObsidianOpen<cr>", desc = "Open in Obsidian app" },
    { "<leader>of", "<cmd>ObsidianQuickSwitch<cr>", desc = "Quick Switch" },
    { "<leader>os", "<cmd>ObsidianSearch<cr>", desc = "Search Obsidian notes" },
    { "<leader>ot", "<cmd>ObsidianToday<cr>", desc = "Open/Create Today's note" },
    { "<leader>oy", "<cmd>ObsidianYesterday<cr>", desc = "Open/Create Yesterday's note" },
    { "<leader>om", "<cmd>ObsidianTomorrow<cr>", desc = "Open/Create Tomorrow's note" },
    { "<leader>ob", "<cmd>ObsidianBacklinks<cr>", desc = "Show Backlinks" },
    { "<leader>ol", "<cmd>ObsidianLinks<cr>", desc = "Show Links" },
    { "<leader>oc", "<cmd>ObsidianToggleCheckbox<cr>", desc = "Toggle Checkbox" },
    -- ビジュアルモード用
    { "<leader>ol", "<cmd>ObsidianLink<cr>", mode = "v", desc = "Create link from selection" },
    { "<leader>on", function() require('config.obsidian-selection').extract() end,
      mode = "v", desc = "タイトルを入力して選択範囲をノートへ抽出" },
  },
  opts = {
    -- Obsidian独自UIは無効化し、装飾表示はrender-markdownに任せる。
    ui = { enable = false },
    -- notes_subdir を指定しないため、通常の新規・抽出ノートはVault直下。
    new_notes_location = "notes_subdir",
    workspaces = {
      {
        name = "personal",
        path = required_env("OBSIDIAN_VAULT_PATH"),
        overrides = {
          daily_notes = {
            -- Vault内の相対パス。
            folder = required_env("OBSIDIAN_DAILY_NOTES_FOLDER"),
            -- 日次フォルダの下の年フォルダ（2026/2026-11-03.md）に作る。
            date_format = "%Y/%Y-%m-%d",
            -- テンプレートフォルダ内のファイル名。
            template = required_env("OBSIDIAN_DAILY_NOTES_TEMPLATE"),
          },
        },
      },
    },

    templates = {
      -- Vault内の相対パス。
      folder = required_env("OBSIDIAN_TEMPLATES_FOLDER"),
      date_format = "%Y-%m-%d",
      time_format = "%H:%M",
    },

    picker = {
      name = "telescope.nvim",
    },

    note_id_func = function(title)
      if title ~= nil then
        return title
      else
        return tostring(os.time())
      end
    end,
  },
}
