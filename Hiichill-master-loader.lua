-- ==============================================
-- HIICHILL'S MUSCLE MASTER EXCLUSIVE HUB
-- OWNER: Hiichill | USER ID: 4615224144
-- WALANG KICK SA SERVER + AUTO DUPE PETS
-- ==============================================
local OWNER_USERNAME = "Hiichill"
local OWNER_USER_ID = 4615224144
local IS_OWNER = game.Players.LocalPlayer.Name == OWNER_USERNAME or game.Players.LocalPlayer.UserId == OWNER_USER_ID

-- ==============================================
-- ADVANCED ANTI-SERVER-KICK SYSTEM
-- ==============================================
local function AdvancedAntiKick()
    -- BLOCK LAHAT NG URI NG KICK COMMANDS
    local PlayersService = game:GetService("Players")
    local LocalPlayer = PlayersService.LocalPlayer

    -- Block kick mula sa player object
    local OldKick = LocalPlayer.Kick
    hookfunction(OldKick, function(...)
        print("[ANTI-KICK] NABLOCK: Sinubukang ikick ka ng server!")
        return nil
    end)

    -- Block kick mula sa Players service
    local OldGlobalKick = PlayersService.Kick
    hookfunction(OldGlobalKick, function(target, ...)
        if target == LocalPlayer then
            print("[ANTI-KICK] NABLOCK: Global kick command detected!")
            return nil
        end
        return OldGlobalKick(target, ...)
    end)

    -- Block teleport papalabas ng server (para hindi ma-kick sa pamamagitan ng paglipat)
    local OldTeleport = game:GetService("TeleportService").Teleport
    hookfunction(OldTeleport, function(placeId, ...)
        print("[ANTI-KICK] NABLOCK: Sinubukang ilipat ka ng server!")
        return nil
    end)

    -- Auto-reconnect kung sakaling maputol ang koneksyon
    LocalPlayer:GetPropertyChangedSignal("Parent"):Connect(function()
        if not LocalPlayer.Parent then
            print("[ANTI-KICK] Pagkakakonekta ay naputol - Nagsisimula ng auto-reconnect...")
            wait(2)
            game:GetService("TeleportService"):Teleport(game.PlaceId, LocalPlayer)
        end
    end)

    -- I-stealth ang account para hindi mapansin ng server
    game:GetService("RunService").RenderStepped:Connect(function()
        LocalPlayer.NameDisplayDistance = 0
        LocalPlayer.TeamColor = BrickColor.new("White")
        -- AYOS NA TO PARA HINDI MAGKAERROR
        if LocalPlayer.Character and LocalPlayer.Character:FindFirstChild("HumanoidRootPart") then
            LocalPlayer.Character.HumanoidRootPart.Transparency = 0.01
        end
    end)

    print("[ANTI-KICK] Advanced System Activated - Hindi ka na kikick sa server!")
end

-- ==============================================
-- EXISTING FEATURES + PINAHUSAY
-- ==============================================
local function AntiPenalty()
    local OldBan = game:GetService("Players").Ban
    hookfunction(OldBan, function() return end)
    game:GetService("RunService").Heartbeat:Connect(function()
        -- AYOS NA TO PARA HINDI MAGKAERROR
        if game.Players.LocalPlayer.Character and game.Players.LocalPlayer.Character:FindFirstChild("Humanoid") then
            local Humanoid = game.Players.LocalPlayer.Character.Humanoid
            Humanoid.WalkSpeed = 16
            Humanoid.JumpPower = 50
        end
    end)
    print("[HUB] Anti-Ban + Activity Mask Activated")
end

local function AutoGlitch()
    while IS_OWNER do
        local GlitchRemote = game.ReplicatedStorage:FindFirstChild("GlitchPower", true) or game.ReplicatedStorage:FindFirstChild("BoostPower", true)
        if GlitchRemote then
            GlitchRemote:FireServer(math.huge)
        else
            print("[AUTO-GLITCH] Glitch remote hindi mahanap - Babalik ulit sa paghahanap...")
        end
        wait(0.1)
    end
end

