return {
  "folke/tokyonight.nvim",
  priority = 1000,
  config = function()
    local transparent = true -- set to true if you would like to enable transparency

    local bg = "#202020"
    local bg_dark = "#202020"
    local bg_highlight = "#282828" -- A slightly lighter dark color for highlights
    local bg_search = "#4a5568" -- A different dark color for search
    local bg_visual = "#4a5568" -- A different dark color for visual selection
    local fg = "#a9b1d6" -- A common foreground color for dark themes
    local fg_dark = "#7a82a8" -- A darker foreground color
    local fg_gutter = "#4a5568" -- A dark color for the gutter
    local border = "#4a5568" -- A dark color for borders

    require("tokyonight").setup({
      style = "night",
      transparent = transparent,
      styles = {
        sidebars = transparent and "transparent" or "dark",
        floats = transparent and "transparent" or "dark",
      },
      on_colors = function(colors)
        colors.bg = bg
        colors.bg_dark = transparent and colors.none or bg_dark
        colors.bg_float = transparent and colors.none or bg_dark
        colors.bg_highlight = bg_highlight
        colors.bg_popup = bg_dark
        colors.bg_search = bg_search
        colors.bg_sidebar = transparent and colors.none or bg_dark
        colors.bg_statusline = transparent and colors.none or bg_dark
        colors.bg_visual = bg_visual
        colors.border = border
        colors.fg = fg
        colors.fg_dark = fg_dark
        colors.fg_float = fg
        colors.fg_gutter = fg_gutter
        colors.fg_sidebar = fg_dark
      end,
    })

    vim.cmd("colorscheme tokyonight")
  end,
}
