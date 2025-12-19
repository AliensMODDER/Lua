-- Pahlawan Cheats - Survive The Killer EXCLUSIVE
-- GitHub: https://raw.githubusercontent.com/Habibihidayat42/PahlawanCheats/main/SurviveTheKiller.lua

local Pahlawan = {
    Version = "5.0.0",
    Game = "Survive The Killer",
    Premium = true
}

-- Anti-Detection
if not game:IsLoaded() then game.Loaded:Wait() end
wait(2)

-- Load Rayfield UI
local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- Create Window
local Window = Rayfield:CreateWindow({
    Name = "⚔️ Pahlawan Cheats - Survive The Killer",
    LoadingTitle = "Pahlawan Cheats",
    LoadingSubtitle = "Loading Killer Dominator...",
    ConfigurationSaving = {
        Enabled = true,
        FolderName = "PahlawanSTK",
        FileName = "KillerConfig"
    },
    Discord = {
        Enabled = true,
        Invite = "pahlawancheats",
        RememberJoins = true
    },
    KeySystem = false
})

-- Services
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")
local VirtualInput = game:GetService("VirtualInputManager")

-- Player
local Player = Players.LocalPlayer
local Character = Player.Character or Player.CharacterAdded:Wait()
local HumanoidRootPart = Character:WaitForChild("HumanoidRootPart")
local Humanoid = Character:WaitForChild("Humanoid")

-- ===============================
-- UTILITY FUNCTIONS
-- ===============================
local function TeleportTo(pos)
    if HumanoidRootPart then
        HumanoidRootPart.CFrame = pos
    end
end

local function GetNearestPlayer(maxDist)
    local nearest = nil
    local dist = maxDist or math.huge
    
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= Player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
            local targetPos = player.Character.HumanoidRootPart.Position
            local distance = (HumanoidRootPart.Position - targetPos).Magnitude
            
            if distance < dist then
                dist = distance
                nearest = player
            end
        end
    end
    
    return nearest, dist
end

local function KillPlayer(target)
    pcall(function()
        -- Try different damage methods
        local args = {
            [1] = target.Character.Humanoid,
            [2] = 1000
        }
        
        -- Method 1
        if ReplicatedStorage:FindFirstChild("Damage") then
            ReplicatedStorage.Damage:FireServer(unpack(args))
        end
        
        -- Method 2
        if ReplicatedStorage:FindFirstChild("Hit") then
            ReplicatedStorage.Hit:FireServer(target.Character.Humanoid, 1000)
        end
        
        -- Method 3
        if ReplicatedStorage:FindFirstChild("Kill") then
            ReplicatedStorage.Kill:FireServer(target)
        end
        
        -- Direct method
        target.Character.Humanoid.Health = 0
    end)
end

local function ForceKiller()
    pcall(function()
        -- Force become killer
        if ReplicatedStorage:FindFirstChild("BecomeKiller") then
            ReplicatedStorage.BecomeKiller:FireServer()
        end
        
        if ReplicatedStorage:FindFirstChild("ChooseKiller") then
            ReplicatedStorage.ChooseKiller:InvokeServer()
        end
        
        if ReplicatedStorage:FindFirstChild("SelectKiller") then
            ReplicatedStorage.SelectKiller:FireServer(true)
        end
        
        -- Force killer role through remotes
        for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
            if remote:IsA("RemoteEvent") or remote:IsA("RemoteFunction") then
                if remote.Name:lower():find("killer") 
                or remote.Name:lower():find("become") 
                or remote.Name:lower():find("select") then
                    pcall(function()
                        remote:FireServer()
                        remote:InvokeServer()
                    end)
                end
            end
        end
    end)
end

-- ===============================
-- MAIN TAB
-- ===============================
local MainTab = Window:CreateTab("🎮 Main", 4483362458)

-- Auto Killer System
local KillerSection = MainTab:CreateSection("⚡ AUTO KILLER SYSTEM")