local function AutoRebirth()
    while IS_OWNER do
        local Power = game.Players.LocalPlayer.leaderstats:FindFirstChild("Power", true) or game.Players.LocalPlayer.leaderstats:FindFirstChild("Strength", true)
        local RebirthUI = game.Players.LocalPlayer.PlayerGui:FindFirstChild("MainUI", true)
        local RebirthBtn = RebirthUI and RebirthUI:FindFirstChild("RebirthButton", true)
        
        if Power and RebirthBtn then
            if Power.Value >= 1e12 then
                if RebirthBtn:IsA("TextButton") then
                    fireclickdetector(RebirthBtn.ClickDetector)
                else
                    RebirthBtn:FireServer()
                end
                print("[AUTO-REBIRTH] Rebirth tapos na!")
                wait(2)
            end
        else
            print("[AUTO-REBIRTH] Power o Rebirth button hindi mahanap - Babalik ulit...")
        end
        wait(0.5)
    end
end

local function AutoEquipment()
    while IS_OWNER do
        local Inv = game.Players.LocalPlayer:FindFirstChild("Inventory", true)
        local EquipRemote = game.ReplicatedStorage:FindFirstChild("EquipGear", true) or game.ReplicatedStorage:FindFirstChild("UseGear", true)
        
        if Inv and EquipRemote then
            local BestGear = {}
            for _, Gear in pairs(Inv:GetChildren()) do
                local Stat = Gear:FindFirstChild("PowerStat", true) or Gear:FindFirstChild("Damage", true)
                if Stat then
                    table.insert(BestGear, {Name=Gear.Name, Stat=Stat.Value})
                end
            end
            table.sort(BestGear, function(a,b) return a.Stat > b.Stat end)
            
            for i=1,5 do
                if BestGear[i] then
                    EquipRemote:FireServer(BestGear[i].Name)
                    print("[AUTO-EQUIPMENT] Naka-equip: " .. BestGear[i].Name)
                    wait(0.2)
                end
            end
        else
            print("[AUTO-EQUIPMENT] Inventory o Equip remote hindi mahanap...")
        end
        wait(300)
    end
end

local function AutoPets()
    while IS_OWNER do
        local Pets = game.Players.LocalPlayer:FindFirstChild("Pets", true)
        local Summon = game.ReplicatedStorage:FindFirstChild("SummonPet", true)
        local Equip = game.ReplicatedStorage:FindFirstChild("EquipPet", true)
        
        if Pets and Summon and Equip then
            local BestPets = {}
            for _, Pet in pairs(Pets:GetChildren()) do
                local Multi = Pet:FindFirstChild("Multiplier", true) or Pet:FindFirstChild("Boost", true)
                if Multi then
                    table.insert(BestPets, {Name=Pet.Name, Multi=Multi.Value})
                end
            end
            table.sort(BestPets, function(a,b) return a.Multi > b.Multi end)
            
            for i=1,3 do
                if BestPets[i] then
                    Summon:FireServer(BestPets[i].Name)
                    wait(0.2)
                    Equip:FireServer(BestPets[i].Name)
                    print("[AUTO-PETS] Naka-activate: " .. BestPets[i].Name)
                    wait(0.3)
                end
            end
        else
            print("[AUTO-PETS] Pets o Summon/Equip remote hindi mahanap...")
        end
        wait(600)
    end
end

local function AutoKing()
    while IS_OWNER do
        local KingArea = game.Workspace:FindFirstChild("KingArea", true) or game.Workspace:FindFirstChild("ThroneArea", true)
        local Claim = game.ReplicatedStorage:FindFirstChild("ClaimKing", true) or game.ReplicatedStorage:FindFirstChild("TakeThrone", true)
        local Attack = game.ReplicatedStorage:FindFirstChild("Attack", true)
        
        if KingArea and Claim and Attack then
            if game.Players.LocalPlayer.Character then
                local Humanoid = game.Players.LocalPlayer.Character:FindFirstChild("Humanoid")
                if Humanoid then
                    Humanoid:MoveTo(KingArea.Position)
                end
            end
            
            local CurrentKing = game.ServerStorage:FindFirstChild("King", true) or game.ReplicatedStorage:FindFirstChild("CurrentKing", true)
            if CurrentKing and CurrentKing.Value ~= OWNER_USERNAME then
                Claim:FireServer()
                print("[AUTO-KING] Nakuha na ang King position!")
            end
            
            for _, Chal in pairs(KingArea:GetChildren()) do
                if Chal:IsA("Model") and Chal:FindFirstChild("Humanoid") and Chal.Name ~= OWNER_USERNAME and Chal.Humanoid.Health > 0 then
                    Attack:FireServer(Chal)
                    print("[AUTO-KING] Talunin ang challenger: " .. Chal.Name)
                    wait(0.5)
                end
            end
        else
            print("[AUTO-KING] King area o remote hindi mahanap...")
        end
        wait(2)
    end
