-- iterm2: iTerm2's default colors, dark ("Dark Background" preset) and light
-- (Default profile in light mode). Same palette as Zed's iTerm2 Dark/Light
-- (~/.config/zed/themes/iterm2.json) and Rex's iterm2-dark/iterm2-light.
-- Picks the variant from 'background', which Neovim sets from the terminal.

local palettes = {
    dark = {
        bg = "#000000", fg = "#bbbbbb", bold = "#ffffff", muted = "#888888", faint = "#555555",
        line = "#222222", line2 = "#333333", hover = "#111111", active = "#1a1a1a",
        sel = "#b5d5ff", sel_fg = "#000000", visual = "#1f2b3d", cursor = "#bbbbbb",
        red = "#ff5555", green = "#00bb00", yellow = "#bbbb00", blue = "#5555ff",
        magenta = "#ff55ff", cyan = "#00bbbb", attr = "#ffff55", deleted = "#bb0000", link = "#5555ff",
        ansi = { "#000000", "#bb0000", "#00bb00", "#bbbb00", "#0000bb", "#bb00bb", "#00bbbb", "#bbbbbb",
                 "#555555", "#ff5555", "#55ff55", "#ffff55", "#5555ff", "#ff55ff", "#55ffff", "#ffffff" },
    },
    light = {
        bg = "#fafafa", fg = "#101010", bold = "#000000", muted = "#686868", faint = "#a0a0a0",
        line = "#e0e0e0", line2 = "#cccccc", hover = "#f0f0f0", active = "#e6e6e6",
        sel = "#b3d7ff", sel_fg = "#000000", visual = "#b3d7ff", cursor = "#000000",
        -- iTerm2's green, yellow and cyan are unreadable on white: darker ones for text.
        red = "#b43c2a", green = "#008a00", yellow = "#8a7f00", blue = "#2744c7",
        magenta = "#c040be", cyan = "#00868a", attr = "#8a7f00", deleted = "#b43c2a", link = "#328eee",
        ansi = { "#14191e", "#b43c2a", "#00c200", "#c7c400", "#2744c7", "#c040be", "#00c5c7", "#c7c7c7",
                 "#686868", "#dd7975", "#58e790", "#ece100", "#a7abf2", "#e17ee1", "#60fdff", "#ffffff" },
    },
}

