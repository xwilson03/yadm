vim.lsp.config("clangd", {
    cmd = {
        "clangd",
        "--clang-tidy",
        "--header-insertion=iwyu",
        "--completion-style=detailed",
        "--function-arg-placeholders",
        "--all-scopes-completion",
    },
    filetypes = {
        "c", "cpp", "objc", "objcpp", "cuda"
    },
    root_markers = {
        ".git",
        ".clangd",
        ".clang-tidy",
        "CMakeLists.txt",
        "compile_commands.json",
        "compile_flags.txt",
    },
    init_options = {
        usePlaceholders = true,
        completeUnimported = true,
        clangdFileStatus = true,
    },
})

vim.lsp.enable("clangd")
