
-- KONTRA HUB | BETA
-- LocalScript -> StarterPlayerScripts

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local NPCFolder = workspace:WaitForChild("TestNPCs")

local ESPEnabled = false
local HitboxEnabled = false
local HitboxSize = 5

-- GUI

local GUI = Instance.new("ScreenGui")
GUI.Name = "KontraHub"
GUI.ResetOnSpawn = false
GUI.Parent = Player.PlayerGui

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(300, 240)
Main.Position = UDim2.new(0.5, -150, 0.5, -120)
Main.BackgroundColor3 = Color3.fromRGB(20, 20, 27)
Main.BorderSizePixel = 0
Main.Parent = GUI

Instance.new("UICorner", Main).CornerRadius =
    UDim.new(0, 10)

local function Label(text, position)
    local obj = Instance.new("TextLabel")
    obj.Size = UDim2.new(1, -20, 0, 30)
    obj.Position = position
    obj.BackgroundTransparency = 1
    obj.Text = text
    obj.TextColor3 = Color3.new(1, 1, 1)
    obj.Font = Enum.Font.GothamBold
    obj.TextSize = 15
    obj.Parent = Main
    return obj
end

Label("KONTRA HUB | BETA", UDim2.fromOffset(10, 5))

local function CreateButton(text, y)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -30, 0, 35)
    button.Position = UDim2.fromOffset(15, y)
    button.BackgroundColor3 = Color3.fromRGB(45, 80, 160)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Text = text
    button.Font = Enum.Font.GothamBold
    button.TextSize = 14
    button.Parent = Main

    Instance.new("UICorner", button).CornerRadius =
        UDim.new(0, 6)

    return button
end

-- ESP

local ESPButton = CreateButton("ESP: OFF", 45)

local function UpdateESP()
    for _, npc in ipairs(NPCFolder:GetChildren()) do
        if npc:IsA("Model") then
            local highlight = npc:FindFirstChild("KontraESP")

            if ESPEnabled then
                if not highlight then
                    highlight = Instance.new("Highlight")
                    highlight.Name = "KontraESP"
                    highlight.FillColor = Color3.fromRGB(40, 120, 255)
                    highlight.OutlineColor = Color3.new(1, 1, 1)
                    highlight.Parent = npc
                end
            elseif highlight then
                highlight:Destroy()
            end
        end
    end
end

ESPButton.MouseButton1Click:Connect(function()
    ESPEnabled = not ESPEnabled
    ESPButton.Text = ESPEnabled and "ESP: ON" or "ESP: OFF"
    UpdateESP()
end)

-- HITBOX SLIDER

local HitboxLabel = Label(
    "Hitbox: 5",
    UDim2.fromOffset(10, 90)
)

local ToggleHitbox = CreateButton("Hitbox: OFF", 125)

ToggleHitbox.MouseButton1Click:Connect(function()
    HitboxEnabled = not HitboxEnabled
    ToggleHitbox.Text = HitboxEnabled
        and "Hitbox: ON"
        or "Hitbox: OFF"
end)

local Slider = Instance.new("TextButton")
Slider.Size = UDim2.new(1, -30, 0, 12)
Slider.Position = UDim2.fromOffset(15, 185)
Slider.BackgroundColor3 = Color3.fromRGB(65, 65, 75)
Slider.Text = ""
Slider.Parent = Main

local Fill = Instance.new("Frame")
Fill.Size = UDim2.new(5/20, 0, 1, 0)
Fill.BackgroundColor3 = Color3.fromRGB(50, 120, 255)
Fill.Parent = Slider

local dragging = false

local function UpdateSlider(x)
    local percent = math.clamp(
        (x - Slider.AbsolutePosition.X) /
        Slider.AbsoluteSize.X, 0, 1
    )

    HitboxSize = math.floor(percent * 19 + 1)
    Fill.Size = UDim2.new(percent, 0, 1, 0)
    HitboxLabel.Text = "Hitbox: " .. HitboxSize
end

Slider.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        UpdateSlider(input.Position.X)
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        UpdateSlider(input.Position.X)
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- MENU

UIS.InputBegan:Connect(function(input, processed)
    if not processed and input.KeyCode == Enum.KeyCode.RightShift then
        Main.Visible = not Main.Visible
    end
end)

-- UPDATE NPC ESP

NPCFolder.ChildAdded:Connect(function()
    task.wait(0.2)
    UpdateESP()
end)
