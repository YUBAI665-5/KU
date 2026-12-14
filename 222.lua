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
local lastPos = hrp.Position
local pullThreshold = 12
local antiPull = true
local toggleBtn
local function setFlying(v)
    flying = v
    hum.PlatformStand = v
    if v then lastPos = hrp.Position end
    if toggleBtn then
        toggleBtn.Text = v and "飞行:开" or "飞行:关"
        toggleBtn.BackgroundColor3 = v and Color3.fromRGB(0,160,90) or Color3.fromRGB(60,60,60)
    end
end
local function makeGui()
    local gui = Instance.new("ScreenGui")
    gui.Name = "FlyFwdBackGui"
    gui.ResetOnSpawn = false
    gui.Parent = plr:WaitForChild("PlayerGui")
    toggleBtn = Instance.new("TextButton")
    toggleBtn.Name = "FlyToggleBtn"
    toggleBtn.Size = UDim2.new(0,90,0,50)
    toggleBtn.Position = UDim2.new(0,20,0,120)
    toggleBtn.Text = "飞行:关"
    toggleBtn.TextScaled = true
    toggleBtn.Parent = gui
    toggleBtn.MouseButton1Click:Connect(function() setFlying(not flying) end)
    local fwd = Instance.new("TextButton")
    fwd.Name = "ForwardButton"
    fwd.Size = UDim2.new(0,70,0,50)
    fwd.Position = UDim2.new(0,20,0,190)
    fwd.Text = "前"
    fwd.TextScaled = true
    fwd.Parent = gui
    fwd.InputBegan:Connect(function() dir = Vector3.new(0,0,-1) end)
    fwd.InputEnded:Connect(function() dir = Vector3.new() end)
    local back = Instance.new("TextButton")
    back.Name = "BackButton"
    back.Size = UDim2.new(0,70,0,50)
    back.Position = UDim2.new(0,100,0,190)
    back.Text = "后"
    back.TextScaled = true
    back.Parent = gui
    back.InputBegan:Connect(function() dir = Vector3.new(0,0,1) end)
    back.InputEnded:Connect(function() dir = Vector3.new() end)
end
RunService.RenderStepped:Connect(function(dt)
    if not flying then return end
    if antiPull then
        local delta = (hrp.Position - lastPos).Magnitude
        if delta > pullThreshold then
            hrp.CFrame = CFrame.new(lastPos)
        else
            lastPos = hrp.Position
        end
    end
    local cam = workspace.CurrentCamera
    local world = Vector3.new()
    if dir.Magnitude > 0.05 then
        world = cam.CFrame:VectorToWorldSpace(dir).Unit
    end
    if vertical ~= 0 then
        world = world + Vector3.new(0, vertical, 0)
    end
    if world.Magnitude > 0 then
        hrp.CFrame = hrp.CFrame + (world.Unit * speed * dt)
        lastPos = hrp.Position
    end
end)
task.spawn(makeGui)