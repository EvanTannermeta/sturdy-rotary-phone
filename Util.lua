-- RoChessUI/Util.lua
local Util = {}

function Util.new(className, props, children)
    local inst = Instance.new(className)
    for k, v in pairs(props or {}) do inst[k] = v end
    for _, c in ipairs(children or {}) do c.Parent = inst end
    return inst
end

function Util.corner(radius)
    return Util.new("UICorner", { CornerRadius = UDim.new(0, radius or 6) })
end

function Util.stroke(color, thickness)
    return Util.new("UIStroke", {
        Color = color,
        Thickness = thickness or 1,
        ApplyStrokeMode = Enum.ApplyStrokeMode.Border,
    })
end

-- Executor-safe GUI parent: gethui → protectgui(CoreGui) → CoreGui
function Util.getGuiParent()
    local ok, gethui = pcall(function() return gethui end)
    if ok and type(gethui) == "function" then
        local ok2, result = pcall(gethui)
        if ok2 and result then return result end
    end
    local CoreGui = game:GetService("CoreGui")
    local ok3, protect = pcall(function() return protectgui end)
    if ok3 and type(protect) == "function" then pcall(protect, CoreGui) end
    return CoreGui
end

-- Shared row frame used by every widget (keeps padding/stroke consistent)
function Util.row(parent, height, theme)
    return Util.new("Frame", {
        Parent = parent,
        Size = UDim2.new(1, 0, 0, height or 30),
        BackgroundColor3 = theme.Panel,
        BorderSizePixel = 0,
    }, { Util.corner(4), Util.stroke(theme.Border, 1) })
end

return Util
