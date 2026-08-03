-- ====================================================================
-- KAITUN BLOX FRUITS - FULL AUTO QUEST (LEVEL 1 -> MAX 2800) + AUTO REDEEM ALL CODES
-- UNIFIED UI WITH ORIGINAL ICONS (BEAUTIFUL SINGLE FRAME UI)
-- ====================================================================

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CoreGui = game:GetService("CoreGui")
local TweenService = game:GetService("TweenService")
local VirtualUser = game:GetService("VirtualUser")
local RunService = game:GetService("RunService")
local TeleportService = game:GetService("TeleportService")
local LocalPlayer = Players.LocalPlayer

-- --------------------------------------------------------------------
-- 0. AUTO RECONNECT (AFK 24/7)
-- --------------------------------------------------------------------
pcall(function()
    if CoreGui:FindFirstChild("RobloxPromptGui") and CoreGui.RobloxPromptGui:FindFirstChild("promptOverlay") then
        CoreGui.RobloxPromptGui.promptOverlay.ChildAdded:Connect(function(child)
            if child.Name == "ErrorPrompt" then
                task.spawn(function()
                    while task.wait(2) do
                        pcall(function()
                            if #Players:GetPlayers() <= 1 then
                                TeleportService:Teleport(game.PlaceId, LocalPlayer)
                            else
                                TeleportService:TeleportToPlaceInstance(game.PlaceId, game.JobId, LocalPlayer)
                            end
                        end)
                    end
                end)
            end
        end)
    end
end)

-- --------------------------------------------------------------------
-- 1. ULTRA FIX LAG: REMOVE MAP & EFFECTS (FPS BOOST)
-- --------------------------------------------------------------------
pcall(function()
    if not LocalPlayer.Team or LocalPlayer.Team.Name == "Neutral" then
        ReplicatedStorage.Remotes.CommF_:InvokeServer("SetTeam", "Pirates")
        task.wait(1)
    end
end)

pcall(function()
    local Lighting = game:GetService("Lighting")
    Lighting.GlobalShadows = false
    Lighting.FogEnd = 9e9
    Lighting.Brightness = 0

    if LocalPlayer:FindFirstChild("PlayerGui") and LocalPlayer.PlayerGui:FindFirstChild("Notifications") then
        LocalPlayer.PlayerGui.Notifications:Destroy()
    end

    for _, v in pairs(Workspace:GetDescendants()) do
        if v:IsA("BasePart") and not v:IsDescendantOf(LocalPlayer.Character) then
            v.Material = Enum.Material.SmoothPlastic
            v.CastShadow = false
            if v.Name:find("Tree") or v.Name:find("Rock") or v.Name:find("Grass") or v.Name:find("Bush") then
                v:Destroy()
            end
        elseif v:IsA("ParticleEmitter") or v:IsA("Trail") or v:IsA("Explosion") or v:IsA("Sparkles") or v:IsA("Fire") then
            v.Enabled = false
        elseif v:IsA("Decal") or v:IsA("Texture") then
            v:Destroy()
        end
    end
end)

-- --------------------------------------------------------------------
-- 2. UNIFIED UI INTERFACE WITH ICONS (ENGLISH)
-- --------------------------------------------------------------------
if CoreGui:FindFirstChild("KaitunUnifiedUI") then CoreGui.KaitunUnifiedUI:Destroy() end

local ScreenGui = Instance.new("ScreenGui")
local ToggleBtn = Instance.new("TextButton")
local ToggleCorner = Instance.new("UICorner")
local MainFrame = Instance.new("Frame")
local MainCorner = Instance.new("UICorner")
local MainStroke = Instance.new("UIStroke")
local Title = Instance.new("TextLabel")
local UIList = Instance.new("UIListLayout")

ScreenGui.Name = "KaitunUnifiedUI"
ScreenGui.Parent = CoreGui

-- Toggle Button
ToggleBtn.Name = "ToggleBtn"
ToggleBtn.Parent = ScreenGui
ToggleBtn.BackgroundColor3 = Color3.fromRGB(30, 20, 50)
ToggleBtn.BorderColor3 = Color3.fromRGB(0, 0, 0)
ToggleBtn.BorderSizePixel = 0
ToggleBtn.Position = UDim2.new(0.015, 0, 0.15, 0)
ToggleBtn.Size = UDim2.new(0, 85, 0, 32)
ToggleBtn.Font = Enum.Font.GothamBold
ToggleBtn.Text = "  ⚡ UI"
ToggleBtn.TextColor3 = Color3.fromRGB(220, 180, 255)
ToggleBtn.TextSize = 13
ToggleBtn.Active = true
ToggleBtn.Draggable = true

