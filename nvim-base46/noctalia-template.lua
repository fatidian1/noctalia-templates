---@type Base46Table
local M = {}

-- UI colors for NvChad/Base46
M.base_30 = {
  -- Foreground / background
  white = "{{colors.on_surface.default.hex}}",
  black = "{{colors.surface.default.hex}}",

  -- Background ladder
  darker_black = "{{colors.surface_dim.default.hex}}",
  black2 = "{{colors.surface_container_lowest.default.hex}}",
  one_bg = "{{colors.surface_container_low.default.hex}}",
  one_bg2 = "{{colors.surface_container.default.hex}}",
  one_bg3 = "{{colors.surface_container_high.default.hex}}",

  -- Greys / borders / muted text
  grey = "{{colors.outline.default.hex}}",
  grey_fg = "{{colors.on_surface_variant.default.hex}}",
  grey_fg2 = "{{colors.outline.default.hex | lighten 8}}",
  light_grey = "{{colors.on_surface_variant.default.hex | lighten 12}}",

  -- Diagnostics / accents
  red = "{{colors.error.default.hex}}",
  baby_pink = "{{colors.error_container.default.hex | lighten 12}}",
  pink = "{{colors.tertiary_fixed.default.hex}}",

  line = "{{colors.outline_variant.default.hex}}",

  green = "{{colors.primary.default.hex}}",
  vibrant_green = "{{colors.primary_fixed.default.hex}}",

  nord_blue = "{{colors.secondary_fixed_dim.default.hex}}",
  blue = "{{colors.primary_fixed_dim.default.hex}}",
  seablue = "{{colors.secondary.default.hex}}",

  yellow = "{{colors.tertiary.default.hex}}",
  sun = "{{colors.tertiary_fixed.default.hex}}",

  purple = "{{colors.secondary_fixed.default.hex}}",
  dark_purple = "{{colors.secondary.default.hex}}",

  teal = "{{colors.tertiary_fixed_dim.default.hex}}",
  orange = "{{colors.tertiary.default.hex}}",
  cyan = "{{colors.primary_fixed.default.hex}}",

  -- NvChad UI-specific
  statusline_bg = "{{colors.surface_container.default.hex}}",
  lightbg = "{{colors.surface_container_high.default.hex}}",
  pmenu_bg = "{{colors.primary.default.hex}}",
  folder_bg = "{{colors.primary_fixed_dim.default.hex}}",
}

M.base_16 = {
  -- Background tones
  base00 = "{{colors.surface.default.hex}}", -- Default Background
  base01 = "{{colors.surface_container.default.hex}}", -- Lighter Background (status bars)
  base02 = "{{colors.surface_container_high.default.hex}}", -- Selection Background
  base03 = "{{colors.outline.default.hex}}", -- Comments, Invisibles
  -- Foreground tones
  base04 = "{{colors.on_surface_variant.default.hex}}", -- Dark Foreground (status bars)
  base05 = "{{colors.on_surface.default.hex}}", -- Default Foreground
  base06 = "{{colors.on_surface.default.hex}}", -- Light Foreground
  base07 = "{{colors.on_background.default.hex}}", -- Lightest Foreground
  -- Accent colors
  base08 = "{{colors.error.default.hex}}", -- Variables, XML Tags, Errors
  base09 = "{{colors.tertiary.default.hex}}", -- Integers, Constants
  base0A = "{{colors.secondary.default.hex}}", -- Classes, Search Background
  base0B = "{{colors.primary.default.hex}}", -- Strings, Diff Inserted
  base0C = "{{colors.tertiary_fixed_dim.default.hex}}", -- Regex, Escape Chars
  base0D = "{{colors.primary_fixed_dim.default.hex}}", -- Functions, Methods
  base0E = "{{colors.secondary_fixed_dim.default.hex}}", -- Keywords, Storage
  base0F = "{{colors.error_container.default.hex}}", -- Deprecated, Embedded Tags
}

M.polish_hl = {
  defaults = {
    NormalFloat = { bg = M.base_30.black },
    FloatBorder = { fg = M.base_30.purple },
    PmenuSel = { bg = M.base_30.purple },
    CursorLine = { bg = M.base_30.black },
    CursorLineNr = { fg = M.base_30.yellow },
    FoldColumn = { fg = M.base_30.purple },
    MatchWord = { bg = M.base_30.black2, fg = "NONE" },
    MatchBackground = { link = "MatchWord" },
  },
  neogit = {
    NeogitDiffContextCursor = { bg = M.base_30.light_grey },
    NeogitDiffContextHighlight = { bg = "NONE" },
    NeogitDiffContext = { bg = "NONE" },
  },
  treesitter = {
    Include = { fg = M.base_30.green },
    Boolean = { fg = M.base_30.red },
    Type = { fg = M.base_30.cyan },
    ["@variable.member"] = { fg = M.base_30.baby_pink },
    ["@variable.parameter"] = { fg = M.base_30.purple },
    ["@punctuation.delimiter"] = { fg = M.base_30.light_grey },
    ["@function.builtin"] = { fg = M.base_30.cyan },
    ["@punctuation.bracket"] = { fg = M.base_30.light_grey },
    ["@tag.delimiter"] = { fg = M.base_30.light_grey },
    ["@constructor"] = { fg = M.base_30.light_grey },
    ["Function"] = { fg = M.base_30.baby_pink },
    ["@function"] = { fg = M.base_30.baby_pink },
    ["@function.call"] = { fg = M.base_30.baby_pink },
    ["@function.method.call"] = { fg = M.base_30.baby_pink },
    ["@function.macro"] = { fg = M.base_30.purple },
    ["@keyword"] = { fg = M.base_30.green },
    ["@keyword.import"] = { fg = M.base_30.green },
    ["@keyword.storage"] = { fg = M.base_30.green },
    ["@keyword.directive"] = { fg = M.base_30.green },
    ["@keyword.conditional"] = { fg = M.base_30.green },
    ["@keyword.function"] = { fg = M.base_30.green },
    ["@keyword.repeat"] = { fg = M.base_30.green },
    ["@keyword.return"] = { fg = M.base_30.green },
    ["@keyword.import.tsx"] = { fg = M.base_30.green },
    ["@property"] = { fg = M.base_30.purple },
    ["@operator"] = { fg = M.base_30.cyan },
    ["@constant"] = { fg = M.base_30.purple },
    ["@type.builtin"] = { fg = M.base_30.cyan },
    ["@variable"] = { fg = M.base_30.purple },
    ["Special"] = { fg = M.base_30.purple },
    ["SpecialChar"] = { fg = M.base_30.baby_pink },
    ["@tag"] = { fg = M.base_30.cyan },
    ["@attribute"] = { fg = M.base_30.baby_pink },
    ["@comment"] = { fg = M.base_30.dark_purple },
  },
}
M.type = "dark"
M = require("base46").override_theme(M, "noctalia")
local nvconfig = require "nvconfig"

if nvconfig.ui.telescope.style == "bordered" or nvconfig.base46.transparency then
  M.polish_hl.telescope = {
    TelescopeBorder = { link = "FloatBorder" },
    TelescopePromptBorder = { link = "FloatBorder" },
    TelescopeSelection = { bg = M.base_30.black, fg = M.base_30.white, bold = true },
  }
end

if nvconfig.ui.cmp.style == "default" then
  M.polish_hl.cmp = {
    CmpBorder = { fg = M.base_30.purple },
  }
end

return M
