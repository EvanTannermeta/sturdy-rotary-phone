-- RoChessUI/Components/Button.lua
return function(Util, Theme)
    return function(parent, text, callback)
        local row = Util.row(parent, 32, Theme)
        local btn = Util.new("TextButton", {
            Parent = row,
            Size = UDim2.new(1, -8, 1, -6),
            Position = UDim2.new(0, 4, 0, 3),
            BackgroundColor3 = Theme.Accent,
            Text = text,
            TextColor3 = Color3.new(1, 1, 1),
            Font = Theme.FontBold,
            TextSize = 13,
            BorderSizePixel = 0,
            AutoButtonColor = false,
        }, { Util.corner(4) })

        btn.MouseButton1Click:Connect(function()
            if callback then callback() end
        end)
        return btn
    end
end