ToggleCorner.CornerRadius = UDim.new(0, 8)
ToggleCorner.Parent = ToggleBtn

-- Main Frame
MainFrame.Name = "MainFrame"
MainFrame.Parent = ScreenGui
MainFrame.BackgroundColor3 = Color3.fromRGB(15, 12, 22)
MainFrame.BorderSizePixel = 0
MainFrame.AnchorPoint = Vector2.new(0.5, 0.5)
MainFrame.Position = UDim2.new(0.5, 0, 0.45, 0)
MainFrame.Size = UDim2.new(0, 320, 0, 275)
MainFrame.Active = true
MainFrame.Draggable = true

MainCorner.CornerRadius = UDim.new(0, 10)
MainCorner.Parent = MainFrame

MainStroke.Parent = MainFrame
MainStroke.Color = Color3.fromRGB(110, 55, 175)
MainStroke.Thickness = 1.5

ToggleBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

-- Title
Title.Parent = MainFrame
Title.BackgroundColor3 = Color3.fromRGB(25, 18, 38)
Title.BorderSizePixel = 0
Title.Size = UDim2.new(1, 0, 0, 38)
Title.Font = Enum.Font.GothamBold
Title.Text = "KAITUN BLOX FRUITS (1 - 2800)"
Title.TextColor3 = Color3.fromRGB(200, 150, 255)
Title.TextSize = 13

local TitleCorner = Instance.new("UICorner")
TitleCorner.CornerRadius = UDim.new(0, 10)
TitleCorner.Parent = Title

UIList.Parent = MainFrame
UIList.SortOrder = Enum.SortOrder.LayoutOrder
UIList.Padding = UDim.new(0, 5)

-- Function to create status row with Icon
function CreateIconStatusLabel(iconAssetId, defaultText, textColor)
    local Container = Instance.new("Frame")
    Container.Parent = MainFrame
    Container.BackgroundColor3 = Color3.fromRGB(22, 18, 32)
    Container.BorderSizePixel = 0
    Container.Size = UDim2.new(0.92, 0, 0, 34)
    Container.Position = UDim2.new(0.04, 0, 0, 0)

    local FrameCorner = Instance.new("UICorner")
    FrameCorner.CornerRadius = UDim.new(0, 6)
    FrameCorner.Parent = Container

    local Icon = Instance.new("ImageLabel")
    Icon.Parent = Container
    Icon.BackgroundTransparency = 1
    Icon.Position = UDim2.new(0, 8, 0.5, -10)
    Icon.Size = UDim2.new(0, 20, 0, 20)
    Icon.Image = "rbxassetid://" .. tostring(iconAssetId)

    local Label = Instance.new("TextLabel")
    Label.Parent = Container
    Label.BackgroundTransparency = 1
    Label.Position = UDim2.new(0, 34, 0, 0)
    Label.Size = UDim2.new(1, -38, 1, 0)
    Label.Font = Enum.Font.GothamMedium
    Label.Text = defaultText
    Label.TextColor3 = textColor or Color3.fromRGB(240, 240, 240)
    Label.TextSize = 12
    Label.TextXAlignment = Enum.TextXAlignment.Left

    return Label
end

-- Create info labels in English
local LblLevel  = CreateIconStatusLabel("10709762121", "Level: Loading...", Color3.fromRGB(255, 255, 255))
local LblBeli   = CreateIconStatusLabel("10709761825", "Beli: Loading...", Color3.fromRGB(255, 215, 0))
local LblFrag   = CreateIconStatusLabel("10709762305", "Fragments: Loading...", Color3.fromRGB(210, 110, 255))
local LblMelee  = CreateIconStatusLabel("10709761592", "Melee: Loading...", Color3.fromRGB(130, 200, 255))
local LblStatus = CreateIconStatusLabel("10709761400", "Status: Initializing...", Color3.fromRGB(120, 255, 160))

