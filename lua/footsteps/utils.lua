local M = {}

---@class Pos
---@field row number
---@field col number
local Pos = {}

---@return Pos
function M._get_pos()
    ---@type Pos
    local p = {
        row = vim.api.nvim_win_get_cursor(0)[1],
        col = vim.api.nvim_win_get_cursor(0)[2],
    }

    return p
end

return M
