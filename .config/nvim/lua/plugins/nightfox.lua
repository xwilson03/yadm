return {
    'EdenEast/nightfox.nvim',
    lazy = false,
    priority = 1000,
    config = function()

        local Color = require('nightfox.lib.color')
        local hsl = Color.from_hsl

        local function css(c)
            return c:to_css()
        end

        local colors = {
            black   = hsl(  0,   0,   0),
            white   = hsl( 40,  50, 100),
            yellow  = hsl( 45,  70,  65),
            orange  = hsl( 30,  85,  60),
            red     = hsl( 10,  65,  60),
            green   = hsl( 75,  35,  60),
            cyan    = hsl(160,  35,  60),
            blue    = hsl(205,  40,  60),
            magenta = hsl(330,  30,  65),
        }

        local bg = colors.black:lighten(5)
        local fg = colors.white

        require('nightfox').setup({
            palettes = {
                all = {
                    black   = css(colors.black),
                    white   = css(colors.white),
                    red     = css(colors.red),
                    orange  = css(colors.orange),
                    yellow  = css(colors.yellow),
                    green   = css(colors.green),
                    cyan    = css(colors.cyan),
                    blue    = css(colors.blue),
                    magenta = css(colors.magenta),
                    pink    = css(colors.magenta),

                    bg0 = css(bg),
                    bg1 = css(bg),
                    bg2 = css(bg:lighten(5)),
                    bg3 = css(bg:lighten(10)),
                    bg4 = css(bg:lighten(15)),

                    fg0 = css(fg),
                    fg1 = css(fg:blend(bg, 0.1)),
                    fg2 = css(fg:blend(bg, 0.3)),
                    fg3 = css(fg:blend(bg, 0.5)),

                    sel0    = css(bg:lighten(10)),
                    sel1    = css(bg:lighten(10)),
                    comment = css(fg:blend(bg, 0.6)),
                },
            },
            specs = {
                all = {
                    syntax = {
--                        type        = "fg0",
--                        const       = "fg0",
--                        preproc     = "fg0",
--                        keyword     = "fg0",
--                        statement   = "fg0",
--                        conditional = "fg0",
--                        builtin0    = "fg0",
--                        builtin1    = "fg0",
--                        builtin2    = "fg0",
--                        func        = "fg0",
--                        ident       = "fg0",
--                        variable    = "fg0",
--                        field       = "fg0",
--                        string      = "fg0",
--                        operator    = "fg0",
--                        bracket     = "fg0",

                        number      = "blue",
                    },
                },
            },
        })

        vim.cmd.colorscheme('nordfox')
    end,
}