-- --------------------------------------------------------------------
-- 3. AUTO REDEEM ALL WORKING CODES (DANH SÁCH TỪ WIKI PHOTO)
-- --------------------------------------------------------------------
local CodesList = {
    "EASTEREXP",
    "fudd10",
    "fudd10_V2",
    "Chandler",
    "BIGNEWS",
    "KITT_RESET",
    "Sub2UncleKizaru",
    "SUB2GAMERROBOT_RESET1",
    "Sub2Fer999",
    "Enyu_is_Pro",
    "JCWK",
    "StarcodeHEO",
    "MagicBUS",
    "KittGaming",
    "Sub2CaptainMaui",
    "Sub2OfficialNoobie",
    "TheGreatAce",
    "Sub2NoobMaster123",
    "Sub2Daigrock",
    "Axiore",
    "StrawHatMaine",
    "TantaiGaming",
    "Bluxxy",
    "SUB2GAMERROBOT_EXP1"
}

task.spawn(function()
    task.wait(3) -- Đợi game load ổn định 3s rồi tự động nhập code
    for _, code in ipairs(CodesList) do
        pcall(function()
            LblStatus.Text = "Status: Redeeming code [" .. code .. "]"
            ReplicatedStorage.Remotes.CommF_:InvokeServer("RedeemCode", code)
        end)
        task.wait(1) -- Giãn cách 1s mỗi code tránh bị spam remote
    end
    LblStatus.Text = "Status: All codes redeemed!"
end)

-- --------------------------------------------------------------------
-- 4. TWEEN FLY & NOCLIP
-- --------------------------------------------------------------------
local CurrentTween = nil

RunService.Stepped:Connect(function()
    if LocalPlayer.Character then
        for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
            if part:IsA("BasePart") then
                part.CanCollide = false
            end
        end
    end
end)

function TweenTo(targetCFrame)
    if not LocalPlayer.Character or not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then return end
    local HRP = LocalPlayer.Character.HumanoidRootPart
    
    if not HRP:FindFirstChild("KaitunBV") then
        local BV = Instance.new("BodyVelocity")
        BV.Name = "KaitunBV"
        BV.Parent = HRP
        BV.MaxForce = Vector3.new(1e5, 1e5, 1e5)
        BV.Velocity = Vector3.zero
    end

    local Distance = (HRP.Position - targetCFrame.Position).Magnitude
    local Speed = 250
    local Time = Distance / Speed

    if CurrentTween then CurrentTween:Cancel() end
    CurrentTween = TweenService:Create(HRP, TweenInfo.new(Time, Enum.EasingStyle.Linear), {CFrame = targetCFrame})
    CurrentTween:Play()
    return CurrentTween
end

-- --------------------------------------------------------------------
-- 5. AUTO STATS UPGRADE
-- --------------------------------------------------------------------
task.spawn(function()
    while task.wait(1) do
        pcall(function()
            local Data = LocalPlayer:FindFirstChild("Data")
            if Data and Data:FindFirstChild("Points") and Data.Points.Value > 0 then
                local MeleeVal = Data.Stats.Melee.Level.Value
                local DefenseVal = Data.Stats.Defense.Level.Value
                local PointsToUse = math.min(Data.Points.Value, 5)

                if MeleeVal < 100 then
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("AddPoint", "Melee", PointsToUse)
                elseif DefenseVal < 50 then
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("AddPoint", "Defense", PointsToUse)
                elseif MeleeVal < 2800 then
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("AddPoint", "Melee", PointsToUse)
                else
                    if DefenseVal < 2800 then
                        ReplicatedStorage.Remotes.CommF_:InvokeServer("AddPoint", "Defense", PointsToUse)
                    else
                        ReplicatedStorage.Remotes.CommF_:InvokeServer("AddPoint", "Sword", PointsToUse)
                    end
                end
            end
        end)
    end
end)

-- --------------------------------------------------------------------
-- 6. AUTO BUY ABILITIES (AIR JUMP, BUSO HAKI, FLASH STEP)
-- --------------------------------------------------------------------
task.spawn(function()
    while task.wait(3) do
        pcall(function()
            local Beli = LocalPlayer.Data.Beli.Value

            -- 1. Air Jump (10,000$)
            if Beli >= 10000 and not LocalPlayer.Character:FindFirstChild("Geppo") then
                ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyHaki", "Geppo")
            end

            -- 2. Buso Haki (25,000$)
            if Beli >= 25000 and not LocalPlayer.Character:FindFirstChild("HasBuso") then
                ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyHaki", "Buso")
            end

            -- Enable Buso Haki
            if not LocalPlayer.Character:FindFirstChild("HasBuso") then
                ReplicatedStorage.Remotes.CommF_:InvokeServer("Buso")
            end

            -- 3. Flash Step (100,000$)
            if Beli >= 100000 and not LocalPlayer.Character:FindFirstChild("Soru") then
                ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyHaki", "Soru")
            end
        end)
    end
end)

