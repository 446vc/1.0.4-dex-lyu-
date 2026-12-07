local screenGui = Instance.new("ScreenGui")
screenGui.ResetOnSpawn = false
screenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(200, 170)
frame.Position = UDim2.fromOffset(50, 50)
frame.BackgroundTransparency = 1
frame.Parent = screenGui
Instance.new("UIListLayout", frame).Padding = UDim.new(0, 6)
local difficulties = { "Easy", "Normal", "Hard" }
local selectedIndex = 1
local buttons = {}
for i, difficulty in ipairs(difficulties) do
    local textButton = Instance.new("TextButton")
    textButton.Size = UDim2.fromOffset(200, 44)
    textButton.Text = "  " .. difficulty
    textButton.TextXAlignment = Enum.TextXAlignment.Left
    textButton.TextColor3 = Color3.new(1, 1, 1)
    textButton.Font = Enum.Font.Gotham
    textButton.TextScaled = true
    textButton.Parent = frame
    Instance.new("UICorner", textButton).CornerRadius = UDim.new(0, 6)
    textButton.MouseButton1Click:Connect(function()
        selectedIndex = i
        for j, button in ipairs(buttons) do
            button.BackgroundColor3 = j == selectedIndex and Color3.fromRGB(60, 180, 90) or Color3.fromRGB(50, 55, 70)
        end
    end)
    table.insert(buttons, textButton)
end
for i, button in ipairs(buttons) do
    button.BackgroundColor3 = i == 1 and Color3.fromRGB(60, 180, 90) or Color3.fromRGB(50, 55, 70)
end