-- Syntax: Seoul256's colors as xterm 256-color indices (seoul256.vim's srgb map),
-- which iTerm2 draws with fixed values: the iTerm2 palette, all of Seoul256's roles.
-- Keyed like Zed's syntax captures (treesitter's); generated from
-- ~/.config/zed/themes/iterm2.json.
local syntax = {
    dark = {
        ["comment"] = { fg = "#5f875f", italic = true },
        ["comment.doc"] = { fg = "#5f875f", italic = true },
        ["keyword"] = { fg = "#d75f87" },
        ["preproc"] = { fg = "#afaf5f" },
        ["operator"] = { fg = "#d7d787" },
        ["string"] = { fg = "#87afaf" },
        ["string.escape"] = { fg = "#ffaf87" },
        ["string.regex"] = { fg = "#ffaf87" },
        ["string.special"] = { fg = "#ffaf87" },
        ["string.special.symbol"] = { fg = "#5fafaf" },
        ["text.literal"] = { fg = "#87afaf" },
        ["number"] = { fg = "#ffd787" },
        ["boolean"] = { fg = "#8787af" },
        ["constant"] = { fg = "#5fafaf" },
        ["function"] = { fg = "#d7d7af" },
        ["function.method"] = { fg = "#d7d7af" },
        ["constructor"] = { fg = "#d7af5f" },
        ["type"] = { fg = "#d7af5f" },
        ["enum"] = { fg = "#d7af5f" },
        ["variant"] = { fg = "#5fafaf" },
        ["variable"] = { fg = "#bbbbbb" },
        ["variable.special"] = { fg = "#ffafaf" },
        ["property"] = { fg = "#ffafaf" },
        ["label"] = { fg = "#87afd7" },
        ["tag"] = { fg = "#87af87" },
        ["attribute"] = { fg = "#d7875f" },
        ["punctuation"] = { fg = "#af875f" },
        ["punctuation.bracket"] = { fg = "#af875f" },
        ["punctuation.delimiter"] = { fg = "#af875f" },
        ["punctuation.list_marker"] = { fg = "#d7875f" },
        ["punctuation.special"] = { fg = "#ffaf87" },
        ["title"] = { fg = "#d7875f", bold = true },
        ["emphasis"] = { fg = "#bbbbbb", italic = true },
        ["emphasis.strong"] = { fg = "#bbbbbb", bold = true },
        ["link_text"] = { fg = "#87afd7" },
        ["link_uri"] = { fg = "#5fafaf" },
        ["embedded"] = { fg = "#bbbbbb" },
        ["primary"] = { fg = "#bbbbbb" },
        ["hint"] = { fg = "#808080", italic = true },
        ["predictive"] = { fg = "#87875f", italic = true },
    },
    light = {
        ["comment"] = { fg = "#5f875f", italic = true },
        ["comment.doc"] = { fg = "#5f875f", italic = true },
        ["keyword"] = { fg = "#d75f87" },
        ["preproc"] = { fg = "#5f5f00" },
        ["operator"] = { fg = "#af5f5f" },
        ["string"] = { fg = "#008787" },
        ["string.escape"] = { fg = "#d7875f" },
        ["string.regex"] = { fg = "#d7875f" },
        ["string.special"] = { fg = "#d7875f" },
        ["string.special.symbol"] = { fg = "#005f5f" },
        ["text.literal"] = { fg = "#008787" },
        ["number"] = { fg = "#875f5f" },
        ["boolean"] = { fg = "#d75f87" },
        ["constant"] = { fg = "#005f5f" },
        ["function"] = { fg = "#5f5f00" },
        ["function.method"] = { fg = "#5f5f00" },
        ["constructor"] = { fg = "#875f00" },
        ["type"] = { fg = "#875f00" },
        ["enum"] = { fg = "#875f00" },
        ["variant"] = { fg = "#005f5f" },
        ["variable"] = { fg = "#101010" },
        ["variable.special"] = { fg = "#875f87" },
        ["property"] = { fg = "#875f87" },
        ["label"] = { fg = "#0087af" },
        ["tag"] = { fg = "#5f8787" },
        ["attribute"] = { fg = "#af5f5f" },
        ["punctuation"] = { fg = "#875f00" },
        ["punctuation.bracket"] = { fg = "#875f00" },
        ["punctuation.delimiter"] = { fg = "#875f00" },
        ["punctuation.list_marker"] = { fg = "#af5f5f" },
        ["punctuation.special"] = { fg = "#d7875f" },
        ["title"] = { fg = "#af5f5f", bold = true },
        ["emphasis"] = { fg = "#101010", italic = true },
        ["emphasis.strong"] = { fg = "#101010", bold = true },
        ["link_text"] = { fg = "#0087af" },
        ["link_uri"] = { fg = "#005f5f" },
        ["embedded"] = { fg = "#101010" },
        ["primary"] = { fg = "#101010" },
        ["hint"] = { fg = "#767676", italic = true },
        ["predictive"] = { fg = "#87875f", italic = true },
    },
}

vim.cmd("highlight clear")
vim.g.colors_name = "iterm2"
local light = vim.o.background == "light"
local c = palettes[light and "light" or "dark"]

for i, color in ipairs(c.ansi) do
    vim.g["terminal_color_" .. (i - 1)] = color
end

-- Diff backgrounds: the accent at low strength over the background.
local function blend(hex, alpha)
    local function ch(h, i) return tonumber(h:sub(i, i + 1), 16) end
    local out = "#"
    for _, i in ipairs({ 2, 4, 6 }) do
        out = out .. string.format("%02x", math.floor(ch(hex, i) * alpha + ch(c.bg, i) * (1 - alpha) + 0.5))
    end
    return out
end

