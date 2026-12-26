-- RoChessUI/Tab.lua
return function(Util, Theme, Components)
    local Tab = {}
    Tab.__index = Tab

    function Tab.new(parentBar, parentContent, name, icon, window)
        local self = setmetatable({ Window = window }, Tab)

        self.Button = Util.new("TextButton", {
            Parent = parentBar,
            Size = UDim2.new(1, 0, 0, 32),
            BackgroundColor3 = Theme.PanelLight,
            Text = (icon or "♙") .. "  " .. name,
            TextColor3 = Theme.Text,
            Font = Theme.Font,
            TextSize = 13,
            TextXAlignment = Enum.TextXAlignment.Left,
            BorderSizePixel = 0,
            AutoButtonColor = false,
        }, { Util.corner(4) })

        self.Page = Util.new("ScrollingFrame", {
            Parent = parentContent,
            Size = UDim2.new(1, -16, 1, -16),
            Position = UDim2.new(0, 8, 0, 8),
            BackgroundTransparency = 1,
            BorderSizePixel = 0,
            ScrollBarThickness = 4,
            CanvasSize = UDim2.new(0, 0, 0, 0),
            AutomaticCanvasSize = Enum.AutomaticSize.Y,
        })
        Util.new("UIListLayout", {
            Parent = self.Page,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 6),
        })

        self.Button.MouseButton1Click:Connect(function()
            if window and window.SelectTab then window:SelectTab(self) end
        end)

        return self
    end

    -- Widget proxies (single place to see what the tab supports) ---------
    function Tab:AddLabel(text)         return Components.Label(self.Page, text) end
    function Tab:AddButton(text, cb)    return Components.Button(self.Page, text, cb) end
    function Tab:AddToggle(text, d, cb) return Components.Toggle(self.Page, text, d, cb) end
    function Tab:AddSlider(t, mn, mx, d, cb)
        return Components.Slider(self.Page, t, mn, mx, d, cb)
    end
    function Tab:AddDropdown(t, opts, d, cb)
        return Components.Dropdown(self.Page, t, opts, d, cb)
    end
    function Tab:AddTextBox(t, ph, cb)
        return Components.TextBox(self.Page, t, ph, cb)
    end

    return Tab
end
