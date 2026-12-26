-- RoChessUI/init.lua
-- Replace BASE with your repo raw URL.
local BASE = "https://raw.githubusercontent.com/YOUR_USER/YOUR_REPO/main/RoChessUI/"

local function fetch(path)
    local url = BASE .. path .. ".lua"
    local ok, src = pcall(game.HttpGet, game, url)
    if not ok or not src then
        error(("[RoChessUI] HTTP fetch failed for '%s': %s"):format(path, tostring(src)))
    end
    local fn, compileErr = loadstring(src, path)
    if not fn then
        error(("[RoChessUI] Compile failed for '%s': %s"):format(path, tostring(compileErr)))
    end
    local runOk, result = pcall(fn)
    if not runOk then
        error(("[RoChessUI] Runtime error in '%s': %s"):format(path, tostring(result)))
    end
    return result
end

-- Core --------------------------------------------------------------
local Theme     = fetch("Theme")
local Util      = fetch("Util")
local Draggable = fetch("Draggable")

-- Component factories (each receives Util + Theme, returns a constructor)
local Components = {
    Label    = fetch("Components/Label")(Util, Theme),
    Button   = fetch("Components/Button")(Util, Theme),
    Toggle   = fetch("Components/Toggle")(Util, Theme),
    Slider   = fetch("Components/Slider")(Util, Theme),
    Dropdown = fetch("Components/Dropdown")(Util, Theme),
    TextBox  = fetch("Components/TextBox")(Util, Theme),
}

-- Higher-level classes ---------------------------------------------
local Tab    = fetch("Tab")(Util, Theme, Components)
local Window = fetch("Window")(Util, Theme, Components, Tab, Draggable)

return {
    Theme = Theme,
    CreateWindow = function(opts) return Window.new(opts) end,
}
