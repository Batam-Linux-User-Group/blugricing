-- slowy generated base46 theme — Theme.apply() writes, do not edit by hand
local M = {}

M.base_30 = {
  white = "#F4F3EE",
  darker_black = "#101319",
  black = "#101319",
  black2 = "#171B24",
  one_bg = "#171B24",
  one_bg2 = "#171B24",
  one_bg3 = "#171B24",
  grey = "#3A435A",
  grey_fg = "#F4F3EE",
  grey_fg2 = "#F4F3EE",
  light_grey = "#F4F3EE",
  red = "#E34F4F",
  baby_pink = "#E34F4F",
  pink = "#956dca",
  line = "#171B24",
  green = "#69bfce",
  vibrant_green = "#69bfce",
  nord_blue = "#5679E3",
  blue = "#5679E3",
  yellow = "#e37e4f",
  sun = "#e37e4f",
  purple = "#956dca",
  dark_purple = "#956dca",
  teal = "#5599E2",
  orange = "#e37e4f",
  cyan = "#5599E2",
  statusline_bg = "#171B24",
  lightbg = "#171B24",
  lightbg2 = "#171B24",
  pmenu_bg = "#171B24",
  folder_bg = "#5679E3",
}

M.base_16 = {
  base00 = "#101319",
  base01 = "#171B24",
  base02 = "#171B24",
  base03 = "#3A435A",
  base04 = "#F4F3EE",
  base05 = "#F4F3EE",
  base06 = "#F4F3EE",
  base07 = "#F4F3EE",
  base08 = "#E34F4F",
  base09 = "#e37e4f",
  base0A = "#e37e4f",
  base0B = "#69bfce",
  base0C = "#5599E2",
  base0D = "#5679E3",
  base0E = "#956dca",
  base0F = "#E34F4F",
}

M.type = "dark"

M = require("base46").override_theme(M, "slowy_generated")

return M
