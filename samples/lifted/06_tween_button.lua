local tweenService = game:GetService("TweenService")
local screenGui = Instance.new("ScreenGui")
screenGui.ResetOnSpawn = false
screenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
local textButton = Instance.new("TextButton")
textButton.Size = UDim2.fromOffset(180, 60)
textButton.Position = UDim2.fromOffset(50, 50)
textButton.BackgroundColor3 = Color3.fromRGB(60, 130, 255)
textButton.TextColor3 = Color3.new(1, 1, 1)
textButton.Text = "Click Me"
textButton.Font = Enum.Font.GothamBold
textButton.TextScaled = true
textButton.AutoButtonColor = false
textButton.Parent = screenGui
Instance.new("UICorner", textButton).CornerRadius = UDim.new(0, 10)
local clicks, isToggled = 0, false
textButton.MouseEnter:Connect(function()
    tweenService:Create(textButton, TweenInfo.new(0.15), { Size = UDim2.fromOffset(190, 64) }):Play()
end)
textButton.MouseLeave:Connect(function()
    tweenService:Create(textButton, TweenInfo.new(0.15), { Size = UDim2.fromOffset(180, 60) }):Play()
end)
textButton.MouseButton1Click:Connect(function()
    isToggled = not isToggled
    clicks = clicks + 1
    textButton.BackgroundColor3 = isToggled and Color3.fromRGB(50, 200, 90) or Color3.fromRGB(200, 60, 60)
    textButton.Text = "Clicks: " .. clicks
end)