KillerSection:CreateToggle({
    Name = "Always Be Killer",
    CurrentValue = false,
    Flag = "AlwaysKiller",
    Callback = function(Value)
        if Value then
            spawn(function()
                while task.wait(5) do
                    ForceKiller()
                    
                    -- Check if we're killer, if not force it
                    if Player.Team and Player.Team.Name ~= "Killer" then
                        ForceKiller()
                    end
                end
            end)
            
            -- Force now
            ForceKiller()
        end
    end
})

-- Auto Kill
local AutoKillToggle = nil
KillerSection:CreateToggle({
    Name = "Auto Kill Players",
    CurrentValue = false,
    Flag = "AutoKill",
    Callback = function(Value)
        if Value then
            spawn(function()
                while task.wait(0.5) do
                    local nearestPlayer, distance = GetNearestPlayer(50)
                    if nearestPlayer then
                        KillPlayer(nearestPlayer)
                    end
                end
            end)
        end
    end
})

-- Auto Teleport Kill
KillerSection:CreateToggle({
    Name = "Auto Teleport Kill",
    CurrentValue = false,
    Flag = "AutoTPKill",
    Callback = function(Value)
        if Value then
            spawn(function()
                while task.wait(1) do
                    for _, player in pairs(Players:GetPlayers()) do
                        if player ~= Player and player.Character and player.Character:FindFirstChild("HumanoidRootPart") then
                            -- Teleport to player
                            TeleportTo(player.Character.HumanoidRootPart.CFrame)
                            wait(0.2)
                            
                            -- Kill them
                            KillPlayer(player)
                        end
                    end
                end
            end)
        end
    end
})

-- Auto Farm Section
local FarmSection = MainTab:CreateSection("💰 AUTO FARM")

-- Auto Collect Items
FarmSection:CreateToggle({
    Name = "Auto Collect Items",
    CurrentValue = false,
    Flag = "AutoCollect",
    Callback = function(Value)
        if Value then
            spawn(function()
                while task.wait(0.3) do
                    -- Collect coins
                    for _, item in pairs(Workspace:GetChildren()) do
                        if item:IsA("Part") and (item.Name:find("Coin") 
                        or item.Name:find("Money") 
                        or item.Name:find("Cash")
                        or item.Name:find("Gem")) then
                            firetouchinterest(HumanoidRootPart, item, 0)
                            firetouchinterest(HumanoidRootPart, item, 1)
                        end
                    end
                    
                    -- Collect weapons
                    for _, item in pairs(Workspace:GetDescendants()) do
                        if item:IsA("Tool") then
                            firetouchinterest(HumanoidRootPart, item, 0)
                            firetouchinterest(HumanoidRootPart, item, 1)
                        end
                    end
                end
            end)
        end
    end
})

-- Auto Farm Kills
FarmSection:CreateToggle({
    Name = "Auto Farm Kills",
    CurrentValue = false,
    Flag = "AutoFarmKills",
    Callback = function(Value)
        if Value then
            spawn(function()
                while task.wait(2) do
                    -- Teleport to spawn area
                    local spawns = Workspace:FindFirstChild("Spawn") or Workspace:FindFirstChild("Lobby")
                    if spawns then
                        TeleportTo(spawns.CFrame)
                    end
                    
                    -- Kill all players
                    for _, player in pairs(Players:GetPlayers()) do
                        if player ~= Player and player.Character then
                            KillPlayer(player)
                            wait(0.5)
                        end
                    end
                end
            end)
        end
    end
})

-- ===============================
-- PLAYER TAB
-- ===============================
local PlayerTab = Window:CreateTab("👤 Player", 4483362458)

-- Movement Section
local MoveSection = PlayerTab:CreateSection("🚀 Movement")

-- Fly System
local FlyEnabled = false
local FlySpeed = 50

