-- RoChessUI/Window.lua
local UserInputService = game:GetService("UserInputService")

return function(Util, Theme, Components, Tab, Draggable)
    local Window = {}
    Window.__index = Window

    function Window.new(opts)
        opts = opts or {}
        local title     = opts.Title or "RoChess"
        local toggleKey = opts.ToggleKey or Enum.KeyCode.RightShift

        local screenGui = Util.new("ScreenGui", {
            Name = "RoChessUI",
            Parent = Util.getGuiParent(),
            ResetOnSpawn = false,
            ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
        })

        local main = Util.new("Frame", {
            Name = "Main",
            Parent = screenGui,
            Size = UDim2.new(0, 560, 0, 420),
            Position = UDim2.new(0.5, -280, 0.5, -210),
            BackgroundColor3 = Theme.Background,
            BorderSizePixel = 0,
            ClipsDescendants = true,
            Active = true,
        }, { Util.corner(8), Util.stroke(Theme.Accent, 1.5) })

        local titleBar = Util.new("Frame", {
            Parent = main,
            Size = UDim2.new(1, 0, 0, 38),
            BackgroundColor3 = Theme.Panel,
            BorderSizePixel = 0,
        }, { Util.corner(8) })

        Util.new("TextLabel", {
            Parent = titleBar,
            Size = UDim2.new(1, -80, 1, 0),
            Position = UDim2.new(0, 14, 0, 0),
            BackgroundTransparency = 1,
            Text = "♟  " .. title,
            TextColor3 = Theme.Text,
            Font = Theme.FontBold,
            TextSize = 14,
            TextXAlignment = Enum.TextXAlignment.Left,
        })

        local closeBtn = Util.new("TextButton", {
            Parent = titleBar,
            Size = UDim2.new(0, 28, 0, 28),
            Position = UDim2.new(1, -34, 0, 5),
            BackgroundColor3 = Theme.PanelLight,
            Text = "✕",
            TextColor3 = Theme.TextDim,
            Font = Theme.Font,
            TextSize = 14,
            BorderSizePixel = 0,
            AutoButtonColor = false,
        }, { Util.corner(4) })

        local tabBar = Util.new("Frame", {
            Parent = main,
            Size = UDim2.new(0, 130, 1, -38),
            Position = UDim2.new(0, 0, 0, 38),
            BackgroundColor3 = Theme.Panel,
            BorderSizePixel = 0,
        })
        Util.new("UIListLayout", {
            Parent = tabBar,
            SortOrder = Enum.SortOrder.LayoutOrder,
            Padding = UDim.new(0, 4),
        })
        Util.new("UIPadding", {
            Parent = tabBar,
            PaddingTop = UDim.new(0, 8),
            PaddingLeft = UDim.new(0, 8),
            PaddingRight = UDim.new(0, 8),
        })

        local content = Util.new("Frame", {
            Parent = main,
            Size = UDim2.new(1, -130, 1, -38),
            Position = UDim2.new(0, 130, 0, 38),
            BackgroundColor3 = Theme.PanelLight,
            BorderSizePixel = 0,
        })

        local self = setmetatable({
            Gui      = screenGui,
            Main     = main,
            TabBar   = tabBar,
            Content  = content,
            Tabs     = {},
            CurrentTab = nil,
        }, Window)

        Draggable(main, titleBar)

        UserInputService.InputBegan:Connect(function(input, gameProcessed)
            if not gameProcessed and input.KeyCode == toggleKey then
                main.Visible = not main.Visible
            end
        end)

        closeBtn.MouseButton1Click:Connect(function()
            screenGui:Destroy()
        end)

        return self
    end

    function Window:AddTab(name, icon)
        local tab = Tab.new(self.TabBar, self.Content, name, icon, self)
        table.insert(self.Tabs, tab)
        if not self.CurrentTab then self:SelectTab(tab) end
        return tab
    end

    function Window:SelectTab(tab)
        for _, t in ipairs(self.Tabs) do
            t.Page.Visible = false
            t.Button.BackgroundColor3 = Theme.PanelLight
            t.Button.TextColor3 = Theme.Text
        end
        tab.Page.Visible = true
        tab.Button.BackgroundColor3 = Theme.Accent
        tab.Button.TextColor3 = Color3.new(1, 1, 1)
        self.CurrentTab = tab
    end

    return Window
end
