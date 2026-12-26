-- RoChessUI/Components/Slider.lua
local UserInputService = game:GetService("UserInputService")

return function(Util, Theme)
    return function(parent, text, min, max, default, callback)
        local row = Util.row(parent, 50, Theme)

        Util.new("TextLabel", {
            Parent = row,
            Size = UDim2.new(1, -80, 0, 18),
            Position = UDim2.new(0, 8, 0, 4),
            BackgroundTransparency = 1,
            Text = text,
            TextColor3 = Theme.Text,
            Font = Theme.Font,
            TextSize = 13,
            TextXAlignment = Enum.TextXAlignment.Left,
        })

        local valueLabel = Util.new("TextLabel", {
            Parent = row,
            Size = UDim2.new(0, 60, 0, 18),
            Position = UDim2.new(1, -68, 0, 4),
            BackgroundTransparency = 1,
            Text = tostring(default),
            TextColor3 = Theme.Accent,
            Font = Theme.FontBold,
            TextSize = 13,
            TextXAlignment = Enum.TextXAlignment.Right,
        })

        local track = Util.new("Frame", {
            Parent = row,
            Size = UDim2.new(1, -16, 0, 4),
            Position = UDim2.new(0, 8, 0, 34),
            BackgroundColor3 = Theme.Border,
            BorderSizePixel = 0,
        }, { Util.corner(2) })

        local fill = Util.new("Frame", {
            Parent = track,
            Size = UDim2.new((default - min) / (max - min), 0, 1, 0),
            BackgroundColor3 = Theme.Accent,
            BorderSizePixel = 0,
        }, { Util.corner(2) })

        local dragging = false

        local function setFromX(x)
            local width = track.AbsoluteSize.X
            if width <= 0 then return end -- guard against hidden tabs
            local rel = math.clamp((x - track.AbsolutePosition.X) / width, 0, 1)
            local val = math.floor(min + (max - min) * rel + 0.5)
            fill.Size = UDim2.new(rel, 0, 1, 0)
            valueLabel.Text = tostring(val)
            if callback then callback(val) end
        end

        track.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                dragging = true
                setFromX(input.Position.X)
            end
        end)

        UserInputService.InputChanged:Connect(function(input)
            if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
                setFromX(input.Position.X)
            end
        end)

        UserInputService.InputEnded:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.MouseButton1 then
                dragging = false
            end
        end)
    end
end