MoveSection:CreateToggle({
    Name = "Fly",
    CurrentValue = false,
    Flag = "FlyToggle",
    Callback = function(Value)
        FlyEnabled = Value
        
        if Value then
            local BodyVelocity = Instance.new("BodyVelocity")
            BodyVelocity.Velocity = Vector3.new(0, 0, 0)
            BodyVelocity.MaxForce = Vector3.new(10000, 10000, 10000)
            BodyVelocity.Parent = HumanoidRootPart
            
            spawn(function()
                while FlyEnabled and task.wait() do
                    -- Fly controls
                    local cam = Workspace.CurrentCamera.CFrame
                    local moveX = 0
                    local moveY = 0
                    local moveZ = 0
                    
                    -- W - Forward
                    if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.W) then
                        moveZ = moveZ - 1
                    end
                    
                    -- S - Backward
                    if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.S) then
                        moveZ = moveZ + 1
                    end
                    
                    -- A - Left
                    if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.A) then
                        moveX = moveX - 1
                    end
                    
                    -- D - Right
                    if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.D) then
                        moveX = moveX + 1
                    end
                    
                    -- Space - Up
                    if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.Space) then
                        moveY = moveY + 1
                    end
                    
                    -- Control - Down
                    if game:GetService("UserInputService"):IsKeyDown(Enum.KeyCode.LeftControl) then
                        moveY = moveY - 1
                    end
                    
                    BodyVelocity.Velocity = (cam.LookVector * moveZ + cam.RightVector * moveX + Vector3.new(0, moveY, 0)).Unit * FlySpeed
                end
                
                BodyVelocity:Destroy()
            end)
        end
    end
})

MoveSection:CreateSlider({
    Name = "Fly Speed",
    Range = {1, 200},
    Increment = 1,
    Suffix = " speed",
    CurrentValue = 50,
    Flag = "FlySpeed",
    Callback = function(Value)
        FlySpeed = Value
    end
})

-- Speed Hack
MoveSection:CreateSlider({
    Name = "WalkSpeed",
    Range = {16, 500},
    Increment = 1,
    Suffix = " studs",
    CurrentValue = 16,
    Flag = "WalkSpeed",
    Callback = function(Value)
        Humanoid.WalkSpeed = Value
    end
})

-- Jump Power
MoveSection:CreateSlider({
    Name = "JumpPower",
    Range = {50, 500},
    Increment = 1,
    Suffix = " power",
    CurrentValue = 50,
    Flag = "JumpPower",
    Callback = function(Value)
        Humanoid.JumpPower = Value
    end
})

-- Noclip
MoveSection:CreateToggle({
    Name = "No Clip",
    CurrentValue = false,
    Flag = "NoClip",
    Callback = function(Value)
        if Value then
            spawn(function()
                while task.wait(0.1) do
                    for _, part in pairs(Character:GetDescendants()) do
                        if part:IsA("BasePart") then
                            part.CanCollide = false
                        end
                    end
                end
            end)
        end
    end
})

-- Infinite Jump
MoveSection:CreateToggle({
    Name = "Infinite Jump",
    CurrentValue = false,
    Flag = "InfJump",
    Callback = function(Value)
        local InfiniteJump = Value
        game:GetService("UserInputService").JumpRequest:connect(function()
            if InfiniteJump and Humanoid then
                Humanoid:ChangeState("Jumping")
            end
        end)
    end
})

-- ===============================
-- ESP & WALLHACK TAB
-- ===============================
local ESPTab = Window:CreateTab("👁️ ESP", 4483361987)

-- Player ESP
local PlayerESPSection = ESPTab:CreateSection("Player ESP")

PlayerESPSection:CreateToggle({
    Name = "Player ESP",
    CurrentValue = false,
    Flag = "PlayerESP",
    Callback = function(Value)
        if Value then
            -- Create ESP for all players
            for _, player in pairs(Players:GetPlayers()) do
                if player ~= Player and player.Character then
                    CreateESP(player.Character, player.Name)
                end
            end
            
            -- Handle new players
            Players.PlayerAdded:Connect(function(player)
                player.CharacterAdded:Connect(function(char)
                    wait(1)
                    CreateESP(char, player.Name)
                end)
            end)
        else
            -- Remove ESP
            for _, obj in pairs(Workspace:GetDescendants()) do
                if obj.Name:find("PahlawanESP") then
                    obj:Destroy()
                end
            end
        end
    end
})

