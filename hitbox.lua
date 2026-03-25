-- 7x Hitbox GUI (MADE BY PPEQ67)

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

-- Label
local label = Instance.new("TextLabel")
label.Parent = frame
label.Size = UDim2.new(1, 0, 0, 30)
label.BackgroundTransparency = 1
label.Text = "MADE BY PPEQ67"
label.TextColor3 = Color3.fromRGB(255,255,255)
label.TextScaled = true

-- Button
local button = Instance.new("TextButton")
button.Parent = frame
button.Size = UDim2.new(0.8, 0, 0.4, 0)
button.Position = UDim2.new(0.1, 0, 0.4, 0)
button.Text = "Enable 7x Hitbox"
button.BackgroundColor3 = Color3.fromRGB(40,40,40)
button.TextColor3 = Color3.fromRGB(255,255,255)
button.TextScaled = true

-- Storage
local enabled = false
local originalSizes = {}

-- Apply hitbox
local function applyHitbox()
    for _, plr in pairs(Players:GetPlayers()) do
        if plr ~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = plr.Character.HumanoidRootPart

            if not originalSizes[hrp] then
                originalSizes[hrp] = hrp.Size
            end

            hrp.Size = hrp.Size * 7
            hrp.Transparency = 0.5
            hrp.CanCollide = false
        end
    end
end

-- Reset hitbox
local function resetHitbox()
    for part, size in pairs(originalSizes) do
        if part and part.Parent then
            part.Size = size
            part.Transparency = 1
            part.CanCollide = true
        end
    end
    originalSizes = {}
end

-- Toggle
button.MouseButton1Click:Connect(function()
    enabled = not enabled

    if enabled then
        applyHitbox()
        button.Text = "Disable 7x Hitbox"
        button.BackgroundColor3 = Color3.fromRGB(0,170,0)
    else
        resetHitbox()
        button.Text = "Enable 7x Hitbox"
        button.BackgroundColor3 = Color3.fromRGB(40,40,40)
    end
end)
