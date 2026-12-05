-- bust lua require cache so reload picks up scheme changes
for k in pairs(package.loaded) do
    if k:match("^scheme%.") or k == "variables" or k:match("^hyprland%.") then
        package.loaded[k] = nil
    end
end

-- settings label binds from hyprctl binds -j: carry the global shortcut name into the bind description
local rawGlobal = hl.dsp.global
local rawBind   = hl.bind
local globalNames = setmetatable({}, { __mode = "k" })
function hl.dsp.global(name)
    local d = rawGlobal(name)
    globalNames[d] = name
    return d
end
function hl.bind(chord, dispatcher, opts)
    opts = opts or {}
    local name = globalNames[dispatcher]
    if name and not opts.description then opts.description = name end
    return rawBind(chord, dispatcher, opts)
end

-- Monitor: scale is decided by hypr (the shell sets it later via Rules.monitor)
hl.monitor({ output = "", mode = "highres", position = "auto", scale = "auto" })

-- XWayland is scaled by hypr: blurry on HiDPI, but the size is correct at any scale. Sharp at integer scale in user.lua:
--   hl.config({ xwayland = { force_zero_scaling = true } }); hl.env("GDK_SCALE", "2")

-- Configs
require("hyprland.env")
require("hyprland.general")
require("hyprland.input")
require("hyprland.misc")
require("hyprland.animations")
require("hyprland.decoration")
require("hyprland.group")
require("hyprland.execs")
require("hyprland.rules")
require("hyprland.gestures")
require("hyprland.keybinds")

-- Machine-specific configuration: ~/.config/hypr/user.local.lua
-- Keep upstream hypr/user.lua separate; do not load its BSPWM port automatically.
local localConfig = os.getenv("HOME") .. "/.config/hypr/user.local.lua"
local user = io.open(localConfig, "r")
if user then
    user:close()
    dofile(localConfig)
end
