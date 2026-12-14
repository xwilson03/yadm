local M = {}

local ui_handlers = {}
local recording_handle

local ui2_whitelist = {
    "confirm",
    "confirm_sub",
    "return_prompt",
    "wildlist",
    "search_cmd",
    "search_count",
    "progress",
}

-- Util

local function join(content)
    local chunks = vim.tbl_map(function(chunk) return chunk[2] end, content)
    return vim.trim(table.concat(chunks))
end

local function is_error(kind)
    return kind == "emsg" or kind:find("err") ~= nil
end

local function log_level(kind)
    if is_error(kind) then return vim.log.levels.ERROR end
    if kind == "wmsg" then return vim.log.levels.WARN end
end


-- Update each group's popup in place
local function group_popup(msg, group)
    require("fidget").notify(msg, nil, { group = group, key = group })
end

-- Show spinner while recording macros
function ui_handlers.msg_showmode(content)
    local register = join(content):match("recording @(%S+)")

    if register and not recording_handle then
        recording_handle = require("fidget.progress").handle.create({
            title = "Recording macro",
            message = "@" .. register,
            lsp_client = { name = "macro" },
        })
    elseif recording_handle and not register then
        recording_handle:finish()
        recording_handle = nil
    end
end

-- Show selection size in visual mode
function ui_handlers.msg_showcmd(content)
    if #content == 0 or not vim.fn.mode():match("^[vV\22]") then return end
    group_popup(join(content), "selection")
end

-- Show search count
function ui_handlers.msg_show(kind, content)
    if kind ~= "search_count" then return end
    group_popup(join(content):match("%[.-%]"), "search")
end

-- Get events hidden by ui2 with cmdheight 0
local function attach_ui_events()
    local ns = vim.api.nvim_create_namespace("notifications")
    vim.ui_attach(ns, { ext_messages = true, set_cmdheight = false }, function(event, ...)
        local handler = ui_handlers[event]
        if not handler then return end
        vim.schedule_wrap(handler)(...)
    end)
end

-- Show single-line non-ui2-whitelisted messages as popups 
local function override_ui2_messages()
    local ui2 = require("vim._core.ui2.messages")
    local ui2_msg_show = ui2.msg_show

    ui2.msg_show = function(kind, content, ...)
        local msg = join(content)
        local is_multiline = msg:find("\n") ~= nil

        if vim.list_contains(ui2_whitelist, kind) or msg == "" or (is_multiline and not is_error(kind)) then
            return ui2_msg_show(kind, content, ...)
        end

        local key = kind == "bufwrite" and kind or nil
        require("fidget").notify(msg, log_level(kind), { group = "messages", key = key })
    end
end

function M.setup()
    attach_ui_events()
    override_ui2_messages()
end

return M
