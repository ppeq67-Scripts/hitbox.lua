-- 7x Hitbox GUI (MADE BY PPEQ67) FULLY FIXED
local Players = game:GetService("Players")
local player = Players.LocalPlayer

-- GUI
local gui = Instance.new("ScreenGui")
gui.Name = "HitboxGUI"
gui.ResetOnSpawn = false
gui.Parent = game.CoreGui

local frame = Instance.new("Frame")
frame.Parent = gui
frame.Size = UDim2.new(0, 220, 0, 130)
frame.Position = UDim2.new(0.4, 0, 0.4, 0)
frame.BackgroundColor3 = Color3.fromRGB(25,25,25)
frame.Active = true
frame.Draggable = true

local label = Instance.new("TextLabel")
label.Parent = frame
label.Size = UDim2.new(1, 0, 0, 30)
label.BackgroundTransparency = 1
label.Text = "MADE BY PPEQ67"
label.TextColor3 = Color3.fromRGB(255,255,255)
label.TextScaled = true

local button = Instance.new("TextButton")
button.Parent = frame
button.Size = UDim2.new(0.8, 0, 0.4, 0)
button.Position = UDim2.new(0.1, 0, 0.4, 0)
button.Text = "Enable 7x Hitbox"
button.BackgroundColor3 = Color3.fromRGB(40,40,40)
button.TextColor3 = Color3.fromRGB(255,255,255)
button.TextScaled = true

-- STORAGE
local enabled = false
local originalSizes = {}
local connections = {}

-- APPLY HITBOX
local function applyHitbox(char)
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if hrp and not originalSizes[hrp] then
        originalSizes[hrp] = hrp.Size
        hrp.Size = hrp.Size * 7
        hrp.Transparency = 0.5
        hrp.CanCollide = false
    end
end

-- SETUP PLAYER
local function setupPlayer(plr)
    if plr == player then return end

    local function onChar(char)
        task.wait(0.3)
        if enabled then
            applyHitbox(char)
        end
    end

    if plr.Character then
        onChar(plr.Character)
    end

    local conn = plr.CharacterAdded:Connect(onChar)
    table.insert(connections, conn)
end

-- ENABLE
local function enable()
    for _, plr in pairs(Players:GetPlayers()) do
        setupPlayer(plr)
    end

    local joinConn = Players.PlayerAdded:Connect(function(plr)
        setupPlayer(plr)
    end)

    table.insert(connections, joinConn)
end

-- DISABLE
local function disable()
    for part, size in pairs(originalSizes) do
        if part and part.Parent then
            part.Size = size
            part.Transparency = 1
            part.CanCollide = true
        end
    end
    originalSizes = {}

    for _, conn in pairs(connections) do
        conn:Disconnect()
    end
    connections = {}
end

-- TOGGLE
button.MouseButton1Click:Connect(function()
    enabled = not enabled

    if enabled then
        enable()
        button.Text = "Disable 7x Hitbox"
        button.BackgroundColor3 = Color3.fromRGB(0,170,0)
    else
        disable()
        button.Text = "Enable 7x Hitbox"
        button.BackgroundColor3 = Color3.fromRGB(40,40,40)
    end
end)
