-- Stash modified buffers' swapfiles on exit
vim.api.nvim_create_autocmd("VimLeavePre", {
    callback = function() require("lib.swapstash").stash() end
})

-- Delete terminals when process exits
vim.api.nvim_create_autocmd("TermClose", {
    callback = function(args)
        vim.schedule(function()
            if not vim.api.nvim_buf_is_valid(args.buf) then return end
            vim.api.nvim_buf_delete(args.buf, { force = true })
        end)
    end,
})

-- Re-enter terminal mode on lazygit resurface
vim.api.nvim_create_autocmd("BufEnter", {
    callback = function(args)
        if vim.bo[args.buf].buftype ~= "terminal" then return end
        local name = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(args.buf), ":t")
        if not name:match("^lazygit") then return end
        vim.schedule(function()
            if vim.api.nvim_get_current_buf() == args.buf then
                vim.cmd("startinsert")
            end
        end)
    end,
})

-- Give terminals friendly, unique buffer names
vim.api.nvim_create_autocmd("TermOpen", {
    callback = function()
        local name = vim.api.nvim_buf_get_name(0)
        local cmd = name:match("^term://.-//%d+:(.*)$")
        if not cmd then return end
        cmd = cmd:gsub(":%d+$", "") -- strip :{index}

        local base = vim.fn.fnamemodify(cmd, ":t")
        local name = base
        local n = 1
        while vim.fn.bufexists(name) ~= 0 do
            name = ("%s (%d)"):format(base, n)
            n = n + 1
        end
        vim.api.nvim_buf_set_name(0, name)
    end,
})

-- Auto-close unmodified file buffers if not visible anywhere
vim.api.nvim_create_autocmd("BufWinLeave", {
    callback = function(args)
        local buf = args.buf
        vim.schedule(function()
            if not vim.api.nvim_buf_is_valid(buf) then return end

            local bo = vim.bo[buf]
            if bo.buftype ~= "" or not bo.buflisted then return end  -- only file buffers
            if bo.modified then return end                           -- only unmodified files

            -- keep it if still visible in ANY window of ANY tab
            for _, tab in ipairs(vim.api.nvim_list_tabpages()) do
                for _, win in ipairs(vim.api.nvim_tabpage_list_wins(tab)) do
                    if vim.api.nvim_win_get_buf(win) == buf then return end
                end
            end

            vim.cmd("bdelete " .. buf)
        end)
    end,
})

-- Force undofile read for modified buffers
vim.api.nvim_create_autocmd("BufReadPost", {
    callback = function(args)
        if not vim.bo[args.buf].modified then return end
        local uf = vim.fn.undofile(args.file)
        if vim.fn.filereadable(uf) == 1 then
            vim.cmd("silent! rundo " .. vim.fn.fnameescape(uf))
        end
    end
})

-- Auto-recover swapfiles and tag for deletion
vim.api.nvim_create_autocmd("SwapExists", {
    callback = function()
        vim.g.swapname = vim.v.swapname
        vim.v.swapchoice = "r"
    end,
})

-- Auto-delete swapfiles post-recovery
vim.api.nvim_create_autocmd("BufReadPost", {
    callback = function(args)

        local path = vim.g.swapname
        vim.g.swapname = nil
        if not path then return end

        vim.schedule(function()
            if path ~= vim.fn.swapname(args.buf) and vim.fn.filereadable(path) == 1 then
                os.remove(path)
            end
        end)
    end
})

-- Show diagnostic messages on hover
vim.api.nvim_create_autocmd("CursorHold", {
  buffer = bufnr,
  callback = function()
    vim.diagnostic.open_float(nil, {
        focusable = false,
        border = 'rounded',
        scope = 'cursor'
    })
  end
})

-- Auto-jump to last cursor position on file open
vim.api.nvim_create_autocmd("BufReadPost", {
    callback = function()
        vim.cmd('silent! normal! `"')
    end
})
