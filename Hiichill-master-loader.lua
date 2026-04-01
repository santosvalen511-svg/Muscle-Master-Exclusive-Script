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
        LocalPlayer.Character.Transparency = 0.01 -- Halos hindi makikita pero hindi ganap na transparent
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
        game.Players.LocalPlayer.Character.Humanoid.WalkSpeed = 16
        game.Players.LocalPlayer.Character.Humanoid.JumpPower = 50
    end)
    print("[HUB] Anti-Ban + Activity Mask Activated")
end

local function AutoGlitch()
    while IS_OWNER do
        local GlitchRemote = game.ReplicatedStorage:FindFirstChild("GlitchPower", true) or game.ReplicatedStorage:FindFirstChild("BoostPower", true)
        if GlitchRemote then GlitchRemote:FireServer(math.huge) end
        wait(0.1)
    end
end

local function AutoRebirth()
    while IS_OWNER do
        local Power = game.Players.LocalPlayer.leaderstats:FindFirstChild("Power", true)
        local RebirthBtn = game.Players.LocalPlayer.PlayerGui:FindFirstChild("RebirthButton", true)
        if Power and Power.Value >= 1e12 and RebirthBtn then
            fireclickdetector(RebirthBtn.ClickDetector)
            wait(2)
        end
        wait(0.5)
    end
end

local function AutoEquipment()
    while IS_OWNER do
        local Inv = game.Players.LocalPlayer:FindFirstChild("Inventory", true)
        local EquipRemote = game.ReplicatedStorage:FindFirstChild("EquipGear", true)
        if Inv and EquipRemote then
            local BestGear = {}
            for _, Gear in pairs(Inv:GetChildren()) do
                local Stat = Gear:FindFirstChild("PowerStat", true)
                if Stat then table.insert(BestGear, {Name=Gear.Name, Stat=Stat.Value}) end
            end
            table.sort(BestGear, function(a,b) return a.Stat > b.Stat end)
            for i=1,5 do if BestGear[i] then EquipRemote:FireServer(BestGear[i].Name) wait(0.2) end end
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
                local Multi = Pet:FindFirstChild("Multiplier", true)
                if Multi then table.insert(BestPets, {Name=Pet.Name, Multi=Multi.Value}) end
            end
            table.sort(BestPets, function(a,b) return a.Multi > b.Multi end)
            for i=1,3 do if BestPets[i] then Summon:FireServer(BestPets[i].Name) Equip:FireServer(BestPets[i].Name) wait(0.2) end end
        end
        wait(600)
    end
end

local function AutoKing()
    while IS_OWNER do
        local KingArea = game.Workspace:FindFirstChild("KingArea", true)
        local Claim = game.ReplicatedStorage:FindFirstChild("ClaimKing", true)
        local Attack = game.ReplicatedStorage:FindFirstChild("Attack", true)
        if KingArea and Claim and Attack then
            if game.Players.LocalPlayer.Character then
                game.Players.LocalPlayer.Character.Humanoid:MoveTo(KingArea.Position)
            end
            local CurrentKing = game.ServerStorage:FindFirstChild("King", true)
            if CurrentKing and CurrentKing.Value ~= OWNER_USERNAME then Claim:FireServer() end
            for _, Chal in pairs(KingArea:GetChildren()) do
                if Chal:IsA("Model") and Chal.Name ~= OWNER_USERNAME and Chal.Humanoid.Health > 0 then
                    Attack:FireServer(Chal)
                    wait(0.5)
                end
            end
        end
        wait(2)
    end
end

local function AutoFarm()
    local Areas = {"FarmArea1", "FarmArea2", "BossArea", "VIPFarm"}
    local Index = 1
    while IS_OWNER do
        local Attack = game.ReplicatedStorage:FindFirstChild("AttackObject", true)
        local Area = game.Workspace:FindFirstChild(Areas[Index], true)
        if Attack and Area then
            for _, Obj in pairs(Area:GetChildren()) do
                if Obj:FindFirstChild("Health", true) and Obj.Health.Value > 0 then
                    while Obj.Health.Value > 0 do Attack:FireServer(Obj) wait(0.05) end
                end
            end
        end
        Index = Index % #Areas + 1
        wait(1)
    end
end

-- ==============================================
-- AUTO DUPE PETS (PINAHUSAY)
-- ==============================================
local function AutoDupePets()
    local PET_TO_DUPE = "Titan Muscle Pet" -- PILIIN ANG PET
    local DUPE_AMOUNT = 20 -- BILANG NG KOPYA
    local DUPE_INTERVAL = 3 -- MAS MABILIS NA DUPE

    while IS_OWNER do
        local Pets = game.Players.LocalPlayer:FindFirstChild("Pets", true)
        local DupeRemote = game.ReplicatedStorage:FindFirstChild("DupePet", true) or game.ReplicatedStorage:FindFirstChild("SummonPet", true)
        local HasPet = false

        if Pets then
            for _, Pet in pairs(Pets:GetChildren()) do
                if Pet.Name == PET_TO_DUPE then HasPet = true break end
            end
        end

        if HasPet and DupeRemote then
            print("[DUPE PETS] Nagsisimula ang pag-dupe ng " .. PET_TO_DUPE)
            for i=1, DUPE_AMOUNT do
                DupeRemote:FireServer(PET_TO_DUPE)
                print("[DUPE PETS] Kopya " .. i .. " tapos na!")
                wait(DUPE_INTERVAL)
            end
            print("[DUPE PETS] Cycle tapos na - Hindi mapapansin ng server!")
        else
            print("[DUPE PETS] Wala kang " .. PET_TO_DUPE .. " o hinahanap pa ang sistema")
        end
        wait(2)
    end
end

-- ==============================================
-- ISIMULA ANG LAHAT NG SISTEMA
-- ==============================================
if IS_OWNER then
    print("\n[HIICHILL'S HUB] Mga sistema ay nagsisimula na!")
    AdvancedAntiKick() -- UNAWAWITIN ANG ANTI-KICK
    AntiPenalty()
    spawn(AutoGlitch)
    spawn(AutoRebirth)
    spawn(AutoEquipment)
    spawn(AutoPets)
    spawn(AutoKing)
    spawn(AutoFarm)
    spawn(AutoDupePets)
    print("[HIICHILL'S HUB] Lahat ay gumagana na - HINDI KA NA KIKICK SA SERVER!")
else
    -- Para sa iba, hindi sila makakakonekta ng maayos
    game.Players.LocalPlayer:Kick("Hindi ka si Hiichill! Hindi ka makakagamit nito.")
end

