-- RoChessUI/Components/Toggle.lua
local TweenService = game:GetService("TweenService")

return function(Util, Theme)
    return function(parent, text, default, callback)
        local row = Util.row(parent, 30, Theme)

        Util.new("TextLabel", {
            Parent = row,
            Size = UDim2.new(1, -60, 1, 0),
            Position = UDim2.new(0, 8, 0, 0),
            BackgroundTransparency = 1,
            Text = text,
            TextColor3 = Theme.Text,
            Font = Theme.Font,
            TextSize = 13,
            TextXAlignment = Enum.TextXAlignment.Left,
        })

        local switch = Util.new("TextButton", {
            Parent = row,
            Size = UDim2.new(0, 44, 0, 22),
            Position = UDim2.new(1, -50, 0.5, -11),
            BackgroundColor3 = default and Theme.Accent or Theme.PanelLight,
            Text = "",
            BorderSizePixel = 0,
            AutoButtonColor = false,
        }, { Util.corner(11) })

        local knob = Util.new("Frame", {
            Parent = switch,
            Size = UDim2.new(0, 18, 0, 18),
            Position = default and UDim2.new(1, -20, 0.5, -9)
                             or UDim2.new(0, 2, 0.5, -9),
            BackgroundColor3 = Color3.new(1, 1, 1),
            BorderSizePixel = 0,
        }, { Util.corner(9) })

        local state = default
        local function set(v)
            state = v
            switch.BackgroundColor3 = v and Theme.Accent or Theme.PanelLight
            TweenService:Create(knob, TweenInfo.new(0.15), {
                Position = v and UDim2.new(1, -20, 0.5, -9)
                             or UDim2.new(0, 2, 0.5, -9),
            }):Play()
            if callback then callback(v) end
        end

        switch.MouseButton1Click:Connect(function() set(not state) end)

        return {
            Set = set,
            Get = function() return state end,
        }
    end
end
