-- Sakura Noir (theme/palette.json) on top of catppuccin: its mocha palette is replaced,
-- so every plugin catppuccin knows (telescope, neo-tree, lualine, cmp, ...) follows.
-- Catppuccin has 26 colors and Sakura Noir 17: subtext0 and overlay0-1 sit between
-- palette colors, the light accents (flamingo, sky, sapphire) are the bright ANSI ones.
-- After a palette change: update this table and theme/USAGE.md.
return {
    "catppuccin/nvim",
    lazy = false,
    name = "catppuccin",
    priority = 1000,
    config = function()
        require("catppuccin").setup({
            flavour = "mocha",
            color_overrides = {
                mocha = {
                    -- base
                    crust    = "#0C0A11",
                    mantle   = "#110E18",
                    base     = "#16131F",
                    surface0 = "#241E2C",
                    surface1 = "#342B38",
                    surface2 = "#4A3F4B",
                    overlay0 = "#5C4E5B", -- between surface2 and overlay
                    overlay1 = "#6E5D6A", -- between surface2 and overlay
                    overlay2 = "#806C79", -- overlay
                    subtext0 = "#A18692", -- between overlay and subtext
                    subtext1 = "#C1A0AC", -- subtext
                    text     = "#F0D9E4",
                    -- accents
                    rosewater = "#F2C0DA", -- bright magenta (cursor)
                    flamingo  = "#F2A3B4", -- bright red
                    pink      = "#F2C0DA", -- bright magenta
                    mauve     = "#E8A6C8", -- pink: keywords, like the theme's main accent
                    red       = "#E8899E",
                    maroon    = "#F2A3B4", -- bright red
                    peach     = "#EBAA8A", -- orange
                    yellow    = "#E9CC9C",
                    green     = "#A9C48F",
                    teal      = "#94CCC8", -- cyan
                    sky       = "#AEDBD7", -- bright cyan
                    sapphire  = "#B3C3EA", -- bright blue
                    blue      = "#9AAEE0",
                    lavender  = "#C3A8E6",
                },
            },
        })
        vim.cmd.colorscheme("catppuccin-mocha")
    end,
}