local groups = {
    -- Editor
    Normal = { fg = c.fg, bg = c.bg },
    NormalNC = { link = "Normal" },
    NormalFloat = { fg = c.fg, bg = c.hover },
    FloatBorder = { fg = c.line2, bg = c.hover },
    FloatTitle = { fg = c.bold, bg = c.hover, bold = true },
    Cursor = { fg = c.bg, bg = c.cursor },
    CursorLine = { bg = c.hover },
    CursorColumn = { link = "CursorLine" },
    ColorColumn = { bg = c.hover },
    CursorLineNr = { fg = c.bold, bold = true },
    LineNr = { fg = c.faint },
    SignColumn = { bg = c.bg },
    FoldColumn = { fg = c.faint },
    Folded = { fg = c.muted, bg = c.hover },
    VertSplit = { fg = c.line },
    WinSeparator = { fg = c.line },
    Visual = { bg = c.visual },
    VisualNOS = { link = "Visual" },
    Search = { fg = c.sel_fg, bg = c.sel },
    IncSearch = { fg = c.bg, bg = c.yellow },
    CurSearch = { link = "IncSearch" },
    Substitute = { link = "IncSearch" },
    MatchParen = { fg = c.bold, bg = c.line2, bold = true },
    NonText = { fg = c.line2 },
    Whitespace = { fg = c.line2 },
    SpecialKey = { fg = c.line2 },
    EndOfBuffer = { fg = c.bg },
    Directory = { fg = c.blue },
    Title = { fg = c.bold, bold = true },
    Conceal = { fg = c.muted },
    QuickFixLine = { link = "Visual" },
    -- Menus, status, tabs
    Pmenu = { fg = c.fg, bg = c.hover },
    PmenuSel = { fg = c.sel_fg, bg = c.sel },
    PmenuSbar = { bg = c.active },
    PmenuThumb = { bg = c.line2 },
    PmenuMatch = { fg = c.blue, bold = true },
    WildMenu = { link = "PmenuSel" },
    StatusLine = { fg = c.fg, bg = c.active },
    StatusLineNC = { fg = c.muted, bg = c.hover },
    WinBar = { link = "StatusLine" },
    WinBarNC = { link = "StatusLineNC" },
    TabLine = { fg = c.muted, bg = c.hover },
    TabLineSel = { fg = c.bold, bg = c.bg, bold = true },
    TabLineFill = { bg = c.hover },
    -- Messages
    ErrorMsg = { fg = c.red },
    WarningMsg = { fg = c.yellow },
    MoreMsg = { fg = c.green },
    ModeMsg = { fg = c.fg, bold = true },
    Question = { fg = c.green },
    -- LSP semantic tokens: let treesitter colors win for variables and properties.
    ["@lsp.type.variable"] = {},
    ["@lsp.type.property"] = {},
    ["@lsp.type.parameter"] = { fg = c.fg },
    ["@lsp.type.namespace"] = { link = "@variable" },
    ["@lsp.mod.deprecated"] = { strikethrough = true },
    LspReferenceText = { bg = c.active },
    LspReferenceRead = { bg = c.active },
    LspReferenceWrite = { bg = c.line2 },
    LspInlayHint = { fg = c.faint, italic = true },
    -- Diagnostics
    DiagnosticError = { fg = c.red },
    DiagnosticWarn = { fg = c.yellow },
    DiagnosticInfo = { fg = c.blue },
    DiagnosticHint = { fg = c.cyan },
    DiagnosticOk = { fg = c.green },
    DiagnosticUnderlineError = { sp = c.red, undercurl = true },
    DiagnosticUnderlineWarn = { sp = c.yellow, undercurl = true },
    DiagnosticUnderlineInfo = { sp = c.blue, undercurl = true },
    DiagnosticUnderlineHint = { sp = c.cyan, undercurl = true },
    DiagnosticUnderlineOk = { sp = c.green, undercurl = true },
    DiagnosticDeprecated = { sp = c.red, strikethrough = true },
    DiagnosticUnnecessary = { fg = c.faint },
    -- Diff
    DiffAdd = { bg = blend(c.green, 0.15) },
    DiffDelete = { bg = blend(c.deleted, 0.15) },
    DiffChange = { bg = blend(c.yellow, 0.10) },
    DiffText = { bg = blend(c.yellow, 0.25) },
    Added = { fg = c.green },
    Changed = { fg = c.yellow },
    Removed = { fg = c.deleted },
    diffAdded = { link = "Added" },
    diffChanged = { link = "Changed" },
    diffRemoved = { link = "Removed" },
    -- Spell
    SpellBad = { sp = c.red, undercurl = true },
    SpellCap = { sp = c.blue, undercurl = true },
    SpellLocal = { sp = c.cyan, undercurl = true },
    SpellRare = { sp = c.magenta, undercurl = true },
    -- mini.nvim
    MiniCursorword = { bg = c.active },
    MiniCursorwordCurrent = { bg = c.active },
    MiniIndentscopeSymbol = { fg = c.line2 },
    MiniDiffSignAdd = { fg = c.green },
    MiniDiffSignChange = { fg = c.yellow },
    MiniDiffSignDelete = { fg = c.deleted },
    MiniDiffOverAdd = { link = "DiffAdd" },
    MiniDiffOverChange = { link = "DiffText" },
    MiniDiffOverContext = { link = "DiffChange" },
    MiniDiffOverDelete = { link = "DiffDelete" },
    MiniFilesBorder = { link = "FloatBorder" },
    MiniFilesCursorLine = { bg = c.active },
    MiniFilesDirectory = { link = "Directory" },
    MiniFilesTitle = { fg = c.muted, bg = c.hover },
    MiniFilesTitleFocused = { link = "FloatTitle" },
    MiniPickBorder = { link = "FloatBorder" },
    MiniPickMatchCurrent = { bg = c.active },
    MiniPickMatchMarked = { bg = c.visual },
    MiniPickMatchRanges = { fg = c.blue, bold = true },
    MiniPickPrompt = { fg = c.bold, bg = c.hover },
    MiniTablineCurrent = { fg = c.bold, bg = c.bg, bold = true },
    MiniTablineVisible = { fg = c.fg, bg = c.hover },
    MiniTablineHidden = { fg = c.muted, bg = c.hover },
    MiniTablineModifiedCurrent = { fg = c.red, bg = c.bg, bold = true },
    MiniTablineModifiedVisible = { fg = c.red, bg = c.hover },
    MiniTablineModifiedHidden = { fg = c.red, bg = c.hover },
    MiniTablineFill = { bg = c.hover },
    MiniStatuslineModeNormal = { fg = c.bg, bg = c.fg, bold = true },
    MiniStatuslineModeInsert = { fg = c.bg, bg = c.blue, bold = true },
    MiniStatuslineModeVisual = { fg = c.bg, bg = c.magenta, bold = true },
    MiniStatuslineModeReplace = { fg = c.bg, bg = c.red, bold = true },
    MiniStatuslineModeCommand = { fg = c.bg, bg = c.yellow, bold = true },
    MiniStatuslineModeOther = { fg = c.bg, bg = c.cyan, bold = true },
    MiniStatuslineDevinfo = { fg = c.fg, bg = c.line2 },
    MiniStatuslineFilename = { fg = c.muted, bg = c.active },
    MiniStatuslineFileinfo = { fg = c.fg, bg = c.line2 },
    MiniStatuslineInactive = { link = "StatusLineNC" },
    MiniClueTitle = { link = "FloatTitle" },
    MiniClueDescGroup = { fg = c.magenta },
    MiniClueNextKey = { fg = c.blue, bold = true },
    MiniStarterHeader = { fg = c.bold, bold = true },
    MiniStarterSection = { fg = c.magenta, bold = true },
    MiniStarterItemPrefix = { fg = c.blue, bold = true },
    MiniStarterQuery = { fg = c.green, bold = true },
    MiniNotifyBorder = { link = "FloatBorder" },
    MiniHipatternsFixme = { fg = c.bg, bg = c.red, bold = true },
    MiniHipatternsHack = { fg = c.bg, bg = c.yellow, bold = true },
    MiniHipatternsTodo = { fg = c.bg, bg = c.blue, bold = true },
    MiniHipatternsNote = { fg = c.bg, bg = c.cyan, bold = true },
    -- diffview
    DiffviewFilePanelTitle = { fg = c.bold, bold = true },
    DiffviewFilePanelCounter = { fg = c.magenta },
    DiffviewFolderName = { link = "Directory" },
}