-- --------------------------------------------------------------------
-- 7. FAST ATTACK & NO ANIMATION
-- --------------------------------------------------------------------
local RegisterAttack = ReplicatedStorage:WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RE/RegisterAttack")
local RegisterHit = ReplicatedStorage:WaitForChild("Modules"):WaitForChild("Net"):WaitForChild("RE/RegisterHit")

task.spawn(function()
    while task.wait(0.2) do
        pcall(function()
            if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("Humanoid") then
                for _, track in pairs(LocalPlayer.Character.Humanoid:GetPlayingAnimationTracks()) do
                    if track.Animation and (track.Animation.AnimationId:find("attack") or track.Animation.AnimationId:find("slash") or track.Animation.AnimationId:find("melee")) then
                        track:Stop()
                    end
                end
            end
        end)
    end
end)

task.spawn(function()
    while true do
        task.wait(0.005)
        pcall(function()
            local Char = LocalPlayer.Character
            if Char and Char:FindFirstChild("HumanoidRootPart") and Char.Humanoid.Health > 0 then
                local Tool = Char:FindFirstChildOfClass("Tool")
                if Tool and (Tool.ToolTip == "Melee" or Tool.ToolTip == "Sword") then
                    RegisterAttack:FireServer(0)

                    if Workspace:FindFirstChild("Enemies") then
                        for _, enemy in pairs(Workspace.Enemies:GetChildren()) do
                            if enemy:FindFirstChild("HumanoidRootPart") and enemy:FindFirstChild("Humanoid") and enemy.Humanoid.Health > 0 then
                                local Dist = (enemy.HumanoidRootPart.Position - Char.HumanoidRootPart.Position).Magnitude
                                if Dist <= 60 then
                                    RegisterHit:FireServer(enemy.HumanoidRootPart, {enemy.HumanoidRootPart})
                                end
                            end
                        end
                    end
                end
            end
        end)
    end
end)

-- --------------------------------------------------------------------
-- 8. DEVIL FRUIT ESP & AUTO STORE FRUIT
-- --------------------------------------------------------------------
local LastRandomTime = 0

function StoreAllFruits()
    pcall(function()
        for _, tool in pairs(LocalPlayer.Backpack:GetChildren()) do
            if tool:IsA("Tool") and tool.Name:find("Fruit") then
                ReplicatedStorage.Remotes.CommF_:InvokeServer("StoreFruit", tool.Name, tool)
            end
        end
        if LocalPlayer.Character then
            for _, tool in pairs(LocalPlayer.Character:GetChildren()) do
                if tool:IsA("Tool") and tool.Name:find("Fruit") then
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("StoreFruit", tool.Name, tool)
                end
            end
        end
    end)
end

task.spawn(function()
    while task.wait(5) do
        pcall(function()
            for _, v in pairs(Workspace:GetChildren()) do
                if v:IsA("Tool") and v.Name:find("Fruit") and v:FindFirstChild("Handle") then
                    LblStatus.Text = "Status: Collecting " .. v.Name
                    TweenTo(v.Handle.CFrame)
                    task.wait(1)
                    StoreAllFruits()
                end
            end

            local Beli = LocalPlayer.Data.Beli.Value
            if (tick() - LastRandomTime >= 7200) and Beli >= 100000 then
                LblStatus.Text = "Status: Rolling Random Fruit..."
                local Res = ReplicatedStorage.Remotes.CommF_:InvokeServer("Cousin", "Buy")
                if Res then
                    LastRandomTime = tick()
                    task.wait(1)
                    StoreAllFruits()
                end
            end
        end)
    end
end)

