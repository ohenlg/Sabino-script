
--[[
    SABBOHUB v1.0
    Roblox Mobile UI
    Dark / Neon Blue
]]

if not game:IsLoaded() then
    game.Loaded:Wait()
end

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local old = playerGui:FindFirstChild("SABBOHUB")
if old then old:Destroy() end

local BLUE = Color3.fromRGB(0, 170, 255)
local DARK = Color3.fromRGB(10, 13, 22)
local PANEL = Color3.fromRGB(22, 29, 43)
local WHITE = Color3.fromRGB(240, 245, 255)
local GREY = Color3.fromRGB(90, 100, 120)

local settings = {}
local gui = Instance.new("ScreenGui")
gui.Name = "SABBOHUB"
gui.ResetOnSpawn = false
gui.DisplayOrder = 999
gui.Parent = playerGui

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(330, 440)
main.Position = UDim2.new(0.5, -165, 0.5, -220)
main.BackgroundColor3 = DARK
main.BorderSizePixel = 0
main.Parent = gui

Instance.new("UICorner", main).CornerRadius = UDim.new(0, 14)

local outline = Instance.new("UIStroke", main)
outline.Color = BLUE
outline.Thickness = 2

local header = Instance.new("Frame")
header.Size = UDim2.new(1, 0, 0, 48)
header.BackgroundColor3 = PANEL
header.BorderSizePixel = 0
header.Parent = main

Instance.new("UICorner", header).CornerRadius = UDim.new(0, 14)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, -100, 1, 0)
title.Position = UDim2.fromOffset(13, 0)
title.BackgroundTransparency = 1
title.Text = "SABBOHUB"
title.TextColor3 = BLUE
title.Font = Enum.Font.GothamBold
title.TextSize = 20
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = header

local minimize = Instance.new("TextButton")
minimize.Size = UDim2.fromOffset(35, 30)
minimize.Position = UDim2.new(1, -80, 0, 9)
minimize.Text = "—"
minimize.TextSize = 20
minimize.TextColor3 = WHITE
minimize.BackgroundColor3 = DARK
minimize.Parent = header

local close = Instance.new("TextButton")
close.Size = UDim2.fromOffset(35, 30)
close.Position = UDim2.new(1, -40, 0, 9)
close.Text = "X"
close.TextSize = 15
close.TextColor3 = WHITE
close.BackgroundColor3 = Color3.fromRGB(110, 35, 50)
close.Parent = header

local scroll = Instance.new("ScrollingFrame")
scroll.Position = UDim2.fromOffset(10, 58)
scroll.Size = UDim2.new(1, -20, 1, -68)
scroll.BackgroundTransparency = 1
scroll.BorderSizePixel = 0
scroll.ScrollBarThickness = 3
scroll.ScrollBarImageColor3 = BLUE
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.CanvasSize = UDim2.new()
scroll.Parent = main

local layout = Instance.new("UIListLayout", scroll)
layout.Padding = UDim.new(0, 6)
layout.SortOrder = Enum.SortOrder.LayoutOrder

local padding = Instance.new("UIPadding", scroll)
padding.PaddingBottom = UDim.new(0, 10)

local function section(name)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, 0, 0, 28)
    label.BackgroundTransparency = 1
    label.Text = string.upper(name)
    label.TextColor3 = BLUE
    label.Font = Enum.Font.GothamBold
    label.TextSize = 13
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = scroll
end

local function toggle(name)
    settings[name] = false

    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 38)
    button.BackgroundColor3 = PANEL
    button.Text = ""
    button.AutoButtonColor = false
    button.Parent = scroll

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)

    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(1, -65, 1, 0)
    label.Position = UDim2.fromOffset(10, 0)
    label.BackgroundTransparency = 1
    label.Text = name
    label.TextColor3 = WHITE
    label.Font = Enum.Font.GothamMedium
    label.TextSize = 12
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = button

    local state = Instance.new("TextLabel")
    state.Size = UDim2.fromOffset(45, 23)
    state.Position = UDim2.new(1, -53, 0.5, -11)
    state.BackgroundColor3 = GREY
    state.Text = "OFF"
    state.TextColor3 = WHITE
    state.Font = Enum.Font.GothamBold
    state.TextSize = 10
    state.Parent = button

    Instance.new("UICorner", state).CornerRadius = UDim.new(1, 0)

    button.Activated:Connect(function()
        settings[name] = not settings[name]
        local enabled = settings[name]

        state.Text = enabled and "ON" or "OFF"
        state.BackgroundColor3 = enabled and BLUE or GREY
    end)
end

local function action(name, callback)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, 0, 0, 36)
    button.BackgroundColor3 = PANEL
    button.Text = name .. "  >"
    button.TextColor3 = WHITE
    button.Font = Enum.Font.GothamMedium
    button.TextSize = 12
    button.Parent = scroll

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 8)

    button.Activated:Connect(function()
        if callback then
            callback()
        else
            print("[SABBOHUB] " .. name)
        end
    end)
end

-- FARMING
section("Farming")
toggle("Auto Farm")
toggle("Use Skills")
toggle("Auto Quest")
toggle("Auto Claim Chests")
toggle("Auto Shrine")

-- EQUIPMENT
section("Weapons & Skills")
toggle("Auto Learn Skills")
toggle("Auto Upgrade Weapon")
toggle("Auto Equip Best")
toggle("Auto Sell")

-- REWARDS
section("Rewards")
action("Redeem Active Codes", function()
    print("Add authorized code redemption integration here.")
end)
action("Auto Redeem Codes", function()
    print("Add authorized code redemption integration here.")
end)

-- TRAVEL
section("Travel")
action("Travel to Floor")
action("Travel to Beacon")
action("Go To Beacon")

-- ESP
section("Mob & Quest Chest ESP")
toggle("Mobs")
toggle("Quest Chests")
toggle("Show Boxes")
toggle("Show Names")
toggle("Show Health")
toggle("Show Health Bar")
toggle("Box Fill")
toggle("Show Distance")
toggle("Show Tracers")

-- SETTINGS
section("Settings")
toggle("Auto Rejoin")
toggle("Auto Respawn")
toggle("Use Revive Crystal")

action("Apply Preset", function()
    for name in pairs(settings) do
        settings[name] = false
    end
    print("Preset reset.")
end)

action("Print State", function()
    print("===== SABBOHUB SETTINGS =====")
    for name, value in pairs(settings) do
        print(name, value)
    end
end)

-- FLOATING ICON
local mini = Instance.new("TextButton")
mini.Size = UDim2.fromOffset(55, 55)
mini.Position = UDim2.new(0, 20, 0.5, 0)
mini.BackgroundColor3 = DARK
mini.Text = "S"
mini.TextColor3 = BLUE
mini.TextSize = 26
mini.Font = Enum.Font.GothamBold
mini.Visible = false
mini.Parent = gui

Instance.new("UICorner", mini).CornerRadius = UDim.new(1, 0)
Instance.new("UIStroke", mini).Color = BLUE

minimize.Activated:Connect(function()
    main.Visible = false
    mini.Visible = true
end)

mini.Activated:Connect(function()
    main.Visible = true
    mini.Visible = false
end)

close.Activated:Connect(function()
    gui:Destroy()
end)

-- TOUCH / MOUSE DRAG
local dragging = false
local dragStart
local startPosition

header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPosition = main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (
        input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseMovement
    ) then
        local delta = input.Position - dragStart
        main.Position = UDim2.new(
            startPosition.X.Scale,
            startPosition.X.Offset + delta.X,
            startPosition.Y.Scale,
            startPosition.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch
        or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

print("SABBOHUB v1.0 loaded!")
