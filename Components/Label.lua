-- RoChessUI/Components/Label.lua
return function(Util, Theme)
    return function(parent, text)
        local row = Util.row(parent, 26, Theme)
        Util.new("TextLabel", {
            Parent = row,
            Size = UDim2.new(1, -12, 1, 0),
            Position = UDim2.new(0, 6, 0, 0),
            BackgroundTransparency = 1,
            Text = text,
            TextColor3 = Theme.Text,
            Font = Theme.Font,
            TextSize = 13,
            TextXAlignment = Enum.TextXAlignment.Left,
        })
        return row
    end
end
