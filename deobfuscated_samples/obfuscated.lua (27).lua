local screenGui = Instance.new("ScreenGui")
screenGui.ResetOnSpawn = false
screenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
local textButton = Instance.new("TextButton")
textButton.Size = UDim2.fromOffset(200, 50)
textButton.Position = UDim2.fromOffset(50, 50)
textButton.BackgroundColor3 = Color3.fromRGB(60, 130, 255)
textButton.TextColor3 = Color3.new(1, 1, 1)
textButton.Text = "Keybind: E"
textButton.Font = Enum.Font.GothamBold
textButton.TextScaled = true
textButton.Parent = screenGui
Instance.new("UICorner", textButton).CornerRadius = UDim.new(0, 8)
local currentKey = Enum.KeyCode.E
local waitingForKey = false
textButton.MouseButton1Click:Connect(function()
    waitingForKey = true
    textButton.Text = "Press a key..."
    textButton.BackgroundColor3 = Color3.fromRGB(200, 150, 60)
end)
game:GetService("UserInputService").InputBegan:Connect(function(input, gameProcessed)
    if not waitingForKey or gameProcessed then
        return
    end
    if input.KeyCode == Enum.KeyCode.Unknown then
        return
    end
    currentKey = input.KeyCode
    waitingForKey = false
    textButton.Text = "Keybind: " .. currentKey.Name
    textButton.BackgroundColor3 = Color3.fromRGB(60, 130, 255)
end)
