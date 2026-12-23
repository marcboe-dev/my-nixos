-- KEYBINDS
vim.g.mapleader = " "
vim.keymap.set("n", "<leader>cd", "<cmd>Oil<CR>", { desc = "Ordner in oil öffnen" })

vim.keymap.set("i", "jk", "<Esc>", { noremap = true, silent = true })
vim.keymap.set("i", "kj", "<Esc>", { noremap = true, silent = true })

vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv") -- Shift JK Up/Down in vscode
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv")

vim.keymap.set("x", "H", "<gv") -- Shift HL Indent left/right
vim.keymap.set("x", "L", ">gv")

vim.keymap.set("n", "J", "mzJ`z")       -- Remap joining lines
vim.keymap.set("n", "<C-d>", "<C-d>zz") -- Keep cursor in place while moving up/down page
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "n", "nzzzv")       -- center screen when looping search results
vim.keymap.set("n", "N", "Nzzzv")

-- paste and don't replace clipboard over deleted text
vim.keymap.set("x", "<leader>p", [["_dP]])
vim.keymap.set({ "n", "v" }, "<leader>d", [["_d]])


-- sometimes in insert mode, control-c doesn't exactly work like escape
vim.keymap.set("i", "<C-c>", "<Esc>")

-- add binds for Control J/K to scroll thru quickfix list
vim.keymap.set("n", "<C-j>", "<cmd>cnext<CR>zz")
vim.keymap.set("n", "<C-k>", "<cmd>cprev<CR>zz")

-- What the heck is Ex mode?
vim.keymap.set("n", "Q", "<nop>")

vim.keymap.set("n", "<leader>k", "<cmd>lnext<CR>zz")
vim.keymap.set("n", "<leader>j", "<cmd>lprev<CR>zz")


-- lint / format php files for LC
vim.keymap.set("n", "<leader>cc", "<cmd>!php-cs-fixer fix % --using-cache=no<cr>")

-- Ersetze das Wort unter dem Cursor in der ganzen Datei (mit Nachfrage)
vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>//gcI<Left><Left><Left><Left>]])

-- make file executable
vim.keymap.set("n", "<leader>x", "<cmd>!chmod +x %<CR>", { silent = true })

-- yank into clipboard even if on ssh
vim.keymap.set('n', '<leader>y', '<Plug>OSCYankOperator')
vim.keymap.set('v', '<leader>y', '<Plug>OSCYankVisual')

-- reload without exiting vim (Lua-Cache für config.* leeren)
vim.keymap.set("n", "<leader>rl", function()
    for name in pairs(package.loaded) do
        if name:match("^config%.") then package.loaded[name] = nil end
    end
    require("config.options")
    require("config.keybinds")
    vim.notify("nvim config reloaded")
end)

vim.keymap.set("n", "<leader>u", vim.cmd.UndotreeToggle)

-- Quickfix list stuff
vim.keymap.set("n", "<leader>cl", ":cclose<CR>", { silent = true })
vim.keymap.set("n", "<leader>co", ":copen<CR>", { silent = true })
vim.keymap.set("n", "<leader>cn", ":cnext<CR>zz")
vim.keymap.set("n", "<leader>cp", ":cprev<CR>zz")
vim.keymap.set("n", "<leader>li", ":checkhealth vim.lsp<CR>", { desc = "LSP Info" })

-- run make in current working directory
vim.keymap.set("n", "<leader>mm", "<cmd>make<CR>")

-- change (c/C) without writing to register
vim.keymap.set({ "n", "x" }, "c", [["_c]])
vim.keymap.set({ "n", "x" }, "C", [["_C]])

-- Alle LSP-Diagnosen (Signs, Squiggles, Virtual Text) ein-/ausschalten
vim.keymap.set("n", "<leader>td", function()
    vim.diagnostic.enable(not vim.diagnostic.is_enabled())
end, { desc = "Toggle all diagnostics" })

-- Diagnose-Text im Code ein-/ausblenden
vim.keymap.set("n", "<leader>tD", function()
    local on = vim.diagnostic.config().virtual_text
    vim.diagnostic.config({ virtual_text = not on })
end, { desc = "Toggle diagnostics virtual text" })

-- Statuszeile (lualine) ein-/ausblenden
local statusline_hidden = false
vim.keymap.set("n", "<leader>tl", function()
    statusline_hidden = not statusline_hidden
    require("lualine").hide({ unhide = not statusline_hidden })
    vim.o.laststatus = statusline_hidden and 0 or 2
end, { desc = "Toggle statusline" })

-- Pfeiltasten: zwischen Fenstern wechseln (Bewegen im Text mit hjkl)
vim.keymap.set("n", "<Left>", "<C-w>h", { desc = "Fenster links" })
vim.keymap.set("n", "<Down>", "<C-w>j", { desc = "Fenster unten" })
vim.keymap.set("n", "<Up>", "<C-w>k", { desc = "Fenster oben" })
vim.keymap.set("n", "<Right>", "<C-w>l", { desc = "Fenster rechts" })