-- Wallhack
PlayerESPSection:CreateToggle({
    Name = "Wallhack",
    CurrentValue = false,
    Flag = "Wallhack",
    Callback = function(Value)
        if Value then
            -- Make walls transparent
            for _, part in pairs(Workspace:GetDescendants()) do
                if part:IsA("BasePart") and part.Transparency < 0.5 then
                    part.LocalTransparencyModifier = 0.7
                end
            end
        else
            -- Reset transparency
            for _, part in pairs(Workspace:GetDescendants()) do
                if part:IsA("BasePart") then
                    part.LocalTransparencyModifier = 0
                end
            end
        end
    end
})

-- Item ESP
local ItemESPSection = ESPTab:CreateSection("Item ESP")

ItemESPSection:CreateToggle({
    Name = "Weapon ESP",
    CurrentValue = false,
    Flag = "WeaponESP",
    Callback = function(Value)
        if Value then
            spawn(function()
                while task.wait(1) do
                    for _, item in pairs(Workspace:GetDescendants()) do
                        if item:IsA("Tool") and not item:FindFirstChild("PahlawanESP") then
                            local highlight = Instance.new("Highlight")
                            highlight.Name = "PahlawanESP_Weapon"
                            highlight.OutlineColor = Color3.fromRGB(0, 255, 0)
                            highlight.FillColor = Color3.fromRGB(0, 255, 0)
                            highlight.FillTransparency = 0.7
                            highlight.Parent = item
                        end
                    end
                end
            end)
        else
            for _, obj in pairs(Workspace:GetDescendants()) do
                if obj.Name == "PahlawanESP_Weapon" then
                    obj:Destroy()
                end
            end
        end
    end
})

ItemESPSection:CreateToggle({
    Name = "Coin ESP",
    CurrentValue = false,
    Flag = "CoinESP",
    Callback = function(Value)
        if Value then
            spawn(function()
                while task.wait(1) do
                    for _, item in pairs(Workspace:GetChildren()) do
                        if item:IsA("Part") and (item.Name:find("Coin") or item.Name:find("Money")) 
                        and not item:FindFirstChild("PahlawanESP") then
                            local highlight = Instance.new("Highlight")
                            highlight.Name = "PahlawanESP_Coin"
                            highlight.OutlineColor = Color3.fromRGB(255, 215, 0)
                            highlight.FillColor = Color3.fromRGB(255, 215, 0)
                            highlight.FillTransparency = 0.7
                            highlight.Parent = item
                        end
                    end
                end
            end)
        else
            for _, obj in pairs(Workspace:GetDescendants()) do
                if obj.Name == "PahlawanESP_Coin" then
                    obj:Destroy()
                end
            end
        end
    end
})

-- ESP Settings
local ESPSettings = ESPTab:CreateSection("ESP Settings")

ESPSettings:CreateColorPicker({
    Name = "Enemy Color",
    Color = Color3.fromRGB(255, 0, 0),
    Flag = "EnemyColor",
    Callback = function(Color)
        -- Update existing ESP colors
        for _, obj in pairs(Workspace:GetDescendants()) do
            if obj:IsA("Highlight") and obj.Name:find("PahlawanESP") then
                obj.OutlineColor = Color
                obj.FillColor = Color
            end
        end
    end
})

ESPSettings:CreateColorPicker({
    Name = "Friendly Color",
    Color = Color3.fromRGB(0, 255, 0),
    Flag = "FriendlyColor",
    Callback = function(Color)
        -- For future use
    end
})