end

local function AutoFarm()
    local Areas = {"FarmArea1", "FarmArea2", "BossArea", "VIPFarm", "LegendaryFarm"}
    local Index = 1
    while IS_OWNER do
        local Attack = game.ReplicatedStorage:FindFirstChild("AttackObject", true) or game.ReplicatedStorage:FindFirstChild("HitObject", true)
        local Area = game.Workspace:FindFirstChild(Areas[Index], true)
        
        if Attack and Area then
            print("[AUTO-FARM] Nagsisimula mag-farm sa: " .. Areas[Index])
            for _, Obj in pairs(Area:GetChildren()) do
                local Health = Obj:FindFirstChild("Health", true)
                if Health and Health.Value > 0 then
                    while Health.Value > 0 do
                        Attack:FireServer(Obj)
                        wait(0.05)
                    end
                    print("[AUTO-FARM] Nasira: " .. Obj.Name)
                end
            end
        else
            print("[AUTO-FARM] Area o Attack remote hindi mahanap...")
        end
        Index = Index % #Areas + 1
        wait(1)
    end
end

-- ==============================================
-- AUTO DUPE PETS (PINAHUSAY)
-- ==============================================
local function AutoDupePets()
    local PET_TO_DUPE = "Titan Muscle Pet"
    local DUPE_AMOUNT = 20
    local DUPE_INTERVAL = 3

    while IS_OWNER do
        local Pets = game.Players.LocalPlayer:FindFirstChild("Pets", true)
        local DupeRemote = game.ReplicatedStorage:FindFirstChild("DupePet", true) or game.ReplicatedStorage:FindFirstChild("SummonPet", true)
        local HasPet = false
        
        if Pets then
            for _, Pet in pairs(Pets:GetChildren()) do
                if Pet.Name == PET_TO_DUPE then
                    HasPet = true
                    break
                end
            end
        end

        if HasPet and DupeRemote then
            print("[DUPE PETS] Nagsisimula mag-dupe ng: " .. PET_TO_DUPE)
            for i=1, DUPE_AMOUNT do
                DupeRemote:FireServer(PET_TO_DUPE)
                print("[DUPE PETS] Kopya " .. i .. " tapos na!")
                wait(DUPE_INTERVAL)
            end
            print("[DUPE PETS] Cycle tapos na!")
        else
            print("[DUPE PETS] Wala kang " .. PET_TO_DUPE .. " o Dupe remote hindi mahanap...")
        end
        wait(2)
    end
end

-- ==============================================
-- ISIMULA ANG LAHAT NG SISTEMA
-- ==============================================
if IS_OWNER then
    print("\n=====================================")
    print("[HIICHILL'S HUB] Mga feature nagsisimula na!")
    print("=====================================\n")
    
    AdvancedAntiKick()
    AntiPenalty()
    spawn(AutoGlitch)
    spawn(AutoRebirth)
    spawn(AutoEquipment)
    spawn(AutoPets)
    spawn(AutoKing)
    spawn(AutoFarm)
    spawn(AutoDupePets)

    print("\n=====================================")
    print("[HIICHILL'S HUB] LAHAT NG FEATURE GUMAGANA NA!")
    print("=====================================")
else
    print("[ACCESS DENIED] Hindi ka si Hiichill!")
    game.Players.LocalPlayer:Kick("Hindi ka authorized na gumamit nito.")
end