-- --------------------------------------------------------------------
-- 9. AUTO BUY & FARM MELEE TO 400 MASTERY
-- --------------------------------------------------------------------
function GetCurrentMeleeMastery()
    local CurrentTool = nil
    for _, tool in pairs(LocalPlayer.Backpack:GetChildren()) do
        if tool:IsA("Tool") and tool.ToolTip == "Melee" then CurrentTool = tool break end
    end
    if not CurrentTool and LocalPlayer.Character then
        for _, tool in pairs(LocalPlayer.Character:GetChildren()) do
            if tool:IsA("Tool") and tool.ToolTip == "Melee" then CurrentTool = tool break end
        end
    end

    if CurrentTool and CurrentTool:FindFirstChild("Level") then
        return CurrentTool.Name, CurrentTool.Level.Value
    end
    return "Combat", 0
end

task.spawn(function()
    while task.wait(5) do
        pcall(function()
            local MeleeName, Mastery = GetCurrentMeleeMastery()
            local Beli = LocalPlayer.Data.Beli.Value
            local Frag = LocalPlayer.Data.Fragments.Value

            if Mastery >= 400 or MeleeName == "Combat" then
                if Beli >= 150000 and not LocalPlayer.Backpack:FindFirstChild("Dark Step") then
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyBlackLeg")
                elseif Beli >= 500000 and not LocalPlayer.Backpack:FindFirstChild("Electro") then
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyElectro")
                elseif Beli >= 750000 and not LocalPlayer.Backpack:FindFirstChild("Fishman Karate") then
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyFishmanKarate")
                elseif Frag >= 1500 and not LocalPlayer.Backpack:FindFirstChild("Dragon Claw") then
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("BlackbeardReward", "DragonClaw", "2")
                elseif Beli >= 3000000 and not LocalPlayer.Backpack:FindFirstChild("Superhuman") then
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("BuySuperhuman")
                elseif Beli >= 2500000 and Frag >= 5000 and not LocalPlayer.Backpack:FindFirstChild("Death Step") then
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyDeathStep")
                elseif Beli >= 2500000 and Frag >= 5000 and not LocalPlayer.Backpack:FindFirstChild("Sharkman Karate") then
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("BuySharkmanKarate")
                elseif Beli >= 3000000 and Frag >= 5000 and not LocalPlayer.Backpack:FindFirstChild("Electric Claw") then
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("BuyElectricClaw")
                end
            end
        end)
    end
end)

-- --------------------------------------------------------------------
-- 10. UPDATE UI & ANTI-AFK
-- --------------------------------------------------------------------
LocalPlayer.Idled:Connect(function()
    VirtualUser:Button2Down(Vector2.new(0,0), Workspace.CurrentCamera.CFrame)
    task.wait(1)
    VirtualUser:Button2Up(Vector2.new(0,0), Workspace.CurrentCamera.CFrame)
end)

task.spawn(function()
    while task.wait(0.5) do
        pcall(function()
            local Data = LocalPlayer:FindFirstChild("Data")
            if Data then
                LblLevel.Text = "Level: " .. tostring(Data.Level.Value)
                LblBeli.Text = "Beli: $" .. tostring(Data.Beli.Value)
                LblFrag.Text = "Fragments: " .. tostring(Data.Fragments.Value)
            end

            local MeleeName, Mastery = GetCurrentMeleeMastery()
            LblMelee.Text = "Melee: " .. MeleeName .. " (" .. Mastery .. "/400)"
        end)
    end
end)

