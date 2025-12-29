-- Blox Fruits: Delta Supreme v1.0
-- GitHub + Delta Ready - Mobile Optimized

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")

-- Delta Configuration
local LOCAL_PLAYER = Players.LocalPlayer
local IS_MOBILE = UserInputService.TouchEnabled
local DELTA_ID = "DELTA_" .. math.random(10000, 99999)

print("\n" .. string.rep("⚡", 50))
print("      DELTA SUPREME v1.0")
print("   GitHub + Delta Ready")
print(string.rep("⚡", 50))

-- ===========================================
-- MOBILE FRUIT SPAWNER (Delta Ready)
-- ===========================================

local DeltaFruits = {
    FruitCache = {},
    SpawnQueue = {},
    ActiveFruits = {}
}

function DeltaFruits:Initialize()
    print("🍎 Initializing Delta Fruit System...")
    
    -- Fruit templates for Delta
    self.FruitCache = {
        ["Leopard"] = {Color = Color3.new(1, 0.5, 0), Value = 5000000},
        ["Dragon"] = {Color = Color3.new(1, 0, 0), Value = 4500000},
        ["Kitsune"] = {Color = Color3.new(1, 1, 0), Value = 4000000},
        ["T-Rex"] = {Color = Color3.new(0.5, 0.5, 0), Value = 3500000},
        ["Mammoth"] = {Color = Color3.new(0.8, 0.6, 0.2), Value = 3000000},
        ["Spirit"] = {Color = Color3.new(0.5, 0, 1), Value = 2500000},
        ["Venom"] = {Color = Color3.new(0, 1, 0), Value = 2000000}
    }
    
    print("✅ Fruit System: Delta Ready")
end

function DeltaFruits:Spawn(fruitName)
    if not self.FruitCache[fruitName] then
        print("❌ Fruit not found: " .. fruitName)
        return nil
    end
    
    print("✨ Spawning: " .. fruitName)
    
    -- Create fruit part
    local fruit = Instance.new("Part")
    fruit.Name = fruitName .. "_Delta"
    fruit.Size = Vector3.new(4, 4, 4)
    fruit.Position = LOCAL_PLAYER.Character.PrimaryPart.Position + Vector3.new(0, 10, 0)
    fruit.BrickColor = BrickColor.new(self.FruitCache[fruitName].Color)
    fruit.Material = Enum.Material.Neon
    fruit.Anchored = true
    fruit.CanCollide = false
    
    -- Add glow
    local light = Instance.new("PointLight")
    light.Brightness = 10
    light.Range = 20
    light.Color = self.FruitCache[fruitName].Color
    light.Parent = fruit
    
    -- Add label
    local billboard = Instance.new("BillboardGui")
    billboard.Size = UDim2.new(0, 100, 0, 50)
    billboard.AlwaysOnTop = true
    
    local label = Instance.new("TextLabel")
    label.Text = fruitName .. "\n" .. self.FruitCache[fruitName].Value
    label.Size = UDim2.new(1, 0, 1, 0)
    label.BackgroundTransparency = 1
    label.TextColor3 = Color3.new(1, 1, 1)
    label.TextScaled = true
    label.Font = Enum.Font.GothamBold
    label.Parent = billboard
    
    billboard.Parent = fruit
    fruit.Parent = Workspace
    
    -- Add to active fruits
    self.ActiveFruits[fruit] = true
    
    return fruit
end

-- ===========================================
-- MOBILE TELEPORT (Delta Optimized)
-- ===========================================

local DeltaTeleport = {
    Locations = {
        ["Starter"] = Vector3.new(-900, 80, -1300),
        ["Jungle"] = Vector3.new(-1500, 100, 500),
        ["Desert"] = Vector3.new(900, 100, 3700),
        ["Snow"] = Vector3.new(1300, 300, -1200),
        ["Sky"] = Vector3.new(0, 2000, 0),
        ["Sea"] = Vector3.new(-3800, 100, -300)
    }
}

function DeltaTeleport:GoTo(locationName)
    local location = self.Locations[locationName]
    if not location then
        print("❌ Location not found")
        return false
    end
    
    local char = LOCAL_PLAYER.Character
    if not char or not char.PrimaryPart then return false end
    
    -- Teleport effect
    self:TeleportEffect(char.PrimaryPart.Position)
    
    -- Actual teleport
    char:PivotTo(CFrame.new(location + Vector3.new(0, 5, 0)))
    
    print("📍 Teleported to: " .. locationName)
    return true
end

