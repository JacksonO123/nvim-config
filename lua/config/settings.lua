local M = {}

local icons = require("defs.icons")
M.icons = icons

M.map_leader = " "
M.map_local_leader = "\\"

M.format_on_save = true
-- M.format_on_save = false

M.tab_width = 4
M.tab_widths = {
    -- [2] = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
}

M.transparent = false
M.transparentLuaLine = false
M.colorscheme = "kanagawa-paper"

local utils = require("utils.utils")

M.formatter_ft = {
    javascript = utils.get_js_formatter,
    typescript = utils.get_js_formatter,
    javascriptreact = utils.get_js_formatter,
    typescriptreact = utils.get_js_formatter,
    json = utils.get_js_formatter,
    css = utils.get_js_formatter,
    scss = utils.get_js_formatter,
    markdown = utils.get_js_formatter,
    html = utils.get_js_formatter,

    python = { "isort", "black" },
    bash = { "beautysh" },
    rust = { "rustfmt" },
    yaml = utils.get_js_formatter,
    toml = { "taplo" },
}

M.linters_by_ft = {
    javascript = utils.get_js_linter,
    typescript = utils.get_js_linter,
    javascriptreact = utils.get_js_linter,
    typescriptreact = utils.get_js_linter,
}

M.format_ops = {
    lsp_format = "fallback",
    timeout_ms = 500,
}

M.mason_lsp_clients = {
    "lua_ls",
    "clangd",
    "rust_analyzer",
    "jsonls",
    "bashls",
    "tailwindcss",
    "pyright",
    "cssls",
    "jdtls",
    "qmlls",
}

M.mason_tools = {
    "cspell",
}

M.bin_lsp_clients = {
    "zls",
}

M.override_scroll_events = false

return M
