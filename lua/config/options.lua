local settings = require("config.settings")
local opt = vim.opt

opt.shiftwidth = settings.tab_width
opt.tabstop = settings.tab_width
opt.expandtab = true
opt.softtabstop = settings.tab_width

local width_by_ft = {}
for width, filetypes in pairs(settings.tab_widths) do
    for _, ft in ipairs(filetypes) do
        width_by_ft[ft] = width
    end
end

vim.api.nvim_create_autocmd("FileType", {
    callback = function(args)
        local width = width_by_ft[args.match] or settings.tab_width
        local buf = vim.bo[args.buf]
        buf.shiftwidth = width
        buf.tabstop = width
        buf.softtabstop = width
    end,
})

opt.scrolloff = 3
opt.sidescrolloff = 4

opt.relativenumber = true
opt.number = true
opt.signcolumn = "yes"
opt.colorcolumn = "110"

opt.updatetime = 400
opt.timeoutlen = 450

opt.smartcase = true
opt.ignorecase = true
opt.hlsearch = false
opt.cursorline = false

opt.autoindent = true
opt.smartindent = true
opt.wrap = false

opt.swapfile = false

opt.winborder = "rounded"
opt.splitright = true
