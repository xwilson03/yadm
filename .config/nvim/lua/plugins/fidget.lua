return {
    "j-hui/fidget.nvim",
    lazy = false,
    opts = {
        progress = {
            display = { done_ttl = 2, render_limit = 5 },
        },
        notification = {
            override_vim_notify = true,
            window = {
                relative = "editor",
                align = "top",
                border = "rounded",
                winblend = 0,
                zindex = 40,
            },
        },
    },
    init = function() require("lib.notifications").setup() end,
}
