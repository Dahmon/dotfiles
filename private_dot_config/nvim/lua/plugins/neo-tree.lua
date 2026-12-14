return {
  "nvim-neo-tree/neo-tree.nvim",
  keys = {
    {
      "<leader>e",
      function()
        require("neo-tree.command").execute({ toggle = true, dir = vim.uv.cwd() })
      end,
      desc = "Explorer NeoTree (cwd)",
    },
  },
  opts = function(_, opts)
    opts.filesystem = vim.tbl_deep_extend("force", opts.filesystem or {}, {
      filtered_items = {
        visible = true,
        hide_dotfiles = false,
        hide_gitignores = false,
        hide_hidden = false, -- windows
      },
    })
  end,
}