function DeltaTeleport:TeleportEffect(position)
    local ring = Instance.new("Part")
    ring.Size = Vector3.new(8, 1, 8)
    ring.Position = position
    ring.Anchored = true
    ring.CanCollide = false
    ring.Transparency = 0.3
    ring.Color = Color3.new(0, 1, 1)
    ring.Material = Enum.Material.Neon
    
    local mesh = Instance.new("CylinderMesh")
    mesh.Parent = ring
    ring.Parent = Workspace
    
    -- Animate
    spawn(function()
        for i = 1, 15 do
            ring.Transparency = ring.Transparency + 0.05
            ring.Size = ring.Size + Vector3.new(2, 0, 2)
            RunService.RenderStepped:Wait()
        end
        ring:Destroy()
    end)
end

-- ===========================================
-- MOBILE STATS BOOSTER
-- ===========================================

local DeltaStats = {
    ActiveBoosts = {},
    BoostDuration = 300 -- 5 minutes
}

function DeltaStats:Boost(stat, multiplier)
    local char = LOCAL_PLAYER.Character
    if not char then return false end
    
    local humanoid = char:FindFirstChild("Humanoid")
    if not humanoid then return false end
    
    if stat == "Speed" then
        humanoid.WalkSpeed = math.min(100, humanoid.WalkSpeed * multiplier)
    elseif stat == "Jump" then
        humanoid.JumpPower = math.min(200, humanoid.JumpPower * multiplier)
    elseif stat == "Health" then
        humanoid.MaxHealth = math.min(5000, humanoid.MaxHealth * multiplier)
        humanoid.Health = humanoid.MaxHealth
    end
    
    -- Visual effect
    self:BoostEffect(char.PrimaryPart, stat)
    
    print("💪 Boosted " .. stat .. " x" .. multiplier)
    return true
end

function DeltaStats:BoostEffect(part, stat)
    local colors = {
        Speed = Color3.new(0, 1, 0),
        Jump = Color3.new(0, 0, 1),
        Health = Color3.new(1, 0, 0)
    }
    
    local orb = Instance.new("Part")
    orb.Size = Vector3.new(3, 3, 3)
    orb.Position = part.Position
    orb.Anchored = true
    orb.CanCollide = false
    orb.Color = colors[stat] or Color3.new(1, 1, 1)
    orb.Material = Enum.Material.Neon
    
    local mesh = Instance.new("SphereMesh")
    mesh.Parent = orb
    orb.Parent = Workspace
    
    -- Float up animation
    spawn(function()
        for i = 1, 20 do
            orb.Position = orb.Position + Vector3.new(0, 1, 0)
            orb.Transparency = orb.Transparency + 0.05
            RunService.RenderStepped:Wait()
        end
        orb:Destroy()
    end)
end

-- ===========================================
-- DELTA MOBILE INTERFACE
-- ===========================================

local DeltaUI = {
    ScreenGui = nil,
    MainPanel = nil,
    Buttons = {}
}

function DeltaUI:Create()
    print("📱 Creating Delta Mobile UI...")
    
    local playerGui = LOCAL_PLAYER:WaitForChild("PlayerGui")
    
    -- Clean old UI
    local oldUI = playerGui:FindFirstChild("DeltaUI")
    if oldUI then oldUI:Destroy() end
    
    -- Create mobile-friendly UI
    self.ScreenGui = Instance.new("ScreenGui")
    self.ScreenGui.Name = "DeltaUI"
    self.ScreenGui.DisplayOrder = 999
    self.ScreenGui.ResetOnSpawn = false
    
    -- Main panel (mobile optimized)
    self.MainPanel = Instance.new("Frame")
    self.MainPanel.Name = "MainPanel"
    self.MainPanel.Size = IS_MOBILE and UDim2.new(0.35, 0, 0.5, 0) or UDim2.new(0.25, 0, 0.4, 0)
    self.MainPanel.Position = UDim2.new(0.02, 0, 0.25, 0)
    self.MainPanel.BackgroundColor3 = Color3.fromRGB(30, 30, 50)
    self.MainPanel.BackgroundTransparency = 0.1
    self.MainPanel.BorderSizePixel = 2
    self.MainPanel.BorderColor3 = Color3.fromRGB(0, 150, 255)
    
    -- Title
    local title = Instance.new("TextLabel")
    title.Text = "⚡ DELTA MOBILE"
    title.Size = UDim2.new(1, 0, 0.15, 0)
    title.BackgroundColor3 = Color3.fromRGB(0, 100, 200)
    title.TextColor3 = Color3.new(1, 1, 1)
    title.TextScaled = true
    title.Font = Enum.Font.GothamBold
    title.Parent = self.MainPanel
    
    -- Create mobile buttons (bigger for touch)
    self:CreateMobileButtons()
    
    -- Make draggable for mobile
    self:MakeMobileDraggable()
    
    self.MainPanel.Parent = self.ScreenGui
    self.ScreenGui.Parent = playerGui
    
    print("✅ Delta UI: Mobile Ready")
    return self.ScreenGui
