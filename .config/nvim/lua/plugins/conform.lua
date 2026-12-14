return {
    "stevearc/conform.nvim",
    opts = {
        formatters_by_ft = {
            c = { "clang-format" },
            cpp = { "clang-format" },
        },
        formatters = {
            -- Don't reformat without a .clang-format
            ["clang-format"] = { prepend_args = { "-fallback-style=none" } },
        },
        format_on_save = true,
    },
}
