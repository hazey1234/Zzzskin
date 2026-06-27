-- HAZEYJIN - Consolidated Execution Script
local player = game.Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "Hazeyjin"
-- Parent to CoreGui if permitted, otherwise fall back to PlayerGui
if get_hidden_gui or gethui then
    gui.Parent = get_hidden_gui() or gethui()
else
    gui.Parent = player:WaitForChild("PlayerGui")
end

-- Crosshair Setup
local crosshair = Instance.new("Frame", gui)
crosshair.Size = UDim2.new(0, 20, 0, 20)
crosshair.Position = UDim2.new(0.5, -10, 0.48, -10)
crosshair.BackgroundTransparency = 1

local lineH = Instance.new("Frame", crosshair)
lineH.Size = UDim2.new(0, 14, 0, 2)
lineH.Position = UDim2.new(0.5, -7, 0.5, -1)
lineH.BackgroundColor3 = Color3.fromRGB(255, 80, 200)

local lineV = Instance.new("Frame", crosshair)
lineV.Size = UDim2.new(0, 2, 0, 14)
lineV.Position = UDim2.new(0.5, -1, 0.5, -7)
lineV.BackgroundColor3 = Color3.fromRGB(255, 80, 200)

-- Main Window
local window = Instance.new("Frame", gui)
window.Size = UDim2.new(0, 300, 0, 350)
window.Position = UDim2.new(0.5, -150, 0.5, -175)
window.BackgroundColor3 = Color3.fromRGB(18, 18, 24)

Instance.new("UICorner", window).CornerRadius = UDim.new(0, 10)

local titleBar = Instance.new("Frame", window)
titleBar.Size = UDim2.new(1, 0, 0, 35)
titleBar.BackgroundColor3 = Color3.fromRGB(255, 80, 200)

local title = Instance.new("TextLabel", titleBar)
title.Size = UDim2.new(1, -50, 1, 0)
title.Text = "HAZEYJIN"
title.BackgroundTransparency = 1
title.TextColor3 = Color3.new(1, 1, 1)

-- Helper Functions
local function addBtn(parent, text, color, cb)
    local btn = Instance.new("TextButton", parent)
    btn.Size = UDim2.new(1, -10, 0, 35)
    btn.BackgroundColor3 = color
    btn.Text = text
    btn.TextColor3 = Color3.new(1, 1, 1)
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)
    btn.MouseButton1Click:Connect(cb)
end

-- Simple Draggable Implementation
local drag = false
local dragStart, startPos
titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        drag = true; dragStart = input.Position; startPos = window.Position
    end
end)
game:GetService("UserInputService").InputChanged:Connect(function(input)
    if drag and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        window.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
titleBar.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then drag = false end
end)

print("✅ HAZEYJIN Loaded")