end

function DeltaUI:CreateMobileButtons()
    -- Mobile-optimized buttons (big and spaced)
    local buttonConfigs = {
        {"🍎 Leopard", function() DeltaFruits:Spawn("Leopard") end, Color3.fromRGB(255, 150, 0)},
        {"🐉 Dragon", function() DeltaFruits:Spawn("Dragon") end, Color3.fromRGB(255, 0, 0)},
        {"📍 Teleport", function() DeltaTeleport:GoTo("Sky") end, Color3.fromRGB(0, 150, 255)},
        {"⚡ Speed Boost", function() DeltaStats:Boost("Speed", 2.5) end, Color3.fromRGB(0, 255, 0)},
        {"💪 Health Boost", function() DeltaStats:Boost("Health", 3) end, Color3.fromRGB(255, 0, 0)},
        {"📊 Status", function() self:ShowStatus() end, Color3.fromRGB(100, 100, 100)}
    }
    
    for i, config in ipairs(buttonConfigs) do
        local button = Instance.new("TextButton")
        button.Name = "Btn_" .. string.gsub(config[1], "%W", "")
        button.Text = config[1]
        button.Size = UDim2.new(0.9, 0, 0.12, 0)
        button.Position = UDim2.new(0.05, 0, 0.18 + (i * 0.14), 0)
        button.BackgroundColor3 = config[3]
        button.TextColor3 = Color3.new(1, 1, 1)
        button.TextScaled = true
        button.Font = Enum.Font.GothamBold
        
        -- Mobile touch feedback
        button.MouseButton1Click:Connect(function()
            config[2]() -- Execute function
            
            -- Visual feedback for mobile
            local originalColor = button.BackgroundColor3
            button.BackgroundColor3 = Color3.new(1, 1, 1)
            
            spawn(function()
                wait(0.1)
                button.BackgroundColor3 = originalColor
            end)
        end)
        
        button.Parent = self.MainPanel
        self.Buttons[button.Name] = button
    end
end

function DeltaUI:MakeMobileDraggable()
    local dragging = false
    local dragStart, startPos
    
    -- Use title bar for dragging
    local title = self.MainPanel:FindFirstChild("TextLabel")
    if not title then return end
    
    title.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = self.MainPanel.Position
        end
    end)
    
    UserInputService.InputChanged:Connect(function(input)
        if dragging and input.UserInputType == Enum.UserInputType.Touch then
            local delta = input.Position - dragStart
            self.MainPanel.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end)
    
    UserInputService.InputEnded:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.Touch then
            dragging = false
        end
    end)
end

function DeltaUI:ShowStatus()
    local char = LOCAL_PLAYER.Character
    local humanoid = char and char:FindFirstChild("Humanoid")
    
    local status = "\n📱 DELTA STATUS\n" ..
                  "==============\n" ..
                  "Active Fruits: " .. #DeltaFruits.ActiveFruits .. "\n" ..
                  "Speed: " .. (humanoid and humanoid.WalkSpeed or "N/A") .. "\n" ..
                  "Jump: " .. (humanoid and humanoid.JumpPower or "N/A") .. "\n" ..
                  "Health: " .. (humanoid and math.floor(humanoid.Health) or "N/A")
    
    print(status)
    
    -- Mobile notification
    self:MobileNotification("Status in console")
end

function DeltaUI:MobileNotification(message)
    local notify = Instance.new("TextLabel")
    notify.Text = "📱 " .. message
    notify.Size = UDim2.new(0.8, 0, 0.1, 0)
    notify.Position = UDim2.new(0.1, 0, 0.05, 0)
    notify.BackgroundTransparency = 0.7
    notify.BackgroundColor3 = Color3.fromRGB(50, 50, 100)
    notify.TextColor3 = Color3.new(1, 1, 1)
    notify.TextScaled = true
    notify.Font = Enum.Font.Gotham
    
    notify.Parent = self.MainPanel
    
    -- Auto-remove
    spawn(function()
        wait(2)
        TweenService:Create(notify, TweenInfo.new(1), {
            TextTransparency = 1,
            BackgroundTransparency = 1
        }):Play()
        wait(1)
        notify:Destroy()
    end)
