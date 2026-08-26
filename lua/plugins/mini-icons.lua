-- ~/.config/nvim/lua/plugins/mini-icons.lua
return {
  "nvim-mini/mini.icons",
  opts = {
    -- Override icons in the "lsp" category used by blink.cmp
    lsp = {
      snippet = { glyph = "󰩫 ", hl = "MiniIconsYellow" },  -- Your snippet icon
      ["function"] = { glyph = "󰡱 ", hl = "MiniIconsBlue" }, -- Your function icon
      method = { glyph = "󰆧 ", hl = "MiniIconsBlue" },     -- Your method icon
    },
  },
}

