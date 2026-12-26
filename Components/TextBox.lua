-- RoChessUI/Components/TextBox.lua
return function(Util, Theme)
    return function(parent, text, placeholder, callback)
        local row = Util.row(parent, 50, Theme)

        Util.new("TextLabel", {
            Parent = row,
            Size = UDim2.new(1, -16, 0, 18),
            Position = UDim2.new(0, 8, 0, 4),
            BackgroundTransparency = 1,
            Text = text,
            TextColor3 = Theme.Text,
            Font = Theme.Font,
            TextSize = 13,
            TextXAlignment = Enum.TextXAlignment.Left,
        })

        local box = Util.new("TextBox", {
            Parent = row,
            Size = UDim2.new(1, -16, 0, 24),
            Position = UDim2.new(0, 8, 0, 24),
            BackgroundColor3 = Theme.PanelLight,
            Text = "",
            PlaceholderText = placeholder or "",
            PlaceholderColor3 = Theme.TextDim,
            TextColor3 = Theme.Text,
            Font = Theme.Font,
            TextSize = 12,
            BorderSizePixel = 0,
            ClearTextOnFocus = false,
        }, { Util.corner(4), Util.stroke(Theme.Border, 1) })

        box.FocusLost:Connect(function()
            if callback then callback(box.Text) end
        end)

        return box
    end
end