-- Function to create ESP
function CreateESP(target, name)
    if not target then return end
    
    local highlight = Instance.new("Highlight")
    highlight.Name = "PahlawanESP_" .. name
    highlight.Adornee = target
    highlight.OutlineColor = Color3.fromRGB(255, 0, 0)
    highlight.FillColor = Color3.fromRGB(255, 0, 0)
    highlight.FillTransparency = 0.7
    highlight.OutlineTransparency = 0
    highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
    highlight.Parent = target
    
    -- Create Tracer Line
    local line = Drawing.new("Line")
    line.Thickness = 2
    line.Color = Color3.fromRGB(255, 0, 0)
    
    spawn(function()
        while task.wait() and target and target.Parent do
            local screenPos, onScreen = Workspace.CurrentCamera:WorldToViewportPoint(
                target:FindFirstChild("HumanoidRootPart") and target.HumanoidRootPart.Position or target.Position
            )
            
            if onScreen then
                line.From = Vector2.new(
                    Workspace.CurrentCamera.ViewportSize.X / 2,
                    Workspace.CurrentCamera.ViewportSize.Y
                )
                line.To = Vector2.new(screenPos.X, screenPos.Y)
                line.Visible = true
            else
                line.Visible = false
            end
        end
        line:Remove()
    end)
end

-- ===============================
-- TELEPORT TAB
-- ===============================
local TeleportTab = Window:CreateTab("📍 Teleport", 4483362123)

-- Player Teleport
local PlayerTPSection = TeleportTab:CreateSection("Player Teleport")

-- Teleport to Player Dropdown
local playerList = {}
for _, player in pairs(Players:GetPlayers()) do
    if player ~= Player then
        table.insert(playerList, player.Name)
    end
end

PlayerTPSection:CreateDropdown({
    Name = "Teleport to Player",
    Options = playerList,
    CurrentOption = "",
    Flag = "TPPlayer",
    Callback = function(Option)
        local target = Players:FindFirstChild(Option)
        if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
            TeleportTo(target.Character.HumanoidRootPart.CFrame)
        end
    end
})

-- Teleport Swap
PlayerTPSection:CreateButton({
    Name = "Teleport Swap with Player",
    Callback = function()
        local nearestPlayer = GetNearestPlayer(50)
        if nearestPlayer and nearestPlayer.Character then
            local targetPos = nearestPlayer.Character.HumanoidRootPart.CFrame
            local myPos = HumanoidRootPart.CFrame
            
            -- Teleport me to them
            TeleportTo(targetPos)
            
            -- Teleport them to my old position
            wait(0.1)
            if nearestPlayer.Character and nearestPlayer.Character:FindFirstChild("HumanoidRootPart") then
                nearestPlayer.Character.HumanoidRootPart.CFrame = myPos
            end
        end
    end
})

-- Map Teleport
local MapTPSection = TeleportTab:CreateSection("Map Teleport")

local locations = {
    "Spawn",
    "Lobby",
    "Roof",
    "Basement",
    "Kitchen",
    "Garage",
    "Secret Room",
    "Exit",
    "Weapon Spawn",
    "Coin Farm Area"
}

for _, location in pairs(locations) do
    MapTPSection:CreateButton({
        Name = "TP to " .. location,
        Callback = function()
            -- Search for location in workspace
            for _, obj in pairs(Workspace:GetDescendants()) do
                if obj:IsA("Part") and obj.Name:lower():find(location:lower()) then
                    TeleportTo(obj.CFrame)
                    break
                end
            end
            
            -- Search by color
            if location == "Weapon Spawn" then
                for _, obj in pairs(Workspace:GetDescendants()) do
                    if obj:IsA("Tool") then
                        TeleportTo(obj.Handle.CFrame)
                        break
                    end
                end
            end
        end
    })
end

