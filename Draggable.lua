-- RoChessUI/Draggable.lua
local UserInputService = game:GetService("UserInputService")

return function(frame, handle)
    handle = handle or frame

    -- Make sure the handle captures input even when children cover it
    if handle:IsA("GuiObject") then
        handle.Active = true
    end

    local dragging, dragStart, startPos

    local function isOverHandle(pos)
        local abs = handle.AbsolutePosition
        local size = handle.AbsoluteSize
        return pos.X >= abs.X and pos.X <= abs.X + size.X
           and pos.Y >= abs.Y and pos.Y <= abs.Y + size.Y
    end

    UserInputService.InputBegan:Connect(function(input, gameProcessed)
        if gameProcessed then return end
        if input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
        -- Only start a drag if the press began inside the title bar
        if not isOverHandle(input.Position) then return end
        dragging = true
        dragStart = input.Position
        startPos = frame.Position
    end)

    UserInputService.InputChanged:Connect(function(input)
        if not dragging then return end
        if input.UserInputType ~= Enum.UserInputType.MouseMovement then return end
        local delta = input.Position - dragStart
        frame.Position = UDim2.new(
            startPos.X.Scale, startPos.X.Offset + delta.X,
            startPos.Y.Scale, startPos.Y.Offset + delta.Y
        )
    end)

    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 then
            dragging = false
        end
    end)
end
