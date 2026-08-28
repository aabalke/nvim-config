return {
    "ibhagwan/fzf-lua",
    -- optional for icon support
    dependencies = { "nvim-tree/nvim-web-devicons" },
    -- or if using mini.icons/mini.nvim
    -- dependencies = { "nvim-mini/mini.icons" },
    ---@module "fzf-lua"
    ---@type fzf-lua.Config|{}
    ---@diagnostic disable: missing-fields
      opts = {
        oldfiles = {
            include_current_session = true,
            cwd_only = false,
            stat_file = true,
            sort_lastused = true,
        },
    },
    ---@diagnostic enable: missing-fields
}
