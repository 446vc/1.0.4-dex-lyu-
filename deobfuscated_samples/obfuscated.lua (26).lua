local screenGui = Instance.new("ScreenGui")
screenGui.ResetOnSpawn = false
screenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
local textButton = Instance.new("TextButton")
textButton.Size = UDim2.fromOffset(300, 14)
textButton.Position = UDim2.fromOffset(50, 60)
textButton.BackgroundColor3 = Color3.fromRGB(50, 55, 70)
textButton.Text = ""
textButton.AutoButtonColor = false
textButton.Parent = screenGui
Instance.new("UICorner", textButton).CornerRadius = UDim.new(1, 0)
local frame = Instance.new("Frame")
frame.Size = UDim2.fromScale(0.5, 1)
frame.BackgroundColor3 = Color3.fromRGB(60, 130, 255)
frame.Parent = textButton
Instance.new("UICorner", frame).CornerRadius = UDim.new(1, 0)
local textLabel = Instance.new("TextLabel")
textLabel.Size = UDim2.fromOffset(300, 24)
textLabel.Position = UDim2.fromOffset(50, 30)
textLabel.BackgroundTransparency = 1
textLabel.Text = "Volume: 50%"
textLabel.TextColor3 = Color3.new(1, 1, 1)
textLabel.Font = Enum.Font.Gotham
textLabel.TextSize = 16
textLabel.Parent = screenGui
local dragging = false
textButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
    end
end)
game:GetService("UserInputService").InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)
game:GetService("UserInputService").InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local mouse = game.Players.LocalPlayer:GetMouse()
        local clampedX = math.clamp(mouse.X - textButton.AbsolutePosition.X, 0, textButton.AbsoluteSize.X)
        local ratio = clampedX / textButton.AbsoluteSize.X
        frame.Size = UDim2.fromScale(ratio, 1)
        textLabel.Text = ("Volume: %d%%"):format(math.floor(ratio * 100))
    end
end)