for name, spec in pairs(groups) do
    vim.api.nvim_set_hl(0, name, spec)
end

-- Zed capture -> Neovim groups (treesitter captures and their legacy Vim groups).
local s = syntax[light and "light" or "dark"]
local captures = {
    comment = { "@comment", "Comment" },
    ["comment.doc"] = { "@comment.documentation" },
    keyword = { "@keyword", "Keyword", "Statement", "Conditional", "Repeat", "Exception", "StorageClass" },
    preproc = { "@keyword.directive", "PreProc", "Include", "Define", "Macro" },
    operator = { "@operator", "Operator" },
    string = { "@string", "String", "Character" },
    ["string.escape"] = { "@string.escape", "SpecialChar" },
    ["string.regex"] = { "@string.regexp" },
    ["string.special"] = { "@string.special", "Special" },
    ["string.special.symbol"] = { "@string.special.symbol" },
    ["text.literal"] = { "@markup.raw" },
    number = { "@number", "@number.float", "Number", "Float" },
    boolean = { "@boolean", "Boolean" },
    constant = { "@constant", "@constant.builtin", "Constant" },
    ["function"] = { "@function", "@function.builtin", "@function.call", "Function" },
    ["function.method"] = { "@function.method", "@function.method.call" },
    constructor = { "@constructor" },
    type = { "@type", "@type.builtin", "Type", "Structure", "Typedef" },
    enum = { "@lsp.type.enum" },
    variant = { "@lsp.type.enumMember" },
    variable = { "@variable", "@variable.parameter", "Identifier" },
    ["variable.special"] = { "@variable.builtin" },
    property = { "@property", "@variable.member" },
    label = { "@label", "Label" },
    tag = { "@tag", "Tag" },
    attribute = { "@attribute", "@tag.attribute" },
    punctuation = { "@punctuation", "Delimiter" },
    ["punctuation.bracket"] = { "@punctuation.bracket" },
    ["punctuation.delimiter"] = { "@punctuation.delimiter", "@tag.delimiter" },
    ["punctuation.list_marker"] = { "@markup.list" },
    ["punctuation.special"] = { "@punctuation.special" },
    title = { "@markup.heading", "Title" },
    emphasis = { "@markup.italic" },
    ["emphasis.strong"] = { "@markup.strong" },
    link_text = { "@markup.link.label", "@markup.link" },
    link_uri = { "@markup.link.url", "@string.special.url", "Underlined" },
    embedded = { "@embedded" },
}
for key, names in pairs(captures) do
    for _, name in ipairs(names) do
        vim.api.nvim_set_hl(0, name, s[key])
    end
end
vim.api.nvim_set_hl(0, "@markup.link.url", vim.tbl_extend("force", s.link_uri, { underline = true }))
vim.api.nvim_set_hl(0, "@markup.strikethrough", { strikethrough = true })
vim.api.nvim_set_hl(0, "@markup.quote", { fg = s.comment.fg, italic = true })
vim.api.nvim_set_hl(0, "@diff.plus", { fg = c.green })
vim.api.nvim_set_hl(0, "@diff.minus", { fg = c.deleted })
vim.api.nvim_set_hl(0, "@diff.delta", { fg = c.yellow })
vim.api.nvim_set_hl(0, "Error", { fg = c.red })
vim.api.nvim_set_hl(0, "Todo", { fg = c.bg, bg = c.yellow, bold = true })

-- Follow 'background' changes (the terminal switching light/dark) while open.
vim.api.nvim_create_autocmd("OptionSet", {
    group = vim.api.nvim_create_augroup("iterm2-colors", { clear = true }),
    pattern = "background",
    callback = function()
        if vim.g.colors_name == "iterm2" then vim.cmd.colorscheme("iterm2") end
    end,
})
