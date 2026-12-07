local screenGui = Instance.new("ScreenGui")
screenGui.ResetOnSpawn = false
screenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
local textButton = Instance.new("TextButton")
textButton.Size = UDim2.fromOffset(180, 60)
textButton.Position = UDim2.fromOffset(50, 50)
textButton.BackgroundColor3 = Color3.fromRGB(60, 130, 255)
textButton.TextColor3 = Color3.new(1, 1, 1)
textButton.Text = "READY"
textButton.Font = Enum.Font.GothamBold
textButton.TextScaled = true
textButton.Parent = screenGui
Instance.new("UICorner", textButton).CornerRadius = UDim.new(0, 10)
local ready = true
textButton.MouseButton1Click:Connect(function()
    if not ready then
        return
    end
    ready = false
    for i = 5, 1, -1 do
        textButton.Text = "Wait " .. i
        textButton.BackgroundColor3 = Color3.fromRGB(120, 60, 60)
        task.wait(1)
    end
    textButton.Text = "READY"
    textButton.BackgroundColor3 = Color3.fromRGB(60, 130, 255)
    ready = true
end)