-- --------------------------------------------------------------------
-- 11. ACCURATE QUEST & FARMING DATA (FULL LEVEL 1 -> MAX 2800)
-- --------------------------------------------------------------------
function GetLevelQuestData()
    local Level = LocalPlayer.Data.Level.Value

    -- SEA 1
    if Level < 10 then
        return "BanditQuest1", 1, "Bandit", CFrame.new(1059, 16, 1549), CFrame.new(1140, 16, 1630)
    elseif Level < 15 then
        return "JungleQuest", 1, "Monkey", CFrame.new(-1601, 36, 153), CFrame.new(-1623, 21, 142)
    elseif Level < 30 then
        return "JungleQuest", 2, "Gorilla", CFrame.new(-1601, 36, 153), CFrame.new(-1237, 6, -486)
    elseif Level < 60 then
        return "PirateQuest", 1, "Pirate", CFrame.new(-1140, 4, 3827), CFrame.new(-1205, 4, 3915)
    elseif Level < 90 then
        return "DesertQuest", 1, "Desert Bandit", CFrame.new(894, 6, 4392), CFrame.new(932, 6, 4480)
    elseif Level < 120 then
        return "SnowQuest", 1, "Snow Bandit", CFrame.new(1385, 87, -1298), CFrame.new(1287, 105, -1442)
    elseif Level < 150 then
        return "MarineQuest2", 1, "Chief Petty Officer", CFrame.new(-5039, 28, 4324), CFrame.new(-4882, 22, 4257)
    elseif Level < 190 then
        return "SkyQuest", 1, "Sky Bandit", CFrame.new(-4839, 717, -2622), CFrame.new(-4972, 718, -2871)
    elseif Level < 225 then
        return "PrisonerQuest", 1, "Prisoner", CFrame.new(530, 1, 474), CFrame.new(480, 1, 580)
    elseif Level < 275 then
        return "ColosseumQuest", 1, "Toga Warrior", CFrame.new(-1580, 7, -2982), CFrame.new(-1812, 50, -2743)
    elseif Level < 300 then
        return "MagmaQuest", 1, "Military Soldier", CFrame.new(-5313, 12, 8515), CFrame.new(-5412, 11, 8522)
    elseif Level < 375 then
        return "FishmanQuest", 1, "Fishman Warrior", CFrame.new(61122, 18, 1569), CFrame.new(60840, 18, 1512)
    elseif Level < 450 then
        return "SkyQuest2", 1, "God's Guard", CFrame.new(-4721, 845, -1954), CFrame.new(-4702, 845, -1902)
    elseif Level < 525 then
        return "FountainQuest", 1, "Chore Boy", CFrame.new(5256, 38, 4050), CFrame.new(5320, 38, 4020)
    elseif Level < 700 then
        return "FountainQuest", 2, "Galley Pirate", CFrame.new(5256, 38, 4050), CFrame.new(5580, 38, 3980)

    -- SEA 2 (700 -> 1500)
    elseif Level < 775 then
        return "Area1Quest", 1, "Raider", CFrame.new(-425, 73, 1837), CFrame.new(-720, 73, 1580)
    elseif Level < 875 then
        return "Area2Quest", 1, "Mercenary", CFrame.new(638, 73, 918), CFrame.new(940, 73, 1200)
    elseif Level < 1000 then
        return "ZombieQuest", 1, "Zombie", CFrame.new(-5492, 48, -794), CFrame.new(-5600, 48, -700)
    elseif Level < 1125 then
        return "SnowMountainQuest", 1, "Snow Trooper", CFrame.new(609, 401, -5372), CFrame.new(500, 401, -5200)
    elseif Level < 1250 then
        return "IceSideQuest", 1, "Bite Demon", CFrame.new(-6060, 15, -4900), CFrame.new(-5800, 15, -4800)
    elseif Level < 1350 then
        return "ShipQuest1", 1, "Ship Officer", CFrame.new(920, 125, 32800), CFrame.new(850, 125, 33000)
    elseif Level < 1500 then
        return "HauntedQuest1", 1, "Living Zombie", CFrame.new(-9515, 142, 5520), CFrame.new(-9600, 142, 5700)

    -- SEA 3 (1500 -> MAX 2800)
    elseif Level < 1575 then
        return "PiratePortQuest", 1, "Pirate Millionaire", CFrame.new(-290, 44, 5580), CFrame.new(-380, 44, 5680)
    elseif Level < 1700 then
        return "AmazonQuest", 1, "Female Islander", CFrame.new(5833, 51, -1100), CFrame.new(5700, 51, -1000)
    elseif Level < 1825 then
        return "MarineTreeQuest", 1, "Marine Commodore", CFrame.new(-2180, 44, -10190), CFrame.new(-2250, 44, -10300)
    elseif Level < 1975 then
        return "DeepForestIsland1Quest", 1, "Jungle Pirate", CFrame.new(-13230, 332, -7625), CFrame.new(-13300, 332, -7700)
    elseif Level < 2075 then
        return "HauntedQuest2", 1, "Reborn Skeleton", CFrame.new(-9515, 142, 5520), CFrame.new(-8700, 142, 6000)
    elseif Level < 2200 then
        return "IceCreamIslandQuest", 1, "Peanut Scout", CFrame.new(-2100, 40, -12100), CFrame.new(-2150, 40, -12300)
    elseif Level < 2300 then
        return "CakeQuest1", 1, "Cookie Crafter", CFrame.new(-2100, 40, -12100), CFrame.new(-2000, 40, -12500)
    elseif Level < 2450 then
        return "CakeQuest2", 1, "Cocoa Warrior", CFrame.new(-2100, 40, -12100), CFrame.new(-1800, 40, -12700)
    else
        return "TikiQuest1", 1, "Sun-kissed Warrior", CFrame.new(-16200, 10, 500), CFrame.new(-16400, 10, 600)
    end
