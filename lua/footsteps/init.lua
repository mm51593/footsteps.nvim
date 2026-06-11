local M = {}

local entry = require("footsteps.entry")

local gdlist = {}

function M.jump_and_mark(jump_callback)
    -- jump_callback()

    local params = vim.lsp.util.make_position_params(0, 'utf-8')
    vim.lsp.buf_request(
        0,
        "textDocument/definition",
        params,
        function(err, result, ctx, config)
            if err ~= nil or result == nil then
                return
            end

            vim.lsp.handlers["textDocument/definition"](err, result, ctx, config)

            local filename = vim.uri_to_fname(result[1].targetUri)
            local targetRange = result[1].targetRange;

            local function_name = vim.api.nvim_buf_get_text(
                0,
                targetRange.start.line,
                targetRange.start.character,
                targetRange["end"].line,
                targetRange["end"].character,
                {}
            )[1]

            local pos = entry.mkentry(
                filename,
                targetRange.start.line,
                targetRange.start.character,
                function_name
            )
            table.insert(gdlist, pos)
        end
    )
end

function M.to_qf()
    vim.fn.setqflist(gdlist, 'r')
end

vim.keymap.set("n", "<leader>og", function() M.jump_and_mark(vim.lsp.buf.definition) end)
vim.keymap.set("n", "<leader>of", M.to_qf)

return M
