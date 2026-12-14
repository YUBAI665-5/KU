-- 文件名: fly_axis_y_full.lua
-- 路径: /opt/ctf/roblox/fly_axis_y_full.lua
-- 放置: StarterPlayer > StarterPlayerScripts > FlyAxisYFull
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local plr = Players.LocalPlayer
local char = plr.Character or plr.CharacterAdded:Wait()
local hrp = char:WaitForChild("HumanoidRootPart")
local hum = char:WaitForChild("Humanoid")
local flying = false
local speed = 60
local vertical = 0
local gui
local toggleBtn
local upBtn
local downBtn
local function setVertical(v)
    vertical = v
end
local function setFlying(v)
    flying = v
    hum.PlatformStand = v
    if toggleBtn then
        toggleBtn.Text = v and "飞行:开" or "飞行:关"
        toggleBtn.BackgroundColor3 = v and Color3.fromRGB(0, 160, 90) or Color3.fromRGB(60, 60, 60)
    end
end
local function makeGui()
    gui = Instance.new("ScreenGui")
    gui.Name = "FlyAxisYGui"
    gui.ResetOnSpawn = false
    gui.Parent = plr:WaitForChild("PlayerGui")
    toggleBtn = Instance.new("TextButton")
    toggleBtn.Name = "FlyToggleBtn"
    toggleBtn.Size = UDim2.new(0, 90, 0, 50)
    toggleBtn.Position = UDim2.new(0, 20, 0, 120)
    toggleBtn.Text = "飞行:关"
    toggleBtn.TextScaled = true
    toggleBtn.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
    toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    toggleBtn.Parent = gui
    toggleBtn.MouseButton1Click:Connect(function()
        setFlying(not flying)
    end)
    upBtn = Instance.new("TextButton")
    upBtn.Name = "UpButton"
    upBtn.Size = UDim2.new(0, 70, 0, 50)
    upBtn.Position = UDim2.new(0, 20, 0, 190)
    upBtn.Text = "↑"
    upBtn.TextScaled = true
    upBtn.Parent = gui
    upBtn.InputBegan:Connect(function() setVertical(1) end)
    upBtn.InputEnded:Connect(function() setVertical(0) end)
    downBtn = Instance.new("TextButton")
    downBtn.Name = "DownButton"
    downBtn.Size = UDim2.new(0, 70, 0, 50)
    downBtn.Position = UDim2.new(0, 100, 0, 190)
    downBtn.Text = "↓"
    downBtn.TextScaled = true
    downBtn.Parent = gui
    downBtn.InputBegan:Connect(function() setVertical(-1) end)
    downBtn.InputEnded:Connect(function() setVertical(0) end)
end
RunService.RenderStepped:Connect(function(dt)
    if not flying then return end
    if vertical ~= 0 then
        local y = Vector3.new(0, vertical, 0)
        hrp.CFrame = hrp.CFrame + (y.Unit * speed * dt)
    end
end)
task.spawn(makeGui)