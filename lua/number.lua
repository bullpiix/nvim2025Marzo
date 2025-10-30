
_G.input_activo = false

function _G.toggle_input_relativo()
    local buf = vim.api.nvim_get_current_buf()
    local keys = { "m","n","b","u","p","o","k","j","g","l" }

    if not _G.input_activo then
        vim.api.nvim_buf_set_keymap(buf, "i", "m", "1", { noremap = true, silent = true })
        vim.api.nvim_buf_set_keymap(buf, "i", "n", "2", { noremap = true, silent = true })
        vim.api.nvim_buf_set_keymap(buf, "i", "b", "3", { noremap = true, silent = true })
        vim.api.nvim_buf_set_keymap(buf, "i", "u", "4", { noremap = true, silent = true })
        vim.api.nvim_buf_set_keymap(buf, "i", "p", "5", { noremap = true, silent = true })
        vim.api.nvim_buf_set_keymap(buf, "i", "o", "6", { noremap = true, silent = true })
        vim.api.nvim_buf_set_keymap(buf, "i", "k", "7", { noremap = true, silent = true })
        vim.api.nvim_buf_set_keymap(buf, "i", "j", "8", { noremap = true, silent = true })
        vim.api.nvim_buf_set_keymap(buf, "i", "g", "9", { noremap = true, silent = true })
        vim.api.nvim_buf_set_keymap(buf, "i", "l", "0", { noremap = true, silent = true })
    else
        for _, key in ipairs(keys) do
            vim.api.nvim_buf_del_keymap(buf, "i", key)
        end
    end

    _G.input_activo = not _G.input_activo
end

vim.api.nvim_set_keymap("n", "u", ":lua _G.toggle_input_relativo()<CR>a", { noremap = true, silent = true })
