local screenGui = Instance.new("ScreenGui")
screenGui.ResetOnSpawn = false
screenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
local textButton = Instance.new("TextButton")
textButton.Size = UDim2.fromOffset(240, 60)
textButton.Position = UDim2.fromOffset(50, 50)
textButton.BackgroundColor3 = Color3.fromRGB(40, 44, 60)
textButton.TextColor3 = Color3.new(1, 1, 1)
textButton.Text = "Click 10 times"
textButton.Font = Enum.Font.GothamBold
textButton.TextScaled = true
textButton.AutoButtonColor = false
textButton.Parent = screenGui
Instance.new("UICorner", textButton).CornerRadius = UDim.new(0, 10)
local frame = Instance.new("Frame")
frame.Size = UDim2.fromScale(0, 1)
frame.BackgroundColor3 = Color3.fromRGB(60, 130, 255)
frame.BorderSizePixel = 0
frame.Parent = textButton
Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 10)
local clicks, limit = 0, 10
textButton.MouseButton1Click:Connect(function()
    if clicks >= limit then
        return
    end
    clicks = clicks + 1
    frame.Size = UDim2.fromScale(clicks / limit, 1)
    textButton.Text = ("%d / %d"):format(clicks, limit)
    if clicks >= limit then
        textButton.Text = "DONE!"
        textButton.BackgroundColor3 = Color3.fromRGB(50, 180, 90)
    end
end)