end

-- --------------------------------------------------------------------
-- 12. AUTO TRAVEL SEA
-- --------------------------------------------------------------------
function CheckTravelSea()
    local Level = LocalPlayer.Data.Level.Value
    if Level >= 700 and game.PlaceId == 2753915549 then
        LblStatus.Text = "Status: Traveling to Sea 2..."
        ReplicatedStorage.Remotes.CommF_:InvokeServer("TravelDressrosa")
        task.wait(2)
        return true
    end
    if Level >= 1500 and game.PlaceId == 4442272183 then
        LblStatus.Text = "Status: Traveling to Sea 3..."
        ReplicatedStorage.Remotes.CommF_:InvokeServer("TravelZou")
        task.wait(2)
        return true
    end
    return false
end

-- --------------------------------------------------------------------
-- 13. MAIN FARMING LOOP
-- --------------------------------------------------------------------
function HasQuest()
    pcall(function()
        local PlayerGui = LocalPlayer:FindFirstChild("PlayerGui")
        if PlayerGui and PlayerGui:FindFirstChild("Main") and PlayerGui.Main:FindFirstChild("Quest") then
            return PlayerGui.Main.Quest.Visible
        end
    end)
    return false
end

task.spawn(function()
    while task.wait(0.05) do
        pcall(function()
            if CheckTravelSea() then return end

            local QuestName, QuestLevel, TargetMon, QuestNPC_CFrame, MonCFrame = GetLevelQuestData()

            for _, tool in pairs(LocalPlayer.Backpack:GetChildren()) do
                if tool:IsA("Tool") and tool.ToolTip == "Melee" then
                    LocalPlayer.Character.Humanoid:EquipTool(tool)
                    break
                end
            end

            if not HasQuest() then
                if not LblStatus.Text:find("Redeeming code") then
                    LblStatus.Text = "Status: Flying to Quest [" .. QuestName .. "]"
                end
                local DistToNPC = (LocalPlayer.Character.HumanoidRootPart.Position - QuestNPC_CFrame.Position).Magnitude
                if DistToNPC > 15 then
                    TweenTo(QuestNPC_CFrame)
                else
                    if CurrentTween then CurrentTween:Cancel() end
                    ReplicatedStorage.Remotes.CommF_:InvokeServer("StartQuest", QuestName, QuestLevel)
                    task.wait(0.5)
                end
            else
                local TargetEnemy = nil
                if Workspace:FindFirstChild("Enemies") then
                    for _, enemy in pairs(Workspace.Enemies:GetChildren()) do
                        if enemy.Name == TargetMon and enemy:FindFirstChild("Humanoid") and enemy.Humanoid.Health > 0 and enemy:FindFirstChild("HumanoidRootPart") then
                            TargetEnemy = enemy
                            break
                        end
                    end
                end

                if TargetEnemy then
                    if CurrentTween then CurrentTween:Cancel() end
                    if not LblStatus.Text:find("Redeeming code") then
                        LblStatus.Text = "Status: Farming [" .. TargetMon .. "]"
                    end
                    
                    local SmoothFarmCFrame = TargetEnemy.HumanoidRootPart.CFrame * CFrame.new(0, 8.5, 0) * CFrame.Angles(math.rad(-90), 0, 0)
                    LocalPlayer.Character.HumanoidRootPart.CFrame = SmoothFarmCFrame
                    LocalPlayer.Character.HumanoidRootPart.AssemblyLinearVelocity = Vector3.zero
                else
                    if not LblStatus.Text:find("Redeeming code") then
                        LblStatus.Text = "Status: Flying to spot [" .. TargetMon .. "]"
                    end
                    TweenTo(MonCFrame * CFrame.new(0, 10, 0))
                end
            end
        end)
    end
end)

print("[KAITUN UNIFIED UI WITH AUTO CODE REDEEM] -> Loaded Successfully!")