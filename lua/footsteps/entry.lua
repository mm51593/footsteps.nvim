local M = {}

---@class Entry
---@field bufnr number
---@field lnum number
---@field col number
---@field text string
local Entry = {}

---@return Entry
function M.mkentry(bufnr, lnum, col, text)
    ---@type Entry
    local e = {
        bufnr = bufnr,
        lnum = lnum + 1,
        col = col + 1,
        text = text,
    }

    return e
end


return M
