return {
  {
    "benlubas/molten-nvim",
    version = "^1.0.0", -- use version <2.0.0 to avoid breaking changes
    dependencies = { "3rd/image.nvim" },
    build = ":UpdateRemotePlugins",
    init = function()
      -- these are examples, not defaults. Please see the readme
      vim.g.molten_image_provider = "image.nvim"
      vim.g.molten_output_win_max_height = 20
      vim.g.molten_virt_text_output = true
      vim.g.molten_auto_open_output = false
    end,
    config = function()
      -- Set up your AstroNvim keymaps cleanly here
      local maps = { n = {}, v = {} }

      maps.n["<Leader><Enter>"] = { ":MoltenEvaluateLine<CR>", desc = "Evaluate Molten Line" }
      maps.v["<Leader><Enter>"] = { ":<C-u>MoltenEvaluateVisual<CR>", desc = "Evaluate Molten Visual Selection" }
      
      -- If you want an easy way to initialize it too:
      maps.n["<Leader>mi"] = { ":MoltenInit<CR>", desc = "Initialize Molten" }

      require("astrocore").set_mappings(maps)

    end,
  },
  {
    -- see the image.nvim readme for more information about configuring this plugin
    "3rd/image.nvim",
    opts = {
      backend = "kitty", -- whatever backend you would like to use
      max_width = 100,
      max_height = 12,
      max_height_window_percentage = math.huge,
      max_width_window_percentage = math.huge,
      window_overlap_clear_enabled = true, -- toggles images when windows are overlapped
      window_overlap_clear_ft_ignore = { "cmp_menu", "cmp_docs", "" },
    },
  }
}
