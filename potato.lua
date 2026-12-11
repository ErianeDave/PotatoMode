
-- 🥔 POTATO MODE V2
-- Roblox Studio LocalScript

local Players = game:GetService("Players")
local Lighting = game:GetService("Lighting")
local Workspace = game:GetService("Workspace")

local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "PotatoModeV2"
gui.ResetOnSpawn = false

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(240, 260)
frame.Position = UDim2.new(0.5, -120, 0.5, -130)
frame.BackgroundColor3 = Color3.fromRGB(25, 27, 38)
frame.Active = true
frame.Draggable = true
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundTransparency = 1
title.Text = "🥔 POTATO MODE V2"
title.TextColor3 = Color3.new(1,1,1)
title.TextSize = 17
title.Parent = frame

local settings = {
    Shadows = false,
    Particles = false,
    Effects = false,
    Terrain = false
}

local function optimize()
    if settings.Shadows then
        Lighting.GlobalShadows = false
    end

    for _, obj in ipairs(Workspace:GetDescendants()) do
        if settings.Shadows and obj:IsA("BasePart") then
            obj.CastShadow = false
        end

        if settings.Particles then
            if obj:IsA("ParticleEmitter")
            or obj:IsA("Trail")
            or obj:IsA("Beam") then
                obj.Enabled = false
            end
        end
    end

    if settings.Effects then
        for _, obj in ipairs(Lighting:GetDescendants()) do
            if obj:IsA("PostEffect") then
                obj.Enabled = false
            end
        end
    end

    if settings.Terrain then
        Workspace.Terrain.Decoration = false
    end
end

local names = {
    "Shadows",
    "Particles",
    "Effects",
    "Terrain"
}

for i, name in ipairs(names) do
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -24, 0, 36)
    button.Position = UDim2.fromOffset(12, 48 + (i-1)*45)
    button.BackgroundColor3 = Color3.fromRGB(45,48,62)
    button.TextColor3 = Color3.new(1,1,1)
    button.TextSize = 14
    button.Text = name .. ": OFF"
    button.Parent = frame

    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 7)

    button.MouseButton1Click:Connect(function()
        settings[name] = not settings[name]
        button.Text = name .. ": " ..
            (settings[name] and "ON" or "OFF")
        optimize()
    end)
end

gui.Parent = player:WaitForChild("PlayerGui")

task.spawn(function()
    while gui.Parent do
        task.wait(3)
        optimize()
    end
end)