end

-- ===========================================
-- DELTA AUTO FARM (Mobile Optimized)
-- ===========================================

local DeltaAutoFarm = {
    Active = false,
    Target = nil,
    FarmRange = 50
}

function DeltaAutoFarm:Toggle()
    self.Active = not self.Active
    
    if self.Active then
        print("🤖 Auto Farm: STARTED")
        self:StartFarming()
        DeltaUI:MobileNotification("Auto Farm: ON")
    else
        print("🤖 Auto Farm: STOPPED")
        DeltaUI:MobileNotification("Auto Farm: OFF")
    end
    
    return self.Active
end

function DeltaAutoFarm:StartFarming()
    spawn(function()
        while self.Active do
            local char = LOCAL_PLAYER.Character
            if not char then break end
            
            -- Find nearest NPC
            local nearest = nil
            local nearestDist = math.huge
            
            for _, npc in pairs(Workspace:GetChildren()) do
                if npc:FindFirstChild("Humanoid") and npc.Humanoid.Health > 0 then
                    local dist = (char.PrimaryPart.Position - npc.PrimaryPart.Position).Magnitude
                    
                    if dist < self.FarmRange and dist < nearestDist then
                        nearest = npc
                        nearestDist = dist
                    end
                end
            end
            
            if nearest then
                -- Teleport to NPC
                char:PivotTo(nearest:GetPivot())
                
                -- Attack simulation
                self:AttackNPC(nearest)
            end
            
            wait(1) -- Mobile-friendly delay
        end
    end)
end

-- ===========================================
-- DELTA INITIALIZATION
-- ===========================================

local function InitializeDeltaSystem()
    -- Wait for Delta injection
    if not game:IsLoaded() then
        game.Loaded:Wait()
    end
    
    LOCAL_PLAYER:WaitForChild("PlayerGui")
    wait(2) -- Delta stability
    
    -- Initialize all systems
    DeltaFruits:Initialize()
    DeltaUI:Create()
    
    -- Mobile welcome
    DeltaUI:MobileNotification("Delta System: READY")
    DeltaUI:MobileNotification("Touch buttons to start")
    
    -- Auto-spawn test fruit after 5s
    spawn(function()
        wait(5)
        DeltaFruits:Spawn("Dragon")
        DeltaUI:MobileNotification("Test fruit spawned!")
    end)
    
    print("\n✅ DELTA SYSTEMS:")
    print("   Fruits: 🍎 Ready")
    print("   Teleport: 📍 Ready")
    print("   Stats: 💪 Ready")
    print("   UI: 📱 Mobile Optimized")
    print("   Auto Farm: 🤖 Available")
    print("\n⚡ Touch the Delta panel to begin!")
end

-- ===========================================
-- DELTA SAFE START
-- ===========================================

local function DeltaSafeStart()
    local success, deltaError = pcall(InitializeDeltaSystem)
    
    if not success then
        warn("⚡ Delta Error:")
        warn("   " .. tostring(deltaError))
        
        -- Try recovery
        wait(3)
        if DeltaUI then
            DeltaUI:MobileNotification("Delta Recovery...")
        end
        DeltaSafeStart()
    end
end

-- ===========================================
-- START DELTA SYSTEM
-- ===========================================

DeltaSafeStart()

-- ===========================================
-- PUBLIC DELTA API (For Console)
-- ===========================================

return {
    -- Quick Commands
    Spawn = function(fruit)
        return DeltaFruits:Spawn(fruit or "Leopard")
    end,
    
    TP = function(location)
        return DeltaTeleport:GoTo(location or "Sky")
    end,
    
    Boost = function(stat, multi)
        return DeltaStats:Boost(stat or "Speed", multi or 2)
    end,
    
    AutoFarm = function()
        return DeltaAutoFarm:Toggle()
    end,
    
    -- Info
    GetDeltaInfo = function()
        return {
            System = "Delta Supreme",
            Version = "1.0",
            Mobile = IS_MOBILE,
            Fruits = #DeltaFruits.ActiveFruits,
            AutoFarm = DeltaAutoFarm.Active
        }
    end,
    
    -- Mobile Help
    Help = function()
        print("\n📱 DELTA MOBILE COMMANDS:")
        print("_G.Spawn('FruitName')")
        print("_G.TP('LocationName')")
        print("_G.Boost('Stat', Multiplier)")
        print("_G.AutoFarm()")
        print("_G.GetDeltaInfo()")
        print("\n🎮 Use touch interface for easy access!")
    end
}
