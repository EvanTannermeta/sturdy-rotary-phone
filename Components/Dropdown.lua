-- RoChessUI/Components/Dropdown.lua
return function(Util, Theme)
    return function(parent, text, options, default, callback)
        local row = Util.row(parent, 52, Theme)
        row.ZIndex = 5 -- lift above neighbouring rows so the popup draws on top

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

        local display = Util.new("TextButton", {
            Parent = row,
            Size = UDim2.new(1, -16, 0, 24),
            Position = UDim2.new(0, 8, 0, 24),
            BackgroundColor3 = Theme.PanelLight,
            Text = default or options[1],
            TextColor3 = Theme.Text,
            Font = Theme.Font,
            TextSize = 12,
            BorderSizePixel = 0,
            AutoButtonColor = false,
            ZIndex = 5,
        }, { Util.corner(4), Util.stroke(Theme.Border, 1) })

        local list = Util.new("Frame", {
            Parent = display,
            Size = UDim2.new(1, 0, 0, #options * 24),
            Position = UDim2.new(0, 0, 1, 2),
            BackgroundColor3 = Theme.Background,
            Visible = false,
            BorderSizePixel = 0,
            ZIndex = 6,
        }, { Util.corner(4), Util.stroke(Theme.Border, 1) })

        Util.new("UIListLayout", { Parent = list })

        local current = display.Text
        for _, opt in ipairs(options) do
            local optBtn = Util.new("TextButton", {
                Parent = list,
                Size = UDim2.new(1, 0, 0, 24),
                BackgroundColor3 = Theme.Background,
                Text = tostring(opt),
                TextColor3 = Theme.Text,
                Font = Theme.Font,
                TextSize = 12,
                BorderSizePixel = 0,
                AutoButtonColor = false,
                ZIndex = 6,
            })
            optBtn.MouseButton1Click:Connect(function()
                current = tostring(opt)
                display.Text = current
                list.Visible = false
                if callback then callback(opt) end
            end)
        end

        display.MouseButton1Click:Connect(function()
            list.Visible = not list.Visible
        end)

        return {
            Get = function() return current end,
        }
    end
end
