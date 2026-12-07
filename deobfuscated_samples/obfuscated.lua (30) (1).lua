local screenGui = Instance.new("ScreenGui")
screenGui.ResetOnSpawn = false
screenGui.Parent = game.Players.LocalPlayer:WaitForChild("PlayerGui")
local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(280, 280)
frame.Position = UDim2.fromOffset(50, 50)
frame.BackgroundTransparency = 1
frame.Parent = screenGui
local uiGridLayout = Instance.new("UIGridLayout", frame)
uiGridLayout.CellSize = UDim2.fromOffset(64, 64)
uiGridLayout.CellPadding = UDim2.fromOffset(6, 6)
local slotIcons = {
    "🗡️",
    "🛡️",
    "",
    "🧪",
    "",
    "🔑",
    "💰",
    "",
    "📜",
    "",
    "🍎",
    "",
}
for i = 1, 12 do
    local textButton = Instance.new("TextButton")
    textButton.BackgroundColor3 = Color3.fromRGB(40, 44, 60)
    textButton.Text = slotIcons[i] or ""
    textButton.TextSize = 32
    textButton.TextColor3 = Color3.new(1, 1, 1)
    textButton.Font = Enum.Font.GothamBold
    textButton.AutoButtonColor = false
    textButton.Parent = frame
    Instance.new("UICorner", textButton).CornerRadius = UDim.new(0, 8)
    textButton.MouseEnter:Connect(function()
        textButton.BackgroundColor3 = Color3.fromRGB(70, 80, 110)
    end)
    textButton.MouseLeave:Connect(function()
        textButton.BackgroundColor3 = Color3.fromRGB(40, 44, 60)
    end)
    textButton.MouseButton1Click:Connect(function()
        if textButton.Text ~= "" then
            print("Selected slot", i, textButton.Text)
        end
    end)
end
