local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UIS = game:GetService("UserInputService")
local plr = Players.LocalPlayer
local char = plr.Character or plr.CharacterAdded:Wait()
local hrp = char:WaitForChild("HumanoidRootPart")
local hum = char:WaitForChild("Humanoid")
local flying = false
local speed = 60
local dir = Vector3.new()
local vertical = 0
local btn
local function makeToggle()
    local gui = Instance.new("ScreenGui")
    gui.Name = "FlyToggleGui"
    gui.ResetOnSpawn = false
    gui.Parent = plr:WaitForChild("PlayerGui")
    btn = Instance.new("TextButton")
    btn.Name = "FlyToggleBtn"
    btn.Size = UDim2.new(0, 90, 0, 50)
    btn.Position = UDim2.new(0, 20, 0, 120)
    btn.Text = "飞行:关"
    btn.TextScaled = true
    btn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Parent = gui
    btn.MouseButton1Click:Connect(function()
        flying = not flying
        hum.PlatformStand = flying
        btn.Text = flying and "飞行:开" or "飞行:关"
        btn.BackgroundColor3 = flying and Color3.fromRGB(0, 160, 90) or Color3.fromRGB(60, 60, 60)
    end)
end
UIS.TouchMoved:Connect(function(t, gpe)
    if gpe then return end
    local d = t.Delta
    dir = Vector3.new(d.X, 0, d.Y)
end)
UIS.TouchEnded:Connect(function() dir = Vector3.new() end)
RunService.RenderStepped:Connect(function(dt)
    if not flying then return end
    local cam = workspace.CurrentCamera
    local v = Vector3.new(dir.X, 0, dir.Y)
    local world = Vector3.new()
    if v.Magnitude > 0.05 then
        world = cam.CFrame:VectorToWorldSpace(v).Unit
    end
    if vertical ~= 0 then
        world = world + Vector3.new(0, vertical, 0)
    end
    if world.Magnitude > 0 then
        hrp.CFrame = hrp.CFrame + (world.Unit * speed * dt)
    end
end)
task.spawn(makeToggle)