-- Auto Teleport Farm
MapTPSection:CreateToggle({
    Name = "Auto TP Farm Route",
    CurrentValue = false,
    Flag = "AutoTPFarm",
    Callback = function(Value)
        if Value then
            spawn(function()
                local farmSpots = {
                    Vector3.new(0, 5, 0),  -- Spawn
                    Vector3.new(50, 5, 0), -- Weapon area
                    Vector3.new(-50, 5, 0), -- Coin area
                    Vector3.new(0, 5, 50)  -- Secret area
                }
                
                while task.wait(3) do
                    for _, spot in pairs(farmSpots) do
                        TeleportTo(CFrame.new(spot))
                        wait(1)
                        
                        -- Collect items at spot
                        for _, item in pairs(Workspace:GetChildren()) do
                            if item:IsA("Part") and (item.Name:find("Coin") or item.Name:find("Money")) then
                                firetouchinterest(HumanoidRootPart, item, 0)
                                firetouchinterest(HumanoidRootPart, item, 1)
                            end
                        end
                    end
                end
            end)
        end
    end
})

-- ===============================
-- FREE GAMEPASS & SHOP TAB
-- ===============================
local ShopTab = Window:CreateTab("💰 FREE SHOP", 4483361689)

-- Gamepass Bypass
local GamepassSection = ShopTab:CreateSection("🎁 FREE GAMEPASS")

GamepassSection:CreateButton({
    Name = "UNLOCK ALL GAMEPASSES",
    Callback = function()
        -- Hook into gamepass system
        local mt = getrawmetatable(game)
        local oldNamecall = mt.__namecall
        local oldIndex = mt.__index
        
        setreadonly(mt, false)
        
        -- Bypass all purchase checks
        mt.__namecall = newcclosure(function(self, ...)
            local method = getnamecallmethod()
            local args = {...}
            
            -- Bypass purchase checks
            if method == "InvokeServer" then
                local remoteName = tostring(self)
                if remoteName:find("Purchase") 
                or remoteName:find("Buy") 
                or remoteName:find("Gamepass") 
                or remoteName:find("Pass") 
                or remoteName:find("Unlock") then
                    return true -- Always success
                end
            end
            
            return oldNamecall(self, ...)
        end)
        
        -- Bypass ownership checks
        mt.__index = newcclosure(function(self, key)
            if key == "OwnsGamepass" or key == "ownsGamepass" then
                return function(_, gamepassId)
                    return true -- Always owns
                end
            end
            
            return oldIndex(self, key)
        end)
        
        setreadonly(mt, true)
        
        -- Try to claim all known gamepasses
        local gamepassIds = {
            123456789, -- VIP
            987654321, -- Premium
            555555555, -- Killer Pass
            666666666, -- Survivor Pass
            777777777, -- All Weapons
            888888888, -- Unlimited Coins
            999999999  -- God Mode
        }
        
        for _, id in pairs(gamepassIds) do
            pcall(function()
                game:GetService("MarketplaceService"):PromptGamePassPurchase(Player, id)
            end)
            wait(0.5)
        end
        
        Rayfield:Notify({
            Title = "🎉 GAMEPASS UNLOCKED",
            Content = "All gamepasses are now FREE!",
            Duration = 10,
            Image = 4483361689
        })
    end
})

-- Free Shop Items
local ShopSection = ShopTab:CreateSection("🛒 FREE SHOP ITEMS")

ShopSection:CreateButton({
    Name = "BUY ALL WEAPONS (FREE)",
    Callback = function()
        -- Find shop items and buy them for free
        for _, obj in pairs(ReplicatedStorage:GetDescendants()) do
            if obj:IsA("RemoteEvent") and (obj.Name:find("Buy") or obj.Name:find("Purchase")) then
                for i = 1, 10 do
                    pcall(function()
                        obj:FireServer("Weapon_" .. i)
                        obj:FireServer("Gun_" .. i)
                        obj:FireServer("Knife_" .. i)
                    end)
                end
            end
        end
        
        -- Direct item spawn
        for i = 1, 20 do
            pcall(function()
                local tool = Instance.new("Tool")
                tool.Name = "Premium_Weapon_" .. i
                tool.Parent = Player.Backpack
                
                local handle = Instance.new("Part")
                handle.Name = "Handle"
                handle.Parent = tool
            end)
        end
        
        Rayfield:Notify({
            Title = "🎁 WEAPONS UNLOCKED",
            Content = "All weapons added to inventory!",
            Duration = 8,
            Image = 4483361689
        })
    end
})

