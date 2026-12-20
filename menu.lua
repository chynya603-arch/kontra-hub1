
-- KONTRA MENU | Luau
-- LocalScript -> StarterPlayerScripts

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")

local Player = Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "KontraMenu"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = Player:WaitForChild("PlayerGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(280, 210)
Main.Position = UDim2.new(0.5, -140, 0.5, -105)
Main.BackgroundColor3 = Color3.fromRGB(20, 20, 25)
Main.BorderSizePixel = 0
Main.Parent = ScreenGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0, 10)
Corner.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 40)
Title.BackgroundTransparency = 1
Title.Text = "KONTRA | MENU"
Title.TextColor3 = Color3.new(1, 1, 1)
Title.TextSize = 19
Title.Font = Enum.Font.GothamBold
Title.Parent = Main

-- ESP BUTTON

local ESPButton = Instance.new("TextButton")
ESPButton.Size = UDim2.new(1, -30, 0, 35)
ESPButton.Position = UDim2.fromOffset(15, 55)
ESPButton.BackgroundColor3 = Color3.fromRGB(45, 80, 180)
ESPButton.TextColor3 = Color3.new(1, 1, 1)
ESPButton.Text = "ESP: OFF"
ESPButton.Font = Enum.Font.GothamBold
ESPButton.TextSize = 14
ESPButton.Parent = Main

local ESPEnabled = false

ESPButton.MouseButton1Click:Connect(function()
    ESPEnabled = not ESPEnabled

    ESPButton.Text = ESPEnabled and "ESP: ON" or "ESP: OFF"
    ESPButton.BackgroundColor3 = ESPEnabled
        and Color3.fromRGB(35, 160, 90)
        or Color3.fromRGB(45, 80, 180)
end)

-- HITBOX SLIDER (UI VALUE ONLY)

local ValueLabel = Instance.new("TextLabel")
ValueLabel.Size = UDim2.new(1, -30, 0, 25)
ValueLabel.Position = UDim2.fromOffset(15, 105)
ValueLabel.BackgroundTransparency = 1
ValueLabel.Text = "Hitbox size: 5"
ValueLabel.TextColor3 = Color3.new(1, 1, 1)
ValueLabel.Font = Enum.Font.Gotham
ValueLabel.TextSize = 14
ValueLabel.Parent = Main

local Slider = Instance.new("Frame")
Slider.Size = UDim2.new(1, -30, 0, 8)
Slider.Position = UDim2.fromOffset(15, 145)
Slider.BackgroundColor3 = Color3.fromRGB(65, 65, 75)
Slider.BorderSizePixel = 0
Slider.Parent = Main

local Fill = Instance.new("Frame")
Fill.Size = UDim2.new(5 / 20, 0, 1, 0)
Fill.BackgroundColor3 = Color3.fromRGB(55, 105, 255)
Fill.BorderSizePixel = 0
Fill.Parent = Slider

local Button = Instance.new("TextButton")
Button.Size = UDim2.fromOffset(18, 18)
Button.Position = UDim2.new(5 / 20, -9, 0.5, -9)
Button.BackgroundColor3 = Color3.new(1, 1, 1)
Button.Text = ""
Button.Parent = Slider

local Value = 5
local Dragging = false

local function UpdateSlider(X)
    local Percent = math.clamp(
        (X - Slider.AbsolutePosition.X) / Slider.AbsoluteSize.X,
        0,
        1
    )

    Value = math.clamp(math.floor(Percent * 19 + 1), 1, 20)

    Fill.Size = UDim2.new(Percent, 0, 1, 0)
    Button.Position = UDim2.new(Percent, -9, 0.5, -9)

    ValueLabel.Text = "Hitbox size: " .. Value
end

Button.InputBegan:Connect(function(Input)
    if Input.UserInputType == Enum.UserInputType.MouseButton1 then
        Dragging = true
    end
end)

Slider.InputBegan:Connect(function(Input)
    if Input.UserInputType == Enum.UserInputType.MouseButton1 then
        Dragging = true
        UpdateSlider(Input.Position.X)
    end
end)

UserInputService.InputChanged:Connect(function(Input)
    if Dragging and Input.UserInputType == Enum.UserInputType.MouseMovement then
        UpdateSlider(Input.Position.X)
    end
end)

UserInputService.InputEnded:Connect(function(Input)
    if Input.UserInputType == Enum.UserInputType.MouseButton1 then
        Dragging = false
    end
end)

-- MENU TOGGLE

UserInputService.InputBegan:Connect(function(Input, Processed)
    if not Processed and Input.KeyCode == Enum.KeyCode.RightShift then
        Main.Visible = not Main.Visible
    end
end)
