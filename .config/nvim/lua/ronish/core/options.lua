-- ============================================
-- FILE: lua/ronish/core/settings.lua
-- PURPOSE: General Neovim settings and options
-- HOW TO EDIT: Change the values after `=` to customize.
--              For example, change `shiftwidth = 4` to `shiftwidth = 2`
--              if you prefer 2-space indentation.
--
-- NOTE: `vim.opt` is the Lua way to set Neovim options.
--       It replaces the old Vimscript `set` command.
--       Example: `vim.opt.number = true` is the same as `:set number`
-- ============================================


vim.g.omni_sql_no_default_maps = 1
-- ========================
-- LINE NUMBERS
-- ========================

-- Show the current line number on the line your cursor is on
vim.opt.number = true

-- Show relative line numbers above and below the cursor
-- This makes it easy to jump lines using `5j` or `10k`
vim.opt.relativenumber = true


-- ========================
-- INDENTATION
-- ========================

-- Use spaces instead of tab characters when you press Tab
vim.opt.expandtab = true

-- Number of spaces used for each level of indentation (>> or <<)
vim.opt.shiftwidth = 4

-- Number of spaces that a Tab character displays as
vim.opt.tabstop = 4

-- Automatically indent new lines based on the code structure
-- For example, after an opening brace `{`, the next line indents automatically
vim.opt.smartindent = true


-- ========================
-- SEARCH
-- ========================

-- Don't keep search results highlighted after you're done searching
-- Press `/something` to search — matches highlight while typing but clear after pressing Enter
vim.opt.hlsearch = false

-- Show search matches in real-time as you type your search query
vim.opt.incsearch = true

-- Make search case-insensitive by default (e.g., "hello" matches "Hello")
vim.opt.ignorecase = true

-- If your search contains an uppercase letter, make it case-sensitive
-- This works together with `ignorecase` above
-- Example: "hello" matches "Hello", but "Hello" only matches "Hello"
vim.opt.smartcase = true

-- Briefly highlight the matching bracket/parenthesis when your cursor is on one
vim.opt.showmatch = true


-- ========================
-- FILES & BACKUP
-- ========================

-- Don't create backup files (files ending with ~)
-- Version control (git) is a better way to track changes
vim.opt.backup = false

-- Don't create a backup before overwriting a file
vim.opt.writebackup = false

-- Don't create swap files (.swp)
-- Swap files can be annoying and git handles recovery better
vim.opt.swapfile = false


-- ========================
-- UI (User Interface)
-- ========================

-- Don't wrap long lines to the next screen line
-- Instead, you scroll horizontally to see the rest of the line
vim.opt.wrap = true

-- Keep at least 8 lines visible above and below the cursor when scrolling
-- This prevents the cursor from reaching the very edge of the screen
vim.opt.scrolloff = 19 

-- When splitting a window horizontally, put the new window below the current one
vim.opt.splitbelow = true

-- Enable 24-bit RGB colors in the terminal
-- Required for modern colorschemes like rose-pine to look correct
vim.opt.termguicolors = true

-- Always show the status line at the bottom (0=never, 1=only with splits, 2=always)
vim.opt.laststatus = 2
vim.opt.cmdheight = 1
vim.opt.statusline =" %t %= Buffers: %{len(filter(range(1, bufnr('$')), 'buflisted(v:val)'))} "
vim.cmd("highlight StatusLine guifg=#b0b0b0 guibg=NONE ctermfg=white ctermbg=NONE")
vim.cmd("highlight StatusLineNC guifg=#aaaaaa guibg=NONE ctermfg=gray ctermbg=NONE")

-- Show a vertical line at column 80 as a visual guide for line length
-- Helps you keep your code lines from getting too long
--vim.opt.colorcolumn = "100"

-- Time in milliseconds Neovim waits before triggering certain events (like CursorHold)
-- Lower value (50ms) makes plugins feel more responsive
vim.opt.updatetime = 50

-- shows lefthand side error info 
vim.opt.signcolumn = "yes"

-- ========================
-- CLIPBOARD
-- ========================

-- Use the system clipboard for all yank (copy) and paste operations
-- This means you can copy text in Neovim and paste it in your browser and vice versa
vim.opt.clipboard = "unnamedplus"



-- ========================
-- MOUSE
-- ========================

-- Enable mouse support only in visual mode ("v")
-- "a" would enable it everywhere, "v" limits it to visual selections only
vim.opt.mouse = "v"

-- change color of the line number
vim.api.nvim_set_hl(0, "LineNr", { fg = "#b0b0b0" })

-- ========================
-- AUTOCOMMANDS
-- ========================

-- Briefly highlight text that you just yanked (copied)
-- This gives you visual feedback so you can see exactly what was copied
-- `higroup = 'IncSearch'` controls the highlight color (uses the IncSearch color)
-- `timeout = 100` means the highlight disappears after 100 milliseconds
-- vim.api.nvim_create_autocmd("TextYankPost", {  -- Listen for the "text was yanked" event
--     callback = function()                       -- Run this function when the event fires
--         vim.highlight.on_yank({                 -- Trigger the yank highlight
--             higroup = "IncSearch",              -- Use the IncSearch highlight color
--             timeout = 100,                      -- Highlight lasts for 100ms
--         })
--     end,
-- })

-- Highlight yanked text for 100 milliseconds
vim.api.nvim_create_autocmd("TextYankPost", {
    callback = function()
        vim.hl.hl_op({
            higroup = "IncSearch",
            timeout = 100,
        })
    end,
})

-- Disable auto comment continuation (// on new lines)
vim.api.nvim_create_autocmd("FileType", {
    pattern = "*",
    callback = function()
        vim.opt_local.formatoptions:remove({ "r", "o" })
    end,
})

--vim.opt.guicursor = "a:block"

--Remove Global Marks when enter in neovim 
vim.api.nvim_create_autocmd("vimEnter",{
    callback=function ()
        vim.cmd("delmarks A-Z")
    end
})