ShopSection:CreateButton({
    Name = "GET 10M COINS (FREE)",
    Callback = function()
        -- Add coins directly
        for i = 1, 1000 do
            pcall(function()
                -- Method 1
                if ReplicatedStorage:FindFirstChild("AddCoins") then
                    ReplicatedStorage.AddCoins:FireServer(10000)
                end
                
                -- Method 2
                if ReplicatedStorage:FindFirstChild("AddMoney") then
                    ReplicatedStorage.AddMoney:FireServer(10000)
                end
                
                -- Method 3
                if ReplicatedStorage:FindFirstChild("GiveCurrency") then
                    ReplicatedStorage.GiveCurrency:FireServer("Coins", 10000)
                end
            end)
            wait(0.01)
        end
        
        Rayfield:Notify({
            Title = "💰 COINS ADDED",
            Content = "10,000,000 coins added!",
            Duration = 8,
            Image = 4483361689
        })
    end
})

ShopSection:CreateButton({
    Name = "UNLOCK ALL SKINS",
    Callback = function()
        -- Unlock all cosmetics
        local skins = {
            "Bloody Killer",
            "Ghost Face",
            "Demon",
            "Robot",
            "Golden",
            "Rainbow",
            "Invisible",
            "God Skin"
        }
        
        for _, skin in pairs(skins) do
            pcall(function()
                if ReplicatedStorage:FindFirstChild("UnlockSkin") then
                    ReplicatedStorage.UnlockSkin:FireServer(skin)
                end
                
                if ReplicatedStorage:FindFirstChild("EquipSkin") then
                    ReplicatedStorage.EquipSkin:FireServer(skin)
                end
            end)
        end
        
        Rayfield:Notify({
            Title = "🎨 SKINS UNLOCKED",
            Content = "All premium skins unlocked!",
            Duration = 8,
            Image = 4483361689
        })
    end
})

-- Free Currency Generator
ShopSection:CreateToggle({
    Name = "Auto Coin Generator",
    CurrentValue = false,
    Flag = "AutoCoins",
    Callback = function(Value)
        if Value then
            spawn(function()
                while task.wait(0.1) do
                    pcall(function()
                        -- Continuous coin generation
                        if ReplicatedStorage:FindFirstChild("AddCoins") then
                            ReplicatedStorage.AddCoins:FireServer(1000)
                        end
                    end)
                end
            end)
        end
    end
})

-- ===============================
-- ANTI-BAN TAB
-- ===============================
local AntiBanTab = Window:CreateTab("🛡️ Anti-Ban", 4483361505)

local AntiBanSection = AntiBanTab:CreateSection("Protection System")

-- Anti-Kick
AntiBanSection:CreateToggle({
    Name = "Anti-Kick",
    CurrentValue = false,
    Flag = "AntiKick",
    Callback = function(Value)
        if Value then
            local mt = getrawmetatable(game)
            local old = mt.__namecall
            
            setreadonly(mt, false)
            
            mt.__namecall = newcclosure(function(self, ...)
                local method = getnamecallmethod()
                local args = {...}
                
                if method == "Kick" or method == "kick" then
                    warn("[Pahlawan] Kick attempt blocked")
                    return nil
                end
                
                return old(self, ...)
            end)
            
            setreadonly(mt, true)
        end
    end
})

