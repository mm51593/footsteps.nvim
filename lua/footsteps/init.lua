local M = {}

local jumplist = {}
local current_pos = 1

function M.add_step()
    local pos = {
        line = vim.api.nvim_win_get_cursor(0)[1],
        col = vim.api.nvim_win_get_cursor(0)[2],
        bufnr = vim.api.nvim_win_get_buf(0)
    }

    if #jumplist == 0 or not M._positions_equal(jumplist[#jumplist], pos) then
        jumplist = vim.list_slice(jumplist, 1, current_pos)
        table.insert(jumplist, pos)
        current_pos = #jumplist + 1
    end
end

function M._positions_equal(pos1, pos2)
    return pos1.line == pos2.line and
            pos1.col == pos2.col and
            pos1.bufnr == pos2.bufnr
end

function M.jump_backwards()
    if current_pos > 1 then
        current_pos = current_pos - 1
        M._goto_position(jumplist[current_pos])
    end
end

function M.jump_forward()
    if current_pos < #jumplist then
        current_pos = current_pos + 1
        M._goto_position(jumplist[current_pos])
    end
end

function M._goto_position(pos)
    if pos.bufnr ~= vim.api.nvim_win_get_buf(0) then
        vim.api.nvim_win_set_buf(0, pos.bufnr)
    end


    vim.api.nvim_win_set_cursor(0, {pos.line, pos.col})
end

return M
