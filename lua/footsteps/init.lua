local M = {}

local entry = require("footsteps.entry")
local utils = require("footsteps.utils")

---@type Entry[]
local step_list = {}

function M.set_step()
    ---@type Pos
    local pos = utils._get_pos()
    local line = vim.api.nvim_buf_get_lines(0, pos.row - 1, pos.row, false)[1]

    local e = entry.mkentry(0, pos.row, pos.col, line)
    table.insert(step_list, e)
end


function M.to_loclist()
    vim.fn.setloclist(0, step_list, 'r')
end

vim.keymap.set("n", "<leader>ma", M.set_step)
vim.keymap.set("n", "<leader>ml", M.to_loclist)

return M