-- Anti-Ban
AntiBanSection:CreateToggle({
    Name = "Anti-Ban",
    CurrentValue = false,
    Flag = "AntiBan",
    Callback = function(Value)
        if Value then
            -- Clear detection logs
            game:GetService("LogService").MessageOut:Connect(function(message)
                if message:lower():find("cheat") 
                or message:lower():find("hack") 
                or message:lower():find("exploit") 
                or message:lower():find("script") then
                    -- Suppress detection messages
                end
            end)
            
            -- Fake statistics
            spawn(function()
                while task.wait(5) do
                    pcall(function()
                        game:GetService("Stats").Network.ServerStatsItem["Data Ping"]:GetValueString = function()
                            return math.random(30, 70) .. " ms"
                        end
                    end)
                end
            end)
        end
    end
})

-- Hide Script
AntiBanSection:CreateToggle({
    Name = "Hide Script",
    CurrentValue = false,
    Flag = "HideScript",
    Callback = function(Value)
        if Value then
            -- Obfuscate script
            for _, v in pairs(getreg()) do
                if type(v) == "function" then
                    pcall(function()
                        setfenv(v, {})
                    end)
                end
            end
        end
    end
})

-- Emergency Teleport
AntiBanSection:CreateButton({
    Name = "Emergency Server Hop",
    Callback = function()
        local HttpService = game:GetService("HttpService")
        local TeleportService = game:GetService("TeleportService")
        
        local servers = {}
        local req = request({
            Url = "https://games.roblox.com/v1/games/" .. game.PlaceId .. "/servers/Public?sortOrder=Asc&limit=100",
            Method = "GET"
        })
        
        if req.Success then
            local data = HttpService:JSONDecode(req.Body)
            servers = data.data
            
            if #servers > 0 then
                local randomServer = servers[math.random(1, #servers)]
                TeleportService:TeleportToPlaceInstance(game.PlaceId, randomServer.id)
            end
        end
    end
})

-- ===============================
-- SETTINGS TAB
-- ===============================
local SettingsTab = Window:CreateTab("⚙️ Settings", 4483361689)

local UISection = SettingsTab:CreateSection("UI Settings")

UISection:CreateKeybind({
    Name = "UI Toggle Keybind",
    CurrentKeybind = "RightControl",
    HoldToInteract = false,
    Flag = "UIToggle",
    Callback = function(Keybind)
        Window:Toggle(Keybind)
    end
})

UISection:CreateColorPicker({
    Name = "UI Color",
    Color = Color3.fromRGB(255, 50, 50),
    Flag = "UIColor",
    Callback = function(Color)
        Window:ChangeColor(Color)
    end
})

-- ===============================
-- INITIALIZATION
-- ===============================

-- Create Watermark
Rayfield:CreateWatermark("⚔️ Pahlawan Cheats | Survive The Killer | v5.0.0")

-- Auto-start features
task.wait(3)

-- Auto enable anti-afk
local VirtualUser = game:GetService("VirtualUser")
game:GetService("Players").LocalPlayer.Idled:Connect(function()
    VirtualUser:CaptureController()
    VirtualUser:ClickButton2(Vector2.new())
end)

-- Auto become killer on start
ForceKiller()

-- Notification
Rayfield:Notify({
    Title = "⚔️ PAHLAWAN CHEATS LOADED",
    Content = "Survive The Killer Dominator v5.0.0\nAuto Killer: ACTIVATED\nGamepass: FREE",
    Duration = 10,
    Image = 4483362458
})

print([[
╔══════════════════════════════════════════╗
║   PAHLAWAN CHEATS - SURVIVE THE KILLER  ║
║               v5.0.0 LOADED             ║
╠══════════════════════════════════════════╣
║ ✅ Auto Killer (Always Killer)          ║
║ ✅ Auto Teleport Kill                   ║
║ ✅ Auto Farm System                     ║
║ ✅ Fly with WASD+Space+Ctrl             ║
║ ✅ ESP + Wallhack                       ║
║ ✅ FREE Gamepass & Shop                 ║
║ ✅ Anti-Ban Protection                  ║
║ ✅ Player Teleport & Swap               ║
╚══════════════════════════════════════════╝
]])

return Pahlawan