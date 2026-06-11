local M = {}

function M.mkentry(filename, lnum, col, text)
    return {
        filename = filename,
        lnum = lnum + 1,
        col = col + 1,
        text = text,
    }
end


return M
