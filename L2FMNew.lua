local lp = game:GetService("Players").LocalPlayer

local L2_SIGN_SECRET = "Zx6PVxNRguSkMDwrpnGPkVHI2V9cEKsLB4kFFa97HOXtUXnBsyQsrjTuLbhFYUJp"

local function L2_SHA256(data)
    if crypt and crypt.hash then
        local ok1, r1 = pcall(crypt.hash, "sha256", data)
        if ok1 and type(r1) == "string" and #r1 == 64 then return string.lower(r1) end
        local ok2, r2 = pcall(crypt.hash, data, "sha256")
        if ok2 and type(r2) == "string" and #r2 == 64 then return string.lower(r2) end
        local ok3, r3 = pcall(crypt.hash, data)
        if ok3 and type(r3) == "string" and #r3 == 64 then return string.lower(r3) end
    end
    if syn and syn.crypt and syn.crypt.hash then
        local ok1, r1 = pcall(syn.crypt.hash, data, "sha256")
        if ok1 and type(r1) == "string" and #r1 == 64 then return string.lower(r1) end
        local ok2, r2 = pcall(syn.crypt.hash, data)
        if ok2 and type(r2) == "string" and #r2 == 64 then return string.lower(r2) end
    end
    if crypt and crypt.sha256 then
        local ok, r = pcall(crypt.sha256, data)
        if ok and type(r) == "string" and #r == 64 then return string.lower(r) end
    end
    return nil
end

local L2_USER_HWID = game:GetService("RbxAnalyticsService"):GetClientId()
if not L2_USER_HWID or #L2_USER_HWID < 5 then
    lp:Kick("\n\n[ L2-HUB SECURITY ]\nHardware ID Error!\n")
    error("stop", 0)
end

local expectedAuth = L2_SHA256(L2_USER_HWID .. ":" .. L2_SIGN_SECRET)
if not expectedAuth or getgenv().L2Hub_Auth ~= expectedAuth then
    lp:Kick("\n\n[ L2-HUB SECURITY ]\nThis Script can only be executed via the L2-HUB loader!\n")
    error("stop", 0)
end
getgenv().L2Hub_Auth = nil

if not getgenv().Key then
    lp:Kick("\n\n[ L2-HUB SECURITY ]\nUnauthorized Execution Detected!\n")
    error("stop", 0)
end

local reqFunc = (syn and syn.request) or (http and http.request) or request
if not reqFunc then
    lp:Kick("\n\n[ L2-HUB SECURITY ]\nNo Request Function Detected!\n")
    error("stop", 0)
end

local hwid = game:GetService("RbxAnalyticsService"):GetClientId()
if not hwid or #hwid < 5 then
    lp:Kick("\n\n[ L2-HUB SECURITY ]\nHardware ID Error!\n")
    error("stop", 0)
end
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local TweenService = game:GetService("TweenService")
local VirtualUser = game:GetService("VirtualUser")
local UserInputService = game:GetService("UserInputService")
local VirtualInputManager = game:GetService("VirtualInputManager")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local CoreGui = game:GetService("CoreGui") or Players.LocalPlayer:WaitForChild("PlayerGui")
local LIBRARY_URL = "https://raw.githubusercontent.com/euloxa/luau/refs/heads/main/lifeorlose.lua"

local raw = game:HttpGet(LIBRARY_URL)

if not raw or raw == "" or string.find(raw, "404: Not Found", 1, true) then
    warn("Failed to download library from: " .. LIBRARY_URL)
    return
end

local chunk, err = loadstring(raw)

if not chunk then
    warn("Failed open: " .. tostring(err))
    return
end

local L2Hub = chunk()

local Window = L2Hub:CreateWindow({
    Title = "L2 HUB",
    Size = UDim2.new(0, 520, 0, 320),
    Uitransparent = 0.05,
    ConfigFolder = "L2Hub_Configs/ForestMarket",
    Config = { 
        AutoSaveFile = "Default",
        AutoSave = true,
        AutoLoad = true
    }
})

-- LOGIC: NOTIF THROTTLE
local _notifCooldown = {}
local function ThrottledNotify(key, title, content, duration)
    local now = tick()
    if _notifCooldown[key] and (now - _notifCooldown[key] < 30) then return end
    _notifCooldown[key] = now
    Window:Notify({Title = title, Content = content, Duration = duration or 3})
end

-- LOGIC: FETCH REMOTE
local function GetRemoteByLID(lidName)
    for _, desc in ipairs(ReplicatedStorage:GetDescendants()) do
        if desc:IsA("RemoteEvent") or desc:IsA("RemoteFunction") then
            if desc:GetAttribute("LID") == lidName then
                return desc
            end
        end
    end
    return nil
end

local AutomationSettings = { 
    PriorityList = {"None", "None", "None", "None", "None", "None", "None", "None", "None", "None"},
    AutoCollect = false,
    CollectDelay = 1.8,
    PostCollectDelay = 0.5,
    SelectedItems = { ["All Items"] = true },
    MaxCollectPerItem = 10,
    FarmingMode = "Legit (Safe)",
    TeleportMethod = "Tween (Meluncur)",
    TweenSpeed = 120,
    AutoCook = false,
    CookDelay = 3,
    SelectedRecipe = { ["Jamur Rebus Kuburan"] = true },
    CookBatchSize = 5,
    AutoPanggang = false,
    PanggangDelay = 1,
    PanggangFullDelay = 3,
    MinPanggangWeight = 30,
    MaxPanggangWeight = 80,
    AutoCutGagak = false,
    HideName = false,
    HideAvatar = false,
    AntiAFK = false,
    AntiPetir = false,
    
    AutoFeedBabi = false,
    SelectedPigFood = "Sate Gagak",
    AutoWashBabi = false,
    AutoHarvestBabi = false,
    AutoUnlockBabi = false,
    BabiDelay = 2,
    SmartHarvestMinPercent = 100,
    SelectedHarvestBabi = {
        ["Babi Imut"] = true,
        ["Babi Bunga"] = true,
        ["Babi Ceplok"] = true,
        ["Babi Boy"] = true,
        ["Babi Jerami"] = true,
        ["Detektif Babi"] = true,
        ["Raja Babi"] = true,
        ["Babi Pita"] = true,
        ["Babi Daun"] = true,
        ["Babi Penyihir"] = true,
        ["Babi Labu"] = true,
        ["Babi Gaming"] = true,
        ["Babi Santa"] = true,
        ["Babi ES"] = true,
        ["Babi Salju"] = true,
        ["Babi Rusa"] = true,
    },
    MaxPakanCapacity = 10,
    PakanFullCooldown = 600,
    
    AutoFeedAyam = false,
    AutoTakeEggAyam = false,
    AutoHatchEggAyam = false,
    AutoTakeChickenAyam = false,
    SelectedTakeAyam = { ["Ayam Kampung"] = true },
    
    AutoFeedSapi = false,
    AutoTakeMilkSapi = false,
    
    HumanizeFarming = true,
    AutoPlantSmall = false,
    UseOwlStaff = false,
    
    AutoWaterSmall = false,
    AutoHarvestSmall = false,
    SelectedSeedSmall = "Bibit Kamboja",

    AutoPlantBig = false,
    AutoWaterBig = false,
    AutoHarvestBig = false,
    SelectedSeedBig = "Bibit Pisang",

    KebunDelay = 1.5,
    PlantDelay = 0.3,
    WaterDelay = 0.7,
    HarvestDelay = 0.3,

    AutoRestock = false,
    RestockDelay = 2,
    SelectedRestockSiang = {},
    SelectedRestockMalam = {},
    
    AutoFillStall = false,
    StallSelectedItems = {},
    StallMaxPerItem = 9999,
    StallPricePerItem = 1,
    StallDelay = 2,
    StallMaxSlots = 9,
    
    AutoPotion = false,
    PotionDelay = 600,
    SelectedPotion = { ["Minyak Jelangkung"] = true },
    
    AutoBuyNormal = false,
    SelectedNormalItems = { ["Bibit Kamboja"] = true },
    NormalBuyDelay = 300,
    NormalBuyQuantity = 120,
    
    AutoBuyAlat = false,
    SelectedAlatItems = { ["Dupa Pemikat"] = true },
    AlatBuyDelay = 5,
    AutoBuyGaib = false,
    SelectedGaibItems = { ["Minyak Jelangkung"] = true },
    GaibBuyDelay = 5,
    AutoGachaPeti = false,
    GachaAmount = 1,
    GachaDelay = 2,
    AutoGachaBabi = false,
    GachaBabiMethod = 1,
    GachaBabiAmount = 1,
    GachaBabiDelay = 2,
    AutoSellBabi = false,
    SelectedSellBabi = { 
        ["Babi Betina Biasa"] = true, 
        ["Babi Jantan Biasa"] = true,
        ["Babi Betina Super"] = false,
        ["Babi Jantan Super"] = false,
        ["Babi Ngepet (<30kg)"] = true 
    },
    MaxSellBabiBatch = 20,
    SellBabiDelay = 2,
    
    AutoTradeBabi = false,
    AutoTradeBabiTarget = "",
    AutoTradeBabiMinWeight = 30,
    SelectedTradeBabi = {
        ["Babi Ngepet"] = true,
        ["Babi Imut"] = true,
        ["Babi Bunga"] = true,
        ["Babi Ceplok"] = true,
        ["Babi Boy"] = true,
        ["Babi Jerami"] = true,
        ["Detektif Babi"] = true,
        ["Raja Babi"] = true,
        ["Babi Pita"] = true,
        ["Babi Daun"] = true,
        ["Babi Penyihir"] = true,
        ["Babi Labu"] = true,
        ["Babi Gaming"] = true,
        ["Babi Santa"] = true,
        ["Babi ES"] = true,
        ["Babi Salju"] = true,
        ["Babi Rusa"] = true,
    },
    AutoTradeBabiReady = true,
    AutoTradeBabiDelay = 5,
    AutoAcceptTrade = false,
    
    AutoTradeAyam = false,
    AutoTradeAyamTarget = "",
    AutoTradeAyamReady = true,
    AutoTradeAyamDelay = 5,
    SelectedTradeAyam = {
        ["Ayam Kampung"] = true,
        ["Ayam Kedu"] = false,
        ["Ayam Pelung"] = false,
        ["Ayam Kate"] = false,
        ["Ayam Cemani"] = false,
        ["Anak Ayam Imut Putih"] = false,
        ["Anak Ayam Imut Kuning"] = false,
        ["Anak Ayam Imut Cokelat"] = false,
        ["Anak Ayam Imut Abu"] = false,
        ["Anak Ayam Imut Hitam"] = false,
        ["Anak Ayam Imut Pink"] = false,
        ["Anak Ayam Belang"] = false,
        ["Anak Ayam Kelinci"] = false,
    },
    
    AutoOlah = false,
    SelectedOlah = "Potong Gagak",
    
    TargetMine = {["BatuBesar"] = true},
    AutoMine = false,
    MineDelay = 0.5,
    MineQuota = 3,
    AutoUseKapak = true,
    AutoUseBeliung = true,
    AutoRepair = false,
    RepairPercent = 20,
    RepairMethod = "Darurat (Koin Saja)",
    
    AutoBalai = false,
    BalaiSelectedItems = {},
    BalaiHarga = 1,
    BalaiMaxBatch = 999,
    BalaiDelay = 2,
    
    AutoClaimQuest = false,
    QuestCheckDelay = 5,
    
    AutoPlantPotKecil = false,
    AutoWaterPotKecil = false,
    AutoHarvestPotKecil = false,
    SelectedSeedPotKecil = "Bibit Kamboja",
    AutoPlantPotBesar = false,
    AutoWaterPotBesar = false,
    AutoHarvestPotBesar = false,
    SelectedSeedPotBesar = "Bibit Pisang",
    
    AutoLeburTungku = false,
    SelectedLeburTungku = "BatuTempaA",
    LeburAmount = 5,
    AutoOlahMeja = false,
    SelectedOlahMeja = "BatuAsah",
    OlahAmount = 40,
    ForgeDelay = 3,
    
    AutoFarmSnowflake = false,
    SnowflakeDelay = 1.2,
    SnowflakePostDelay = 0.4,
    SnowflakePrioritizeRain = false,
    SnowflakeStopOnLimit = true,
    
    AutoMancing = false,
    MancingDelay = 0.8,
    AutoPesanan = false,
    PesananDelay = 600,
    SelectedPesananTier = {
        ["mudah"] = true,
        ["sedang"] = true,
        ["sulit"] = true,
    },
}

local BlacklistedPrompts = {}
local CachedCutPrompt = nil
local RecipeCodeMap = {
    ["Sate Kepiting"] = "SateKepiting", 
    ["Tumis Kamboja"] = "TumisKamboja", 
    ["Jamur Rebus Kuburan"] = "Rebus",
    ["Sate Gagak"] = "Bakar",
    ["Pisang Raja Rebus"] = "PisangRebus",
    ["Babi Guling"] = "BabiGuling",
    ["Kopi Kemenyan"] = "KopiKemenyan",
    ["Soto Jamur Kuburan"] = "SotoKuburan",
    ["Ingkung Ayam Sesajen"] = "IngkungSesajen",
    ["Es Teler Arwah"] = "EsTelerArwah",
    ["Martabak Telur Gagak"] = "MartabakGagak"
}
local GaibCodeMap = {
    ["Minyak Jelangkung"] = "MinyakJelangkung",
    ["Air Kembang"] = "AirKembang",
    ["Kemenyan Perak"] = "KemenyanPerak",
    ["Sandal Angin"] = "SandalAngin",
    ["Arang Keramat"] = "ArangKeramat",
    ["Ramuan Hoki"] = "RamuanHoki",
    ["Coin Pasar Setan"] = "CoinPasarSetan"
}
local AlatCodeMap = {
    ["Gagak"] = "Gagak",
    ["Daun Payung"] = "Payung",
    ["Dupa Pemikat"] = "Pengelaris",
    ["Tongkat Burung Hantu"] = "OwlStaff",
    ["Kapak Kayu"] = "KapakKayu",
    ["Beliung Kayu"] = "BeliungKayu"
}
local OlahCodeMap = {
    ["Potong Gagak"] = "PotongGagak",
    ["Giling Biji Kopi"] = "GilingKopi",
    ["Potong Ayam Kampung"] = "PotongAyamKampung",
    ["Potong Ayam Kedu"] = "PotongAyamKedu",
    ["Potong Ayam Pelung"] = "PotongAyamPelung",
    ["Potong Ayam Kate"] = "PotongAyamKate",
    ["Potong Ayam Cemani"] = "PotongAyamCemani"
}
local OlahMaterialMap = {
    ["PotongGagak"] = "Gagak",
    ["GilingKopi"] = "Kopi",
    ["PotongAyamKampung"] = "AyamKampung",
    ["PotongAyamKedu"] = "AyamKedu",
    ["PotongAyamPelung"] = "AyamPelung",
    ["PotongAyamKate"] = "AyamKate",
    ["PotongAyamCemani"] = "AyamCemani"
}
local function NormalizeItemName(s)
    if not s then return "" end
    s = string.lower(tostring(s))
    s = string.gsub(s, "%[%d+%]", "")
    s = string.gsub(s, "%s*x%s*%d+%s*$", "")
    s = string.gsub(s, "^%s*ambil%s+", "")
    s = string.gsub(s, "^%s*beri%s+", "")
    s = string.gsub(s, "^%s*taruh%s+", "")
    s = string.gsub(s, "^%s*restock%s+", "")
    s = string.gsub(s, "^%s*rak%s+", "")
    s = string.match(s, "^%s*(.-)%s*$") or s
    return s
end

local function IsExactItemMatch(candidate, requiredItem)
    return NormalizeItemName(candidate) == NormalizeItemName(requiredItem)
end

-- Logic Anti Afk
local _antiAfkIdledConn = nil
local function TriggerSafeAntiAFKInput()
    pcall(function()
        VirtualUser:CaptureController()
        VirtualUser:ClickButton2(Vector2.new(0, 0))
    end)
end

local function EnsureIdledHook()
    if _antiAfkIdledConn then return end
    local lp = Players.LocalPlayer
    if lp and lp.Idled then
        _antiAfkIdledConn = lp.Idled:Connect(function()
            if AutomationSettings.AntiAFK then
                TriggerSafeAntiAFKInput()
            end
        end)
    end
end

EnsureIdledHook()

local function AntiAFKPulse()
    local lp = Players.LocalPlayer
    local char = lp.Character
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    local root = char and char:FindFirstChild("HumanoidRootPart")
    if not hum or not root or hum.Health <= 0 then return end

    EnsureIdledHook()

    if hum:GetState() == Enum.HumanoidStateType.Jumping
        or hum:GetState() == Enum.HumanoidStateType.Freefall
        or hum:GetState() == Enum.HumanoidStateType.FallingDown then
        return
    end

    TriggerSafeAntiAFKInput()

    if AutomationSettings.AutoMancing then
        return
    end

    pcall(function()
        local sway = Vector3.new(math.random(-5, 5) / 10, 0, math.random(-5, 5) / 10)
        if sway.Magnitude < 0.1 then sway = Vector3.new(0.1, 0, 0.1) end
        hum:MoveTo(root.Position + sway.Unit * 2)
    end)
end

task.spawn(function()
    while task.wait(45) do
        if AutomationSettings.AntiAFK then
            AntiAFKPulse()
        end
    end
end)

task.spawn(function()
    while task.wait(20) do
        if AutomationSettings.AntiAFK then
            local char = Players.LocalPlayer.Character
            local hum = char and char:FindFirstChildOfClass("Humanoid")
            if hum and hum.Health > 0 then
                if hum:GetState() == Enum.HumanoidStateType.Jumping
                    or hum:GetState() == Enum.HumanoidStateType.Freefall then
                    pcall(function() hum:ChangeState(Enum.HumanoidStateType.Landing) end)
                end
            end
        end
    end
end)

-- Logic Anti Petir
task.spawn(function()
    local petirRemote = GetRemoteByLID("Petir")
    if not petirRemote then return end

    local isTping = false

    petirRemote.OnClientEvent:Connect(function(data)
        if not AutomationSettings.AntiPetir then return end
        if type(data) ~= "table" then return end

        if data.w == true and typeof(data.p) == "Vector3" then
            local strikePos = data.p
            local myChar = Players.LocalPlayer.Character
            local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
            local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")

            if myRoot and myHum and myHum.Health > 0 then
                local dist = (myRoot.Position - strikePos).Magnitude

                if dist <= 80 and not isTping then
                    isTping = true
                    
                    ThrottledNotify("anti_petir_tp", "Anti Petir", "Petir mau turun! Langsung TP ke Kios...", 3)

                    task.spawn(function()
                        local tpRemote = GetRemoteByLID("TeleportGoto")
                        if tpRemote then
                            local ok = pcall(function()
                                if tpRemote:IsA("RemoteFunction") then
                                    tpRemote:InvokeServer("kios")
                                else
                                    tpRemote:FireServer("kios")
                                end
                            end)

                            if ok then
                                task.wait(1)
                                myRoot.AssemblyLinearVelocity = Vector3.zero
                                myRoot.AssemblyAngularVelocity = Vector3.zero
                                myRoot.Anchored = false
                            else
                                ThrottledNotify("anti_petir_fail", "Anti Petir", "Gagal TP ke Kios.", 3)
                            end
                        else
                            ThrottledNotify("anti_petir_noremote", "Anti Petir", "Remote TeleportGoto tidak ditemukan!", 3)
                        end
                        
                        task.wait(3)
                        isTping = false
                    end)
                end
            end
        end
    end)
end)

-- Logic Auto Balai
local function ScanBalaiInventory()
    local items = {}
    local seen = {}
    local containers = { Players.LocalPlayer:FindFirstChild("Backpack"), Players.LocalPlayer.Character }
    for _, c in ipairs(containers) do
        if c then
            for _, item in ipairs(c:GetChildren()) do
                if item:IsA("Tool") then
                    local iid = item:GetAttribute("ItemId")
                    if iid and not seen[iid] then
                        seen[iid] = true
                        table.insert(items, iid)
                    end
                end
            end
        end
    end
    table.sort(items)
    return items
end

local function CountBalaiItem(itemId)
    local count = 0
    local containers = { Players.LocalPlayer:FindFirstChild("Backpack"), Players.LocalPlayer.Character }
    for _, c in ipairs(containers) do
        if c then
            for _, item in ipairs(c:GetChildren()) do
                if item:IsA("Tool") and item:GetAttribute("ItemId") == itemId then
                    count = count + (item:GetAttribute("Count") or 1)
                end
            end
        end
    end
    return count
end

local function SellBalaiItem(itemId, amount, harga)
    local remote = GetRemoteByLID("BalaiAksi")
    if not remote or not remote:IsA("RemoteFunction") then return false end
    local ok = pcall(function()
        remote:InvokeServer("titip", {
            harga = harga,
            barangId = itemId,
            mataUang = "Koin",
            jumlah = amount,
        })
    end)
    return ok
end

local function RunAutoBalai(forceOneShot)
    if not forceOneShot and not AutomationSettings.AutoBalai then return false end
    local sold = false
    for itemId, isSelected in pairs(AutomationSettings.BalaiSelectedItems) do
        if isSelected and (forceOneShot or AutomationSettings.AutoBalai) then
            local count = CountBalaiItem(itemId)
            if count > 0 then
                local amount = math.min(count, AutomationSettings.BalaiMaxBatch or 999)
                if SellBalaiItem(itemId, amount, AutomationSettings.BalaiHarga or 1) then
                    sold = true
                    Window:Notify({ Title = "Auto Balai", Content = "Entrust " .. amount .. " " .. itemId, Duration = 2 })
                end
                task.wait(AutomationSettings.BalaiDelay or 2)
            end
        end
    end
    return sold
end

task.spawn(function()
    while task.wait(1) do
        if AutomationSettings.AutoBalai then
            pcall(function() RunAutoBalai() end)
        end
    end
end)

-- LOGIC: AUTO CLAIM QUEST
_G.L2QuestClaimCooldown = _G.L2QuestClaimCooldown or {}

task.spawn(function()
    while task.wait(AutomationSettings.QuestCheckDelay or 5) do
        if AutomationSettings.AutoClaimQuest then
            local fetchRemote = GetRemoteByLID("QuestFetch")
            local claimRemote = GetRemoteByLID("QuestClaim")

            if fetchRemote and claimRemote then
                local ok, data = pcall(function() return fetchRemote:InvokeServer() end)
                if ok and type(data) == "table" and type(data.quests) == "table" then
                    local now = tick()
                    for _, quest in pairs(data.quests) do
                        if not AutomationSettings.AutoClaimQuest then break end
                        if type(quest) == "table" and quest.id then
                            local progress = tonumber(quest.progress) or 0
                            local target = tonumber(quest.target) or 0
                            local claimed = quest.claimed == true
                            
                            local lastClaim = _G.L2QuestClaimCooldown[quest.id]
                            local onCooldown = lastClaim and (now - lastClaim < 15)
                            
                            if not claimed and target > 0 and progress >= target and not onCooldown then
                                local ok2, res = pcall(function() return claimRemote:InvokeServer(quest.id) end)
                                _G.L2QuestClaimCooldown[quest.id] = now
                                
                                if ok2 and type(res) == "table" and res.ok == true then
                                    ThrottledNotify("quest_ok_" .. quest.id, "Auto Quest", "Claim success: " .. (quest.text or quest.id), 3)
                                end
                                task.wait(0.3)
                            end
                        end
                    end
                end
            end
        end
    end
end)

-- LOGIC: SAFE TELEPORT
local PathfindingService = game:GetService("PathfindingService")

local function SafeTeleport(targetCFrame, isSpecialItem, forceMethod)
    local myChar = Players.LocalPlayer.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")

    if not myRoot then
        return
    end

if myHum then
    pcall(function()
        myHum:SetStateEnabled(
            Enum.HumanoidStateType.Swimming,
            false
        )
    end)
end

local bodyPos = myRoot:FindFirstChild("BodyPosition")
if bodyPos then bodyPos:Destroy() end
local bodyVel = myRoot:FindFirstChild("BodyVelocity")
if bodyVel then bodyVel:Destroy() end

    local targetPos = targetCFrame.Position
    local dist = (myRoot.Position - targetPos).Magnitude
    local activeMethod = forceMethod or AutomationSettings.TeleportMethod

    if isSpecialItem and activeMethod == "Auto Walk (Smart AI)" then
        if dist > 50 then
            activeMethod = "Tween (Meluncur)"
        end
    end

    if activeMethod == "Auto Walk (Smart AI)" then
        myHum.WalkSpeed = 20

        if dist < 40 then
            myHum:MoveTo(targetPos)

            local walkTimeout = tick()

            while
                (myRoot.Position - targetPos).Magnitude > 3
                and tick() - walkTimeout < 4
            do
                if (myRoot.Position - targetPos).Magnitude > 15 then
                    myHum.Jump = true
                end

                task.wait(0.05)
            end

            myRoot.AssemblyLinearVelocity = Vector3.zero

            myRoot.CFrame = CFrame.lookAt(
                myRoot.Position,
                Vector3.new(
                    targetPos.X,
                    myRoot.Position.Y,
                    targetPos.Z
                )
            )

            return
        end

        local path = PathfindingService:CreatePath({
            AgentRadius = 2.0,
            AgentHeight = 5.0,
            AgentCanJump = true,
            WaypointSpacing = 4.0
        })

        local success, _ = pcall(function()
            path:ComputeAsync(
                myRoot.Position,
                targetPos
            )
        end)

        if success and path.Status == Enum.PathStatus.Success then
            for _, wp in ipairs(path:GetWaypoints()) do
                if (myRoot.Position - targetPos).Magnitude <= 4 then
                    break
                end

                if wp.Action == Enum.PathWaypointAction.Jump then
                    myHum.Jump = true
                end

                myHum:MoveTo(wp.Position)

                local timer = 0
                local stuckTimer = 0
                local lastPos = myRoot.Position

                while
                    (myRoot.Position - wp.Position).Magnitude > 4
                    and timer < 2.5
                do
                    task.wait(0.05)
                    timer = timer + 0.05

                    if (myRoot.Position - lastPos).Magnitude < 0.5 then
                        stuckTimer = stuckTimer + 0.05

                        if stuckTimer > 0.5 then
                            myHum.Jump = true
                        end
                    else
                        stuckTimer = 0
                    end

                    lastPos = myRoot.Position
                end
            end
        else
            myHum:MoveTo(targetPos)

            local timer = 0

            while
                (myRoot.Position - targetPos).Magnitude > 4
                and timer < 5
            do
                task.wait(0.1)
                timer = timer + 0.1
            end
        end

        myRoot.AssemblyLinearVelocity = Vector3.zero

        return
    end

    local pijakan = Instance.new("Part")

    pijakan.Name = "L2Hub_Platform"
    pijakan.Size = Vector3.new(15, 2, 15)
    pijakan.Anchored = true
    pijakan.Transparency = 1
    pijakan.CanCollide = true
    pijakan.CFrame = targetCFrame * CFrame.new(0, -3.5, 0)
    pijakan.Parent = workspace

    game:GetService("Debris"):AddItem(pijakan, 3.5)

    local speed = AutomationSettings.TweenSpeed or 120

    if activeMethod == "Fly (Jalur Atas)" then
        if dist < 15 then
            myRoot.CFrame = targetCFrame
        else
            local safeY = math.max(
                myRoot.Position.Y,
                targetCFrame.Position.Y
            ) + 35

            local upPos = CFrame.new(
                myRoot.Position.X,
                safeY,
                myRoot.Position.Z
            )

            local crossPos = CFrame.new(
                targetCFrame.Position.X,
                safeY,
                targetCFrame.Position.Z
            )

            myRoot.Anchored = true

            local t1 = TweenService:Create(
                myRoot,
                TweenInfo.new(
                    (upPos.Position - myRoot.Position).Magnitude / speed,
                    Enum.EasingStyle.Linear
                ),
                {
                    CFrame = upPos
                }
            )

            t1:Play()
            t1.Completed:Wait()

            local t2 = TweenService:Create(
                myRoot,
                TweenInfo.new(
                    (crossPos.Position - upPos.Position).Magnitude / speed,
                    Enum.EasingStyle.Linear
                ),
                {
                    CFrame = crossPos
                }
            )

            t2:Play()
            t2.Completed:Wait()

            local t3 = TweenService:Create(
                myRoot,
                TweenInfo.new(
                    (targetCFrame.Position - crossPos.Position).Magnitude / speed,
                    Enum.EasingStyle.Linear
                ),
                {
                    CFrame = targetCFrame
                }
            )

            t3:Play()
            t3.Completed:Wait()

            task.wait(0.1)

            myRoot.AssemblyLinearVelocity = Vector3.zero
            myRoot.Anchored = false

            pcall(function()
                myHum:ChangeState(Enum.HumanoidStateType.Landing)
            end)
        end

    elseif activeMethod == "Tween (Meluncur)" then
        if dist < 15 then
            myRoot.CFrame = targetCFrame
        else
            local tween = TweenService:Create(
                myRoot,
                TweenInfo.new(
                    dist / speed,
                    Enum.EasingStyle.Sine,
                    Enum.EasingDirection.InOut
                ),
                {
                    CFrame = targetCFrame
                }
            )

            local noclipConn = RunService.Stepped:Connect(function()
                for _, p in ipairs(myChar:GetDescendants()) do
                    if p:IsA("BasePart") then
                        p.CanCollide = false
                    end
                end
            end)

            myRoot.Anchored = true

            tween:Play()
            tween.Completed:Wait()

            if noclipConn then
                noclipConn:Disconnect()
            end

            task.wait(0.1)

            myRoot.AssemblyLinearVelocity = Vector3.zero
            myRoot.Anchored = false

            pcall(function()
                myHum:ChangeState(Enum.HumanoidStateType.Landing)
            end)
        end

    else
        myRoot.CFrame = targetCFrame
    end
end

-- Logic Owl Staff
local _owlSessionActive = false
local _owlLastActivated = 0

local function FindOwlStaffTool()
    local myChar = Players.LocalPlayer.Character
    local backpack = Players.LocalPlayer:FindFirstChild("Backpack")
    local containers = {myChar, backpack}
    for _, c in ipairs(containers) do
        if c then
            for _, t in ipairs(c:GetChildren()) do
                if t:IsA("Tool") then
                    local iid = t:GetAttribute("ItemId")
                    if iid == "OwlStaff" then return t end
                    if string.find(string.lower(t.Name), "owl") or string.find(string.lower(t.Name), "burung hantu") then
                        return t
                    end
                end
            end
        end
    end
    return nil
end

local function EnsureOwlMode()
    if not AutomationSettings.UseOwlStaff then
        _owlSessionActive = false
        return false
    end
    
    local lp = Players.LocalPlayer
    if lp:GetAttribute("OwlMode") or (lp.Character and lp.Character:GetAttribute("OwlMode")) then
        _owlSessionActive = true
        return true
    end

    if _owlSessionActive then return true end

    if tick() - _owlLastActivated < 3 then return false end

    local tool = FindOwlStaffTool()
    if not tool then
        ThrottledNotify("owl_no_tool", "Owl Staff", "Tongkat Burung Hantu tidak ada!", 5)
        return false
    end

    local myChar = lp.Character
    local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
    if not myHum then return false end

    if tool.Parent ~= myChar then
        pcall(function() myHum:EquipTool(tool) end)
        task.wait(0.4)
    end

    pcall(function() tool:Activate() end)
    _owlLastActivated = tick()
    
    local timeout = tick()
    while tick() - timeout < 3 do
        if lp:GetAttribute("OwlMode") or (myChar and myChar:GetAttribute("OwlMode")) then
            break
        end
        task.wait(0.1)
    end

    _owlSessionActive = true
    ThrottledNotify("owl_activated", "Owl Staff", "Transform ke burung hantu!", 3)
    return true
end

local function ResetOwlSession()
    _owlSessionActive = false
    local lp = Players.LocalPlayer
    local myChar = lp.Character
    local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
    
    if myHum then
        pcall(function()
            local tool = myHum:FindFirstChildOfClass("Tool")
            if tool and (tool:GetAttribute("ItemId") == "OwlStaff" or string.find(string.lower(tool.Name), "owl")) then
                tool:Activate()
            end
        end)
    end
end

local function FlyOwlTo(targetPos, isCancelled)
    local myChar = Players.LocalPlayer.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    if not myRoot then return false end

    local cam = workspace.CurrentCamera
    local startTick = tick()
    local stuckTimer = tick()
    local lastPos = myRoot.Position

    pcall(function()
        VirtualInputManager:SendKeyEvent(true, Enum.KeyCode.W, false, game)
    end)

    while tick() - startTick < 15 do
        if isCancelled and isCancelled() then break end
        
        myChar = Players.LocalPlayer.Character
        myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
        if not myRoot then break end

        local dist = (myRoot.Position - targetPos).Magnitude
        if dist <= 8 then break end

        local dir = (targetPos - myRoot.Position).Unit
        local lookPoint = myRoot.Position + (dir * 10) 
        
        cam.CFrame = CFrame.lookAt(myRoot.Position, lookPoint)

        if (myRoot.Position - lastPos).Magnitude < 0.5 then
            if tick() - stuckTimer > 1.5 then
                local upLook = myRoot.Position + (dir * 10) + Vector3.new(0, 15, 0)
                cam.CFrame = CFrame.lookAt(myRoot.Position, upLook)
                task.wait(0.6)
                stuckTimer = tick()
            end
        else
            lastPos = myRoot.Position
            stuckTimer = tick()
        end

        task.wait(0.1)
    end

    pcall(function()
        VirtualInputManager:SendKeyEvent(false, Enum.KeyCode.W, false, game)
    end)

    return true
end

-- Logic Daily Limit
_G.L2DailyLimitReached = _G.L2DailyLimitReached or false
_G.L2DailyLimitResetDate = _G.L2DailyLimitResetDate or ""
_G.L2LimitMarketTeleported = _G.L2LimitMarketTeleported or false

local function GetWIBDate()
    local t = os.date("!*t", os.time() + (7 * 3600))
    return string.format("%04d-%02d-%02d", t.year, t.month, t.day)
end

local function TeleportToMarketOnLimit()
    if _G.L2LimitMarketTeleported then return end
    _G.L2LimitMarketTeleported = true
    task.spawn(function()
        local tpRemote = GetRemoteByLID("TeleportGoto")
        if not tpRemote then
            Window:Notify({Title = "Auto Collect", Content = "TeleportGoto remote not found!", Duration = 4})
            return
        end

        local ok = pcall(function()
            if tpRemote:IsA("RemoteFunction") then
                tpRemote:InvokeServer("kios")
            else
                tpRemote:FireServer("kios")
            end
        end)

        if not ok then
            Window:Notify({Title = "Auto Collect", Content = "Failed to TP to Kios.", Duration = 4})
            return
        end

        task.wait(1.5)

        local myChar = Players.LocalPlayer.Character
        local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
        if myRoot then
            myRoot.AssemblyLinearVelocity = Vector3.zero
            myRoot.AssemblyAngularVelocity = Vector3.zero
            myRoot.Anchored = false
        end
    end)
end

task.spawn(function()
    while task.wait(2) do
        if _G.L2DailyLimitReached then
            local todayWIB = GetWIBDate()
            if _G.L2DailyLimitResetDate ~= "" and _G.L2DailyLimitResetDate ~= todayWIB then
                _G.L2DailyLimitReached = false
                _G.L2DailyLimitResetDate = ""
                _G.L2LimitMarketTeleported = false
                Window:Notify({Title = "Auto Collect", Content = "Daily limit reset (00:00 WIB). Farming resumed!", Duration = 6})
            end
            continue
        end

        local pGui = Players.LocalPlayer:FindFirstChild("PlayerGui")
        if not pGui then continue end

        for _, desc in ipairs(pGui:GetDescendants()) do
            if desc:IsA("TextLabel") and desc.Visible and desc.Text ~= "" then
                local txt = string.lower(desc.Text)
                if string.find(txt, "batas memungut", 1, true) and string.find(txt, "tercapai", 1, true) then
                    _G.L2DailyLimitReached = true
                    _G.L2DailyLimitResetDate = GetWIBDate()
                    Window:Notify({
                        Title = "Auto Collect",
                        Content = "Daily limit reached! Stop potion + farming, TP to Market.",
                        Duration = 6
                    })
                    TeleportToMarketOnLimit()
                    break
                end
            end
        end
    end
end)

-- LOGIC: AUTO POTION AUTO-BUY HELPERS
_G.L2PotionBuying = false

local AutoBuyPotionCodes = {
    ["MinyakJelangkung"] = true,
}

local function FindPotionTool(serverCode)
    if not serverCode or serverCode == "" then return nil end
    local containers = { Players.LocalPlayer:FindFirstChild("Backpack"), Players.LocalPlayer.Character }
    local cleanCode = string.lower(string.gsub(serverCode, "%s+", ""))

    for _, cont in ipairs(containers) do
        if cont then
            for _, item in ipairs(cont:GetChildren()) do
                if item:IsA("Tool") then
                    if item.Name == serverCode then return item end

                    local itemIdAttr = item:GetAttribute("ItemId")
                    if itemIdAttr and tostring(itemIdAttr) == serverCode then return item end

                    local cleanName = string.lower(string.gsub(item.Name, "%s+", ""))
                    cleanName = string.gsub(cleanName, "%(%d+%)", "")
                    cleanName = string.gsub(cleanName, "%[%d+%]", "")
                    cleanName = string.gsub(cleanName, "%s*x%s*%d+", "")
                    cleanName = string.match(cleanName, "^%s*(.-)%s*$") or cleanName

                    if cleanName == cleanCode then return item end
                    if string.find(cleanName, cleanCode, 1, true) then return item end
                end
            end
        end
    end
    return nil
end

local function HasPotionInInventory(serverCode)
    return FindPotionTool(serverCode) ~= nil
end

local function BuyPotionFromMysterious(serverCode)
    local gaibBuyRemote = GetRemoteByLID("GaibBuy")
    if not gaibBuyRemote or not gaibBuyRemote:IsA("RemoteFunction") then
        return false, "remote tidak ada"
    end

    local myChar = Players.LocalPlayer.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
    if not myRoot or not myHum then return false, "char belum spawn" end

    local npcGaib = workspace:FindFirstChild("NpcMisterius", true)
    if not npcGaib or not npcGaib:IsA("BasePart") then
        return false, "NPC tidak ditemukan"
    end

    local dist = (myRoot.Position - npcGaib.Position).Magnitude
    if dist > 15 then
        SafeTeleport(npcGaib.CFrame * CFrame.new(0, 3, 3))
        myRoot.AssemblyLinearVelocity = Vector3.zero
        task.wait(0.5)
    end

    local ok, res = pcall(function()
        return gaibBuyRemote:InvokeServer(serverCode)
    end)

    if not ok then return false, "invoke error" end

    if type(res) == "table" then
        if res.ok == false then
            return false, tostring(res.sebab or res.reason or res.pesan or "gagal")
        end
    end
    return true
end

-- Logic Auto Potion
local lastPotionTick = 0
_G.L2AirKembangNotifCooldown = _G.L2AirKembangNotifCooldown or 0

task.spawn(function()
    while task.wait(1) do
        if _G.L2DailyLimitReached then
            lastPotionTick = 0
        elseif AutomationSettings.AutoPotion then
            local now = tick()
            if now - lastPotionTick >= (AutomationSettings.PotionDelay or 600) then
                lastPotionTick = now

                local gaibRemote = GetRemoteByLID("GaibUse")
                local myChar = Players.LocalPlayer.Character
                local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
                local backpack = Players.LocalPlayer:FindFirstChild("Backpack")

                if gaibRemote and gaibRemote:IsA("RemoteFunction") and myHum then
                    for potionUI, isSelected in pairs(AutomationSettings.SelectedPotion) do
                        if not AutomationSettings.AutoPotion then break end
                        if not isSelected then continue end

                        local serverCode = GaibCodeMap[potionUI] or string.gsub(potionUI, "%s+", "")

local function isNightTime()
    local ct = game:GetService("Lighting").ClockTime
    return (ct >= 18 or ct <= 6)
end

if serverCode == "AirKembang" then
    if not isNightTime() then
        continue
    end
    if not HasPotionInInventory(serverCode) then
        local nowCheck = tick()
        if nowCheck - _G.L2AirKembangNotifCooldown > 60 then
            _G.L2AirKembangNotifCooldown = nowCheck
            ThrottledNotify("airkembang_empty", "Auto Potion", "Air Kembang habis! (x2 EXP malam ini terlewat)", 4)
        end
        continue
    end
end

if not HasPotionInInventory(serverCode) then
    if AutoBuyPotionCodes[serverCode] then
        _G.L2PotionBuying = true
        ThrottledNotify("potion_empty_" .. serverCode, "Auto Potion", potionUI .. " habis, beli di Toko Misteri...", 4)

        local buyOk, buyErr = BuyPotionFromMysterious(serverCode)
        _G.L2PotionBuying = false

        if buyOk then
            ThrottledNotify("potion_bought_" .. serverCode, "Auto Potion", "Berhasil beli " .. potionUI, 3)
            task.wait(0.8)
        else
            local errLow = string.lower(tostring(buyErr))
            if string.find(errLow, "koin") or string.find(errLow, "coin") or string.find(errLow, "cukup") or string.find(errLow, "saldo") then
                ThrottledNotify("potion_nocoin_" .. serverCode, "Auto Potion", "Coin tidak cukup untuk " .. potionUI .. " — skip", 6)
            else
                ThrottledNotify("potion_buyfail_" .. serverCode, "Auto Potion", "Gagal beli " .. potionUI .. ": " .. tostring(buyErr), 5)
            end
            continue
        end
    else
        continue
    end
end

local potionTool = FindPotionTool(serverCode)
if potionTool then
    pcall(function() myHum:EquipTool(potionTool) end)
    task.wait(0.3)
end

task.spawn(function()
    pcall(function() gaibRemote:InvokeServer(serverCode) end)
end)

if serverCode == "AirKembang" then
    ThrottledNotify("airkembang_used", "Auto Potion", "Air Kembang dipakai — x2 EXP aktif!", 4)
end

task.wait(0.5)
pcall(function() myHum:UnequipTools() end)
task.wait(0.8)
                    end
                end
            end
        else
            lastPotionTick = 0
        end
    end
end)

-- Logic Auto Collect
AutomationSettings.HumanizeBreakDelay = AutomationSettings.HumanizeBreakDelay or 15 
local collectCounter = 0
local sessionCounts = {}
local lastFindTime = tick()

_G.L2CollectStats = _G.L2CollectStats or {
    Total   = 0,
    PerItem = {},
}

local function RunAutoCollect()
    if _G.L2DailyLimitReached then return false end
    if _G.L2PotionBuying then return false end
    local spawnFolder = workspace:FindFirstChild("SpawnBahan")
    if not spawnFolder then return false end
    
    local myChar = Players.LocalPlayer.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
    
    if not (myRoot and myHum and myHum.Health > 0) then return false end
    
    local now = tick()
    local allItemsMode = AutomationSettings.SelectedItems["All Items"]
    local availableTypes = {"Melati", "Gagak", "Kemenyan", "Dupa", "KepitingSungai", "JamurKuburan"}
    local targets = {}
    
    for _, v in ipairs(availableTypes) do
        if allItemsMode or AutomationSettings.SelectedItems[v] then table.insert(targets, v) end
    end

    local needReset = true
    for _, v in ipairs(targets) do
        if (sessionCounts[v] or 0) < (AutomationSettings.MaxCollectPerItem or 10) then
            needReset = false break
        end
    end

    if needReset then
        sessionCounts = {}
        return false
    end

    local closestDist = math.huge 
    local targetPrompt, targetPart, foundItemId = nil, nil, nil
    
    for _, item in ipairs(spawnFolder:GetChildren()) do
        local itemId = item:GetAttribute("ItemId") or string.gsub(item.Name, "Spawn_", "")
        local isSelected = allItemsMode or AutomationSettings.SelectedItems[itemId]
        
        if isSelected then
            local currentAmt = sessionCounts[itemId] or 0
            if currentAmt < (AutomationSettings.MaxCollectPerItem or 10) then
                local prompt = item:FindFirstChildWhichIsA("ProximityPrompt", true)
                if prompt and prompt.Enabled and (not BlacklistedPrompts[prompt] or (now - BlacklistedPrompts[prompt] > 8)) then
                    local part = prompt.Parent
                    if part and part:IsA("BasePart") then
                        local dist = (myRoot.Position - part.Position).Magnitude
                        if dist < closestDist then
                            closestDist = dist
                            targetPrompt = prompt
                            targetPart = part
                            foundItemId = itemId
                        end
                    end
                end
            end
        end
    end
    
    if targetPrompt and targetPart then
        lastFindTime = tick()
        BlacklistedPrompts[targetPrompt] = now
        
        local offsetX, offsetZ = 0, 0
        if AutomationSettings.HumanizeFarming then
            offsetX = math.random(-10, 10) / 10 
            offsetZ = math.random(-10, 10) / 10
        end
        
        local targetPos
        if string.find(string.lower(foundItemId), "kepiting") then
            targetPos = Vector3.new(targetPart.Position.X + offsetX, targetPart.Position.Y + 1.5, targetPart.Position.Z + offsetZ)
        else
            local rayOrigin = targetPart.Position + Vector3.new(offsetX, 50, offsetZ)
            local rayParams = RaycastParams.new()
            rayParams.FilterDescendantsInstances = {myChar, spawnFolder}
            rayParams.FilterType = Enum.RaycastFilterType.Exclude
            rayParams.IgnoreWater = true
            
            local hit = workspace:Raycast(rayOrigin, Vector3.new(0, -100, 0), rayParams)
            local groundY = hit and hit.Position.Y or targetPart.Position.Y
            
            targetPos = Vector3.new(targetPart.Position.X + offsetX, groundY + 3.5, targetPart.Position.Z + offsetZ)
        end

local isSpecialItem = (string.find(string.lower(foundItemId), "dupa") or string.find(string.lower(foundItemId), "kemenyan"))

local useOwl = AutomationSettings.UseOwlStaff and EnsureOwlMode()

if useOwl then
    FlyOwlTo(targetPos, function() return not AutomationSettings.UseOwlStaff end)
    myRoot.AssemblyLinearVelocity = Vector3.zero
    task.wait(0.5)
    
    local finalDist = (myRoot.Position - targetPos).Magnitude
    if finalDist > 15 then
        myHum:MoveTo(targetPos)
        task.wait(0.5)
    end
else
    SafeTeleport(CFrame.new(targetPos), isSpecialItem)
    myRoot.AssemblyLinearVelocity = Vector3.zero
    if AutomationSettings.TeleportMethod ~= "Auto Walk (Smart AI)" then task.wait(0.3) end
end
        
        local lookTarget = Vector3.new(targetPart.Position.X, myRoot.Position.Y, targetPart.Position.Z)
        if (myRoot.Position - lookTarget).Magnitude > 0.05 then
            myRoot.CFrame = CFrame.lookAt(myRoot.Position, lookTarget)
        end

        if AutomationSettings.TeleportMethod ~= "Auto Walk (Smart AI)" or useOwl then task.wait(0.3) else task.wait(0.1) end

        local oldLOS = targetPrompt.RequiresLineOfSight
        local oldDist = targetPrompt.MaxActivationDistance
        local holdTime = (targetPrompt.HoldDuration and targetPrompt.HoldDuration > 0) and targetPrompt.HoldDuration or 1.2
        
        targetPrompt.RequiresLineOfSight = false
        if AutomationSettings.FarmingMode == "Risk (Fast/Ban Risk)" then
            targetPrompt.MaxActivationDistance = math.max(oldDist or 10, 50)
        else
            targetPrompt.MaxActivationDistance = math.max(oldDist or 10, 20)
        end
        task.wait(0.1)

        local collectTimeout = tick()
        while targetPart and targetPart.Parent and targetPrompt and targetPrompt.Enabled do
            if tick() - collectTimeout > 6 then break end                          
            
            if AutomationSettings.FarmingMode == "Legit (Safe)" then
                pcall(function() targetPrompt:InputHoldBegin() end)
                task.wait(holdTime + 0.8) 
                pcall(function() targetPrompt:InputHoldEnd() end)
                task.wait(AutomationSettings.PostCollectDelay) 
            else
                pcall(function() targetPrompt:InputHoldBegin() end)
                if fireproximityprompt then pcall(function() fireproximityprompt(targetPrompt) end) end
                task.wait(0.1)
                pcall(function() targetPrompt:InputHoldEnd() end)
                task.wait(AutomationSettings.PostCollectDelay)
            end
            if targetPart:IsA("BasePart") and targetPart.Transparency >= 1 then break end
        end
        
        pcall(function() targetPrompt.RequiresLineOfSight = oldLOS targetPrompt.MaxActivationDistance = oldDist end)
     
        myRoot.AssemblyLinearVelocity = Vector3.zero
        myRoot.AssemblyAngularVelocity = Vector3.zero
        myRoot.Anchored = false
        pcall(function() myHum:ChangeState(Enum.HumanoidStateType.Landing) end)
        
        sessionCounts[foundItemId] = (sessionCounts[foundItemId] or 0) + 1
        _G.L2CollectStats.Total = (_G.L2CollectStats.Total or 0) + 1
        _G.L2CollectStats.PerItem[foundItemId] = (_G.L2CollectStats.PerItem[foundItemId] or 0) + 1
        
        if AutomationSettings.HumanizeFarming then
            collectCounter = collectCounter + 1
            if collectCounter >= math.random(30, 55) then
                local breakTime = AutomationSettings.HumanizeBreakDelay or 15
                Window:Notify({Title = "Anti-Ban", Content = "Simulating human break ("..breakTime.."s)...", Duration = 3})
                task.wait(breakTime)
                collectCounter = 0
            end
        end
        
        task.wait(AutomationSettings.CollectDelay or 1.8)
        return true
    else
        if tick() - lastFindTime > 5 then sessionCounts = {} lastFindTime = tick() end
        return false
    end
end

--Logic Event Natal
_G.L2SnowflakeStats = _G.L2SnowflakeStats or {
    Collected = 0,
    DailyLimitReached = false,
}

local _natalStateCache = {}
local _natalAmbilRemote = nil
local _natalSpawnEntries = {}
local _natalClaimedCooldown = {}

local function GetNatalAmbilRemote()
    if _natalAmbilRemote and _natalAmbilRemote.Parent then
        return _natalAmbilRemote
    end
    local found = GetRemoteByLID("NatalAmbil")
    if found then
        _natalAmbilRemote = found
        return _natalAmbilRemote
    end
    return nil
end

task.spawn(function()
    local saljuRemote = nil
    for _ = 1, 60 do
        saljuRemote = GetRemoteByLID("NatalSalju")
        if saljuRemote then break end
        task.wait(1)
    end
    if saljuRemote and saljuRemote:IsA("RemoteEvent") then
        saljuRemote.OnClientEvent:Connect(function(payload)
            if type(payload) ~= "table" then return end
            if payload.bersih then
                _natalSpawnEntries = {}
            end
            if type(payload.hapus) == "number" then
                _natalSpawnEntries[payload.hapus] = nil
            end
            if type(payload.tambah) == "table" and type(payload.tambah.id) == "number" and typeof(payload.tambah.pos) == "Vector3" then
                _natalSpawnEntries[payload.tambah.id] = {
                    id = payload.tambah.id,
                    pos = payload.tambah.pos,
                    hujan = payload.tambah.hujan == true,
                    spawnedAt = os.clock(),
                }
            end
        end)
    end
end)

task.spawn(function()
    local stateRemote = nil
    for _ = 1, 60 do
        stateRemote = GetRemoteByLID("NatalState")
        if stateRemote then break end
        task.wait(1)
    end
    if stateRemote and stateRemote:IsA("RemoteEvent") then
        stateRemote.OnClientEvent:Connect(function(payload)
            if type(payload) == "table" then
                for k, v in pairs(payload) do
                    _natalStateCache[k] = v
                end
                local dapat = tonumber(_natalStateCache.dapat) or 0
                local batas = tonumber(_natalStateCache.batas) or 0
                if batas > 0 and dapat >= batas then
                    _G.L2SnowflakeStats.DailyLimitReached = true
                elseif batas > 0 and dapat < batas then
                    _G.L2SnowflakeStats.DailyLimitReached = false
                end
            end
        end)
    end
end)

local function GetSnowflakeInstancePos(inst)
    if not inst or not inst.Parent then return nil end
    if inst:IsA("BasePart") then
        if inst.Transparency >= 0.98 then return nil end
        return inst.Position
    end
    if inst:IsA("Model") then
        local iceMesh = inst:FindFirstChild("Snowflake_Ice")
        if iceMesh and iceMesh:IsA("BasePart") and iceMesh.Transparency < 0.98 then
            return iceMesh.Position
        end
        local part = inst.PrimaryPart or inst:FindFirstChildWhichIsA("BasePart", true)
        if part and part.Transparency < 0.98 then
            local ok, cf = pcall(function() return inst:GetPivot() end)
            if ok and cf then
                return cf.Position
            end
            return part.Position
        end
    end
    return nil
end

local function MatchSnowflakeId(pos, attrId, fallbackName)
    local nowClock = os.clock()
    if type(attrId) == "number" then
        return attrId
    end
    local numName = tonumber(fallbackName) or tonumber(string.match(tostring(fallbackName or ""), "^(%d+)$"))
    if numName then
        return numName
    end

    local closestId = nil
    local closestDist = 12
    for idNum, entry in pairs(_natalSpawnEntries) do
        if type(idNum) == "number" and typeof(entry.pos) == "Vector3" then
            local cd = _natalClaimedCooldown[idNum]
            if not cd or (nowClock - cd > 2) then
                local d = (entry.pos - pos).Magnitude
                if d < closestDist then
                    closestDist = d
                    closestId = idNum
                end
            end
        end
    end
    if closestId then
        return closestId
    end

    for idNum, entry in pairs(_natalSpawnEntries) do
        if type(idNum) == "number" then
            local cd = _natalClaimedCooldown[idNum]
            if not cd or (nowClock - cd > 2) then
                return idNum
            end
        end
    end

    return nil
end

local function RunAutoSnowflake()
    if not AutomationSettings.AutoFarmSnowflake then return false end
    if AutomationSettings.SnowflakeStopOnLimit and _G.L2SnowflakeStats.DailyLimitReached then
        return false
    end

    local myChar = Players.LocalPlayer.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
    if not (myRoot and myHum and myHum.Health > 0) then return false end

    local folder = workspace:FindFirstChild("KepinganSaljuSaya")
    if not folder then return false end

    local ambilRemote = GetNatalAmbilRemote()
    if not ambilRemote then return false end

    local bestId = nil
    local bestPos = nil
    local bestScore = math.huge
    local nowClock = os.clock()

    for _, child in ipairs(folder:GetChildren()) do
        if child.Name ~= "SaljuKamera" and (child:IsA("Model") or child:IsA("BasePart")) then
            local pos = GetSnowflakeInstancePos(child)
            if pos then
                local idNum = MatchSnowflakeId(pos, child:GetAttribute("Id") or child:GetAttribute("id"), child.Name)
                if idNum then
                    local cd = _natalClaimedCooldown[idNum]
                    if not cd or (nowClock - cd > 2) then
                        local dist = (myRoot.Position - pos).Magnitude
                        local entry = _natalSpawnEntries[idNum]
                        local isRain = (child:GetAttribute("Hujan") == true) or (entry and entry.hujan == true)
                        local score = dist
                        if AutomationSettings.SnowflakePrioritizeRain and isRain then
                            score = score - 500
                        end
                        if score < bestScore then
                            bestScore = score
                            bestId = idNum
                            bestPos = pos
                        end
                    end
                end
            end
        end
    end

    if not bestId or not bestPos then
        return false
    end

    _natalClaimedCooldown[bestId] = nowClock

    local offsetX, offsetZ = 0, 0
    if AutomationSettings.HumanizeFarming then
        offsetX = math.random(-6, 6) / 10
        offsetZ = math.random(-6, 6) / 10
    end

    local targetPos = Vector3.new(bestPos.X + offsetX, bestPos.Y + 1.5, bestPos.Z + offsetZ)
    local distToTarget = (myRoot.Position - targetPos).Magnitude

    if distToTarget > 3.5 then
        SafeTeleport(CFrame.new(targetPos), false)
        myRoot.AssemblyLinearVelocity = Vector3.zero
        if AutomationSettings.TeleportMethod ~= "Auto Walk (Smart AI)" then
            task.wait(0.2)
        end
    end

    local lookPos = Vector3.new(bestPos.X, myRoot.Position.Y, bestPos.Z)
    if (myRoot.Position - lookPos).Magnitude > 0.05 then
        myRoot.CFrame = CFrame.lookAt(myRoot.Position, lookPos)
    end

    if ambilRemote:IsA("RemoteEvent") then
        pcall(function()
            ambilRemote:FireServer(bestId)
        end)
    elseif ambilRemote:IsA("RemoteFunction") then
        pcall(function()
            ambilRemote:InvokeServer(bestId)
        end)
    end

    if AutomationSettings.FarmingMode == "Legit (Safe)" then
        task.wait(math.max(0.25, AutomationSettings.SnowflakePostDelay or 0.4))
    else
        task.wait(0.1)
    end

    _G.L2SnowflakeStats.Collected = (_G.L2SnowflakeStats.Collected or 0) + 1
    task.wait(AutomationSettings.SnowflakeDelay or 1.2)
    return true
end

local TasAccess = { Klien = nil, Tried = false }

function TasAccess.GetKlien()
    if TasAccess.Klien then return TasAccess.Klien end
    if TasAccess.Tried then return nil end
    TasAccess.Tried = true
    local ok, res = pcall(function()
        local bersama = ReplicatedStorage:FindFirstChild("Bersama") or ReplicatedStorage:WaitForChild("Bersama", 5)
        local mod = bersama and (bersama:FindFirstChild("TasKlien") or bersama:WaitForChild("TasKlien", 5))
        return mod and require(mod)
    end)
    if ok and type(res) == "table" then
        TasAccess.Klien = res
    end
    return TasAccess.Klien
end

function TasAccess.Count(key)
    local klien = TasAccess.GetKlien()
    if not klien or type(klien.Jumlah) ~= "function" then return 0 end
    local ok, n = pcall(klien.Jumlah, key)
    if not ok then return 0 end
    return tonumber(n) or 0
end

function TasAccess.ListPigs()
    local klien = TasAccess.GetKlien()
    if not klien or type(klien.Ternak) ~= "function" then return {} end
    local total = 0
    if type(klien.JumlahTernak) == "function" then
        local okT, n = pcall(klien.JumlahTernak)
        if okT then total = tonumber(n) or 0 end
    end
    local list = {}
    local start = 1
    local pages = 0
    while start <= total and pages < 20 do
        pages = pages + 1
        local page = klien.Ternak(start, 100)
        if type(page) ~= "table" or type(page.daftar) ~= "table" or #page.daftar == 0 then break end
        for _, rec in ipairs(page.daftar) do
            table.insert(list, rec)
        end
        start = start + 100
    end
    return list
end

function TasAccess.PickPig(minW, maxW)
    for _, rec in ipairs(TasAccess.ListPigs()) do
        local nameLow = string.lower(tostring(rec.nama or ""))
        local ikonLow = string.lower(tostring(rec.ikon or ""))
        local isNgepet = string.find(nameLow, "babi ngepet", 1, true) ~= nil or string.find(ikonLow, "ngepet", 1, true) ~= nil
        if isNgepet and rec.id ~= nil then
            local w = tonumber(rec.berat) or tonumber(string.match(nameLow, "(%d+)%s*kg")) or 0
            if w >= minW and w <= maxW then
                return rec
            end
        end
    end
    return nil
end

function TasAccess.PegangPig(id)
    local key = "babi:" .. tostring(id)
    local klien = TasAccess.GetKlien()
    local held = false
    if _G.TasHotbar and type(_G.TasHotbar.Pegang) == "function" then
        local okH, resH = pcall(_G.TasHotbar.Pegang, key)
        held = okH and resH == true
    end
    if not held and klien and type(klien.Pegang) == "function" then
        local okK, resK = pcall(klien.Pegang, key)
        held = okK and resK == true
    end
    local t0 = os.clock()
    while os.clock() - t0 < 1.5 do
        local containers = { Players.LocalPlayer.Character, Players.LocalPlayer:FindFirstChild("Backpack") }
        for _, c in ipairs(containers) do
            if c then
                for _, t in ipairs(c:GetChildren()) do
                    if t:IsA("Tool") and tostring(t:GetAttribute("idBabi")) == tostring(id) then
                        return t
                    end
                end
            end
        end
        task.wait(0.1)
    end
    return nil
end

-- LOGIC: AUTO PENGOLAHAN
_G.L2OlahState = _G.L2OlahState or { total = 0, selesai = 0, remaining = 0 }
_G.L2OlahMaxBatch = 100

task.spawn(function()
    local stateRemote = GetRemoteByLID("OlahState")
    if not stateRemote then return end
    stateRemote.OnClientEvent:Connect(function(arg1, arg2)
        if type(arg1) == "table" then
            _G.L2OlahState = arg1
        elseif arg1 == nil then
            _G.L2OlahState = { total = 0, selesai = 0, remaining = 0 }
        end
        if type(arg2) == "number" and arg2 > 0 then _G.L2OlahMaxBatch = arg2 end
    end)
end)

local function CountOlahMaterial(materialName)
    local count = 0
    local containers = { Players.LocalPlayer:FindFirstChild("Backpack"), Players.LocalPlayer.Character }
    local targetLow = string.lower(materialName)
    for _, c in ipairs(containers) do
        if c then
            for _, t in ipairs(c:GetChildren()) do
                if t:IsA("Tool") then
                    local iid = t:GetAttribute("ItemId")
                    local lokS = t:GetAttribute("LokSumber")
                    local nameLow = string.lower(t.Name)
                    local match = false
                    if iid and string.lower(tostring(iid)) == targetLow then match = true end
                    if not match and lokS and string.lower(tostring(lokS)) == targetLow then match = true end
                    if not match and nameLow == targetLow then match = true end
                    if match then
                        count = count + (t:GetAttribute("Count") or 1)
                    end
                end
            end
        end
    end
    if count <= 0 then
        count = TasAccess.Count("item:" .. tostring(materialName))
    end
    return count
end

task.spawn(function()
    while true do
        if not AutomationSettings.AutoOlah then
            task.wait(1)
            continue
        end

        local state = _G.L2OlahState or {}
        local total = tonumber(state.total) or 0
        local selesai = tonumber(state.selesai) or 0
        local remaining = tonumber(state.remaining) or 0
        local isBusy = (total > 0) and (selesai < total) and (remaining > 0.1)

        if isBusy then
            task.wait(1)
            continue
        end

        local selectedUI = AutomationSettings.SelectedOlah
        local serverItemCode = OlahCodeMap[selectedUI] or selectedUI
        local materialName = OlahMaterialMap[serverItemCode] or serverItemCode
        local available = CountOlahMaterial(materialName)
        local amount = math.min(available, _G.L2OlahMaxBatch or 100)

        if amount <= 0 then
            ThrottledNotify("olah_empty_" .. serverItemCode, "Auto Pengolahan",
                "Bahan " .. materialName .. " kosong", 10)
            task.wait(5)
            continue
        end

        local olahRemote = GetRemoteByLID("OlahMulai")
        if olahRemote and olahRemote:IsA("RemoteFunction") then
            local ok = pcall(function() return olahRemote:InvokeServer(serverItemCode, amount) end)
            if ok then
                Window:Notify({Title="Auto Pengolahan", Content="Kirim "..amount.."x "..materialName, Duration=3})
            end
        end

        task.wait(3)
    end
end)

-- LOGIC: AUTO COOK
local currentRecipeIndex = 1
local currentCookCount = 0

task.spawn(function()
    while task.wait(AutomationSettings.CookDelay) do
        if AutomationSettings.AutoCook then
            local cookRemote = GetRemoteByLID("CookStove")
            local queuePoll = GetRemoteByLID("CookQueuePoll")
            
            if cookRemote and queuePoll and cookRemote:IsA("RemoteFunction") then
                pcall(function()
                    local activeRecipes = {}
                    for recipeName, isSelected in pairs(AutomationSettings.SelectedRecipe) do
                        if isSelected then
                            table.insert(activeRecipes, recipeName)
                        end
                    end
                    
                    if #activeRecipes > 0 then
                        if currentRecipeIndex > #activeRecipes then
                            currentRecipeIndex = 1
                            currentCookCount = 0
                        end
                        
                        local queueData = queuePoll:InvokeServer()
                        local queueLength = 0
                        
                        if type(queueData) == "table" then
                            queueLength = #queueData
                        elseif type(queueData) == "number" then
                            queueLength = queueData
                        end

                        if queueLength < 8 then
                            local targetRecipe = activeRecipes[currentRecipeIndex]
                            local serverRecipeCode = RecipeCodeMap[targetRecipe] or targetRecipe
                            
                            local cookRes = cookRemote:InvokeServer(serverRecipeCode)
                            if cookRes == false or type(cookRes) == "string" then
                                ThrottledNotify("cook_res_" .. serverRecipeCode, "Auto Cook", tostring(serverRecipeCode) .. ": " .. tostring(cookRes), 4)
                            end
                            
                            currentCookCount = currentCookCount + 1
                            
                            if currentCookCount >= (AutomationSettings.CookBatchSize or 5) then
                                currentCookCount = 0
                                currentRecipeIndex = currentRecipeIndex + 1
                                if currentRecipeIndex > #activeRecipes then
                                    currentRecipeIndex = 1
                                end
                            end
                        end
                    end
                end)
            end
        end
    end
end)

-- LOGIC: AUTO PANGGANG BABI
task.spawn(function()
    while task.wait(AutomationSettings.PanggangDelay) do
        if AutomationSettings.AutoPanggang then
            local myChar = Players.LocalPlayer.Character
            local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
            local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
            if not myRoot or not myHum then continue end

            local myName = string.lower(Players.LocalPlayer.Name)
            local myDisplay = string.lower(Players.LocalPlayer.DisplayName)

            local kiosAktif = workspace:FindFirstChild("KiosAktif")
            local myKios = nil
            if kiosAktif then
                for _, kios in ipairs(kiosAktif:GetChildren()) do
                    local kName = string.lower(kios.Name)
                    if string.find(kName, myName) or string.find(kName, myDisplay) then
                        myKios = kios
                        break
                    end
                end
            end

            local panggangAtt = myKios and myKios:FindFirstChild("pPangang", true)
            if not panggangAtt then continue end

            local pemangang = myKios:FindFirstChild("Pemangang", true)
            local babiGuling = pemangang and pemangang:FindFirstChild("BabiGuling")
            local isMemanggang = false
            if pemangang then isMemanggang = pemangang:GetAttribute("Memanggang") == true end
            if babiGuling and babiGuling:GetAttribute("Memanggang") == true then isMemanggang = true end

            local panggangPrompt = panggangAtt:FindFirstChildWhichIsA("ProximityPrompt")
            if not panggangPrompt or not panggangPrompt.Enabled then continue end

            local backpack = Players.LocalPlayer:FindFirstChild("Backpack")
            local pigTool = nil
            local beratBabi = 0

            local function getPigFrom(parent)
                if not parent then return nil end
                for _, item in ipairs(parent:GetChildren()) do
                    if item:IsA("Tool") and string.find(string.lower(item.Name), "babi ngepet") then
                        local match = string.match(string.lower(item.Name), "(%d+)%s*kg")
                        local weight = 0
                        if match then weight = tonumber(match) end

                        if weight >= (AutomationSettings.MinPanggangWeight or 30) and weight <= (AutomationSettings.MaxPanggangWeight or 80) then
                            beratBabi = weight
                            return item
                        end
                    end
                end
                return nil
            end

            pigTool = getPigFrom(myChar) or getPigFrom(backpack)

            if not pigTool then
                local rec = TasAccess.PickPig(AutomationSettings.MinPanggangWeight or 30, AutomationSettings.MaxPanggangWeight or 80)
                if rec then
                    beratBabi = tonumber(rec.berat) or 0
                    pigTool = TasAccess.PegangPig(rec.id)
                end
            end

            if pigTool then
                local panggangWorldPos = panggangAtt.WorldPosition
local targetPos = panggangWorldPos + Vector3.new(0, 3, 0)
local dist = (myRoot.Position - targetPos).Magnitude

local kiosAnchor = myKios.PrimaryPart or myKios:FindFirstChildWhichIsA("BasePart", true)
local distToKios = kiosAnchor and (myRoot.Position - kiosAnchor.Position).Magnitude or 0
local TP_THRESHOLD = 50

if dist > TP_THRESHOLD and kiosAnchor and distToKios > TP_THRESHOLD then
    SafeTeleport(kiosAnchor.CFrame * CFrame.new(0, 5, 0))
    myRoot.AssemblyLinearVelocity = Vector3.zero
    task.wait(0.5)
end

if (myRoot.Position - targetPos).Magnitude > 5 then
    myHum.WalkSpeed = 20
    local path = game:GetService("PathfindingService"):CreatePath({
        AgentRadius = 2.0, AgentHeight = 5.0, AgentCanJump = true, WaypointSpacing = 4
    })
    local success, _ = pcall(function() path:ComputeAsync(myRoot.Position, targetPos) end)
    if success and path.Status == Enum.PathStatus.Success then
        for i, wp in ipairs(path:GetWaypoints()) do
            if i == 1 then continue end
            if not AutomationSettings.AutoPanggang then break end
            if wp.Action == Enum.PathWaypointAction.Jump then myHum.Jump = true end
            myHum:MoveTo(wp.Position)
            local timer = 0
            while (myRoot.Position - wp.Position).Magnitude > 4 and timer < 3 do
                task.wait(0.1)
                timer = timer + 0.1
            end
        end
    else
        myHum:MoveTo(targetPos)
        local timer = 0
        while (myRoot.Position - targetPos).Magnitude > 5 and timer < 5 do
            task.wait(0.1)
            timer = timer + 0.1
        end
    end
end

                myRoot.Anchored = true
                myRoot.CFrame = CFrame.lookAt(myRoot.Position, Vector3.new(panggangWorldPos.X, myRoot.Position.Y, panggangWorldPos.Z))
                task.wait(0.2)

                myHum:EquipTool(pigTool)
                task.wait(0.3)

                local oldDistP = panggangPrompt.MaxActivationDistance
                local oldLOSP = panggangPrompt.RequiresLineOfSight
                panggangPrompt.MaxActivationDistance = AutomationSettings.FarmingMode == "Risk (Fast/Ban Risk)" and 50 or math.max(oldDistP or 10, 20)
                panggangPrompt.RequiresLineOfSight = false

                local holdTime = (panggangPrompt.HoldDuration and panggangPrompt.HoldDuration > 0) and panggangPrompt.HoldDuration or 0.6

                if AutomationSettings.FarmingMode == "Legit (Safe)" then
                    pcall(function() panggangPrompt:InputHoldBegin() end)
                    task.wait(holdTime + 0.8)
                    pcall(function() panggangPrompt:InputHoldEnd() end)
                else
                    pcall(function() panggangPrompt:InputHoldBegin() end)
                    if fireproximityprompt then pcall(function() fireproximityprompt(panggangPrompt) end) end
                    task.wait(0.1)
                    pcall(function() panggangPrompt:InputHoldEnd() end)
                end

                pcall(function()
                    panggangPrompt.MaxActivationDistance = oldDistP
                    panggangPrompt.RequiresLineOfSight = oldLOSP
                end)

                myRoot.Anchored = false
                task.wait(0.2)

                local sukses = (pigTool.Parent ~= myChar and pigTool.Parent ~= backpack)

                if sukses then
                    Window:Notify({Title = "Auto Panggang", Content = "Pig " .. beratBabi .. "kg success in the grill!", Duration = 3})
                else
                    Window:Notify({Title = "Full Queue", Content = "Pause " .. AutomationSettings.PanggangFullDelay .. " seconds waiting for an empty slot.", Duration = 3})
                    pcall(function()
                        if pigTool and pigTool.Parent == myChar then
                            pigTool.Parent = backpack
                        end
                    end)
                    task.wait(AutomationSettings.PanggangFullDelay)
                end
            end
        end
    end
end)

-- LOGIC: AUTO RESTOCK
local RakItemIdMap = {
    ["Bunga Melati"] = "Melati",
    ["Kepiting Sungai"] = "KepitingSungai",
    ["Jamur Kuburan"] = "JamurKuburan",
    ["Ayam Potong"] = "AyamPotong",
    ["Sate Kepiting"] = "SateKepiting",
    ["Sate Gagak"] = "SateGagak",
    ["Tumis Kamboja"] = "TumisKamboja",
    ["Jamur Rebus Kuburan"] = "JamurRebus",
    ["Pisang Raja Rebus"] = "PisangRajaRebus",
    ["Kopi Kemenyan"] = "KopiKemenyan",
    ["Babi Guling"] = "BabiGuling",
    ["Kamboja"] = "Kamboja",
    ["Kopi"] = "Kopi",
    ["Kemenyan"] = "Kemenyan",
    ["Dupa"] = "Dupa",
    ["Susu"] = "Susu",
    ["Telur"] = "Telur",
    ["Paprika"] = "Paprika",
    ["Apel"] = "Apel",
    ["Jeruk"] = "Jeruk",
    ["Kentang"] = "Kentang",
    ["Jagung"] = "Jagung",
    ["Cabai"] = "Cabai",
    ["Terong"] = "Terong",
    ["Kubis"] = "Kubis",
    ["Pisang"] = "Pisang",
    ["Soto Jamur Kuburan"] = "SotoKuburan",
    ["Ingkung Ayam Sesajen"] = "IngkungSesajen",
    ["Es Teler Arwah"] = "EsTelerArwah",
    ["Martabak Telur Gagak"] = "MartabakGagak"
}

local RestockPhaseBoundary = { dayStart = 6, nightStart = 18 }

local function GetRestockPhase()
    local ct = game:GetService("Lighting").ClockTime
    if ct >= RestockPhaseBoundary.dayStart and ct < RestockPhaseBoundary.nightStart then
        return "Siang"
    else
        return "Malam"
    end
end

local function GetActiveRestockPriority()
    local phase = GetRestockPhase()
    if phase == "Siang" then
        return AutomationSettings.SelectedRestockSiang or {}
    else
        return AutomationSettings.SelectedRestockMalam or {}
    end
end

local function ResolveRakItemId(displayName)
    if not displayName then return nil end
    return RakItemIdMap[displayName] or string.gsub(displayName, "%s+", "")
end

local function GetMyKiosRestock()
    local kiosAktif = workspace:FindFirstChild("KiosAktif")
    if not kiosAktif then return nil end
    local myName = string.lower(Players.LocalPlayer.Name)
    local myDisplay = string.lower(Players.LocalPlayer.DisplayName)
    for _, kios in ipairs(kiosAktif:GetChildren()) do
        local kn = string.lower(kios.Name)
        if string.find(kn, myName) or string.find(kn, myDisplay) then
            return kios
        end
    end
    return nil
end

local function GetSlotInfo(slot)
    local itemId = slot:GetAttribute("Item")
    if itemId == "" then itemId = nil end
    local count = 0
    local maxCount = 28
    local label = slot:FindFirstChild("Label")
    if label then
        local tl = label:FindFirstChild("TextLabel", true)
        if tl then
            local cur, mx = string.match(tl.Text, "(%d+)%s*/%s*(%d+)")
            if cur then count = tonumber(cur) or 0 end
            if mx then maxCount = tonumber(mx) or 28 end
            if not cur then
                local m = string.match(tl.Text, "%[(%d+)%]")
                if m then count = tonumber(m) or 0 end
            end
        end
    end
    return itemId, count, maxCount
end

local RestockTas = { Klien = nil, Tried = false }

function RestockTas.GetKlien()
    if RestockTas.Klien then return RestockTas.Klien end
    if RestockTas.Tried then return nil end
    RestockTas.Tried = true
    local ok, res = pcall(function()
        local bersama = game:GetService("ReplicatedStorage"):FindFirstChild("Bersama") or game:GetService("ReplicatedStorage"):WaitForChild("Bersama", 5)
        local mod = bersama and (bersama:FindFirstChild("TasKlien") or bersama:WaitForChild("TasKlien", 5))
        return mod and require(mod)
    end)
    if ok and type(res) == "table" then
        RestockTas.Klien = res
    end
    return RestockTas.Klien
end

local function CountInventoryItem(itemId)
    local count = 0
    local containers = { Players.LocalPlayer:FindFirstChild("Backpack"), Players.LocalPlayer.Character }
    for _, c in ipairs(containers) do
        if c then
            for _, t in ipairs(c:GetChildren()) do
                if t:IsA("Tool") and t:GetAttribute("ItemId") == itemId then
                    count = count + (t:GetAttribute("Count") or 1)
                end
            end
        end
    end
    if count <= 0 then
        local klien = RestockTas.GetKlien()
        if klien and type(klien.Jumlah) == "function" then
            local okJ, n = pcall(klien.Jumlah, "item:" .. tostring(itemId))
            if okJ then count = tonumber(n) or 0 end
        end
    end
    return count
end

_G.L2RakSlotTrack = _G.L2RakSlotTrack or {}

local function RunAutoRestock()
    if not AutomationSettings.AutoRestock then return false end

    local rakRemote = GetRemoteByLID("RakAksi")
    if not rakRemote or not rakRemote:IsA("RemoteFunction") then return false end

    local myKios = GetMyKiosRestock()
    if not myKios then return false end

local phase = GetRestockPhase()

if _G.L2RakLastPhase ~= phase then
    local takenAny = false
    for i = 1, 12 do
        local slotName = "slot" .. i
        local slot = myKios:FindFirstChild(slotName)
        if slot then
            local itemId = slot:GetAttribute("Item")
            if itemId and itemId ~= "" then
                pcall(function()
                    rakRemote:InvokeServer("ambil", slotName)
                end)
                _G.L2RakSlotTrack[slotName] = nil
                takenAny = true
                task.wait(0.4)
            end
        end
    end

    if takenAny then
        Window:Notify({Title = "Auto Restock", Content = "Change stock to " .. phase .. "...", Duration = 3})
        task.wait(1)
    end

    _G.L2RakLastPhase = phase
end

    local prioritySource = GetActiveRestockPriority()

    local priorityIds = {}
    for displayName, isSelected in pairs(prioritySource) do
        if isSelected and displayName ~= "All Items" then
            local iid = ResolveRakItemId(displayName)
            if iid then priorityIds[iid] = displayName end
        end
    end

    local hasPriority = false
    for _ in pairs(priorityIds) do hasPriority = true break end
    if not hasPriority then return false end

    local refillSlots = {}
    local emptySlots = {}

    for i = 1, 12 do
        local slotName = "slot" .. i
        local slot = myKios:FindFirstChild(slotName)
        if slot then
            local itemId, count, maxCount = GetSlotInfo(slot)

            if not itemId then
                _G.L2RakSlotTrack[slotName] = nil
                table.insert(emptySlots, slotName)
            else
                local lastCount = _G.L2RakSlotTrack[slotName]

                if lastCount == nil then
                    _G.L2RakSlotTrack[slotName] = count
                elseif count < lastCount and priorityIds[itemId] then
                    table.insert(refillSlots, { slotName = slotName, itemId = itemId })
                end

                _G.L2RakSlotTrack[slotName] = count
            end
        end
    end

    for _, info in ipairs(refillSlots) do
        if not AutomationSettings.AutoRestock then return false end
        if CountInventoryItem(info.itemId) <= 0 then continue end

        local ok = pcall(function()
            rakRemote:InvokeServer("isi", info.slotName)
        end)
        if not ok then continue end

        _G.L2RakSlotTrack[info.slotName] = 9999

        task.wait(0.5)

        local freshSlot = myKios:FindFirstChild(info.slotName)
        if freshSlot then
            local _, freshCount, _ = GetSlotInfo(freshSlot)
            _G.L2RakSlotTrack[info.slotName] = freshCount
        end

        ThrottledNotify("rak_refill_" .. info.slotName, "Auto Restock", "Refill " .. info.itemId .. " to " .. info.slotName, 2)
        task.wait(AutomationSettings.RestockDelay or 2)
        return true
    end

if #emptySlots > 0 then
    local priorityList = {}
    for itemId, _ in pairs(priorityIds) do
        table.insert(priorityList, itemId)
    end
    table.sort(priorityList)

    local sig = table.concat(priorityList, "|")
    if _G.L2RakLastPrioritySig ~= sig then
        _G.L2RakLastPrioritySig = sig
        _G.L2RakRotateIdx = 1
    end

    _G.L2RakRotateIdx = _G.L2RakRotateIdx or 1
    if _G.L2RakRotateIdx > #priorityList then _G.L2RakRotateIdx = 1 end

    for attempt = 1, #priorityList do
        if not AutomationSettings.AutoRestock then return false end

        local itemId = priorityList[_G.L2RakRotateIdx]
        _G.L2RakRotateIdx = _G.L2RakRotateIdx + 1
        if _G.L2RakRotateIdx > #priorityList then _G.L2RakRotateIdx = 1 end

        if CountInventoryItem(itemId) > 0 then
            local ok = pcall(function()
                rakRemote:InvokeServer("taruh", emptySlots[1], itemId)
            end)
            if ok then
                task.wait(0.6)
                local freshSlot = myKios:FindFirstChild(emptySlots[1])
                if freshSlot then
                    local _, freshCount, _ = GetSlotInfo(freshSlot)
                    _G.L2RakSlotTrack[emptySlots[1]] = freshCount
                end

                ThrottledNotify("rak_taruh_" .. emptySlots[1], "Auto Restock", "Put " .. itemId .. " to " .. emptySlots[1], 2)
                task.wait(AutomationSettings.RestockDelay or 2)
                return true
            end
        end
    end
end

    return false
end

task.spawn(function()
    while task.wait(1) do
        if AutomationSettings.AutoRestock then
            pcall(function() RunAutoRestock() end)
        end
    end
end)

-- LOGIC: AUTO STALL FILL (GEROBAK)
_G.L2StallScanMap = _G.L2StallScanMap or {}

local function ScanStallInventory()
    local map = {}
    local lp = Players.LocalPlayer
    local containers = { lp.Character, lp:FindFirstChild("Backpack") }

    for _, c in ipairs(containers) do
        if c then
            for _, t in ipairs(c:GetChildren()) do
                if t:IsA("Tool") then
                    local nameLow = string.lower(t.Name)
                    if string.find(nameLow, "gerobak") then continue end
                    if string.find(nameLow, "lantern") then continue end
                    if string.find(nameLow, "pengosok") then continue end
                    if string.find(nameLow, "penyiram") then continue end

                    local idBabi = t:GetAttribute("idBabi")
                    local itemId = t:GetAttribute("ItemId")

                    if idBabi then
                        local display = t.Name .. " [" .. tostring(idBabi) .. "]"
                        map[display] = {
                            code = "babi:" .. tostring(idBabi),
                            count = 1,
                            isBabi = true
                        }
                    elseif itemId then
                        local count = t:GetAttribute("Count") or 1
                        local lokSumber = t:GetAttribute("LokSumber") or t.Name
                        local cleanName = string.gsub(lokSumber, " x%d+$", "")
                        local existing = nil
                        for display, entry in pairs(map) do
                            if entry.code == itemId then
                                existing = display
                                break
                            end
                        end
                        if existing then
                            map[existing].count = map[existing].count + count
                        else
                            local display = cleanName .. " (x" .. count .. ")"
                            map[display] = {
                                code = itemId,
                                count = count,
                                isBabi = false
                            }
                        end
                    end
                end
            end
        end
    end
    local klien = TasAccess.GetKlien()
    if klien and type(klien.Semua) == "function" then
        local okS, semua = pcall(klien.Semua)
        if okS and type(semua) == "table" then
            local okC, cfg = pcall(function()
                return require(ReplicatedStorage:WaitForChild("GameConfig", 5))
            end)
            for key, qty in pairs(semua) do
                local itemId = type(key) == "string" and string.match(key, "^item:(.+)$")
                if itemId and (tonumber(qty) or 0) > 0 then
                    local existing = nil
                    for _, entry in pairs(map) do
                        if entry.code == itemId then
                            existing = entry
                            break
                        end
                    end
                    if existing then
                        existing.count = math.max(existing.count, tonumber(qty) or 0)
                    else
                        local label = itemId
                        if okC and type(cfg) == "table" and type(cfg.Items) == "table" and type(cfg.Items[itemId]) == "table" then
                            label = cfg.Items[itemId].nama or cfg.Items[itemId].displayName or cfg.Items[itemId].name or itemId
                        end
                        map[tostring(label) .. " (x" .. tostring(qty) .. ")"] = {
                            code = itemId,
                            count = tonumber(qty) or 0,
                            isBabi = false
                        }
                    end
                end
            end
        end
    end

    for _, rec in ipairs(TasAccess.ListPigs()) do
        if rec.id ~= nil then
            local code = "babi:" .. tostring(rec.id)
            local exists = false
            for _, entry in pairs(map) do
                if entry.code == code then
                    exists = true
                    break
                end
            end
            if not exists then
                map[tostring(rec.nama or "Babi") .. " [" .. tostring(rec.id) .. "]"] = {
                    code = code,
                    count = 1,
                    isBabi = true
                }
            end
        end
    end
    return map
end

local function FindGerobak()
    local lp = Players.LocalPlayer
    local char = lp.Character
    local backpack = lp:FindFirstChild("Backpack")
    if char then
        for _, t in ipairs(char:GetChildren()) do
            if t:IsA("Tool") and string.find(string.lower(t.Name), "gerobak") then
                return t, true
            end
        end
    end
    if backpack then
        for _, t in ipairs(backpack:GetChildren()) do
            if t:IsA("Tool") and string.find(string.lower(t.Name), "gerobak") then
                return t, false
            end
        end
    end
    return nil, false
end

local function RunAutoFillStall()
    if not AutomationSettings.AutoFillStall then return false end

    local lapakRemote = GetRemoteByLID("LapakAksi")
    if not lapakRemote or not lapakRemote:IsA("RemoteFunction") then return false end

    local myChar = Players.LocalPlayer.Character
    if not myChar then return false end
    local myHum = myChar:FindFirstChildOfClass("Humanoid")
    if not myHum then return false end

    local gerobak, isEquipped = FindGerobak()
    if not gerobak then
        ThrottledNotify("stall_no_cart", "Auto Stall", "No Gerobak in inventory!", 5)
        return false
    end
    if not isEquipped then
        myHum:EquipTool(gerobak)
        task.wait(0.5)
    end

    local map = _G.L2StallScanMap
    local selected = AutomationSettings.StallSelectedItems or {}
    local maxPerItem = AutomationSettings.StallMaxPerItem or 9999
    local price = AutomationSettings.StallPricePerItem or 1
    local delayVal = AutomationSettings.StallDelay or 2
    local maxSlots = AutomationSettings.StallMaxSlots or 9

    local queue = {}
    for displayName, isSel in pairs(selected) do
        if isSel and displayName ~= "All Items" and displayName ~= "Click Scan First" then
            local entry = map[displayName]
            if entry then
                table.insert(queue, { display = displayName, entry = entry })
            end
        end
    end

    if #queue == 0 then return false end
    table.sort(queue, function(a, b) return a.display < b.display end)

    local placed = 0
    for _, q in ipairs(queue) do
        if not AutomationSettings.AutoFillStall then return false end
        if placed >= maxSlots then break end

        local code = q.entry.code
        local isBabi = q.entry.isBabi

        if isBabi then
            local still = false
            local lp = Players.LocalPlayer
            for _, c in ipairs({ lp.Character, lp:FindFirstChild("Backpack") }) do
                if c then
                    for _, t in ipairs(c:GetChildren()) do
                        if t:IsA("Tool") and t:GetAttribute("idBabi") and ("babi:" .. t:GetAttribute("idBabi")) == code then
                            still = true
                            break
                        end
                    end
                end
                if still then break end
            end
            if not still then
                for _, rec in ipairs(TasAccess.ListPigs()) do
                    if ("babi:" .. tostring(rec.id)) == code then
                        still = true
                        break
                    end
                end
            end
            if not still then continue end

            local placeRes = nil
            local ok = pcall(function()
                placeRes = lapakRemote:InvokeServer("taruh", code, 1, price)
            end)
            if ok and placeRes ~= false then
                placed = placed + 1
                ThrottledNotify("stall_" .. code, "Auto Stall", "Placed 1x " .. q.display .. " @ " .. price .. "c", 2)
                task.wait(delayVal)
            end
        else
            local have = CountInventoryItem(code)
            if have <= 0 then continue end
            local amount = math.min(have, maxPerItem)

            local ok = pcall(function()
                lapakRemote:InvokeServer("taruh", code, amount, price)
            end)
            if ok then
                placed = placed + 1
                ThrottledNotify("stall_" .. code, "Auto Stall", "Placed " .. amount .. "x " .. q.display .. " @ " .. price .. "c", 2)
                task.wait(delayVal)
            end
        end
    end

    return placed > 0
end

-- LOGIC: AUTO BABI
local function getCFrame(instance)
    if not instance then return nil end
    if instance:IsA("BasePart") then
        return instance.CFrame
    elseif instance:IsA("Model") then
        return instance:GetPivot()
    end
    return nil
end

local function getAIPredictedPrompts()
    local promptList = {}
    local myName = string.lower(Players.LocalPlayer.Name)
    local character = Players.LocalPlayer.Character
    local rootPart = character and character:FindFirstChild("HumanoidRootPart")
    
    for _, child in ipairs(workspace:GetChildren()) do
        local nameLower = string.lower(child.Name)
        
        if string.find(nameLower, "kandangbabi") or string.find(nameLower, "kandang_babi") or string.find(nameLower, "plotkandang") then
            local isMyKandang = false
            
            if string.find(nameLower, myName) then
                isMyKandang = true
            else
                for _, desc in ipairs(child:GetDescendants()) do
                    if desc:IsA("StringValue") or desc:IsA("ObjectValue") then
                        if desc.Value == Players.LocalPlayer or (typeof(desc.Value) == "string" and string.find(string.lower(desc.Value), myName)) then
                            isMyKandang = true
                            break
                        end
                    end
                end
            end
            
            if not isMyKandang and rootPart then
                local cf = getCFrame(child)
                if cf and (cf.Position - rootPart.Position).Magnitude < 150 then
                    isMyKandang = true
                end
            end
            
            if isMyKandang then
                for _, subChild in ipairs(child:GetChildren()) do
                    local subNameLower = string.lower(subChild.Name)
                    if string.find(subNameLower, "babi") or string.find(subNameLower, "pig") then
                        local modelInduk = subChild:FindFirstChild("modelinduk")
                        if modelInduk then
                            local prompt = modelInduk:FindFirstChildWhichIsA("ProximityPrompt", true)
                            if prompt then
                                table.insert(promptList, prompt)
                            end
                        end
                    end
                end
            end
        end
    end
    
    if #promptList == 0 then
        for _, obj in ipairs(workspace:GetDescendants()) do
            if obj:IsA("ProximityPrompt") then
                local parentName = obj.Parent and string.lower(obj.Parent.Name) or ""
                local grandParentName = (obj.Parent and obj.Parent.Parent) and string.lower(obj.Parent.Parent.Name) or ""
                
                if string.find(parentName, "proximityprompt") and string.find(grandParentName, "modelinduk") then
                    table.insert(promptList, obj)
                end
            end
        end
    end
    
    return promptList
end

local function findChildByPrefix(parent, prefix)
    if not parent then return nil end
    for _, child in ipairs(parent:GetChildren()) do
        if child.Name == prefix or child.Name:sub(1, #prefix) == prefix then
            return child
        end
    end
    return nil
end

-- LOGIC: PAKAN FULL
_G.L2PakanFullDetected = _G.L2PakanFullDetected or 0

task.spawn(function()
    while task.wait(0.5) do
        if not AutomationSettings.AutoFeedBabi then continue end
        local pGui = Players.LocalPlayer:FindFirstChild("PlayerGui")
        if not pGui then continue end
        for _, desc in ipairs(pGui:GetDescendants()) do
            if desc:IsA("TextLabel") and desc.Visible and desc.Text ~= "" then
                local txt = string.lower(desc.Text)
                if string.find(txt, "palung", 1, true) and string.find(txt, "penuh", 1, true) then
                    local now = tick()
                    if now - _G.L2PakanFullDetected > 5 then
                        _G.L2PakanFullDetected = now
                        PakanCooldown = now
                        ThrottledNotify("pakan_full", "Auto Feed", "Palung penuh terdeteksi, jeda " .. math.floor((AutomationSettings.PakanFullCooldown or 600) / 60) .. " menit", 4)
                    end
                    break
                end
            end
        end
    end
end)

local function GetPakanCount(prompt)
    if not prompt then return 0 end
    local text = tostring(prompt.ObjectText or "") .. " " .. tostring(prompt.ActionText or "")
    local m = string.match(text, "x(%d+)")
    return m and tonumber(m) or 0
end

local PigTas = { Klien = nil, Tried = false, Config = nil }

function PigTas.GetKlien()
    if PigTas.Klien then return PigTas.Klien end
    if PigTas.Tried then return nil end
    PigTas.Tried = true
    local ok, res = pcall(function()
        local bersama = ReplicatedStorage:FindFirstChild("Bersama") or ReplicatedStorage:WaitForChild("Bersama", 5)
        local mod = bersama and (bersama:FindFirstChild("TasKlien") or bersama:WaitForChild("TasKlien", 5))
        return mod and require(mod)
    end)
    if ok and type(res) == "table" then
        PigTas.Klien = res
    end
    return PigTas.Klien
end

function PigTas.GetItemId(foodName)
    if not PigTas.Config then
        local ok, res = pcall(function()
            return require(ReplicatedStorage:WaitForChild("BabiConfig", 5))
        end)
        PigTas.Config = (ok and type(res) == "table") and res or false
    end
    local cfg = PigTas.Config
    if cfg and type(cfg.Pakan) == "table" then
        for _, entry in pairs(cfg.Pakan) do
            if type(entry) == "table" and entry.nama == foodName and entry.itemId then
                return entry.itemId
            end
        end
    end
    return (string.gsub(tostring(foodName or ""), "%s+", ""))
end

function PigTas.FindToolNow(foodName, itemId)
    local lowName = string.lower(foodName)
    local containers = { Players.LocalPlayer.Character, Players.LocalPlayer:FindFirstChild("Backpack") }
    for _, container in ipairs(containers) do
        if container then
            for _, t in ipairs(container:GetChildren()) do
                if t:IsA("Tool") and (t:GetAttribute("ItemId") == itemId or string.find(string.lower(t.Name), lowName, 1, true)) then
                    return t
                end
            end
        end
    end
    return nil
end

function PigTas.GetFoodTool(foodName)
    local itemId = PigTas.GetItemId(foodName)
    local tool = PigTas.FindToolNow(foodName, itemId)
    if tool then return tool end

    local tasKey = "item:" .. itemId
    local klien = PigTas.GetKlien()
    if klien then
        if type(klien.Siap) == "function" and not klien.Siap() and type(klien.TungguSiap) == "function" then
            pcall(klien.TungguSiap, 3)
        end
        if type(klien.Jumlah) == "function" then
            local okJ, jumlah = pcall(klien.Jumlah, tasKey)
            if okJ and (tonumber(jumlah) or 0) <= 0 then
                return nil
            end
        end
    end

    local held = false
    if _G.TasHotbar and type(_G.TasHotbar.Pegang) == "function" then
        local okH, resH = pcall(_G.TasHotbar.Pegang, tasKey)
        held = okH and resH == true
    end
    if not held and klien and type(klien.Pegang) == "function" then
        local okK, resK = pcall(klien.Pegang, tasKey)
        held = okK and resK == true
    end

    local t0 = os.clock()
    while os.clock() - t0 < 1.5 do
        tool = PigTas.FindToolNow(foodName, itemId)
        if tool then return tool end
        task.wait(0.1)
    end
    return nil
end

function PigTas.FindKandang(prefix, userIdStr)
    local function matches(inst)
        return string.find(inst.Name, prefix, 1, true) ~= nil and string.find(inst.Name, userIdStr, 1, true) ~= nil
    end

    _G.L2KandangCache = _G.L2KandangCache or {}
    local cached = _G.L2KandangCache[prefix]
    if cached and cached.Parent and cached:IsDescendantOf(workspace) then
        return cached
    end

    local found = nil

    for _, child in ipairs(workspace:GetChildren()) do
        if matches(child) then
            found = child
            break
        end
    end

    if not found then
        local plotFolder = workspace:FindFirstChild("Plot")
        if plotFolder then
            for _, sub in ipairs(plotFolder:GetChildren()) do
                if matches(sub) then
                    found = sub
                    break
                end
                for _, inner in ipairs(sub:GetChildren()) do
                    if matches(inner) then
                        found = inner
                        break
                    end
                end
                if found then break end
            end
        end
    end

    if not found then
        _G.L2KandangScanAt = _G.L2KandangScanAt or {}
        if tick() - (_G.L2KandangScanAt[prefix] or 0) > 10 then
            _G.L2KandangScanAt[prefix] = tick()
            for _, d in ipairs(workspace:GetDescendants()) do
                if (d:IsA("Model") or d:IsA("Folder")) and matches(d) then
                    found = d
                    break
                end
            end
        end
    end

    if found then
        _G.L2KandangCache[prefix] = found
    end
    return found
end

function PigTas.ListTasPigs()
    local klien = PigTas.GetKlien()
    if not klien or type(klien.Ternak) ~= "function" then return {} end
    local total = 0
    if type(klien.JumlahTernak) == "function" then
        local okT, n = pcall(klien.JumlahTernak)
        if okT then total = tonumber(n) or 0 end
    end
    local list = {}
    local start = 1
    local pages = 0
    while start <= total and pages < 20 do
        pages = pages + 1
        local page = klien.Ternak(start, 100)
        if type(page) ~= "table" or type(page.daftar) ~= "table" or #page.daftar == 0 then break end
        for _, rec in ipairs(page.daftar) do
            table.insert(list, rec)
        end
        start = start + 100
    end
    return list
end

local PakanCooldown = 0 
local function RunAutoBabi()
    local myChar = Players.LocalPlayer.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
    if not (myRoot and myHum) then return false end

    local myName = string.lower(Players.LocalPlayer.Name)
    local myDisplay = string.lower(Players.LocalPlayer.DisplayName)
    local myUserIdStr = tostring(Players.LocalPlayer.UserId)
    
    local targetKandang = nil
    local function isMyKandangName(inst)
        return string.find(inst.Name, "KandangBabi_", 1, true) ~= nil and string.find(inst.Name, myUserIdStr, 1, true) ~= nil
    end

    local cachedKandang = _G.L2KandangRef
    if cachedKandang and cachedKandang.Parent and cachedKandang:IsDescendantOf(workspace) then
        targetKandang = cachedKandang
    end

    if not targetKandang then
        for _, child in ipairs(workspace:GetChildren()) do
            if isMyKandangName(child) then
                targetKandang = child
                break
            end
        end
    end

    if not targetKandang then
        local plotFolder = workspace:FindFirstChild("Plot")
        if plotFolder then
            for _, sub in ipairs(plotFolder:GetChildren()) do
                if isMyKandangName(sub) then
                    targetKandang = sub
                    break
                end
                for _, inner in ipairs(sub:GetChildren()) do
                    if isMyKandangName(inner) then
                        targetKandang = inner
                        break
                    end
                end
                if targetKandang then break end
            end
        end
    end

    if not targetKandang and tick() - (_G.L2KandangScan or 0) > 10 then
        _G.L2KandangScan = tick()
        for _, d in ipairs(workspace:GetDescendants()) do
            if (d:IsA("Model") or d:IsA("Folder")) and isMyKandangName(d) then
                targetKandang = d
                break
            end
        end
    end

    if targetKandang then
        _G.L2KandangRef = targetKandang
    end
    
    if not targetKandang then return false end

    local kiosAktif = workspace:FindFirstChild("KiosAktif")
    local myKiosPart = nil
    if kiosAktif then
        for _, kios in ipairs(kiosAktif:GetChildren()) do
            local kName = string.lower(kios.Name)
            if string.find(kName, myName) or string.find(kName, myDisplay) then
                myKiosPart = kios.PrimaryPart or kios:FindFirstChildWhichIsA("BasePart", true)
                break
            end
        end
    end
    
local function getSafeGroundPos(rawPos, lateralOffset)
    lateralOffset = lateralOffset or 3.5

    local floorY = nil
    local areaBabi = targetKandang:FindFirstChild("AreaBabi")
    if areaBabi and areaBabi:IsA("BasePart") then
        floorY = areaBabi.Position.Y + (areaBabi.Size.Y / 2)
    end

    if not floorY then
        local params = RaycastParams.new()
        params.FilterDescendantsInstances = { myChar, targetKandang }
        params.FilterType = Enum.RaycastFilterType.Exclude
        params.IgnoreWater = true
        local hit = workspace:Raycast(Vector3.new(rawPos.X, rawPos.Y + 100, rawPos.Z), Vector3.new(0, -300, 0), params)
        floorY = hit and hit.Position.Y or (rawPos.Y - 2)
    end

    local dir = Vector3.new(myRoot.Position.X - rawPos.X, 0, myRoot.Position.Z - rawPos.Z)
    if dir.Magnitude < 0.1 then
        dir = Vector3.new(1, 0, 0)
    else
        dir = dir.Unit
    end
    local safeXZ = Vector3.new(rawPos.X, 0, rawPos.Z) + dir * lateralOffset

    return Vector3.new(safeXZ.X, floorY + 3.5, safeXZ.Z)
end

local function moveToObject(rawPos, lateralOffset)
    local safePos = getSafeGroundPos(rawPos, lateralOffset)
    local method = AutomationSettings.TeleportMethod

    if method == "Auto Walk (Smart AI)" then
        if (myRoot.Position - safePos).Magnitude <= 4 then return end
        myHum.WalkSpeed = 20
        local path = game:GetService("PathfindingService"):CreatePath({
            AgentRadius = 2.0, AgentHeight = 5.0, AgentCanJump = true, WaypointSpacing = 4
        })
        local success, _ = pcall(function() path:ComputeAsync(myRoot.Position, safePos) end)
        if success and path.Status == Enum.PathStatus.Success then
            for i, wp in ipairs(path:GetWaypoints()) do
                if i == 1 then continue end
                if not (AutomationSettings.AutoFeedBabi or AutomationSettings.AutoWashBabi or AutomationSettings.AutoHarvestBabi) then break end
                if wp.Action == Enum.PathWaypointAction.Jump then myHum.Jump = true end
                myHum:MoveTo(wp.Position)
                local timer = 0
                while (myRoot.Position - wp.Position).Magnitude > 4 and timer < 3 do
                    task.wait(0.1)
                    timer = timer + 0.1
                end
            end
        else
            myHum:MoveTo(safePos)
            local timer = 0
            while (myRoot.Position - safePos).Magnitude > 5 and timer < 5 do
                task.wait(0.1)
                timer = timer + 0.1
            end
        end
    else
        local dist = (myRoot.Position - safePos).Magnitude
        if dist > 6 then
            SafeTeleport(CFrame.new(safePos), false, method)
            myRoot.AssemblyLinearVelocity = Vector3.zero
            task.wait(0.5)
        end
    end
end

local harvestProcessed = false
if AutomationSettings.AutoHarvestBabi then
    local indukanKeywords = {"biasa", "premium", "super", "sultan", "siluman", "induk", "santa"}
    local harvestFilter = AutomationSettings.SelectedHarvestBabi or {}
    local varianRules = {
        { key = "Babi Rusa", terms = {"babi rusa", "anak babi rusa", "rusa"} },
        { key = "Babi Salju", terms = {"babi salju", "anak babi salju", "salju"} },
        { key = "Babi ES", terms = {"babi es", "anak babi es"} },
        { key = "Babi Santa", terms = {"babi santa", "anak babi santa", "natal"} },
        { key = "Babi Gaming", terms = {"babi gaming", "anak babi gaming", "gaming"} },
        { key = "Babi Labu", terms = {"babi labu", "anak babi labu", "labu"} },
        { key = "Babi Penyihir", terms = {"babi penyihir", "anak babi penyihir", "penyihir"} },
        { key = "Babi Daun", terms = {"babi daun", "anak babi daun", "daun"} },
        { key = "Babi Pita", terms = {"babi pita", "anak babi pita", "pita"} },
        { key = "Raja Babi", terms = {"raja babi", "anak raja babi", "raja"} },
        { key = "Detektif Babi", terms = {"detektif babi", "anak detektif babi", "detektif"} },
        { key = "Babi Jerami", terms = {"babi jerami", "anak babi jerami", "jerami"} },
        { key = "Babi Boy", terms = {"babi boy", "anak babi boy", "boy"} },
        { key = "Babi Ceplok", terms = {"babi ceplok", "anak babi ceplok", "ceplok"} },
        { key = "Babi Bunga", terms = {"babi bunga", "anak babi bunga", "bunga"} },
        { key = "Babi Imut", terms = {"babi imut", "anak babi imut", "imut"} },
    }

    local chosenCandidate = nil
    local bestDist = math.huge

    for _, p in ipairs(targetKandang:GetDescendants()) do
        if not AutomationSettings.AutoHarvestBabi then break end
        if p:IsA("ProximityPrompt") and p.Enabled then
            local actText = string.lower(p.ActionText or "")
            local promptPart = p.Parent
            if promptPart and not promptPart:IsA("BasePart") then
                promptPart = promptPart:FindFirstAncestorWhichIsA("BasePart")
            end
            if string.find(actText, "bawa") and promptPart then
                local pigModel = promptPart:FindFirstAncestorOfClass("Model")
                local isModelInduk = (string.lower(promptPart.Name) == "modelinduk") or (pigModel and pigModel:FindFirstChild("modelinduk", true) ~= nil)
                if isModelInduk then
                    continue
                end

                local ancestorName = string.lower(promptPart.Parent and promptPart.Parent.Name or "")
                local selfName = string.lower(promptPart.Name)
                local isBabiPart = string.find(ancestorName, "babi") ~= nil or string.find(selfName, "babi") ~= nil or string.find(selfName, "body") ~= nil
                if isBabiPart then
                    local isDewasa = false
                    local rawatPercent = -1
                    local allTexts = string.lower(
                        tostring(pigModel and pigModel.Name or "") .. " " ..
                        tostring(promptPart.Parent and promptPart.Parent.Name or "") .. " " ..
                        tostring(promptPart.Name or "") .. " " ..
                        tostring(p.ObjectText or "")
                    )
                    if pigModel then
                        for _, attrVal in pairs(pigModel:GetAttributes()) do
                            allTexts = allTexts .. " " .. string.lower(tostring(attrVal))
                        end
                    end
                    for _, desc in ipairs(promptPart:GetDescendants()) do
                        if desc:IsA("TextLabel") and desc.Text ~= "" then
                            local textLow = string.lower(desc.Text)
                            allTexts = allTexts .. " " .. textLow
                            local pctMatch = string.match(textLow, "rawatan%s*(%d+)%%")
                            if pctMatch then rawatPercent = tonumber(pctMatch) end
                            if string.find(textLow, "dewasa") and not string.find(textLow, "belum") then
                                isDewasa = true
                            end
                            if string.find(textLow, "muda") or string.find(textLow, "bayi") then
                                isDewasa = false
                            end
                        end
                    end

                    local matchedVarian = nil
                    for _, rule in ipairs(varianRules) do
                        for _, term in ipairs(rule.terms) do
                            if string.find(allTexts, term, 1, true) then
                                matchedVarian = rule.key
                                break
                            end
                        end
                        if matchedVarian then break end
                    end

                    local isNgepet = string.find(allTexts, "ngepet", 1, true) ~= nil
                    local isIndukan = false
                    if not matchedVarian then
                        for _, kw in ipairs(indukanKeywords) do
                            if string.find(allTexts, kw, 1, true) then
                                isIndukan = true
                                break
                            end
                        end
                    end

                    local minPercent = AutomationSettings.SmartHarvestMinPercent or 100
                    local shouldHarvest = false
                    if matchedVarian then
                        shouldHarvest = (harvestFilter[matchedVarian] == true)
                    elseif isIndukan then
                        shouldHarvest = false
                    elseif isNgepet then
                        if isDewasa and rawatPercent >= 0 and rawatPercent >= minPercent then
                            shouldHarvest = true
                        end
                    else
                        if isDewasa and rawatPercent >= 0 and rawatPercent >= minPercent then
                            shouldHarvest = true
                        end
                    end

                    if shouldHarvest then
                        local d = (myRoot.Position - promptPart.Position).Magnitude
                        if d < bestDist then
                            bestDist = d
                            chosenCandidate = {
                                prompt = p,
                                part = promptPart,
                                model = pigModel,
                            }
                        end
                    end
                end
            end
        end
    end

    if chosenCandidate then
        local p = chosenCandidate.prompt
        local promptPart = chosenCandidate.part
        local pigModel = chosenCandidate.model

        local function getLivePigPos()
            if promptPart and promptPart.Parent then
                return promptPart.Position
            end
            if pigModel and pigModel.Parent then
                local okPivot, piv = pcall(function() return pigModel:GetPivot() end)
                if okPivot and piv then
                    return piv.Position
                end
            end
            return nil
        end

        local function isPigHarvestedNow()
            if not p or not p.Parent or not p.Enabled then
                return true
            end
            if pigModel and not pigModel.Parent then
                return true
            end
            if promptPart and not promptPart.Parent then
                return true
            end
            return false
        end

        local function aimCameraAndChar(livePos, repositionChar, lockCamera)
            myRoot.AssemblyLinearVelocity = Vector3.zero
            if repositionChar then
                local followPos = getSafeGroundPos(livePos, 2.2)
                myRoot.CFrame = CFrame.lookAt(followPos, Vector3.new(livePos.X, followPos.Y, livePos.Z))
            else
                myRoot.CFrame = CFrame.lookAt(myRoot.Position, Vector3.new(livePos.X, myRoot.Position.Y, livePos.Z))
            end
            if lockCamera then
                pcall(function()
                    local dir = (myRoot.Position - livePos)
                    if dir.Magnitude < 0.05 then
                        dir = Vector3.new(0, 0, 1)
                    else
                        dir = dir.Unit
                    end
                    local camPos = myRoot.Position + (dir * 12) + Vector3.new(0, 14, 0)
                    workspace.CurrentCamera.CFrame = CFrame.lookAt(camPos, livePos)
                end)
            end
        end

        local function unlockPigIfLocked(tool)
            if not AutomationSettings.AutoUnlockBabi then return end
            if not tool or not tool:IsA("Tool") then return end
            if tool:GetAttribute("babiKunci") ~= true then return end
            local pigId = tool:GetAttribute("idBabi")
            if not pigId or tostring(pigId) == "" then return end
            local bandarRemote = GetRemoteByLID("BabiBandar")
            if bandarRemote then
                local deadline = os.clock() + 1.2
                while tool.Parent and tool:GetAttribute("babiKunci") == true and os.clock() < deadline do
                    if bandarRemote:IsA("RemoteFunction") then
                        pcall(function()
                            bandarRemote:InvokeServer("kunciBabi", { id = pigId })
                        end)
                    elseif bandarRemote:IsA("RemoteEvent") then
                        pcall(function()
                            bandarRemote:FireServer("kunciBabi", { id = pigId })
                        end)
                    end
                    task.wait(0.15)
                end
            end
        end

        local currentBabiPos = getLivePigPos()
        if currentBabiPos then
            local safePos = getSafeGroundPos(currentBabiPos, 2.2)
            SafeTeleport(CFrame.new(safePos), false, "Instant TP (Safe 1.8s)")
            myRoot.AssemblyLinearVelocity = Vector3.zero
            task.wait(0.15)

            if AutomationSettings.AutoHarvestBabi and not isPigHarvestedNow() then
                currentBabiPos = getLivePigPos() or currentBabiPos
                myRoot.Anchored = true
                aimCameraAndChar(currentBabiPos, true, true)

                local initialCharTools = {}
                for _, item in ipairs(myChar:GetChildren()) do
                    if item:IsA("Tool") then
                        initialCharTools[item] = true
                    end
                end

                local oldDist = p.MaxActivationDistance
                local oldLOS = p.RequiresLineOfSight
                local isLegit = (AutomationSettings.FarmingMode == "Legit (Safe)")
                p.MaxActivationDistance = not isLegit and 50 or math.max(oldDist or 10, 20)
                p.RequiresLineOfSight = false

                local disabledOthers = {}
                if isLegit then
                    for _, other in ipairs(targetKandang:GetDescendants()) do
                        if other ~= p and other:IsA("ProximityPrompt") and other.Enabled then
                            disabledOthers[other] = true
                            other.Enabled = false
                        end
                    end
                end

                local rawHold = (p.HoldDuration and p.HoldDuration > 0) and p.HoldDuration or 0.4
                local holdDuration = isLegit and (rawHold + 0.35) or 0.08

                pcall(function() p:InputHoldBegin() end)
                if not isLegit and fireproximityprompt then
                    pcall(function() fireproximityprompt(p) end)
                end

                local elapsedHold = 0
                while elapsedHold < holdDuration do
                    if not AutomationSettings.AutoHarvestBabi or isPigHarvestedNow() then
                        break
                    end
                    if not isLegit then
                        local livePos = getLivePigPos()
                        if livePos then
                            currentBabiPos = livePos
                            aimCameraAndChar(currentBabiPos, true, false)
                        end
                    end
                    local step = isLegit and math.min(0.1, holdDuration - elapsedHold) or math.min(0.05, holdDuration - elapsedHold)
                    task.wait(step)
                    elapsedHold = elapsedHold + step
                end

                pcall(function() p:InputHoldEnd() end)

                if isLegit then
                    for other, _ in pairs(disabledOthers) do
                        if other and other.Parent then
                            other.Enabled = true
                        end
                    end
                else
                    local confirmDeadline = os.clock() + 0.2
                    while os.clock() < confirmDeadline do
                        if isPigHarvestedNow() then
                            break
                        end
                        task.wait(0.04)
                    end
                end

                pcall(function()
                    p.MaxActivationDistance = oldDist
                    p.RequiresLineOfSight = oldLOS
                end)

                myRoot.Anchored = false

                local backpack = Players.LocalPlayer:FindFirstChild("Backpack")
                local harvestedTools = {}
                local moveDeadline = os.clock() + 0.8
                while os.clock() < moveDeadline do
                    local foundNew = false
                    for _, item in ipairs(myChar:GetChildren()) do
                        if item:IsA("Tool") and not initialCharTools[item] then
                            foundNew = true
                            harvestedTools[item] = true
                            unlockPigIfLocked(item)
                            if backpack then
                                pcall(function() item.Parent = backpack end)
                            end
                        end
                    end
                    if foundNew then
                        break
                    end
                    task.wait(0.05)
                end

                if backpack then
                    for _, item in ipairs(backpack:GetChildren()) do
                        if item:IsA("Tool") and (harvestedTools[item] or item:GetAttribute("babiKunci") == true) then
                            unlockPigIfLocked(item)
                        end
                    end
                end

                if myHum then pcall(function() myHum:UnequipTools() end) end
                harvestProcessed = true
                task.wait(math.max(0.1, math.min(AutomationSettings.BabiDelay or 2, 0.4)))
            end
        end
    end
end
if harvestProcessed then return true end

if AutomationSettings.AutoFeedBabi then
    local foodName = AutomationSettings.SelectedPigFood or "Sate Gagak"
    local tempatMakan = findChildByPrefix(targetKandang, "TempatMakan") or targetKandang:FindFirstChild("TempatMakan", true)
    local makanan = tempatMakan and (findChildByPrefix(tempatMakan, "Makanan") or tempatMakan:FindFirstChild("Makanan", true))

    if makanan and tick() - PakanCooldown >= 600 then
        local prompt = makanan:FindFirstChildWhichIsA("ProximityPrompt", true)
        if prompt and prompt.Enabled then
            local function getFoodTool()
                return PigTas.GetFoodTool(foodName)
            end

local currentPakan = GetPakanCount(prompt)
local maxPakan = AutomationSettings.MaxPakanCapacity or 10
local cooldownDur = AutomationSettings.PakanFullCooldown or 600
local isFullByCount = currentPakan >= maxPakan
local isFullByNotif = (tick() - _G.L2PakanFullDetected) < cooldownDur

if isFullByCount or isFullByNotif then
    PakanCooldown = tick()
    if not _G.L2PakanFullWarned or (tick() - _G.L2PakanFullWarned > 30) then
        _G.L2PakanFullWarned = tick()
        ThrottledNotify("pakan_skip", "Auto Feed", "Palung masih berisi " .. currentPakan .. "/" .. maxPakan .. " — skip feeding", 4)
    end
    task.wait(AutomationSettings.BabiDelay or 2)
    return true
end

local targetTool = getFoodTool()
if not targetTool then
    local nowCheck = tick()
    if not _G.L2FeedNoStockCooldown or (nowCheck - _G.L2FeedNoStockCooldown > 60) then
        _G.L2FeedNoStockCooldown = nowCheck
        ThrottledNotify("feed_nostock_" .. foodName, "Auto Feed", foodName .. " habis! Skip feeding 60s.", 4)
    end
    task.wait(AutomationSettings.BabiDelay or 2)
    return true
end

            moveToObject(makanan.Position, 3.5)
            myRoot.AssemblyLinearVelocity = Vector3.zero
            task.wait(0.3)

            pcall(function() myHum:EquipTool(targetTool) end)
            task.wait(0.3)

            local holdTime = (prompt.HoldDuration and prompt.HoldDuration > 0) and prompt.HoldDuration or 1
            if not prompt.Enabled then prompt.Enabled = true end

            local oldDist = prompt.MaxActivationDistance
            local oldLOS = prompt.RequiresLineOfSight
            prompt.MaxActivationDistance = AutomationSettings.FarmingMode == "Risk (Fast/Ban Risk)" and 50 or math.max(oldDist or 10, 20)
            prompt.RequiresLineOfSight = false

            if AutomationSettings.FarmingMode == "Legit (Safe)" then
                pcall(function() prompt:InputHoldBegin() end)
                task.wait(holdTime + 0.8)
                pcall(function() prompt:InputHoldEnd() end)
            else
                pcall(function() prompt:InputHoldBegin() end)
                if fireproximityprompt then pcall(function() fireproximityprompt(prompt) end) end
                task.wait(0.1)
                pcall(function() prompt:InputHoldEnd() end)
            end

            pcall(function()
                prompt.MaxActivationDistance = oldDist
                prompt.RequiresLineOfSight = oldLOS
            end)

            task.wait(0.5)
            pcall(function() myHum:UnequipTools() end)
            task.wait(AutomationSettings.BabiDelay or 2)
            return true
        end
    end
end

local washProcessed = false
_G.LastWashCheck = _G.LastWashCheck or 0
_G.WashedPigsCooldown = _G.WashedPigsCooldown or {}
_G.WashSessionIndex = _G.WashSessionIndex or 1

if AutomationSettings.AutoWashBabi then
    local now = tick()
    if now - _G.LastWashCheck >= 15 then
        local function isUiActuallyVisible(guiObj)
            local cur = guiObj
            while cur and cur ~= targetKandang do
                if cur:IsA("BillboardGui") or cur:IsA("SurfaceGui") then
                    if not cur.Enabled then return false end
                elseif cur:IsA("GuiObject") then
                    if not cur.Visible then return false end
                end
                cur = cur.Parent
            end
            return true
        end

        local function getPengosok()
            for _, t in ipairs(myChar:GetChildren()) do
                if t:IsA("Tool") and (t:GetAttribute("ItemId") == "Pengosok" or string.find(string.lower(t.Name), "pengosok") or string.find(string.lower(t.Name), "penggosok")) then
                    return t
                end
            end
            for _, t in ipairs(Players.LocalPlayer.Backpack:GetChildren()) do
                if t:IsA("Tool") and (t:GetAttribute("ItemId") == "Pengosok" or string.find(string.lower(t.Name), "pengosok") or string.find(string.lower(t.Name), "penggosok")) then
                    return t
                end
            end
            return nil
        end

        local function getGosokPrompt(model)
            if not model then return nil end
            for _, desc in ipairs(model:GetDescendants()) do
                if desc:IsA("ProximityPrompt") and desc.Enabled then
                    local act = string.lower(desc.ActionText or "")
                    local obj = string.lower(desc.ObjectText or "")
                    if string.find(act, "gosok", 1, true) or string.find(act, "penggosok", 1, true) or string.find(obj, "kotor", 1, true) then
                        return desc
                    end
                end
            end
            return nil
        end

        local function isBabiDirty(model)
            if not model then return false end

            for _, desc in ipairs(model:GetDescendants()) do
                if desc:IsA("ImageLabel") and isUiActuallyVisible(desc) and string.find(tostring(desc.Image), "74222044234216", 1, true) then
                    return true
                elseif desc:IsA("TextLabel") and isUiActuallyVisible(desc) then
                    local tLow = string.lower(desc.Text or "")
                    if string.find(tLow, "kotor", 1, true) or string.find(desc.Text or "", "\226\156\150", 1, true) then
                        return true
                    end
                end
            end

            local meshInduk = model:FindFirstChild("modelinduk", true)
            if meshInduk and meshInduk:IsA("BasePart") then
                local tex = ""
                if meshInduk:IsA("MeshPart") then
                    tex = tostring(meshInduk.TextureID or "")
                else
                    local sm = meshInduk:FindFirstChildOfClass("SpecialMesh")
                    if sm then tex = tostring(sm.TextureId or "") end
                end
                if string.find(tex, "105167927522564", 1, true) or string.find(tex, "83053955469304", 1, true) then
                    return true
                end
            end

            return false
        end

        local tool = getPengosok()

        if tool then
            local indukanModels = {}
            for _, child in ipairs(targetKandang:GetChildren()) do
                if child:IsA("Model") then
                    local meshInduk = child:FindFirstChild("modelinduk", true)
                    if meshInduk and meshInduk:IsA("BasePart") then
                        table.insert(indukanModels, { model = child, part = meshInduk })
                    end
                end
            end

            if #indukanModels == 0 then
                _G.LastWashCheck = tick()
                pcall(function() myHum:UnequipTools() end)
            else
                if _G.WashSessionIndex > #indukanModels then
                    _G.WashSessionIndex = 1
                end

                local dirtyTarget = nil
                local checkedCount = 0

                while checkedCount < #indukanModels do
                    local idx = _G.WashSessionIndex
                    local data = indukanModels[idx]
                    _G.WashSessionIndex = _G.WashSessionIndex + 1
                    if _G.WashSessionIndex > #indukanModels then
                        _G.WashSessionIndex = 1
                    end
                    checkedCount = checkedCount + 1

                    local lastWashed = _G.WashedPigsCooldown[data.model]
                    if not lastWashed or (now - lastWashed >= 60) then
                        if isBabiDirty(data.model) then
                            local prompt = getGosokPrompt(data.model)
                            if prompt then
                                dirtyTarget = { model = data.model, part = data.part, prompt = prompt }
                                break
                            end
                        end
                    end
                end

                if dirtyTarget then
                    if tool.Parent ~= myChar then
                        pcall(function() myHum:EquipTool(tool) end)
                        task.wait(0.3)
                    end

                    local targetPos = dirtyTarget.part.Position
                    local safePos = getSafeGroundPos(targetPos, 2.5)

                    SafeTeleport(CFrame.new(safePos), false, "Instant TP (Safe 1.8s)")
                    myRoot.AssemblyLinearVelocity = Vector3.zero
                    task.wait(0.25)

                    if not AutomationSettings.AutoWashBabi then return false end

                    myRoot.Anchored = true
                    myRoot.CFrame = CFrame.lookAt(myRoot.Position, Vector3.new(targetPos.X, myRoot.Position.Y, targetPos.Z))
                    task.wait(0.2)

                    local maxAttempt = 3
                    for washCycle = 1, maxAttempt do
                        if not AutomationSettings.AutoWashBabi then break end
                        if not isBabiDirty(dirtyTarget.model) then
                            break
                        end

                        local currentPrompt = getGosokPrompt(dirtyTarget.model)
                        if not currentPrompt then
                            break
                        end

                        if tool.Parent ~= myChar then
                            pcall(function() myHum:EquipTool(tool) end)
                            task.wait(0.25)
                        end

                        local oldDist = currentPrompt.MaxActivationDistance
                        local oldLOS = currentPrompt.RequiresLineOfSight
                        currentPrompt.MaxActivationDistance = AutomationSettings.FarmingMode == "Risk (Fast/Ban Risk)" and 50 or math.max(oldDist or 10, 20)
                        currentPrompt.RequiresLineOfSight = false

                        local holdTime = (currentPrompt.HoldDuration and currentPrompt.HoldDuration > 0) and currentPrompt.HoldDuration or 1.2
                        if AutomationSettings.FarmingMode == "Legit (Safe)" then
                            pcall(function() currentPrompt:InputHoldBegin() end)
                            task.wait(holdTime + 0.4)
                            pcall(function() currentPrompt:InputHoldEnd() end)
                        else
                            pcall(function() currentPrompt:InputHoldBegin() end)
                            if fireproximityprompt then pcall(function() fireproximityprompt(currentPrompt) end) end
                            task.wait(0.1)
                            pcall(function() currentPrompt:InputHoldEnd() end)
                        end

                        pcall(function()
                            currentPrompt.MaxActivationDistance = oldDist
                            currentPrompt.RequiresLineOfSight = oldLOS
                        end)

                        task.wait(0.4)
                        if not isBabiDirty(dirtyTarget.model) then
                            break
                        end
                    end

                    _G.WashedPigsCooldown[dirtyTarget.model] = tick()
                    myRoot.Anchored = false
                    pcall(function() myHum:UnequipTools() end)
                    washProcessed = true
                    task.wait(AutomationSettings.BabiDelay or 2)
                else
                    _G.LastWashCheck = tick()
                    pcall(function() myHum:UnequipTools() end)
                end
            end
        else
            if not _G.L2WashNotifSent or (tick() - _G.L2WashNotifSent > 30) then
                _G.L2WashNotifSent = tick()
                Window:Notify({Title = "Auto Wash", Content = "Brush (Pengosok) not found in inventory!", Duration = 3})
            end
        end
    end
end
if washProcessed then return true end

    return false
end

-- Logic Auto Ayam
local function findChildByPrefixAyam(parent, prefix)
    if not parent then return nil end
    for _, child in ipairs(parent:GetChildren()) do
        if child.Name == prefix or child.Name:sub(1, #prefix) == prefix then
            return child
        end
    end
    return nil
end

local function getAyamTool(keyword, exactItemId)
    local myChar = Players.LocalPlayer.Character
    local bp = Players.LocalPlayer:FindFirstChild("Backpack")
    local keywordLow = string.lower(keyword)

    if exactItemId then
        local containers = {myChar, bp}
        for _, c in ipairs(containers) do
            if c then
                for _, t in ipairs(c:GetChildren()) do
                    if t:IsA("Tool") and t:GetAttribute("ItemId") == exactItemId then
                        return t
                    end
                end
            end
        end
        return nil
    end

    if myChar then
        for _, t in ipairs(myChar:GetChildren()) do
            if t:IsA("Tool") and string.find(string.lower(t.Name), keywordLow) then return t end
        end
    end
    if bp then
        for _, t in ipairs(bp:GetChildren()) do
            if t:IsA("Tool") and string.find(string.lower(t.Name), keywordLow) then return t end
        end
    end
    return nil
end

local function getAyamLabelText(targetKandang, attachmentName)
    local att = findChildByPrefixAyam(targetKandang, attachmentName)
    if not att then return nil end
    local label = att:FindFirstChild("Label")
    if not label then return nil end
    local txt = label:FindFirstChild("TextLabel")
    if not txt then return nil end
    local attr = txt:GetAttribute("LokSumber")
    if attr then return attr end
    return txt.Text
end

local function parseRatioText(text)
    if not text then return 0, 12 end
    local cur, max = string.match(text, "(%d+)%s*/%s*(%d+)")
    if cur and max then return tonumber(cur), tonumber(max) end
    return 0, 12
end

local function getAyamKandangSlots(kandang)
    local info = kandang:FindFirstChild("Info")
    if not info then return 0, 4 end
    for _, desc in ipairs(info:GetDescendants()) do
        if desc:IsA("TextLabel") and desc.Name == "Baris2" then
            local attr = desc:GetAttribute("LokSumber")
            local txt = attr or desc.Text
            local cur, max = string.match(txt, "(%d+)%s*/%s*(%d+)")
            if cur and max then return tonumber(cur), tonumber(max) end
        end
    end
    return 0, 4
end

_G.L2LastHatchAyam = _G.L2LastHatchAyam or 0
_G.L2LastTakeChickenNotif = _G.L2LastTakeChickenNotif or 0

local function RunAutoAyam()
    local myChar = Players.LocalPlayer.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
    if not (myRoot and myHum) then return false end

    local myUserIdStr = tostring(Players.LocalPlayer.UserId)
    local targetKandang = PigTas.FindKandang("KandangAyam_", myUserIdStr)
    if not targetKandang then return false end

local function getAyamLevel()
    local info = targetKandang:FindFirstChild("Info")
    if info then
        for _, desc in ipairs(info:GetDescendants()) do
            if desc:IsA("TextLabel") and desc.Name == "Baris1" then
                local n = string.match(desc.Text or "", "Lv%s*(%d+)")
                if n then return tonumber(n) end
                local a = desc:GetAttribute("LokAngka")
                if a then return tonumber(a) end
            end
        end
    end
    return 1
end

local function getSafeGroundPos(rawPos, lateralOffset)
    lateralOffset = lateralOffset or 3.5
    local char = myChar
    local params = RaycastParams.new()
    params.FilterDescendantsInstances = { char, targetKandang }
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.IgnoreWater = true

    local from = Vector3.new(rawPos.X, rawPos.Y + 80, rawPos.Z)
    local hit = workspace:Raycast(from, Vector3.new(0, -200, 0), params)
    local groundY = hit and (hit.Position.Y + 3.5) or (rawPos.Y + 3.5)

    local dir = Vector3.new(myRoot.Position.X - rawPos.X, 0, myRoot.Position.Z - rawPos.Z)
    if dir.Magnitude < 0.1 then dir = Vector3.new(1, 0, 0) end
    local safeXZ = Vector3.new(rawPos.X, 0, rawPos.Z) + dir.Unit * lateralOffset

    return Vector3.new(safeXZ.X, groundY, safeXZ.Z)
end

local function moveToObject(rawPos, lateralOffset)
    local safePos = getSafeGroundPos(rawPos, lateralOffset)
    local method = AutomationSettings.TeleportMethod

    if method == "Auto Walk (Smart AI)" then
        if (myRoot.Position - safePos).Magnitude <= 4 then return end
        myHum.WalkSpeed = 20
        local path = game:GetService("PathfindingService"):CreatePath({
            AgentRadius = 2.0, AgentHeight = 5.0, AgentCanJump = true, WaypointSpacing = 4
        })
        local success, _ = pcall(function() path:ComputeAsync(myRoot.Position, safePos) end)
        if success and path.Status == Enum.PathStatus.Success then
            for i, wp in ipairs(path:GetWaypoints()) do
                if i == 1 then continue end
                if not (AutomationSettings.AutoFeedAyam or AutomationSettings.AutoTakeEggAyam or AutomationSettings.AutoHatchEggAyam or AutomationSettings.AutoTakeChickenAyam) then break end
                if wp.Action == Enum.PathWaypointAction.Jump then myHum.Jump = true end
                myHum:MoveTo(wp.Position)
                local timer = 0
                while (myRoot.Position - wp.Position).Magnitude > 4 and timer < 3 do
                    task.wait(0.1)
                    timer = timer + 0.1
                end
            end
        else
            myHum:MoveTo(safePos)
            local timer = 0
            while (myRoot.Position - safePos).Magnitude > 5 and timer < 5 do
                task.wait(0.1)
                timer = timer + 0.1
            end
        end
    else
        local dist = (myRoot.Position - safePos).Magnitude
        if dist > 6 then
            SafeTeleport(CFrame.new(safePos), false, method)
            myRoot.AssemblyLinearVelocity = Vector3.zero
            task.wait(0.5)
        end
    end
end

local function teleportToPen()
    local refPart = targetKandang:FindFirstChild("Base") or targetKandang:FindFirstChild("Lantai", true)
    local centerPos
    if refPart and refPart:IsA("BasePart") then
        centerPos = Vector3.new(refPart.Position.X, refPart.Position.Y + (refPart.Size.Y / 2), refPart.Position.Z)
    else
        centerPos = targetKandang:GetPivot().Position
    end
    local safePos = getSafeGroundPos(centerPos, 0)
    if (myRoot.Position - safePos).Magnitude > 20 then
        local method = AutomationSettings.TeleportMethod
        if method == "Auto Walk (Smart AI)" then
            moveToObject(centerPos, 0)
        else
            SafeTeleport(CFrame.new(safePos), false, method)
            myRoot.AssemblyLinearVelocity = Vector3.zero
            task.wait(0.5)
        end
    end
end

local function faceAndHold(prompt)
    local pp = prompt.Parent
    local wp
    if pp:IsA("BasePart") then wp = pp.Position
    elseif pp:IsA("Attachment") then wp = pp.WorldPosition
    else return end

    myRoot.AssemblyLinearVelocity = Vector3.zero
    myRoot.Anchored = true
    myRoot.CFrame = CFrame.lookAt(myRoot.Position, Vector3.new(wp.X, myRoot.Position.Y, wp.Z))
    task.wait(0.2)

    local oldDist = prompt.MaxActivationDistance
    local oldLOS = prompt.RequiresLineOfSight
    prompt.MaxActivationDistance = AutomationSettings.FarmingMode == "Risk (Fast/Ban Risk)" and 50 or math.max(oldDist or 10, 20)
    prompt.RequiresLineOfSight = false
    task.wait(0.1)

    local holdTime = (prompt.HoldDuration and prompt.HoldDuration > 0) and prompt.HoldDuration or 0.5
    if AutomationSettings.FarmingMode == "Legit (Safe)" then
        pcall(function() prompt:InputHoldBegin() end)
        task.wait(holdTime + 0.8)
        pcall(function() prompt:InputHoldEnd() end)
    else
        pcall(function() prompt:InputHoldBegin() end)
        if fireproximityprompt then pcall(function() fireproximityprompt(prompt) end) end
        task.wait(0.1)
        pcall(function() prompt:InputHoldEnd() end)
    end

    pcall(function()
        prompt.MaxActivationDistance = oldDist
        prompt.RequiresLineOfSight = oldLOS
    end)

    task.wait(0.5)
    myRoot.Anchored = false
end

local ayamLevel = getAyamLevel()
local minBetina = (ayamLevel >= 2) and 2 or 1

local function isAyamMengerami(model)
    if not model then return false end
    for _, desc in ipairs(model:GetDescendants()) do
        if desc:IsA("TextLabel") and desc.Text ~= "" then
            local t = string.lower(desc.Text)
            if string.find(t, "mengerami") or string.find(t, "ngeram") or string.find(t, "eram") then
                return true
            end
        end
        if desc:IsA("ProximityPrompt") then
            local act = string.lower(desc.ActionText or "")
            local obj = string.lower(desc.ObjectText or "")
            if string.find(act, "mengerami") or string.find(obj, "mengerami") or string.find(act, "ngeram") then
                return true
            end
        end
        if desc:IsA("StringValue") then
            local val = string.lower(tostring(desc.Value or ""))
            if string.find(val, "eram") then return true end
        end
    end
    if model:GetAttribute("Mengerami") == true or model:GetAttribute("Eram") == true then
        return true
    end
    return false
end

if AutomationSettings.AutoFeedAyam then
    local tempatMakan = findChildByPrefixAyam(targetKandang, "TempatMakan")
    local pakanPrompt = tempatMakan and tempatMakan:FindFirstChild("PakanPrompt")
    if pakanPrompt and pakanPrompt.Enabled then
        local pakanText = getAyamLabelText(targetKandang, "TempatMakan")
        local cur, max = parseRatioText(pakanText)
        if cur <= 0 then
            local foodTool = PigTas.GetFoodTool("Jagung")
            if not foodTool then
                ThrottledNotify("ayam_jagung", "Auto Ayam", "Corn is not in the bag!", 3)
                task.wait(3)
            else
                teleportToPen()
                local pp = pakanPrompt.Parent
                local targetPos
                if pp:IsA("BasePart") then
                    targetPos = pp.Position + Vector3.new(0, 3, 0)
                elseif pp:IsA("Attachment") then
                    targetPos = pp.WorldPosition + Vector3.new(0, 3, 0)
                end
                if targetPos then
                    moveToObject(pp:IsA("Attachment") and pp.WorldPosition or pp.Position, 3.5)
                    myHum:EquipTool(foodTool)
                    task.wait(0.3)
                    faceAndHold(pakanPrompt)
                    pcall(function() myHum:UnequipTools() end)
                    return true
                end
            end
        end
    end
end

if AutomationSettings.AutoTakeEggAyam then
    local telurText = getAyamLabelText(targetKandang, "Telur")
    local cur, max = parseRatioText(telurText)
    if cur >= max then
        local telurAtt = findChildByPrefixAyam(targetKandang, "Telur")
        local ambilPrompt = telurAtt and telurAtt:FindFirstChild("AmbilPrompt")
        if ambilPrompt and ambilPrompt.Enabled then
            teleportToPen()
            local pp = ambilPrompt.Parent
            local targetPos
            if pp:IsA("BasePart") then
                targetPos = pp.Position + Vector3.new(0, 3, 0)
            elseif pp:IsA("Attachment") then
                targetPos = pp.WorldPosition + Vector3.new(0, 3, 0)
            end
            if targetPos then
                moveToObject(pp:IsA("Attachment") and pp.WorldPosition or pp.Position, 3.0)
                faceAndHold(ambilPrompt)
                return true
            end
        end
    end
end

if AutomationSettings.AutoTakeChickenAyam then
    local sel = AutomationSettings.SelectedTakeAyam or { ["Ayam Kampung"] = true }

    local betinaList = {
        "Ayam Kampung",
        "Ayam Kedu",
        "Ayam Pelung",
        "Ayam Kate",
        "Ayam Cemani",
    }

    local betinaPriority = {
        ["Ayam Kampung"] = 1,
        ["Ayam Kedu"]    = 2,
        ["Ayam Pelung"]  = 3,
        ["Ayam Kate"]    = 4,
        ["Ayam Cemani"]  = 5,
    }

    local wantAnakList = {
        { display = "Anak Ayam Imut Putih",   id = "AnakImutPutih",   short = "imutputih" },
        { display = "Anak Ayam Imut Kuning",  id = "AnakImutKuning",  short = "imutkuning" },
        { display = "Anak Ayam Imut Cokelat", id = "AnakImutCokelat", short = "imutcokelat" },
        { display = "Anak Ayam Imut Abu",     id = "AnakImutAbu",     short = "imutabu" },
        { display = "Anak Ayam Imut Hitam",   id = "AnakImutHitam",   short = "imuthitam" },
        { display = "Anak Ayam Imut Pink",    id = "AnakImutPink",    short = "imutpink" },
        { display = "Anak Ayam Belang",       id = "AnakBelang",      short = "belang" },
        { display = "Anak Ayam Kelinci",      id = "AnakKelinci",     short = "kelinci" },
        { display = "Anak Ayam Kuning",       id = "AnakKuning",      short = "kuning" },
        { display = "Anak Ayam Merah",        id = "AnakMerah",       short = "merah" },
        { display = "Anak Ayam Hijau",        id = "AnakHijau",       short = "hijau" },
        { display = "Anak Ayam Biru",         id = "AnakBiru",        short = "biru" },
        { display = "Anak Ayam Pink",         id = "AnakPink",        short = "pink" },
        { display = "Anak Ayam Hitam",        id = "AnakHitam",       short = "hitam" },
    }

    local wantAnyBetina = false
    for _, bName in ipairs(betinaList) do
        if sel[bName] == true then
            wantAnyBetina = true
            break
        end
    end

    local function collectModelText(model)
        local parts = { model.Name }
        for _, v in pairs(model:GetAttributes()) do
            table.insert(parts, tostring(v))
        end
        for _, desc in ipairs(model:GetDescendants()) do
            if desc:IsA("ProximityPrompt") then
                table.insert(parts, desc.ObjectText or "")
                table.insert(parts, desc.ActionText or "")
                for _, v in pairs(desc:GetAttributes()) do
                    table.insert(parts, tostring(v))
                end
            elseif desc:IsA("TextLabel") then
                table.insert(parts, desc.Text or "")
            elseif desc:IsA("StringValue") then
                table.insert(parts, desc.Value or "")
            end
        end
        return string.lower(table.concat(parts, " "))
    end

    local function getBetinaDisplay(allText)
        for _, bName in ipairs(betinaList) do
            local low = string.lower(bName)
            local noSpace = string.gsub(low, "%s+", "")
            local shortKey = string.lower(string.gsub(bName, "Ayam ", ""))
            if string.find(allText, low, 1, true) or string.find(allText, noSpace, 1, true) or string.find(allText, shortKey, 1, true) then
                return bName
            end
        end
        return nil
    end

    local function getAnakDisplay(allText)
        for _, entry in ipairs(wantAnakList) do
            local dLow = string.lower(entry.display)
            local idLow = string.lower(entry.id)
            if string.find(allText, dLow, 1, true) or string.find(allText, idLow, 1, true) or string.find(allText, entry.short, 1, true) then
                return entry.display
            end
        end
        return nil
    end

    local candidates = {}
    local totalBetina = 0

    for _, child in ipairs(targetKandang:GetChildren()) do
        if child:IsA("Model") then
            local allText = collectModelText(child)
            local nameLow = string.lower(child.Name)
            local jenis = nil
            local betinaName = nil
            local anakName = nil

            if string.find(nameLow, "anak") or string.find(allText, "anak ayam") then
                jenis = "anak"
                anakName = getAnakDisplay(allText)
            elseif not string.find(nameLow, "jantan") and not string.find(allText, "ayam jantan") then
                local bMatch = getBetinaDisplay(allText)
                if bMatch or string.find(nameLow, "betina") then
                    jenis = "betina"
                    betinaName = bMatch or "Ayam Kampung"
                end
            end

            if jenis then
                if jenis == "betina" then
                    totalBetina = totalBetina + 1
                end

                local rootPart = child:FindFirstChild("RootPart")
                local prompt = rootPart and rootPart:FindFirstChild("AmbilAyamPrompt")
                if not prompt then
                    prompt = child:FindFirstChild("AmbilAyamPrompt", true)
                end

                if prompt and prompt.Enabled and not isAyamMengerami(child) then
                    table.insert(candidates, {
                        model = child,
                        jenis = jenis,
                        betinaName = betinaName,
                        anakName = anakName,
                        prompt = prompt,
                    })
                end
            end
        end
    end

    local target = nil

    if wantAnyBetina and totalBetina > minBetina then
        local betinaCandidates = {}
        for _, a in ipairs(candidates) do
            if a.jenis == "betina" and a.betinaName and sel[a.betinaName] == true then
                table.insert(betinaCandidates, a)
            end
        end
        table.sort(betinaCandidates, function(x, y)
            return (betinaPriority[x.betinaName] or 99) < (betinaPriority[y.betinaName] or 99)
        end)
        if #betinaCandidates > 0 then
            target = betinaCandidates[1]
        end
    end

    if not target then
        for _, a in ipairs(candidates) do
            if a.jenis == "anak" and a.anakName and sel[a.anakName] == true then
                target = a
                break
            end
        end
    end

    if target then
        local rootPart = target.model:FindFirstChild("RootPart") or target.prompt.Parent
        local targetPos
        if rootPart:IsA("BasePart") then
            targetPos = rootPart.Position + Vector3.new(0, 3, 0)
        elseif rootPart:IsA("Attachment") then
            targetPos = rootPart.WorldPosition + Vector3.new(0, 3, 0)
        end

        if targetPos then
            teleportToPen()
            moveToObject(rootPart:IsA("Attachment") and rootPart.WorldPosition or rootPart.Position, 3.0)
            faceAndHold(target.prompt)
            return true
        end
    else
        if wantAnyBetina and totalBetina <= minBetina and tick() - _G.L2LastTakeChickenNotif >= 30 then
            _G.L2LastTakeChickenNotif = tick()
            Window:Notify({
                Title = "Auto Take Chicken",
                Content = "Coop Lv" .. ayamLevel .. " — need at least " .. minBetina .. " hen(s) left",
                Duration = 4,
            })
        end
    end
end

if AutomationSettings.AutoHatchEggAyam then
    local kCur, kMax = getAyamKandangSlots(targetKandang)
    local kandangPenuh = (kCur >= kMax)

    if not kandangPenuh and tick() - _G.L2LastHatchAyam >= 5 then
        local telurTool = getAyamTool("telur", "Telur")
        if telurTool then
            for _, child in ipairs(targetKandang:GetChildren()) do
                if child.Name:sub(1, 9) == "Penetasan" then
                    local tetasPrompt = child:FindFirstChild("TetasPrompt")
                    if tetasPrompt and tetasPrompt.Enabled then
                        teleportToPen()
                        local pp = tetasPrompt.Parent
                        local targetPos
                        if pp:IsA("BasePart") then
                            targetPos = pp.Position + Vector3.new(0, 3, 0)
                        elseif pp:IsA("Attachment") then
                            targetPos = pp.WorldPosition + Vector3.new(0, 3, 0)
                        end
                        if targetPos then
                            moveToObject(pp:IsA("Attachment") and pp.WorldPosition or pp.Position, 3.0)
                            myHum:EquipTool(telurTool)
                            task.wait(0.3)
                            faceAndHold(tetasPrompt)
                            pcall(function() myHum:UnequipTools() end)
                            _G.L2LastHatchAyam = tick()
                            return true
                        end
                    end
                end
            end
        end
    end
end

    return false
end

-- LOGIC: AUTO SAPI
local function findChildByPrefixSapi(parent, prefix)
    if not parent then return nil end
    for _, child in ipairs(parent:GetChildren()) do
        if child.Name == prefix or child.Name:sub(1, #prefix) == prefix then
            return child
        end
    end
    return nil
end

local function getSapiTool(keyword, exactItemId)
    local myChar = Players.LocalPlayer.Character
    local bp = Players.LocalPlayer:FindFirstChild("Backpack")
    local keywordLow = string.lower(keyword)

    if exactItemId then
        local containers = {myChar, bp}
        for _, c in ipairs(containers) do
            if c then
                for _, t in ipairs(c:GetChildren()) do
                    if t:IsA("Tool") and t:GetAttribute("ItemId") == exactItemId then
                        return t
                    end
                end
            end
        end
        return nil
    end

    if myChar then
        for _, t in ipairs(myChar:GetChildren()) do
            if t:IsA("Tool") and string.find(string.lower(t.Name), keywordLow) then return t end
        end
    end
    if bp then
        for _, t in ipairs(bp:GetChildren()) do
            if t:IsA("Tool") and string.find(string.lower(t.Name), keywordLow) then return t end
        end
    end
    return nil
end

local function getSapiLabelText(targetKandang, attachmentName)
    local att = findChildByPrefixSapi(targetKandang, attachmentName)
    if not att then return nil end
    local label = att:FindFirstChild("Label")
    if not label then return nil end
    local txt = label:FindFirstChild("TextLabel")
    if not txt then return nil end
    local attr = txt:GetAttribute("LokSumber")
    if attr then return attr end
    return txt.Text
end

local function parseRatioTextSapi(text)
    if not text then return 0, 12 end
    local cur, max = string.match(text, "(%d+)%s*/%s*(%d+)")
    if cur and max then return tonumber(cur), tonumber(max) end
    return 0, 12
end

local function RunAutoSapi()
    local myChar = Players.LocalPlayer.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
    if not (myRoot and myHum) then return false end

    local myUserIdStr = tostring(Players.LocalPlayer.UserId)
    local targetKandang = PigTas.FindKandang("KandangSapi_", myUserIdStr)
    if not targetKandang then return false end

local function getSafeGroundPos(rawPos, lateralOffset)
    lateralOffset = lateralOffset or 3.5
    local char = myChar
    local params = RaycastParams.new()
    params.FilterDescendantsInstances = { char, targetKandang }
    params.FilterType = Enum.RaycastFilterType.Exclude
    params.IgnoreWater = true

    local from = Vector3.new(rawPos.X, rawPos.Y + 80, rawPos.Z)
    local hit = workspace:Raycast(from, Vector3.new(0, -200, 0), params)
    local groundY = hit and (hit.Position.Y + 3.5) or (rawPos.Y + 3.5)

    local dir = Vector3.new(myRoot.Position.X - rawPos.X, 0, myRoot.Position.Z - rawPos.Z)
    if dir.Magnitude < 0.1 then dir = Vector3.new(1, 0, 0) end
    local safeXZ = Vector3.new(rawPos.X, 0, rawPos.Z) + dir.Unit * lateralOffset

    return Vector3.new(safeXZ.X, groundY, safeXZ.Z)
end

local function moveToObject(rawPos, lateralOffset)
    local safePos = getSafeGroundPos(rawPos, lateralOffset)
    local method = AutomationSettings.TeleportMethod

    if method == "Auto Walk (Smart AI)" then
        if (myRoot.Position - safePos).Magnitude <= 4 then return end
        myHum.WalkSpeed = 20
        local path = game:GetService("PathfindingService"):CreatePath({
            AgentRadius = 2.0, AgentHeight = 5.0, AgentCanJump = true, WaypointSpacing = 4
        })
        local success, _ = pcall(function() path:ComputeAsync(myRoot.Position, safePos) end)
        if success and path.Status == Enum.PathStatus.Success then
            for i, wp in ipairs(path:GetWaypoints()) do
                if i == 1 then continue end
                if not (AutomationSettings.AutoFeedSapi or AutomationSettings.AutoTakeMilkSapi) then break end
                if wp.Action == Enum.PathWaypointAction.Jump then myHum.Jump = true end
                myHum:MoveTo(wp.Position)
                local timer = 0
                while (myRoot.Position - wp.Position).Magnitude > 4 and timer < 3 do
                    task.wait(0.1)
                    timer = timer + 0.1
                end
            end
        else
            myHum:MoveTo(safePos)
            local timer = 0
            while (myRoot.Position - safePos).Magnitude > 5 and timer < 5 do
                task.wait(0.1)
                timer = timer + 0.1
            end
        end
    else
        local dist = (myRoot.Position - safePos).Magnitude
        if dist > 6 then
            SafeTeleport(CFrame.new(safePos), false, method)
            myRoot.AssemblyLinearVelocity = Vector3.zero
            task.wait(0.5)
        end
    end
end

local function teleportToPen()
    local refPart = targetKandang:FindFirstChild("Base") or targetKandang:FindFirstChild("Lantai", true)
    local centerPos
    if refPart and refPart:IsA("BasePart") then
        centerPos = Vector3.new(refPart.Position.X, refPart.Position.Y + (refPart.Size.Y / 2), refPart.Position.Z)
    else
        centerPos = targetKandang:GetPivot().Position
    end
    local safePos = getSafeGroundPos(centerPos, 0)
    if (myRoot.Position - safePos).Magnitude > 20 then
        local method = AutomationSettings.TeleportMethod
        if method == "Auto Walk (Smart AI)" then
            moveToObject(centerPos, 0)
        else
            SafeTeleport(CFrame.new(safePos), false, method)
            myRoot.AssemblyLinearVelocity = Vector3.zero
            task.wait(0.5)
        end
    end
end

    local function faceAndHold(prompt)
        local pp = prompt.Parent
        local wp
        if pp:IsA("BasePart") then wp = pp.Position
        elseif pp:IsA("Attachment") then wp = pp.WorldPosition
        else return end

        myRoot.AssemblyLinearVelocity = Vector3.zero
        myRoot.Anchored = true
        myRoot.CFrame = CFrame.lookAt(myRoot.Position, Vector3.new(wp.X, myRoot.Position.Y, wp.Z))
        task.wait(0.2)

        local oldDist = prompt.MaxActivationDistance
        local oldLOS = prompt.RequiresLineOfSight
        prompt.MaxActivationDistance = AutomationSettings.FarmingMode == "Risk (Fast/Ban Risk)" and 50 or math.max(oldDist or 10, 20)
        prompt.RequiresLineOfSight = false
        task.wait(0.1)

        local holdTime = (prompt.HoldDuration and prompt.HoldDuration > 0) and prompt.HoldDuration or 0.5
        if AutomationSettings.FarmingMode == "Legit (Safe)" then
            pcall(function() prompt:InputHoldBegin() end)
            task.wait(holdTime + 0.8)
            pcall(function() prompt:InputHoldEnd() end)
        else
            pcall(function() prompt:InputHoldBegin() end)
            if fireproximityprompt then pcall(function() fireproximityprompt(prompt) end) end
            task.wait(0.1)
            pcall(function() prompt:InputHoldEnd() end)
        end

        pcall(function()
            prompt.MaxActivationDistance = oldDist
            prompt.RequiresLineOfSight = oldLOS
        end)

        task.wait(0.5)
        myRoot.Anchored = false
    end

    if AutomationSettings.AutoFeedSapi then
        local tempatMakan = findChildByPrefixSapi(targetKandang, "TempatMakan")
        local pakanPrompt = tempatMakan and tempatMakan:FindFirstChild("PakanPrompt")
        if pakanPrompt and pakanPrompt.Enabled then
            local pakanText = getSapiLabelText(targetKandang, "TempatMakan")
            local cur, max = parseRatioTextSapi(pakanText)
            if cur <= 0 then
                local foodTool = PigTas.GetFoodTool("Jagung")
                if not foodTool then
                    ThrottledNotify("sapi_jagung", "Auto Sapi", "Corn is not in the bag!", 3)
                    task.wait(3)
                else
                    teleportToPen()
                    local pp = pakanPrompt.Parent
                    local targetPos
                    if pp:IsA("BasePart") then
                        targetPos = pp.Position + Vector3.new(0, 3, 0)
                    elseif pp:IsA("Attachment") then
                        targetPos = pp.WorldPosition + Vector3.new(0, 3, 0)
                    end
                    if targetPos then
                        moveToObject(pp:IsA("Attachment") and pp.WorldPosition or pp.Position, 3.5)
                        myHum:EquipTool(foodTool)
                        task.wait(0.3)
                        faceAndHold(pakanPrompt)
                        pcall(function() myHum:UnequipTools() end)
                        return true
                    end
                end
            end
        end
    end

    if AutomationSettings.AutoTakeMilkSapi then
        local susuText = getSapiLabelText(targetKandang, "Susu")
        local cur, max = parseRatioTextSapi(susuText)
        if cur >= max then
            local susuAtt = findChildByPrefixSapi(targetKandang, "Susu")
            local ambilPrompt = susuAtt and susuAtt:FindFirstChild("AmbilPrompt")
            if ambilPrompt and ambilPrompt.Enabled then
                teleportToPen()
                local pp = ambilPrompt.Parent
                local targetPos
                if pp:IsA("BasePart") then
                    targetPos = pp.Position + Vector3.new(0, 3, 0)
                elseif pp:IsA("Attachment") then
                    targetPos = pp.WorldPosition + Vector3.new(0, 3, 0)
                end
                if targetPos then
                    moveToObject(pp:IsA("Attachment") and pp.WorldPosition or pp.Position, 3.0)
                    faceAndHold(ambilPrompt)
                    return true
                end
            end
        end
    end

    return false
end

-- LOGIC: AUTO KEBUN
local PathfindingService = game:GetService("PathfindingService")

local function SmartWalkTo(targetPos)
    local char = Players.LocalPlayer.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not root or not hum then return end

    local dist = (root.Position - targetPos).Magnitude

if dist > 120 then
    SafeTeleport(CFrame.new(targetPos + Vector3.new(0, 3, 0)))
    task.wait(0.5)
    return
end

    hum.WalkSpeed = 20
    local path = PathfindingService:CreatePath({
        AgentRadius = 2.0,
        AgentHeight = 5.0,
        AgentCanJump = true,
        WaypointSpacing = 4
    })

    local success, _ = pcall(function()
        path:ComputeAsync(root.Position, targetPos)
    end)

    if success and path.Status == Enum.PathStatus.Success then
        local waypoints = path:GetWaypoints()
        for i = 2, #waypoints do
            if not (AutomationSettings.AutoPlantSmall or AutomationSettings.AutoWaterSmall or AutomationSettings.AutoHarvestSmall
                or AutomationSettings.AutoPlantBig or AutomationSettings.AutoWaterBig or AutomationSettings.AutoHarvestBig) then break end
            
            local wp = waypoints[i]
            if wp.Action == Enum.PathWaypointAction.Jump then
                hum.Jump = true
            end
            hum:MoveTo(wp.Position)
            
            local timer = 0
            while (root.Position - wp.Position).Magnitude > 3 and timer < 2 do
                task.wait(0.1)
                timer = timer + 0.1
            end
        end
    else
        hum:MoveTo(targetPos)
        local timer = 0
        while (root.Position - targetPos).Magnitude > 4 and timer < 3 do
            task.wait(0.1)
            timer = timer + 0.1
        end
    end
    root.AssemblyLinearVelocity = Vector3.zero
end

local function getFlexTool(toolName)
    if not toolName or toolName == "" then return nil end
    local char = Players.LocalPlayer.Character
    local bp = Players.LocalPlayer:FindFirstChild("Backpack")
    local nameLower = string.lower(toolName)
    
    if char then
        for _, t in ipairs(char:GetChildren()) do
            if t:IsA("Tool") and string.find(string.lower(t.Name), nameLower) then return t end
        end
    end
    if bp then
        for _, t in ipairs(bp:GetChildren()) do
            if t:IsA("Tool") and string.find(string.lower(t.Name), nameLower) then return t end
        end
    end
    return nil
end

local SeedHelper = { Klien = nil, Tried = false }

function SeedHelper.GetKlien()
    if SeedHelper.Klien then return SeedHelper.Klien end
    if SeedHelper.Tried then return nil end
    SeedHelper.Tried = true
    local ok, res = pcall(function()
        local bersama = ReplicatedStorage:FindFirstChild("Bersama") or ReplicatedStorage:WaitForChild("Bersama", 5)
        local mod = bersama and (bersama:FindFirstChild("TasKlien") or bersama:WaitForChild("TasKlien", 5))
        return mod and require(mod)
    end)
    if ok and type(res) == "table" then
        SeedHelper.Klien = res
    end
    return SeedHelper.Klien
end

function SeedHelper.GetTool(seedLabel)
    local tool = getFlexTool(seedLabel)
    if tool then return tool end

    local plantKey = string.gsub(tostring(seedLabel or ""), "^%s*[Bb]ibit%s+", "")
    if plantKey == "" then return nil end
    local tasKey = "bibit:" .. plantKey

    local klien = SeedHelper.GetKlien()
    if klien and type(klien.Jumlah) == "function" then
        local okJ, jumlah = pcall(klien.Jumlah, tasKey)
        if okJ and (tonumber(jumlah) or 0) <= 0 then
            return nil
        end
    end

    local held = false
    if _G.TasHotbar and type(_G.TasHotbar.Pegang) == "function" then
        local okH, resH = pcall(_G.TasHotbar.Pegang, tasKey)
        held = okH and resH == true
    end
    if not held and klien and type(klien.Pegang) == "function" then
        local okK, resK = pcall(klien.Pegang, tasKey)
        held = okK and resK == true
    end

    local t0 = os.clock()
    while os.clock() - t0 < 1.5 do
        tool = getFlexTool(seedLabel)
        if tool then return tool end
        task.wait(0.1)
    end
    return nil
end

local function GetPlantPos(plant)
    if plant:IsA("Model") then
        return plant:GetBoundingBox().Position
    elseif plant:IsA("BasePart") then
        return plant.Position
    end
    return nil
end

local function GetMaxSlotsFromPlot(plot)
    local attr = plot:GetAttribute("MaxSlot") or plot:GetAttribute("MaxSlots") or plot:GetAttribute("Slot")
    if attr then return tonumber(attr) end

    local labelPart = plot:FindFirstChild("Label")
    if labelPart then
        for _, desc in ipairs(labelPart:GetDescendants()) do
            if desc:IsA("TextLabel") then
                local t = desc.Text
                local pats = {
                    "(%d+)%s*/%s*%d+%s*slot",
                    "(%d+)%s*slot",
                    "slot%s*[:/=]%s*(%d+)",
                    "slot%s*(%d+)",
                    "maks%s*[:/=]?%s*(%d+)",
                    "max%s*[:/=]?%s*(%d+)",
                }
                for _, p in ipairs(pats) do
                    local n = string.match(t, p)
                    if n then return tonumber(n) end
                end
            end
        end
    end

    local lvl = plot:GetAttribute("Level") or 1
    if lvl >= 3 then return 24
    elseif lvl == 2 then return 12
    else return 6 end
end

local function HasPlantNear(point, plants, threshold)
    threshold = threshold or 2.5
    for _, plant in ipairs(plants) do
        local pos = GetPlantPos(plant)
        if pos and (pos - point).Magnitude < threshold then
            return true
        end
    end
    return false
end

local function BuildGridPointsSmall(plot, maxSlots)
    local yOffset = (plot.Size.Y / 2) + 0.1
    return { (plot.CFrame * CFrame.new(0, yOffset, 0)).Position }
end

_G.L2SmallWateredSet = _G.L2SmallWateredSet or setmetatable({}, {__mode = "k"})

local function ResetCharState()
    local myChar = Players.LocalPlayer.Character
    if not myChar then return end
    local root = myChar:FindFirstChild("HumanoidRootPart")
    if root then
        root.Anchored = false
        root.AssemblyLinearVelocity = Vector3.zero
        root.AssemblyAngularVelocity = Vector3.zero
    end
    local hum = myChar:FindFirstChildOfClass("Humanoid")
    if hum then
        pcall(function() hum:UnequipTools() end)
        pcall(function() hum:ChangeState(Enum.HumanoidStateType.Landing) end)
    end
end

local function RunAutoKebunDimension()
    local isActive = AutomationSettings.AutoPlantPotKecil or AutomationSettings.AutoWaterPotKecil or AutomationSettings.AutoHarvestPotKecil or AutomationSettings.AutoPlantPotBesar or AutomationSettings.AutoWaterPotBesar or AutomationSettings.AutoHarvestPotBesar
    if not isActive then return false end

    local myChar = Players.LocalPlayer.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
    if not (myRoot and myHum) then return false end

    local placedModels = workspace:FindFirstChild("PlacedModels")
    if not placedModels then return false end

    local remoteSiram = GetRemoteByLID("WaterSpray")
    local remoteTanam = GetRemoteByLID("PlantNotify")

    for _, pot in ipairs(placedModels:GetChildren()) do
        if pot.Name == "PotKecil" or pot.Name == "PotBesar" then
            local isKecil = (pot.Name == "PotKecil")
            local isBesar = (pot.Name == "PotBesar")
            
            local plantType = pot:GetAttribute("PlantType")
            local plantState = pot:GetAttribute("PlantState")
            local phase = pot:GetAttribute("Phase")
            local wet = pot:GetAttribute("Wet")
            
            local doPlant = ((isKecil and AutomationSettings.AutoPlantPotKecil) or (isBesar and AutomationSettings.AutoPlantPotBesar)) and not plantType
            local doWater = ((isKecil and AutomationSettings.AutoWaterPotKecil) or (isBesar and AutomationSettings.AutoWaterPotBesar)) and plantType and (wet == false or plantState == "growing")
            local doHarvest = ((isKecil and AutomationSettings.AutoHarvestPotKecil) or (isBesar and AutomationSettings.AutoHarvestPotBesar)) and plantType and (plantState == "ready" or phase == 3 or string.find(string.lower(tostring(plantState)), "ready"))

            if doPlant or doWater or doHarvest then
                local potPos = pot:GetPivot().Position
                if (myRoot.Position - potPos).Magnitude > 8 then
                    SafeTeleport(CFrame.new(potPos + Vector3.new(0, 3, 4)))
                    task.wait(0.5)
                end

                myRoot.AssemblyLinearVelocity = Vector3.zero
                myRoot.CFrame = CFrame.lookAt(myRoot.Position, Vector3.new(potPos.X, myRoot.Position.Y, potPos.Z))
                task.wait(0.2)

                if doPlant then
                    local seedName = isKecil and AutomationSettings.SelectedSeedPotKecil or AutomationSettings.SelectedSeedPotBesar
                    local tool = getFlexTool(seedName)
                    if tool then
                        myHum:EquipTool(tool)
                        task.wait(0.3)
                        local spawnTanaman = pot:FindFirstChild("SpawnTanaman", true)
                        local prompt = spawnTanaman and spawnTanaman:FindFirstChildWhichIsA("ProximityPrompt", true)
                        if prompt and prompt.Enabled then
                            local oldDist = prompt.MaxActivationDistance
                            prompt.MaxActivationDistance = 20
                            prompt.RequiresLineOfSight = false
                            pcall(function() prompt:InputHoldBegin() end)
                            task.wait((prompt.HoldDuration > 0 and prompt.HoldDuration or 1) + 0.5)
                            pcall(function() prompt:InputHoldEnd() end)
                            pcall(function() prompt.MaxActivationDistance = oldDist end)
                            pcall(function() myHum:UnequipTools() end)
                            return true
                        end
                    end
                elseif doWater then
                    local tool = getFlexTool("PenyiramTanaman")
                    if tool then
                        myHum:EquipTool(tool)
                        task.wait(0.3)
                        tool:Activate()
                        if remoteSiram then
                            pcall(function() remoteSiram:FireServer(potPos) end)
                        end
                        task.wait(AutomationSettings.WaterDelay or 0.7)
                        tool:Deactivate()
                        pcall(function() myHum:UnequipTools() end)
                        return true
                    end
                elseif doHarvest then
                    local harvestPrompt = nil
                    for _, desc in ipairs(pot:GetDescendants()) do
                        if desc:IsA("ProximityPrompt") and desc.Enabled then
                            local act = string.lower(desc.ActionText)
                            if string.find(act, "panen") or string.find(act, "ambil") or string.find(act, "petik") then
                                harvestPrompt = desc
                                break
                            end
                        end
                    end

                    if harvestPrompt then
                        local oldDist = harvestPrompt.MaxActivationDistance
                        harvestPrompt.MaxActivationDistance = 20
                        harvestPrompt.RequiresLineOfSight = false
                        pcall(function() harvestPrompt:InputHoldBegin() end)
                        task.wait((harvestPrompt.HoldDuration > 0 and harvestPrompt.HoldDuration or 1) + 0.5)
                        pcall(function() harvestPrompt:InputHoldEnd() end)
                        pcall(function() harvestPrompt.MaxActivationDistance = oldDist end)
                        return true
                    else
                        if remoteTanam then
                            pcall(function() remoteTanam:FireServer(pot) end)
                            task.wait(1)
                            return true
                        end
                    end
                end
            end
        end
    end
    return false
end

local function RunAutoKebunKecil()
    local isActive = AutomationSettings.AutoPlantSmall or AutomationSettings.AutoWaterSmall or AutomationSettings.AutoHarvestSmall
    if not isActive then return false end

    local myChar = Players.LocalPlayer.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
    local myUserId = Players.LocalPlayer.UserId
    if not (myRoot and myHum) then return false end

    local plotFolder = workspace:FindFirstChild("Plot")
    if not plotFolder then return false end

    local remoteTanam = GetRemoteByLID("Tanam")
    local remoteSiram = GetRemoteByLID("Siram")
    local remotePanen = GetRemoteByLID("Panen")

    for _, plotSub in ipairs(plotFolder:GetChildren()) do
        if not plotSub:IsA("Folder") then continue end

        local plot = plotSub:FindFirstChild("Lahan1")
        if not (plot and plot:IsA("BasePart")) then continue end
        if plot:GetAttribute("Owner") ~= myUserId then continue end

        local maxSlots = GetMaxSlotsFromPlot(plot)
        local tanamanFolder = plot:FindFirstChild("Tanaman")
        local plants = tanamanFolder and tanamanFolder:GetChildren() or {}
        local currentPlants = #plants

        local readyPlants, unreadyPlants = {}, {}
        for _, plant in ipairs(plants) do
            local r = plant:GetAttribute("Ready") == true
                or plant:GetAttribute("Ripe") == true
                or plant:GetAttribute("Matang") == true
                or plant:GetAttribute("Siap") == true
            if r then table.insert(readyPlants, plant)
            else table.insert(unreadyPlants, plant) end
        end

-- LOGIC: PRIORITAS 1 - WATER
if #unreadyPlants > 0 and AutomationSettings.AutoWaterSmall and remoteSiram then
    local needWater = {}
    local _nowWater = tick()
    for _, plant in ipairs(unreadyPlants) do
        local lastWater = _G.L2SmallWateredSet[plant]
        if not lastWater or (_nowWater - lastWater > 30) then
            table.insert(needWater, plant)
        end
    end

    if #needWater > 0 then
        local actualTool = getFlexTool("PenyiramTanaman")
        if not actualTool then
    ThrottledNotify("kebun_kecil_penyiram", "Auto Kebun", "Plant Waterer is out of stock/not available!", 3)
    return false
end

        myHum:EquipTool(actualTool)
        task.wait(0.3)
        local wateredAny = false

        for _, plant in ipairs(needWater) do
            if not AutomationSettings.AutoWaterSmall then break end
            if not plant.Parent then continue end

            local plantPos = GetPlantPos(plant)
            if not plantPos then continue end

            SmartWalkTo(Vector3.new(plantPos.X, myRoot.Position.Y, plantPos.Z + 2.5))
            myRoot.AssemblyLinearVelocity = Vector3.zero
            myRoot.Anchored = true
            task.wait(0.2)

            myRoot.CFrame = CFrame.lookAt(myRoot.Position, Vector3.new(plantPos.X, myRoot.Position.Y, plantPos.Z))
            if actualTool then actualTool:Activate() task.wait(0.15) end

            task.spawn(function() pcall(function() remoteSiram:FireServer(plantPos) end) end)
_G.L2SmallWateredSet[plant] = tick()
            task.wait(AutomationSettings.WaterDelay or 0.7)

            if actualTool then actualTool:Deactivate() end
            myRoot.Anchored = false
            wateredAny = true
        end

        task.wait(0.3)
        pcall(function() myHum:UnequipTools() end)
        if wateredAny then return true end
    end
end

-- LOGIC: PRIORITAS 2 - HARVEST
if #readyPlants > 0 and AutomationSettings.AutoHarvestSmall and remotePanen then
    for _, plant in ipairs(readyPlants) do
        if not AutomationSettings.AutoHarvestSmall then break end
        if not plant.Parent then continue end

        local plantPos = GetPlantPos(plant)
        if not plantPos then continue end

        SmartWalkTo(plantPos)
        myRoot.AssemblyLinearVelocity = Vector3.zero
        myRoot.Anchored = true
        task.wait(0.2)

        task.spawn(function() pcall(function() remotePanen:FireServer(plant) end) end)
        _G.L2SmallWateredSet[plant] = nil
        task.wait(AutomationSettings.HarvestDelay or 0.3)
        myRoot.Anchored = false
    end
    return true
end

-- LOGIC: PRIORITAS 3 - PLANT
if currentPlants < maxSlots and AutomationSettings.AutoPlantSmall and remoteTanam then
    local actualTool = SeedHelper.GetTool(AutomationSettings.SelectedSeedSmall)
    if not actualTool then
        ThrottledNotify("kebun_kecil_bibit_" .. AutomationSettings.SelectedSeedSmall, "Auto Kebun", AutomationSettings.SelectedSeedSmall .. " habis!", 3)
        return false
    end

    myHum:EquipTool(actualTool)
    task.wait(0.3)

    local gridPoints = BuildGridPointsSmall(plot, maxSlots)
    local point = gridPoints[1]
    if not point then
        pcall(function() myHum:UnequipTools() end)
        return false
    end

    SmartWalkTo(Vector3.new(point.X, myRoot.Position.Y, point.Z))
    myRoot.AssemblyLinearVelocity = Vector3.zero
    myRoot.Anchored = true
    task.wait(0.2)

    local plantedAny = false
    local safetyTimer = tick()

    while tick() - safetyTimer < 30 do
        if not AutomationSettings.AutoPlantSmall then break end

        local freshPlants = tanamanFolder and tanamanFolder:GetChildren() or {}
        if #freshPlants >= maxSlots then break end

        task.spawn(function() pcall(function() remoteTanam:FireServer(point) end) end)
        task.wait(AutomationSettings.PlantDelay or 0.3)
        plantedAny = true
    end

    myRoot.Anchored = false
    task.wait(0.3)
    pcall(function() myHum:UnequipTools() end)
    if plantedAny then return true end
    end
end

    return false
end

-- LOGIC: KEBUN BESAR
_G.L2BigBoxCache = _G.L2BigBoxCache or {}
_G.L2BigJustPlanted = _G.L2BigJustPlanted or {}

local function GetBoxNumber(box)
    return tonumber(string.match(box.Name, "LahanBox(%d+)")) or 999
end

local function IsBoxLocked(box)
    for _, desc in ipairs(box:GetDescendants()) do
        if desc:IsA("ProximityPrompt") and desc.Enabled then
            if string.find(string.lower(desc.ActionText or ""), "buka") then
                return true
            end
        end
    end
    return false
end

_G.L2BigWateredSet = _G.L2BigWateredSet or {}
_G.L2BigWaterRetry = _G.L2BigWaterRetry or {}

local function RunAutoKebunBesar()
    local isActive = AutomationSettings.AutoPlantBig or AutomationSettings.AutoWaterBig or AutomationSettings.AutoHarvestBig
    if not isActive then return false end

    local myChar = Players.LocalPlayer.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
    local myUserId = Players.LocalPlayer.UserId
    if not (myRoot and myHum) then return false end

    local plotFolder = workspace:FindFirstChild("Plot")
    if not plotFolder then return false end

    local remoteTanam = GetRemoteByLID("Tanam")
    local remoteSiram = GetRemoteByLID("Siram")
    local remotePanen = GetRemoteByLID("Panen")

    for _, plotSub in ipairs(plotFolder:GetChildren()) do
        if not plotSub:IsA("Folder") then continue end

        local lahan1 = plotSub:FindFirstChild("Lahan1")
        local isMyPlot = lahan1 and lahan1:GetAttribute("Owner") == myUserId
        if not isMyPlot then
            local lahanBesarChk = plotSub:FindFirstChild("LahanBesar")
            if lahanBesarChk and lahanBesarChk:GetAttribute("Owner") == myUserId then isMyPlot = true end
        end
        if not isMyPlot then continue end

        local lahanBesar = plotSub:FindFirstChild("LahanBesar")
        if not lahanBesar then continue end

        local tanamanFolder = lahan1 and lahan1:FindFirstChild("Tanaman")

        local boxes = {}
        local nowTick = tick()

        for _, box in ipairs(lahanBesar:GetChildren()) do
            if box:IsA("Model") and string.find(box.Name, "LahanBox") then
                local boxNum = tonumber(string.match(box.Name, "LahanBox(%d+)")) or 999
                local cacheKey = box:GetFullName()

                if IsBoxLocked(box) then continue end

                local point = box:FindFirstChild("Point")
                if point and point:IsA("Attachment") then
                    local boxPos = point.WorldPosition
                    local targetPlant = nil
                    local minDist = 15

                    if tanamanFolder then
                        for _, plant in ipairs(tanamanFolder:GetChildren()) do
                            local plantPos = GetPlantPos(plant)
                            if plantPos then
                                local dist = (plantPos - boxPos).Magnitude
                                if dist < minDist then
                                    minDist = dist
                                    targetPlant = plant
                                end
                            end
                        end
                    end

                    table.insert(boxes, {
                        box = box,
                        point = point,
                        plant = targetPlant,
                        worldPos = boxPos,
                        cacheKey = cacheKey,
                        boxNum = boxNum,
                    })
                end
            end
        end

        if #boxes == 0 then continue end
        table.sort(boxes, function(a, b) return a.boxNum < b.boxNum end)

        for _, info in ipairs(boxes) do
            if info.plant then
                local isReady = info.plant:GetAttribute("Ready") == true
                local isHarvested = info.plant:GetAttribute("Harvested") == true
                local isWet = info.plant:GetAttribute("Wet") == true
                
                local nameLow = string.lower(info.plant.Name)
                if string.find(nameLow, "fase3") or string.find(nameLow, "siap") or string.find(nameLow, "matang") then
                    isReady = true
                end

                if isReady and not isHarvested then
                    if AutomationSettings.AutoHarvestBig and remotePanen then
                        local plantPos = GetPlantPos(info.plant) or info.worldPos
                        
                        myRoot.AssemblyLinearVelocity = Vector3.zero
                        myRoot.CFrame = CFrame.new(plantPos.X, plantPos.Y + 3, plantPos.Z)
                        myRoot.Anchored = true
                        task.wait(0.2)
                        
                        task.spawn(function() pcall(function() remotePanen:FireServer(info.plant) end) end)
                        task.wait(AutomationSettings.HarvestDelay or 0.3)
                        myRoot.Anchored = false
                        _G.L2BigJustPlanted[info.cacheKey] = nil
                        
                        task.wait(0.4)
                        
                        local stillHasPlant = false
                        if tanamanFolder then
                            for _, p in ipairs(tanamanFolder:GetChildren()) do
                                local pp = GetPlantPos(p)
                                if pp and (pp - info.worldPos).Magnitude < 15 then
                                    stillHasPlant = true
                                    break
                                end
                            end
                        end
                        
                        if not stillHasPlant and AutomationSettings.AutoPlantBig and remoteTanam then
                            task.wait(0.3)
                            local actualTool = SeedHelper.GetTool(AutomationSettings.SelectedSeedBig)
                            if actualTool then
                                myHum:EquipTool(actualTool)
                                task.wait(0.2)
                                
                                local safePos = info.worldPos
                                myRoot.AssemblyLinearVelocity = Vector3.zero
                                myRoot.CFrame = CFrame.new(safePos.X, safePos.Y + 3, safePos.Z)
                                myRoot.Anchored = true
                                task.wait(0.2)
                                
                                _G.L2BigJustPlanted[info.cacheKey] = tick()
                                task.spawn(function() pcall(function() remoteTanam:FireServer(safePos) end) end)
                                task.wait(AutomationSettings.PlantDelay or 0.3)
                                myRoot.Anchored = false
                                task.wait(0.2)
                                pcall(function() myHum:UnequipTools() end)
                                
                                task.wait(0.5)
                                
                                local newPlant = nil
                                local minD = 15
                                if tanamanFolder then
                                    for _, p in ipairs(tanamanFolder:GetChildren()) do
                                        local pp = GetPlantPos(p)
                                        if pp then
                                            local d = (pp - info.worldPos).Magnitude
                                            if d < minD then
                                                minD = d
                                                newPlant = p
                                            end
                                        end
                                    end
                                end
                                
                                if newPlant and AutomationSettings.AutoWaterBig and remoteSiram then
                                    task.wait(0.5)
                                    local actualTool2 = getFlexTool("PenyiramTanaman")
                                    if actualTool2 then
                                        local plantPos2 = GetPlantPos(newPlant) or info.worldPos
                                        
                                        myRoot.AssemblyLinearVelocity = Vector3.zero
                                        myRoot.CFrame = CFrame.new(plantPos2.X, plantPos2.Y + 3, plantPos2.Z + 4)
                                        myRoot.CFrame = CFrame.lookAt(myRoot.Position, Vector3.new(plantPos2.X, myRoot.Position.Y, plantPos2.Z))
                                        myRoot.Anchored = true
                                        task.wait(0.25)
                                        
                                        if myHum:FindFirstChildOfClass("Tool") ~= actualTool2 then
                                            pcall(function() myHum:EquipTool(actualTool2) end)
                                            task.wait(0.35)
                                        end
                                        
                                        pcall(function() actualTool2:Activate() end)
                                        task.wait(0.15)
                                        pcall(function() remoteSiram:FireServer(plantPos2) end)
                                        task.wait(AutomationSettings.WaterDelay or 0.7)
                                        pcall(function() actualTool2:Deactivate() end)
                                        
                                        myRoot.Anchored = false
                                        task.wait(0.2)
                                        _G.L2BigWateredSet[info.cacheKey] = tick()
                                        _G.L2BigWaterRetry[info.cacheKey] = 0
                                        pcall(function() myHum:UnequipTools() end)
                                    end
                                end
                            end
                        end
                        
                        return true
                    end
                elseif not isReady and not isHarvested and not isWet then
                    if AutomationSettings.AutoWaterBig and remoteSiram then
                        local _nowWater = tick()
                        local waterKey = info.cacheKey
                        local lastWater = _G.L2BigWateredSet[waterKey]
                        local retryCount = _G.L2BigWaterRetry[waterKey] or 0
                        local cooldown = 10 + (retryCount * 5)
                        
                        if not lastWater or (_nowWater - lastWater > cooldown) then
                            local actualTool = getFlexTool("PenyiramTanaman")
                            if not actualTool then
                                ThrottledNotify("kebun_besar_penyiram", "Auto Kebun", "Penyiram Tanaman tidak ada!", 3)
                                return false
                            end
                            
                            local plantPos = GetPlantPos(info.plant) or info.worldPos
                            local groundY = plantPos.Y
                            
                            local myRoot2 = myChar:FindFirstChild("HumanoidRootPart")
                            local myHum2 = myChar:FindFirstChildOfClass("Humanoid")
                            if not myRoot2 or not myHum2 then return false end
                            
                            myRoot2.AssemblyLinearVelocity = Vector3.zero
                            myRoot2.AssemblyAngularVelocity = Vector3.zero
                            myRoot2.CFrame = CFrame.new(plantPos.X, groundY + 3, plantPos.Z + 4)
                            myRoot2.CFrame = CFrame.lookAt(myRoot2.Position, Vector3.new(plantPos.X, myRoot2.Position.Y, plantPos.Z))
                            myRoot2.Anchored = true
                            task.wait(0.25)
                            
                            if myHum2:FindFirstChildOfClass("Tool") ~= actualTool then
                                pcall(function() myHum2:EquipTool(actualTool) end)
                                task.wait(0.35)
                            end
                            
                            local airBefore = info.plant and info.plant:GetAttribute("AirSisa")
                            local wetBefore = info.plant and info.plant:GetAttribute("Wet")
                            
                            pcall(function() actualTool:Activate() end)
                            task.wait(0.15)
                            pcall(function() remoteSiram:FireServer(plantPos) end)
                            task.wait(AutomationSettings.WaterDelay or 0.7)
                            pcall(function() actualTool:Deactivate() end)
                            
                            myRoot2.Anchored = false
                            task.wait(0.25)
                            
                            local airAfter = info.plant and info.plant:GetAttribute("AirSisa")
                            local wetAfter = info.plant and info.plant:GetAttribute("Wet")
                            
                            local sukses = false
                            if wetAfter == true and wetBefore ~= true then
                                sukses = true
                            elseif airBefore ~= nil and airAfter ~= nil and airAfter > airBefore then
                                sukses = true
                            elseif wetAfter == true then
                                sukses = true
                            end
                            
                            if sukses then
                                _G.L2BigWateredSet[waterKey] = tick()
                                _G.L2BigWaterRetry[waterKey] = 0
                            else
                                _G.L2BigWaterRetry[waterKey] = retryCount + 1
                                if retryCount >= 2 then
                                    _G.L2BigWateredSet[waterKey] = tick()
                                    _G.L2BigWaterRetry[waterKey] = 0
                                end
                            end
                            
                            pcall(function() myHum2:UnequipTools() end)
                            task.wait(0.15)
                            return true
                        end
                    end
                end
            else
                if AutomationSettings.AutoPlantBig and remoteTanam then
                    local lastPlanted = _G.L2BigJustPlanted[info.cacheKey]
                    if not lastPlanted or (nowTick - lastPlanted > 5) then
                        local actualTool = SeedHelper.GetTool(AutomationSettings.SelectedSeedBig)
                        if not actualTool then
                            ThrottledNotify("kebun_besar_bibit", "Auto Kebun", AutomationSettings.SelectedSeedBig .. " habis!", 3)
                            return false
                        end
                        
                        myHum:EquipTool(actualTool)
                        task.wait(0.2)
                        
                        local safePos = info.worldPos
                        
                        myRoot.AssemblyLinearVelocity = Vector3.zero
                        myRoot.CFrame = CFrame.new(safePos.X, safePos.Y + 3, safePos.Z)
                        myRoot.Anchored = true
                        task.wait(0.2)

                        _G.L2BigJustPlanted[info.cacheKey] = tick()
                        task.spawn(function() pcall(function() remoteTanam:FireServer(safePos) end) end)
                        task.wait(AutomationSettings.PlantDelay or 0.3)
                        
                        myRoot.Anchored = false
                        task.wait(0.2)
                        pcall(function() myHum:UnequipTools() end)
                        return true
                    end
                end
            end
        end
    end
    return false
end

-- LOGIC: AUTO BUY TOKO BIBIT
task.spawn(function()
    while task.wait(1) do
        if AutomationSettings.AutoBuyNormal then
            local shopBuyRemote = GetRemoteByLID("ShopBuy")

            if shopBuyRemote and shopBuyRemote:IsA("RemoteFunction") then
                local hasSelection = false
                for _, isSelected in pairs(AutomationSettings.SelectedNormalItems) do
                    if isSelected then hasSelection = true break end
                end

                if hasSelection then
                    local qty = AutomationSettings.NormalBuyQuantity or 120

                    for itemName, isSelected in pairs(AutomationSettings.SelectedNormalItems) do
                        if isSelected and AutomationSettings.AutoBuyNormal then
                            local serverCode = string.gsub(itemName, "%s+", "")

                            task.spawn(function()
                                pcall(function()
                                    shopBuyRemote:InvokeServer(serverCode, qty)
                                end)
                            end)
                            task.wait(0.5)
                        end
                    end

                    task.wait(AutomationSettings.NormalBuyDelay or 300)
                else
                    task.wait(1)
                end
            else
                task.wait(1)
            end
        else
            task.wait(1)
        end
    end
end)

-- LOGIC: AUTO BUY TOKO ALAT
task.spawn(function()
    local hasBoughtDupaTonight = false
    while task.wait(1) do
        if AutomationSettings.AutoBuyAlat then
            local shopBuyRemote = GetRemoteByLID("ShopBuy")
            
            if shopBuyRemote and shopBuyRemote:IsA("RemoteFunction") then
                local currentClockTime = game:GetService("Lighting").ClockTime
                local isNight = (currentClockTime >= 18 or currentClockTime <= 6)

                if not isNight then
                    hasBoughtDupaTonight = false
                end

                for itemName, isSelected in pairs(AutomationSettings.SelectedAlatItems) do
                    if isSelected and AutomationSettings.AutoBuyAlat then
                        local serverCode = AlatCodeMap[itemName] or string.gsub(itemName, "%s+", "")
                        if itemName == "Dupa Pemikat" then
                            if isNight and not hasBoughtDupaTonight then
                                task.spawn(function()
                                    pcall(function() shopBuyRemote:InvokeServer(serverCode) end)
                                end)
                                hasBoughtDupaTonight = true
                                Window:Notify({Title = "Shop Auto Buy", Content = "Successfully purchased Lure Incense for tonight!", Duration = 3})
                                task.wait(0.5)
                            end
                        else
                            task.spawn(function()
                                pcall(function() shopBuyRemote:InvokeServer(serverCode) end)
                            end)
                            task.wait(0.5)
                        end
                    end
                end
                task.wait(AutomationSettings.AlatBuyDelay or 5)
            end
        end
    end
end)

-- LOGIC: AUTO BUY PRIA MISTERIUS
task.spawn(function()
    while task.wait(1) do
        if AutomationSettings.AutoBuyGaib then
            local gaibBuyRemote = GetRemoteByLID("GaibBuy")
            
            if gaibBuyRemote and gaibBuyRemote:IsA("RemoteFunction") then
                local myChar = Players.LocalPlayer.Character
                local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
                
                if myRoot then
                    local hasItemsToBuy = false
                    for _, isSelected in pairs(AutomationSettings.SelectedGaibItems) do
                        if isSelected then hasItemsToBuy = true break end
                    end
                    
                    if hasItemsToBuy then
                        local npcGaib = workspace:FindFirstChild("NpcMisterius", true)
                        
                        if npcGaib and npcGaib:IsA("BasePart") then
                            local dist = (myRoot.Position - npcGaib.Position).Magnitude
                            if dist > 15 then
                                SafeTeleport(npcGaib.CFrame * CFrame.new(0, 3, 3))
                                myRoot.AssemblyLinearVelocity = Vector3.new(0, 0, 0)
                                task.wait(0.5)
                            end
                            
                            for potionUI, isSelected in pairs(AutomationSettings.SelectedGaibItems) do
                                if isSelected and AutomationSettings.AutoBuyGaib then
                                    local serverCode = GaibCodeMap[potionUI] or string.gsub(potionUI, "%s+", "")
                                    
                                    task.spawn(function()

                                        pcall(function() gaibBuyRemote:InvokeServer(serverCode) end)
                                    end)
                                    task.wait(0.5)
                                end
                            end
                            task.wait(AutomationSettings.GaibBuyDelay or 5)
                        end
                    end
                end
            end
        end
    end
end)

-- LOGIC: AUTO GACHA PETI ARWAH
task.spawn(function()
    while task.wait(1) do
        if AutomationSettings.AutoGachaPeti then
            local gachaRemote = GetRemoteByLID("PetiArwahPull")
            
            if gachaRemote and gachaRemote:IsA("RemoteFunction") then
     
                task.spawn(function()
                    pcall(function() 
                        gachaRemote:InvokeServer(AutomationSettings.GachaAmount or 1) 
                    end)
                end)
                
                task.wait(AutomationSettings.GachaDelay or 2)
            end
        end
    end
end)

-- LOGIC: AUTO GACHA BABI
task.spawn(function()
    while task.wait(1) do
        if AutomationSettings.AutoGachaBabi then
            local npcBandar = workspace:FindFirstChild("BandarBabi", true)
            local myChar = Players.LocalPlayer.Character
            local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")

            if npcBandar and myRoot then
                local targetPos = npcBandar.Position + Vector3.new(3, 0, 0)
                local dist = (myRoot.Position - npcBandar.Position).Magnitude

                if dist > 15 then
                    SafeTeleport(CFrame.new(targetPos))
                    myRoot.AssemblyLinearVelocity = Vector3.zero

                    if AutomationSettings.TeleportMethod ~= "Auto Walk (Smart AI)" then
                        task.wait(0.5)
                    else
                        task.wait(0.2)
                    end
                end

                local remoteBandar = GetRemoteByLID("BabiBandar")
                local mataUang = (AutomationSettings.GachaBabiMethod == 1) and "Koin" or "Serpihan"
                local jumlah = AutomationSettings.GachaBabiAmount or 1

                task.spawn(function()
                    local success, result = pcall(function()
                        return remoteBandar:InvokeServer("beliInduk", {
                            mataUang = mataUang,
                            jumlah = jumlah
                        })
                    end)

                    if success then
                        if result then
                            local textHasil = ""
                            if type(result) == "table" then
                                for _, v in pairs(result) do
                                    textHasil = textHasil .. tostring(v) .. " "
                                end
                            else
                                textHasil = tostring(result)
                            end

                            if textHasil == "true" or textHasil == "true " then
                                textHasil = "Purchase successful!"
                            end

                            Window:Notify({
                                Title = "Pig Gacha",
                                Content = "Received: " .. textHasil,
                                Duration = 4
                            })
                        else
                            Window:Notify({
                                Title = "Gacha Failed",
                                Content = "Insufficient coins or your pig pen is full!",
                                Duration = 4
                            })
                        end
                    end
                end)

                task.wait(AutomationSettings.GachaBabiDelay or 2)
            end
        end
    end
end)

-- LOGIC: AUTO SELL BABI
task.spawn(function()
    while task.wait(2) do
        if AutomationSettings.AutoSellBabi then
            local myChar = Players.LocalPlayer.Character
            local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
            local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
            if not myRoot or not myHum then continue end

            local backpack = Players.LocalPlayer:FindFirstChild("Backpack")
            if not backpack then continue end

            local pigsToSell = {}
            local pigIds = {}
            local count = 0

local function isPigEligible(item)
    if not item:IsA("Tool") then return false end
    local nameLow = string.lower(item.Name)

    local weight = 0
    local attrW = item:GetAttribute("LokAngka")
        or item:GetAttribute("Berat")
        or item:GetAttribute("Weight")
    if attrW then weight = tonumber(attrW) or 0 end

    if weight == 0 then
        local m = string.match(nameLow, "(%d+)%s*kg") or string.match(nameLow, "%((%d+)")
        if m then weight = tonumber(m) or 0 end
    end

    local isNgepet = string.find(nameLow, "babi ngepet", 1, true) ~= nil
    local isBetinaBiasa = string.find(nameLow, "babi betina biasa", 1, true) ~= nil
    local isJantanBiasa = string.find(nameLow, "babi jantan biasa", 1, true) ~= nil
    local isBetinaSuper = string.find(nameLow, "babi betina super", 1, true) ~= nil
    local isJantanSuper = string.find(nameLow, "babi jantan super", 1, true) ~= nil
    local isBetinaPremium = string.find(nameLow, "babi betina premium", 1, true) ~= nil
    local isJantanPremium = string.find(nameLow, "babi jantan premium", 1, true) ~= nil

    if AutomationSettings.SelectedSellBabi["Babi Betina Biasa"] and isBetinaBiasa then return true end
    if AutomationSettings.SelectedSellBabi["Babi Jantan Biasa"] and isJantanBiasa then return true end
    if AutomationSettings.SelectedSellBabi["Babi Betina Super"] and isBetinaSuper then return true end
    if AutomationSettings.SelectedSellBabi["Babi Jantan Super"] and isJantanSuper then return true end
    if AutomationSettings.SelectedSellBabi["Babi Betina Premium"] and isBetinaPremium then return true end
    if AutomationSettings.SelectedSellBabi["Babi Jantan Premium"] and isJantanPremium then return true end

    if AutomationSettings.SelectedSellBabi["Babi Ngepet (<30kg)"] and isNgepet then
        if weight > 0 and weight < 30 then return true end
    end

    return false
end

            local function scanPigs(parent)
                for _, item in ipairs(parent:GetChildren()) do
                    if count >= (AutomationSettings.MaxSellBabiBatch or 20) then break end
                    if isPigEligible(item) then
                        local pigId = nil
                        for k, v in pairs(item:GetAttributes()) do
                            if type(v) == "string" and string.match(v, "^%x+$") and string.len(v) >= 6 and k ~= "ToolName" then
                                pigId = v
                                break
                            end
                        end
                        if not pigId then pigId = item:GetAttribute("id") or item:GetAttribute("Id") or item:GetAttribute("ID") end
                        
                        if pigId then
                            table.insert(pigIds, pigId)
                            table.insert(pigsToSell, item)
                            count = count + 1
                            
                        end
                    end
                end
            end

            scanPigs(myChar)
            scanPigs(backpack)
           
            local anySellSel = false
            for _, v in pairs(AutomationSettings.SelectedSellBabi or {}) do
                if v then
                    anySellSel = true
                    break
                end
            end

            if anySellSel and count < (AutomationSettings.MaxSellBabiBatch or 20) then
                local function recAsItem(rec)
                    local w = tonumber(rec.berat)
                    return {
                        Name = tostring(rec.nama or ""),
                        IsA = function() return true end,
                        GetAttribute = function(_, k)
                            if k == "Berat" then return w end
                            return nil
                        end
                    }
                end
                for _, rec in ipairs(TasAccess.ListPigs()) do
                    if count >= (AutomationSettings.MaxSellBabiBatch or 20) then break end
                    local pid = rec.id ~= nil and tostring(rec.id) or nil
                    if pid and not table.find(pigIds, pid) and isPigEligible(recAsItem(rec)) then
                        table.insert(pigIds, pid)
                        count = count + 1
                    end
                end
            end

            if count > 0 then
                local npcBandar = workspace:FindFirstChild("BandarBabi", true)
                if npcBandar then
                    local targetPos = npcBandar.Position + Vector3.new(3, 0, 0)
                    local dist = (myRoot.Position - targetPos).Magnitude
                    
                    if dist > 15 then
                        SafeTeleport(CFrame.new(targetPos))
                        myRoot.AssemblyLinearVelocity = Vector3.zero
                        if AutomationSettings.TeleportMethod ~= "Auto Walk (Smart AI)" then task.wait(0.3) else task.wait(0.1) end
                    end

                    local saleRes = nil
                    local remoteBandar = GetRemoteByLID("BabiBandar")
                    if remoteBandar and remoteBandar:IsA("RemoteFunction") then
                        pcall(function()
                            if count == 1 then
                                saleRes = remoteBandar:InvokeServer("jualBabi", { id = pigIds[1] })
                            else
                                saleRes = remoteBandar:InvokeServer("jualBanyak", { ids = pigIds })
                            end
                        end)
                    end
                    
task.wait(0.5)
local remaining = 0
for _, pigTool in ipairs(pigsToSell) do
    if pigTool and pigTool.Parent == backpack then
        remaining = remaining + 1
    end
end
local tasPigs = count - #pigsToSell
local sold = #pigsToSell - remaining
if tasPigs > 0 and saleRes ~= nil and saleRes ~= false then
    sold = sold + tasPigs
end
if sold > 0 then
    Window:Notify({Title = "Auto Sell", Content = "Successful wholesale sale " .. sold .. " pig tail!", Duration = 3})
else
    Window:Notify({Title = "Auto Sell", Content = "Failed to sell wholesale. The pig is still in the bag.", Duration = 3})
end
                end
            end
            
            task.wait(AutomationSettings.SellBabiDelay or 2)
        end
    end
end)

-- Logic Auto Trade Babi
local _L2LastTradeOfferSig = nil
local _L2LastTradeFire = 0
local _L2LastRequestTick = 0
_G.L2TradeOpen = false

local function FindPlayerByName(name)
    if not name or name == "" then return nil end
    local low = string.lower(name)
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= Players.LocalPlayer then
            if string.lower(p.Name) == low or string.lower(p.DisplayName) == low then
                return p
            end
        end
    end
    for _, p in ipairs(Players:GetPlayers()) do
        if p ~= Players.LocalPlayer then
            if string.find(string.lower(p.Name), low, 1, true) or string.find(string.lower(p.DisplayName), low, 1, true) then
                return p
            end
        end
    end
    return nil
end

local function MatchesSelectedTradeVarian(nameLow)
    local sel = AutomationSettings.SelectedTradeBabi
    if type(sel) ~= "table" then return false end

    local rules = {
        { key = "Babi Rusa", terms = {"babi rusa", "rusa"} },
        { key = "Babi Salju", terms = {"babi salju", "salju"} },
        { key = "Babi ES", terms = {"babi es"} },
        { key = "Babi Santa", terms = {"babi santa", "babi natal", "natal"} },
        { key = "Babi Gaming", terms = {"babi gaming", "gaming"} },
        { key = "Babi Labu", terms = {"babi labu", "labu"} },
        { key = "Babi Penyihir", terms = {"babi penyihir", "penyihir"} },
        { key = "Babi Daun", terms = {"babi daun", "daun"} },
        { key = "Babi Pita", terms = {"babi pita", "pita"} },
        { key = "Raja Babi", terms = {"raja babi", "raja"} },
        { key = "Detektif Babi", terms = {"detektif babi", "detektif"} },
        { key = "Babi Jerami", terms = {"babi jerami", "jerami"} },
        { key = "Babi Boy", terms = {"babi boy", "boy"} },
        { key = "Babi Ceplok", terms = {"babi ceplok", "ceplok"} },
        { key = "Babi Bunga", terms = {"babi bunga", "bunga"} },
        { key = "Babi Imut", terms = {"babi imut", "imut"} },
    }

    for _, r in ipairs(rules) do
        if sel[r.key] == true then
            for _, t in ipairs(r.terms) do
                if string.find(nameLow, t, 1, true) then
                    return true
                end
            end
        end
    end

    return false
end

local function GetEligibleTradePigs(minWeight)
    local pigs = {}
    local seen = {}
    local containers = { Players.LocalPlayer:FindFirstChild("Backpack"), Players.LocalPlayer.Character }
    for _, c in ipairs(containers) do
        if c then
            for _, item in ipairs(c:GetChildren()) do
                if item:IsA("Tool") then
                    local nameLow = string.lower(item.Name)
                    local isNgepet = string.find(nameLow, "babi ngepet", 1, true) ~= nil
                    local isSelectedImut = MatchesSelectedTradeVarian(nameLow)
                    if not (isNgepet or isSelectedImut) then continue end

                    local weight = 0
                    local attrW = item:GetAttribute("LokAngka")
                        or item:GetAttribute("Berat")
                        or item:GetAttribute("Weight")
                    if attrW then weight = tonumber(attrW) or 0 end

                    if weight == 0 then
                        local m = string.match(item.Name, "(%d+)%s*kg")
                        if m then weight = tonumber(m) or 0 end
                    end

                    local isDewasa = true
                    local attrD = item:GetAttribute("Dewasa")
                    if attrD == nil then attrD = item:GetAttribute("dewasa") end
                    if attrD ~= nil then isDewasa = attrD == true end

                    local idBabi = item:GetAttribute("idBabi")
                    if not idBabi then
                        for k, v in pairs(item:GetAttributes()) do
                            if k ~= "ToolName" and type(v) == "string" then
                                if string.match(v, "^%x+$") and string.len(v) == 8 then
                                    idBabi = v
                                    break
                                end
                            end
                        end
                    end

                    local wantNgepet = (type(AutomationSettings.SelectedTradeBabi) == "table") and (AutomationSettings.SelectedTradeBabi["Babi Ngepet"] == true)
                    local qualifies = false
                    if isSelectedImut then
                        qualifies = true
                    elseif isNgepet and wantNgepet and weight >= minWeight and isDewasa then
                        qualifies = true
                    end

                    if idBabi and qualifies and not seen[idBabi] then
                        seen[idBabi] = true
                        table.insert(pigs, { tool = item, id = idBabi, weight = weight })
                    end
                end
            end
        end
    end
    local wantNgepetTas = (type(AutomationSettings.SelectedTradeBabi) == "table") and (AutomationSettings.SelectedTradeBabi["Babi Ngepet"] == true)
    for _, rec in ipairs(PigTas.ListTasPigs()) do
        local idBabi = rec.id ~= nil and tostring(rec.id) or nil
        if idBabi and not seen[idBabi] then
            local nameLow = string.lower(tostring(rec.nama or ""))
            local ikonLow = string.lower(tostring(rec.ikon or ""))
            local isNgepet = string.find(nameLow, "babi ngepet", 1, true) ~= nil or string.find(ikonLow, "ngepet", 1, true) ~= nil
            local isSelectedImut = MatchesSelectedTradeVarian(nameLow)

            local weight = tonumber(rec.berat) or 0
            if weight == 0 then
                local m = string.match(nameLow, "(%d+)%s*kg")
                if m then weight = tonumber(m) or 0 end
            end

            local isDewasa = true
            if rec.dewasa ~= nil then isDewasa = rec.dewasa == true end

            local qualifies = false
            if isSelectedImut then
                qualifies = true
            elseif isNgepet and wantNgepetTas and weight >= minWeight and isDewasa then
                qualifies = true
            end

            if qualifies then
                seen[idBabi] = true
                table.insert(pigs, { tool = nil, id = idBabi, weight = weight })
            end
        end
    end
    return pigs
end

local function RunAutoTradeBabi()
    if not AutomationSettings.AutoTradeBabi then return false end

    local delayVal = AutomationSettings.AutoTradeBabiDelay or 5

    if not _G.L2TradeOpen then
        if tick() - _L2LastRequestTick < delayVal then return false end

        local target = FindPlayerByName(AutomationSettings.AutoTradeBabiTarget)
        if not target then
            ThrottledNotify("trade_req_notfound", "Auto Trade", "Target '" .. tostring(AutomationSettings.AutoTradeBabiTarget) .. "' not found", 3)
            _L2LastRequestTick = tick()
            return false
        end

        local reqRemote = GetRemoteByLID("TradeRequest")
        if not reqRemote then return false end

        local ok = pcall(function()
            reqRemote:FireServer(target)
        end)

        _L2LastRequestTick = tick()
        if ok then
            ThrottledNotify("trade_req_sent", "Auto Trade", "Request → " .. target.Name, 2)
        end
        return ok
    end

    local updateRemote = GetRemoteByLID("TradeUpdateOffer")
    if not updateRemote or not updateRemote:IsA("RemoteEvent") then return false end

    local minW = AutomationSettings.AutoTradeBabiMinWeight or 30
    local eligible = GetEligibleTradePigs(minW)
    if #eligible == 0 then return false end

    local babiTable = {}
    for _, p in ipairs(eligible) do
        babiTable[p.id] = 1
    end

    local sortedIds = {}
    for id, _ in pairs(babiTable) do table.insert(sortedIds, id) end
    table.sort(sortedIds)
    local sig = table.concat(sortedIds, "|")

    if _L2LastTradeOfferSig == sig and (tick() - _L2LastTradeFire) < delayVal then
        return false
    end

    local offer = {
        coins = 0,
        babi = babiTable,
        loot = {},
        pusaka = {}
    }

    local ok = pcall(function()
        updateRemote:FireServer(offer)
    end)
    if not ok then return false end

    _L2LastTradeOfferSig = sig
    _L2LastTradeFire = tick()

    if AutomationSettings.AutoTradeBabiReady then
        task.wait(0.5)
        local readyRemote = GetRemoteByLID("TradeSetReady")
        if readyRemote and readyRemote:IsA("RemoteEvent") then
            pcall(function()
                readyRemote:FireServer(true)
            end)
        end
    end

    ThrottledNotify("trade_pig_fill", "Auto Trade", "Offer " .. #eligible .. " pig (Ngepet min " .. minW .. "kg + Imut any KG)", 2)
    return true
end

-- Logic Auto Trade Ayam
local _L2LastAyamTradeOfferSig = nil
local _L2LastAyamTradeFire = 0
local _L2LastAyamRequestTick = 0

local AyamTradeCodeMap = {
    ["Ayam Kampung"] = "AyamKampung",
    ["Ayam Kedu"] = "AyamKedu",
    ["Ayam Pelung"] = "AyamPelung",
    ["Ayam Kate"] = "AyamKate",
    ["Ayam Cemani"] = "AyamCemani",
    ["Anak Ayam Kuning"] = "AnakKuning",
    ["Anak Ayam Merah"] = "AnakMerah",
    ["Anak Ayam Hijau"] = "AnakHijau",
    ["Anak Ayam Biru"] = "AnakBiru",
    ["Anak Ayam Pink"] = "AnakPink",
    ["Anak Ayam Hitam"] = "AnakHitam",
    ["Anak Ayam Imut Putih"] = "AnakImutPutih",
    ["Anak Ayam Imut Kuning"] = "AnakImutKuning",
    ["Anak Ayam Imut Cokelat"] = "AnakImutCokelat",
    ["Anak Ayam Imut Abu"] = "AnakImutAbu",
    ["Anak Ayam Imut Hitam"] = "AnakImutHitam",
    ["Anak Ayam Imut Pink"] = "AnakImutPink",
    ["Anak Ayam Belang"] = "AnakBelang",
    ["Anak Ayam Kelinci"] = "AnakKelinci",
}

local function GetEligibleTradeChickens()
    local sel = AutomationSettings.SelectedTradeAyam
    if type(sel) ~= "table" then return {} end

    local wantedIds = {}
    for displayName, isSelected in pairs(sel) do
        if isSelected then
            local code = AyamTradeCodeMap[displayName] or string.gsub(displayName, "%s+", "")
            wantedIds[code] = true
        end
    end

    local lootTable = {}
    local totalCount = 0
    local containers = { Players.LocalPlayer:FindFirstChild("Backpack"), Players.LocalPlayer.Character }

    for _, c in ipairs(containers) do
        if c then
            for _, item in ipairs(c:GetChildren()) do
                if item:IsA("Tool") then
                    local iid = item:GetAttribute("ItemId")
                    local matchedCode = nil

                    if iid and wantedIds[tostring(iid)] then
                        matchedCode = tostring(iid)
                    else
                        local lowName = string.lower(item.Name)
                        for displayName, isSelected in pairs(sel) do
                            if isSelected then
                                local code = AyamTradeCodeMap[displayName] or string.gsub(displayName, "%s+", "")
                                if string.find(lowName, string.lower(displayName), 1, true) or string.find(lowName, string.lower(code), 1, true) then
                                    matchedCode = code
                                    break
                                end
                            end
                        end
                    end

                    if matchedCode then
                        local qty = tonumber(item:GetAttribute("Count")) or 1
                        lootTable[matchedCode] = (lootTable[matchedCode] or 0) + qty
                        totalCount = totalCount + qty
                    end
                end
            end
        end
    end

    local klien = PigTas.GetKlien()
    if klien and type(klien.Jumlah) == "function" then
        for code, _ in pairs(wantedIds) do
            local okJ, tasQty = pcall(klien.Jumlah, "item:" .. code)
            tasQty = okJ and (tonumber(tasQty) or 0) or 0
            local current = lootTable[code] or 0
            if tasQty > current then
                totalCount = totalCount + (tasQty - current)
                lootTable[code] = tasQty
            end
        end
    end

    return lootTable, totalCount
end

local function RunAutoTradeAyam()
    if not AutomationSettings.AutoTradeAyam then return false end

    local delayVal = AutomationSettings.AutoTradeAyamDelay or 5

    if not _G.L2TradeOpen then
        if tick() - _L2LastAyamRequestTick < delayVal then return false end

        local target = FindPlayerByName(AutomationSettings.AutoTradeAyamTarget)
        if not target then
            ThrottledNotify("trade_ayam_req_notfound", "Auto Trade Ayam", "Target '" .. tostring(AutomationSettings.AutoTradeAyamTarget) .. "' not found", 3)
            _L2LastAyamRequestTick = tick()
            return false
        end

        local reqRemote = GetRemoteByLID("TradeRequest")
        if not reqRemote then return false end

        local ok = pcall(function()
            reqRemote:FireServer(target)
        end)

        _L2LastAyamRequestTick = tick()
        if ok then
            ThrottledNotify("trade_ayam_req_sent", "Auto Trade Ayam", "Request → " .. target.Name, 2)
        end
        return ok
    end

    local updateRemote = GetRemoteByLID("TradeUpdateOffer")
    if not updateRemote or not updateRemote:IsA("RemoteEvent") then return false end

    local lootTable, totalCount = GetEligibleTradeChickens()
    if totalCount <= 0 then return false end

    local sigParts = {}
    for code, qty in pairs(lootTable) do
        table.insert(sigParts, code .. ":" .. tostring(qty))
    end
    table.sort(sigParts)
    local sig = table.concat(sigParts, "|")

    if _L2LastAyamTradeOfferSig == sig and (tick() - _L2LastAyamTradeFire) < delayVal then
        return false
    end

    local offer = {
        coins = 0,
        babi = {},
        loot = lootTable,
        pusaka = {}
    }

    local ok = pcall(function()
        updateRemote:FireServer(offer)
    end)
    if not ok then return false end

    _L2LastAyamTradeOfferSig = sig
    _L2LastAyamTradeFire = tick()

    if AutomationSettings.AutoTradeAyamReady then
        task.wait(0.5)
        local readyRemote = GetRemoteByLID("TradeSetReady")
        if readyRemote and readyRemote:IsA("RemoteEvent") then
            pcall(function()
                readyRemote:FireServer(true)
            end)
        end
    end

    ThrottledNotify("trade_ayam_fill", "Auto Trade Ayam", "Offer " .. totalCount .. " chicken item(s)", 2)
    return true
end

-- Logic Trade State Tracker
task.spawn(function()
    local ReplicatedStorage = game:GetService("ReplicatedStorage")
    local function FindLID(lid)
        for _, d in ipairs(ReplicatedStorage:GetDescendants()) do
            if (d:IsA("RemoteEvent") or d:IsA("RemoteFunction")) and d:GetAttribute("LID") == lid then
                return d
            end
        end
        return nil
    end

    local stateR = nil
    while not stateR do
        stateR = FindLID("TradeState")
        if not stateR then task.wait(0.5) end
    end
    stateR.OnClientEvent:Connect(function()
        _G.L2TradeOpen = true
    end)

    local closedR = nil
    while not closedR do
        closedR = FindLID("TradeClosed")
        if not closedR then task.wait(0.5) end
    end
    closedR.OnClientEvent:Connect(function()
        _G.L2TradeOpen = false
        _L2LastTradeOfferSig = nil
    end)
end)

-- Logic Auto Accept Trade
local _L2AutoAcceptConn = nil

local function SetupAutoAcceptListener()
    if _L2AutoAcceptConn then
        pcall(function() _L2AutoAcceptConn:Disconnect() end)
        _L2AutoAcceptConn = nil
    end

    local promptRemote = GetRemoteByLID("TradePrompt")
    if not promptRemote then return end

    _L2AutoAcceptConn = promptRemote.OnClientEvent:Connect(function(...)
        if not AutomationSettings.AutoAcceptTrade then return end

        local args = {...}
        local fromPlayer = nil
        for _, a in ipairs(args) do
            if typeof(a) == "Instance" and a:IsA("Player") then
                fromPlayer = a break
            elseif typeof(a) == "number" then
                local p = Players:GetPlayerByUserId(a)
                if p then fromPlayer = p break end
            elseif typeof(a) == "string" then
                local p = Players:FindFirstChild(a)
                if p and p:IsA("Player") then fromPlayer = p break end
            elseif typeof(a) == "table" then
                for _, v in pairs(a) do
                    if typeof(v) == "number" then
                        local p = Players:GetPlayerByUserId(v)
                        if p then fromPlayer = p break end
                    end
                end
            end
        end

        task.wait(0.5)
        local respondRemote = GetRemoteByLID("TradeRespond")
        if not respondRemote then return end

        pcall(function()
            respondRemote:FireServer(true)
        end)

        local name = fromPlayer and fromPlayer.Name or "?"
        ThrottledNotify("trade_auto_accept", "Auto Accept", "Accept from " .. name, 2)
    end)
end

task.spawn(function()
    task.wait(3)
    SetupAutoAcceptListener()
end)

-- Logic Auto Mancing
local _MancingState = {
    phase = "diam",
    token = 0,
    biteAt = 0,
    lastCast = 0,
}
local _MancingHooked = false

local function GetMancingRemotes()
    local aksi, kabar, pondok = nil, nil, nil
    local okReg, reg = pcall(function()
        return require(ReplicatedStorage:WaitForChild("RemoteRegistry", 2))
    end)
    if okReg and reg and type(reg.cari) == "function" then
        aksi = reg.cari("MancingAksi", "Remotes")
        kabar = reg.cari("MancingKabar", "Remotes")
        pondok = reg.cari("MancingPondok", "Remotes")
    end
    aksi = aksi or GetRemoteByLID("MancingAksi")
    kabar = kabar or GetRemoteByLID("MancingKabar")
    pondok = pondok or GetRemoteByLID("MancingPondok")
    return aksi, kabar, pondok
end

local function EnsureMancingListener()
    if _MancingHooked then return end
    local _, kabar = GetMancingRemotes()
    if not kabar or not kabar:IsA("RemoteEvent") then return end
    _MancingHooked = true
    kabar.OnClientEvent:Connect(function(action, payload)
        local data = type(payload) == "table" and payload or {}
        if action == "lempar" then
            _MancingState.token = tonumber(data.token) or _MancingState.token
            _MancingState.phase = "tunggu"
        elseif action == "gigit" then
            if data.token == _MancingState.token then
                _MancingState.phase = "gigit"
                _MancingState.biteAt = os.clock()
            end
        elseif action == "gulung" then
            if data.token == _MancingState.token then
                _MancingState.phase = "gulung"
            end
        elseif action == "hasil" or action == "lepas" or action == "kabur" or action == "batal" or action == "jauh" then
            if data.token == nil or data.token == _MancingState.token then
                _MancingState.phase = "diam"
            end
        end
    end)
end

local function FindFishingRod()
    local lp = Players.LocalPlayer
    for _, c in ipairs({ lp.Character, lp:FindFirstChild("Backpack") }) do
        if c then
            for _, t in ipairs(c:GetChildren()) do
                if t:IsA("Tool") and t:GetAttribute("JoranMancing") == true then
                    return t
                end
            end
        end
    end
    return nil
end

local function FindWaterTarget(originPos, lookDir)
    local params = RaycastParams.new()
    params.FilterType = Enum.RaycastFilterType.Include
    params.FilterDescendantsInstances = { workspace.Terrain }
    params.IgnoreWater = false

    local flat = Vector3.new(lookDir.X, 0, lookDir.Z)
    local dir = flat.Magnitude > 0.01 and flat.Unit or Vector3.new(0, 0, -1)
    local distances = { 11, 13, 9, 15, 7 }

    for _, dist in ipairs(distances) do
        local startPos = originPos + (dir * dist) + Vector3.new(0, 8, 0)
        local hit = workspace:Raycast(startPos, Vector3.new(0, -24, 0), params)
        if hit and hit.Material == Enum.Material.Water then
            return hit.Position
        end
    end
    return nil
end

local function RunAutoMancing()
    if not AutomationSettings.AutoMancing then return false end
    EnsureMancingListener()

    local aksi = GetMancingRemotes()
    if not aksi then return false end

    local lp = Players.LocalPlayer
    local char = lp.Character
    local root = char and char:FindFirstChild("HumanoidRootPart")
    local hum = char and char:FindFirstChildOfClass("Humanoid")
    if not (root and hum and hum.Health > 0) then return false end

    local rod = FindFishingRod()
    if not rod then
        ThrottledNotify("mancing_no_rod", "Auto Mancing", "Joran mancing tidak ditemukan!", 4)
        return false
    end

    if rod.Parent ~= char then
        pcall(function() hum:EquipTool(rod) end)
        task.wait(0.35)
    end

    local flatLook = Vector3.new(root.CFrame.LookVector.X, 0, root.CFrame.LookVector.Z)
    if flatLook.Magnitude < 0.01 then
        flatLook = Vector3.new(0, 0, -1)
    end

    if _MancingState.phase == "gigit" then
        local reaction = math.random(50, 75) / 100
        task.wait(reaction)
        pcall(function()
            aksi:FireServer("tarik", _MancingState.token)
        end)
        _MancingState.phase = "gulung"
        task.wait(AutomationSettings.MancingDelay or 0.8)
        return true
    end

    if _MancingState.phase == "diam" and (os.clock() - _MancingState.lastCast) >= math.max(0.8, AutomationSettings.MancingDelay or 0.8) then
        local waterHit = FindWaterTarget(root.Position, flatLook)
        if waterHit then
            _MancingState.lastCast = os.clock()
            _MancingState.phase = "kirim"
            pcall(function()
                aksi:FireServer("lempar", waterHit)
            end)
            task.wait(0.8)
            return true
        end
    end

    return _MancingState.phase ~= "diam"
end

-- Logic Auto Pesanan
local _LastPesananTick = 0
local _PesananSnap = nil
local _IkanSnap = nil

local function NormalizePesananTiers(raw)
	local out = {}
	if type(raw) ~= "table" then
		return out
	end
	for k, v in pairs(raw) do
		if type(k) == "number" and type(v) == "string" then
			out[string.lower(v)] = true
		elseif type(k) == "string" and v == true then
			out[string.lower(k)] = true
		end
	end
	return out
end

local function SyncPesananSnapshot(res)
	if type(res) ~= "table" then
		return
	end
	local src = type(res.snap) == "table" and res.snap or res
	if type(src.pesanan) == "table" then
		_PesananSnap = src.pesanan
	elseif type(src.daftar) == "table" then
		_PesananSnap = src.daftar
	elseif type(src.orders) == "table" then
		_PesananSnap = src.orders
	end
	if type(src.ikan) == "table" then
		_IkanSnap = src.ikan
	elseif type(src.fish) == "table" then
		_IkanSnap = src.fish
	end
end

local function CountFishInInventory(fishId)
	local total = 0
	local lp = Players.LocalPlayer
	local targetLow = string.lower(tostring(fishId or ""))
	for _, c in ipairs({ lp.Character, lp:FindFirstChild("Backpack") }) do
		if c then
			for _, t in ipairs(c:GetChildren()) do
				if t:IsA("Tool") then
					local iid = tostring(t:GetAttribute("ItemId") or t:GetAttribute("IkanId") or t:GetAttribute("id") or "")
					local nameLow = string.lower(t.Name)
					if (iid ~= "" and string.lower(iid) == targetLow) or (targetLow ~= "" and string.find(nameLow, targetLow, 1, true)) then
						local qty = tonumber(t:GetAttribute("Count")) or tonumber(t:GetAttribute("Jumlah"))
						if not qty then
							local m = string.match(t.Name, "x(%d+)")
							qty = m and tonumber(m) or 1
						end
						total = total + math.max(1, qty)
					end
				end
			end
		end
	end
	if type(_IkanSnap) == "table" then
		if type(_IkanSnap[fishId]) == "number" then
			total = math.max(total, tonumber(_IkanSnap[fishId]) or 0)
		elseif type(_IkanSnap[fishId]) == "table" then
			total = math.max(total, tonumber(_IkanSnap[fishId].jumlah or _IkanSnap[fishId].count or _IkanSnap[fishId].n) or 0)
		end
	end
	return total
end

local function ExtractOrderFields(idx, order)
	if type(order) ~= "table" then
		return nil
	end
	local selesai = (order.selesai == true) or (order.claimed == true) or (order.done == true)
	if selesai then
		return nil
	end
	local tierKey = string.lower(tostring(order.t or order.tingkat or order.tier or order.kesulitan or ""))
	local fishId = tostring(order.ikan or order.ikanId or order.id or order.barangId or "")
	local needed = tonumber(order.n or order.jumlah or order.butuh or order.target) or 1
	local orderNo = order.no or order.nomor or order.slot or order.id or idx
	return {
		no = orderNo,
		tier = tierKey,
		fishId = fishId,
		needed = needed,
	}
end

local function FindPondokPesananGui()
	local lp = Players.LocalPlayer
	local pGui = lp and lp:FindFirstChild("PlayerGui")
	if not pGui then
		return nil, nil, nil, nil
	end

	local pondokGui = pGui:FindFirstChild("PondokPancingGui")
	local latarGui = pGui:FindFirstChild("PondokPancingLatar")
	local pesananTabBtn = nil
	local closeBtn = nil

	if pondokGui then
		local akar = pondokGui:FindFirstChild("Akar")
		if akar then
			local rail = akar:FindFirstChild("Rail")
			if rail then
				pesananTabBtn = rail:FindFirstChild("Pesanan")
			end
			local kepala = akar:FindFirstChild("Kepala")
			local kanan = kepala and kepala:FindFirstChild("Kanan")
			if kanan then
				closeBtn = kanan:FindFirstChild("Tutup")
			end
		end
		if not pesananTabBtn then
			pesananTabBtn = pondokGui:FindFirstChild("Pesanan", true)
		end
		if not closeBtn then
			closeBtn = pondokGui:FindFirstChild("Tutup", true)
		end
	end

	return pondokGui, latarGui, pesananTabBtn, closeBtn
end

local function FireGuiButton(btn)
	if not btn then
		return false
	end
	local triggered = false
	if btn:IsA("GuiButton") then
		for _, sigName in ipairs({ "Activated", "MouseButton1Click", "MouseButton1Down" }) do
			local ok = pcall(function()
				if typeof(firesignal) == "function" then
					firesignal(btn[sigName])
				end
			end)
			if ok then
				triggered = true
			end
		end
		if typeof(getconnections) == "function" then
			for _, sigName in ipairs({ "Activated", "MouseButton1Click", "MouseButton1Down" }) do
				pcall(function()
					for _, conn in ipairs(getconnections(btn[sigName])) do
						if type(conn.Function) == "function" then
							conn.Function()
							triggered = true
						end
					end
				end)
			end
		end
	end
	return triggered
end

local function IsPondokPesananMenuOpen()
	local pondokGui, latarGui = FindPondokPesananGui()
	if pondokGui and pondokGui:IsA("ScreenGui") and pondokGui.Enabled then
		return true
	end
	if latarGui and latarGui:IsA("ScreenGui") and latarGui.Enabled then
		return true
	end
	return false
end

local function SetPondokPesananMenuOpen(openState)
	local pondokGui, latarGui, pesananTabBtn, closeBtn = FindPondokPesananGui()

	if openState then
		if latarGui and latarGui:IsA("ScreenGui") then
			latarGui.Enabled = true
		end
		if pondokGui and pondokGui:IsA("ScreenGui") then
			pondokGui.Enabled = true
			local akar = pondokGui:FindFirstChild("Akar")
			if akar and akar:IsA("GuiObject") then
				akar.Visible = true
			end
		end
		if pesananTabBtn then
			FireGuiButton(pesananTabBtn)
		end
		return true
	else
		local closed = false
		if closeBtn then
			closed = FireGuiButton(closeBtn)
		end
		task.wait(0.15)
		if pondokGui and pondokGui:IsA("ScreenGui") and pondokGui.Enabled then
			pondokGui.Enabled = false
			closed = true
		end
		if latarGui and latarGui:IsA("ScreenGui") and latarGui.Enabled then
			latarGui.Enabled = false
			closed = true
		end
		return closed
	end
end

local function RunAutoPesanan(forceCheck)
	if not AutomationSettings.AutoPesanan and not forceCheck then
		return false
	end

	local interval = tonumber(AutomationSettings.PesananDelay) or 600
	if not forceCheck and (os.clock() - _LastPesananTick) < interval then
		return false
	end

	local _, _, pondokRemote = GetMancingRemotes()
	pondokRemote = pondokRemote or GetRemoteByLID("MancingPondok")
	if not pondokRemote or not pondokRemote:IsA("RemoteFunction") then
		return false
	end

	local wasAlreadyOpen = IsPondokPesananMenuOpen()
	if not wasAlreadyOpen then
		SetPondokPesananMenuOpen(true)
		task.wait(0.45)
	end

	pcall(function()
		local st = pondokRemote:InvokeServer({ aksi = "state" })
		if type(st) == "table" then
			SyncPesananSnapshot(st)
		end
	end)

	if type(_PesananSnap) ~= "table" then
		local statusPayloads = {
			{ aksi = "status" },
			{ aksi = "info" },
			{ aksi = "pesanan" },
			{ aksi = "ambilPesanan" },
		}
		for _, stPayload in ipairs(statusPayloads) do
			local okSnap, resSnap = pcall(function()
				return pondokRemote:InvokeServer(stPayload)
			end)
			if okSnap and type(resSnap) == "table" then
				SyncPesananSnapshot(resSnap)
				if type(_PesananSnap) == "table" then
					break
				end
			end
		end
	end

	local allowedTiers = NormalizePesananTiers(AutomationSettings.SelectedPesananTier)
	local anyTierSelected = false
	for _, on in pairs(allowedTiers) do
		if on then
			anyTierSelected = true
			break
		end
	end

	local fulfilledAny = false

	if type(_PesananSnap) == "table" then
		for idx, order in pairs(_PesananSnap) do
			if not AutomationSettings.AutoPesanan and not forceCheck then
				break
			end
			local info = ExtractOrderFields(idx, order)
			if info and info.fishId ~= "" then
				local tierAllowed = (not anyTierSelected) or (info.tier == "") or (allowedTiers[info.tier] == true)
				local beforeCount = CountFishInInventory(info.fishId)
				if tierAllowed and beforeCount >= info.needed then
					local ok, res = pcall(function()
						return pondokRemote:InvokeServer({ aksi = "serahkan", no = info.no })
					end)
					if ok then
						if type(res) == "table" then
							SyncPesananSnapshot(res)
						end
						local afterCount = CountFishInInventory(info.fishId)
						if res == true or (type(res) == "table" and (res.ok == true or res.sukses == true or res.berhasil == true)) or afterCount < beforeCount then
							fulfilledAny = true
							ThrottledNotify("pesanan_ok_" .. tostring(info.no), "Auto Pesanan", "Terkirim: " .. info.needed .. "x " .. info.fishId, 3)
						end
					end
					task.wait(0.5)
				end
			end
		end
	else
		for no = 1, 10 do
			if not AutomationSettings.AutoPesanan and not forceCheck then
				break
			end
			local ok, res = pcall(function()
				return pondokRemote:InvokeServer({ aksi = "serahkan", no = no })
			end)
			if ok then
				if type(res) == "table" then
					SyncPesananSnapshot(res)
				end
				if res == true or (type(res) == "table" and (res.ok == true or res.sukses == true or res.berhasil == true)) then
					fulfilledAny = true
					ThrottledNotify("pesanan_ok_" .. tostring(no), "Auto Pesanan", "Pesanan #" .. tostring(no) .. " diserahkan", 3)
				end
			end
			task.wait(0.35)
		end
	end

	if not wasAlreadyOpen then
		task.wait(0.35)
		SetPondokPesananMenuOpen(false)
	end

	_LastPesananTick = os.clock()
	return fulfilledAny
end

task.spawn(function()
	while task.wait(5) do
		if AutomationSettings.AutoPesanan then
			pcall(RunAutoPesanan, false)
		end
	end
end)

-- Logic Teleport Manual
local function TeleportTo(targetName)
    local targetObj = workspace:FindFirstChild(targetName, true)
    local myChar = Players.LocalPlayer.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    
    if targetObj and targetObj:IsA("BasePart") and myRoot then
        SafeTeleport(targetObj.CFrame * CFrame.new(0, 3, 0))
        Window:Notify({Title = "Teleport", Content = "Teleported to " .. targetName, Duration = 2})
    else
        Window:Notify({Title = "Teleport", Content = targetName .. " not found!", Duration = 2})
    end
end

-- LOGIC: PERFORMANCE & LIGHTING (LOW DEVICE)
AutomationSettings.AutoFullbright = false
AutomationSettings.FullbrightLevel = 2
AutomationSettings.NoFog = false

local function ApplyReduceTexture()
    for _, v in pairs(workspace:GetDescendants()) do
        if v:IsA("BasePart") and not v.Parent:FindFirstChild("Humanoid") then
            v.Material = Enum.Material.SmoothPlastic
            v.Reflectance = 0
        elseif v:IsA("Decal") or v:IsA("Texture") or v:IsA("SurfaceAppearance") then
            v:Destroy()
        end
    end
    
    local Terrain = workspace:FindFirstChildOfClass("Terrain")
    if Terrain then
        Terrain.WaterWaveSize = 0
        Terrain.WaterWaveSpeed = 0
        Terrain.WaterReflectance = 0
        Terrain.WaterTransparency = 0
    end
    
    local Lighting = game:GetService("Lighting")
    Lighting.GlobalShadows = false
    
    pcall(function()
        Players.LocalPlayer:SetAttribute("GraphicMode", "Low")
        Players.LocalPlayer:SetAttribute("ShadowEnabled", false)
        Players.LocalPlayer:SetAttribute("ParticleEnabled", false)
    end)
end

task.spawn(function()
    local Lighting = game:GetService("Lighting")
    while task.wait(1) do
        if AutomationSettings.AutoFullbright then
            Lighting.Brightness = AutomationSettings.FullbrightLevel
            Lighting.ClockTime = 14
            Lighting.FogEnd = 100000
            Lighting.Ambient = Color3.fromRGB(255, 255, 255)
            Lighting.OutdoorAmbient = Color3.fromRGB(255, 255, 255)
        end
        
        if AutomationSettings.NoFog then
            Lighting.FogEnd = 100000
            Lighting.FogStart = 0
            for _, v in pairs(Lighting:GetChildren()) do
                if v:IsA("Atmosphere") or v:IsA("Sky") or v:IsA("BloomEffect") or v:IsA("BlurEffect") or v:IsA("SunRaysEffect") or v:IsA("ColorCorrectionEffect") or v:IsA("DepthOfFieldEffect") then
                    v:Destroy()
                end
            end
        end
    end
end)

-- LOGIC: HIDE NAME & AVATAR
task.spawn(function()
    local logoId = "rbxassetid://120932910004936"

    local function safeReplace(str, pattern, repl)
        if not pattern or pattern == "" then return str end
        local safePattern = string.gsub(pattern, "([%(%)%.%%%+%-%*%?%[%^%$])", "%%%1")
        return string.gsub(str, safePattern, repl)
    end

    local function processInst(desc, myName, myDisplay, myId, mySerikatName, mySerikatLogo)
        if AutomationSettings.HideName then
            if desc:IsA("TextLabel") or desc:IsA("TextButton") then
                local txt = desc.Text
                local newTxt = txt

                if newTxt == myName or newTxt == myDisplay or (mySerikatName and newTxt == mySerikatName) then
                    newTxt = "L2-HUB"
                else
                    if string.find(newTxt, myName) then newTxt = safeReplace(newTxt, myName, "L2-HUB") end
                    if string.find(newTxt, myDisplay) then newTxt = safeReplace(newTxt, myDisplay, "L2-HUB") end
                    if mySerikatName and mySerikatName ~= "" and string.find(newTxt, mySerikatName) then
                        newTxt = safeReplace(newTxt, mySerikatName, "L2-HUB")
                    end
                end

                if newTxt ~= txt then desc.Text = newTxt end
            end
        end

        if AutomationSettings.HideAvatar then
            if desc:IsA("ImageLabel") or desc:IsA("ImageButton") then
                local currentImg = desc.Image
                local newImg = currentImg

                if string.find(currentImg, "rbxthumb") and string.find(currentImg, myId) then
                    newImg = logoId
                elseif mySerikatLogo and mySerikatLogo ~= "" and currentImg == mySerikatLogo then
                    newImg = logoId
                elseif desc.Name == "SerikatIkon" or desc.Name == "Avatar" then
                    newImg = logoId
                end

                if newImg ~= currentImg then desc.Image = newImg end
            end
        end
    end

    while task.wait(2) do
        if not (AutomationSettings.HideName or AutomationSettings.HideAvatar) then continue end

        local lp = Players.LocalPlayer
        if not lp then continue end

        local myName = lp.Name
        local myDisplay = lp.DisplayName
        local myId = tostring(lp.UserId)
        local mySerikatName = lp:GetAttribute("SerikatNama")
        local mySerikatLogo = lp:GetAttribute("SerikatLambang")

        local pGui = lp:FindFirstChild("PlayerGui")
        if pGui then
            for _, desc in ipairs(pGui:GetDescendants()) do
                if desc:IsA("TextLabel") or desc:IsA("TextButton") or desc:IsA("ImageLabel") or desc:IsA("ImageButton") then
                    processInst(desc, myName, myDisplay, myId, mySerikatName, mySerikatLogo)
                end
            end
        end

        local char = lp.Character
        if char then
            local head = char:FindFirstChild("Head")
            if head then
                for _, desc in ipairs(head:GetDescendants()) do
                    if desc:IsA("TextLabel") or desc:IsA("ImageLabel") then
                        processInst(desc, myName, myDisplay, myId, mySerikatName, mySerikatLogo)
                    end
                end
            end
        end
    end
end)

-- Logic Auto Forge
local function RunAutoForge()
    local isActive = AutomationSettings.AutoLeburTungku or AutomationSettings.AutoOlahMeja
    if not isActive then return false end

    local tempaRemote = GetRemoteByLID("TempaAksi")
    if not tempaRemote or not tempaRemote:IsA("RemoteFunction") then return false end

    if AutomationSettings.AutoLeburTungku then
        local recipe = AutomationSettings.SelectedLeburTungku or "BatuTempaA"
        local amount = AutomationSettings.LeburAmount or 5
        local ok = pcall(function()
            tempaRemote:InvokeServer({
                aksi = "antre",
                jumlah = amount,
                resep = recipe
            })
        end)
        if ok then
            ThrottledNotify("forge_lebur", "Auto Forge", "Queued " .. amount .. "x " .. recipe, 3)
        end
        task.wait(AutomationSettings.ForgeDelay or 3)
        return true
    end

    if AutomationSettings.AutoOlahMeja then
        local recipe = AutomationSettings.SelectedOlahMeja or "BatuAsah"
        local amount = AutomationSettings.OlahAmount or 40
        local ok = pcall(function()
            tempaRemote:InvokeServer({
                aksi = "antre",
                jumlah = amount,
                resep = recipe
            })
        end)
        if ok then
            ThrottledNotify("forge_olah", "Auto Forge", "Queued " .. amount .. "x " .. recipe, 3)
        end
        task.wait(AutomationSettings.ForgeDelay or 3)
        return true
    end

    return false
end

-- Logic Auto Mining
local currentMineIndex = 1
local currentMineCount = 0

local function GetToolScore(tool, toolType)
    if not tool or not tool:IsA("Tool") then return -1 end
    local toolAttr = tool:GetAttribute("ToolName") or tool.Name
    local nameLow = string.lower(toolAttr)

    local isBeliung = string.find(nameLow, "beliung") ~= nil
    local isKapak = string.find(nameLow, "kapak") ~= nil

    if toolType == "Batu" and not isBeliung then return -1 end
    if toolType == "Pohon" and not isKapak then return -1 end
    if not isBeliung and not isKapak then return -1 end

    local tierScore = 0
    if string.find(nameLow, "arwah") then tierScore = 300
    elseif string.find(nameLow, "besi") then tierScore = 200
    elseif string.find(nameLow, "kayu") then tierScore = 100
    else tierScore = 50 end

    local mutuScore = 0
    local mutu = tool:GetAttribute("Mutu")
    if mutu == "Legendaris" then mutuScore = 40
    elseif mutu == "Langka" then mutuScore = 30
    elseif mutu == "Bagus" then mutuScore = 20
    else mutuScore = 10 end

    local tingkat = tonumber(tool:GetAttribute("Tingkat")) or 0
    if tingkat == 0 then
        local m = string.match(toolAttr, "%+(%d+)")
        if m then tingkat = tonumber(m) or 0 end
    end

    return tierScore + mutuScore + tingkat
end

local function GetBestTool(toolType)
    local myChar = Players.LocalPlayer.Character
    local bp = Players.LocalPlayer:FindFirstChild("Backpack")
    local best, bestScore = nil, -1

    local containers = { myChar, bp }
    for _, c in ipairs(containers) do
        if c then
            for _, t in ipairs(c:GetChildren()) do
                if t:IsA("Tool") then
                    local score = GetToolScore(t, toolType)
                    if score > bestScore then
                        bestScore = score
                        best = t
                    end
                end
            end
        end
    end
    return best, bestScore
end

_G.L2ForgeFullCooldown = _G.L2ForgeFullCooldown or 0

local function FindMyKiosAndFurnace()
    local myName = string.lower(Players.LocalPlayer.Name)
    local myDisplay = string.lower(Players.LocalPlayer.DisplayName)

    local kiosAktif = workspace:FindFirstChild("KiosAktif")
    if not kiosAktif then return nil, nil, nil end

    for _, k in ipairs(kiosAktif:GetChildren()) do
        local kn = string.lower(k.Name)
        if string.find(kn, myName) or string.find(kn, myDisplay) then
            local kiosAnchor = k.PrimaryPart or k:FindFirstChildWhichIsA("BasePart", true)

            local furnace = nil
            for _, d in ipairs(k:GetDescendants()) do
                local dn = string.lower(d.Name)
                if (d:IsA("Model") or d:IsA("BasePart")) and (string.find(dn, "tungku") or string.find(dn, "furnace")) then
                    furnace = d
                    break
                end
            end

            return k, kiosAnchor, furnace
        end
    end
    return nil, nil, nil
end

local function CheckForgeQueue()
    if not (AutomationSettings.AutoMine and AutomationSettings.AutoLeburTungku) then return false, false end

    if tick() - _G.L2ForgeFullCooldown < 300 then -- Cooldown diperpanjang jadi 5 menit kalau penuh
        return false, false
    end

    local myKios, kiosAnchor, furnace = FindMyKiosAndFurnace()
    if not myKios or not furnace then return false, false end

    local isBusy = false
    for _, desc in ipairs(furnace:GetDescendants()) do
        if desc:IsA("TextLabel") and desc.Text ~= "" then
            local txt = string.lower(desc.Text)
            if string.find(txt, "lebur") or string.find(txt, "detik") or string.find(txt, "menit") then
                isBusy = true
                break
            end
        end
    end

    local recipe = AutomationSettings.SelectedLeburTungku or "BatangBesi"
    local amountNeeded = AutomationSettings.LeburAmount or 5

    local matName = "BijiBesi"
    if recipe == "BatangArwah" then matName = "BatangBesi"
    elseif recipe == "BatuTempaA" or recipe == "BatuTempaB" or recipe == "BatuTempaC" or recipe == "BatuTempaE" then
        matName = "Serpihan"
    end

    local currentMats = CountOlahMaterial(matName)
    local canQueue = (currentMats >= amountNeeded)

    return isBusy, canQueue
end

local function GoToFurnaceAndForge()
    local myChar = Players.LocalPlayer.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
    if not (myRoot and myHum) then return false end

    local myKios, kiosAnchor, furnace = FindMyKiosAndFurnace()
    if not myKios or not furnace then return false end

    local furnacePart = nil
    if furnace then
        if furnace:IsA("BasePart") then
            furnacePart = furnace
        else
            furnacePart = furnace:FindFirstChildWhichIsA("BasePart", true)
        end
    end

    if not furnacePart then return false end

    local distF = (myRoot.Position - furnacePart.Position).Magnitude
    
    if distF > 15 then
        local tpRemote = GetRemoteByLID("TeleportGoto")
        if tpRemote then
            ThrottledNotify("forge_tp_kios", "Auto Forge", "TP ke Kios dulu (Safety)...", 3)
            pcall(function()
                if tpRemote:IsA("RemoteFunction") then
                    tpRemote:InvokeServer("kios")
                else
                    tpRemote:FireServer("kios")
                end
            end)
            
            task.wait(1.5)
            myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
            if not myRoot then return false end
            
            myRoot.AssemblyLinearVelocity = Vector3.zero
            myRoot.AssemblyAngularVelocity = Vector3.zero
            myRoot.Anchored = false
        end

        local currentDistF = (myRoot.Position - furnacePart.Position).Magnitude
        if currentDistF > 15 then
            local frontPos = furnacePart.Position + (furnacePart.CFrame.LookVector * 5) + Vector3.new(0, 3, 0)
            SafeTeleport(CFrame.new(frontPos))
            myRoot.AssemblyLinearVelocity = Vector3.zero
            task.wait(0.8)
        end
    end

    local finalDist = (myRoot.Position - furnacePart.Position).Magnitude
    if finalDist > 20 then
        _G.L2ForgeFullCooldown = tick()
        ThrottledNotify("forge_tp_fail", "Auto Forge", "Gagal TP ke Tungku, lanjut mining 5 menit", 4)
        return false
    end

    myRoot.Anchored = true
    myRoot.CFrame = CFrame.lookAt(myRoot.Position, Vector3.new(furnacePart.Position.X, myRoot.Position.Y, furnacePart.Position.Z))
    task.wait(0.2)
    myRoot.Anchored = false

    task.wait(0.5)

    local tempaRemote = GetRemoteByLID("TempaAksi")
    if not tempaRemote or not tempaRemote:IsA("RemoteFunction") then return false end

    local recipe = AutomationSettings.SelectedLeburTungku or "BatangBesi"
    local amount = AutomationSettings.LeburAmount or 5

    local ok, res = pcall(function()
        return tempaRemote:InvokeServer({
            aksi = "antre",
            jumlah = amount,
            resep = recipe
        })
    end)

    if not ok then 
        _G.L2ForgeFullCooldown = tick()
        return false 
    end

    if type(res) == "table" and res.ok == false then
        local reason = string.lower(tostring(res.sebab or res.reason or res.pesan or ""))
        if string.find(reason, "antri") or string.find(reason, "penuh") then
            _G.L2ForgeFullCooldown = tick()
            ThrottledNotify("forge_full", "Auto Forge", "Antrian penuh, fokus mining 5 menit", 4)
        elseif string.find(reason, "jauh") then
            _G.L2ForgeFullCooldown = tick()
            ThrottledNotify("forge_far", "Auto Forge", "Server bilang jauh, fokus mining 5 menit", 4)
        else
            _G.L2ForgeFullCooldown = tick()
        end
        return false
    end

    ThrottledNotify("forge_queued_" .. recipe, "Auto Forge", "Queued " .. amount .. "x " .. recipe .. ", lanjut mining", 3)
    return true
end

local function RunAutoMine()
    local myChar = Players.LocalPlayer.Character
    local myRoot = myChar and myChar:FindFirstChild("HumanoidRootPart")
    local myHum = myChar and myChar:FindFirstChildOfClass("Humanoid")
    
    if not (myRoot and myHum and myHum.Health > 0) then return false end
    
    local bahanFolder = workspace:FindFirstChild("BahanCraft")
    if not bahanFolder then return false end
    
    local activeTargets = {}
    for targetName, isActive in pairs(AutomationSettings.TargetMine) do
        if isActive then table.insert(activeTargets, targetName) end
    end
    table.sort(activeTargets)
    
    if #activeTargets == 0 then return false end
    
    if currentMineIndex > #activeTargets then
        currentMineIndex = 1
        currentMineCount = 0
    end
    
    local currentTargetName = activeTargets[currentMineIndex]
    local targetNode, targetPrompt = nil, nil
    local closestDist = math.huge

    for _, node in ipairs(bahanFolder:GetChildren()) do
        if node.Name == currentTargetName then
            local prompt = node:FindFirstChild("TebangPrompt", true)
            local targetPart = node:FindFirstChild("Batang") or node:FindFirstChild("Batu") or node:FindFirstChildWhichIsA("BasePart", true)
            
            if prompt and targetPart and prompt.Enabled then
                local dist = (myRoot.Position - targetPart.Position).Magnitude
                if dist < closestDist then
                    closestDist = dist
                    targetNode = node
                    targetPrompt = prompt
                end
            end
        end
    end
    
    if targetNode and targetPrompt then
        local targetPart = targetNode:FindFirstChild("Batang") or targetNode:FindFirstChild("Batu") or targetNode:FindFirstChildWhichIsA("BasePart", true)
        local isBatu = string.find(targetNode.Name, "Batu") ~= nil
        local toolType = isBatu and "Batu" or "Pohon"

        local myTool = nil
        if isBatu then
            myTool = AutomationSettings.AutoUseBeliung and GetBestTool("Batu") or nil
        else
            myTool = AutomationSettings.AutoUseKapak and GetBestTool("Pohon") or nil
        end

        if not myTool then
            local fallback = GetBestTool(toolType)
            myTool = fallback
        end
        
        if myTool then
            if myTool.Parent ~= myChar then
                pcall(function() myHum:EquipTool(myTool) end)
                local equipTimeout = tick()
                while myTool.Parent ~= myChar and tick() - equipTimeout < 3 do task.wait(0.1) end
                task.wait(0.4)
            end
            
local needsRepair = false
if AutomationSettings.AutoRepair then
    local durSekarang = myTool:GetAttribute("Dur")
    local durMaks = myTool:GetAttribute("DurMaks")
    if durSekarang and durMaks and ((durSekarang / durMaks) * 100) <= (AutomationSettings.RepairPercent or 20) then
        needsRepair = true
        local tempaRemote = GetRemoteByLID("TempaAksi")
        local kiosAktif = workspace:FindFirstChild("KiosAktif")
        local myKios = nil
        if kiosAktif then
            for _, k in ipairs(kiosAktif:GetChildren()) do
                if string.find(string.lower(k.Name), string.lower(Players.LocalPlayer.Name)) then myKios = k break end
            end
        end
        local craftPart = myKios and myKios:FindFirstChild("Craft", true)

        if craftPart and tempaRemote and tempaRemote:IsA("RemoteFunction") then
            if myHum.Sit then myHum.Sit = false task.wait(0.2) end
            pcall(function() myHum:UnequipTools() end)
            task.wait(0.4)

            local craftPos
            if craftPart:IsA("BasePart") then
                craftPos = craftPart.Position
            elseif craftPart:IsA("Model") then
                craftPos = craftPart:GetPivot().Position
            else
                local anyPart = craftPart:FindFirstChildWhichIsA("BasePart", true)
                craftPos = anyPart and anyPart.Position or nil
            end

            if not craftPos then
                Window:Notify({Title = "Auto Repair", Content = "Craft part no BasePart!", Duration = 3})
            else
                local kiosAnchor = myKios.PrimaryPart or myKios:FindFirstChildWhichIsA("BasePart", true)
                local distToKios = kiosAnchor and (myRoot.Position - kiosAnchor.Position).Magnitude or 0
                local distToCraft = (myRoot.Position - craftPos).Magnitude
                local TP_THRESHOLD = 60

                if distToCraft > TP_THRESHOLD and kiosAnchor and distToKios > TP_THRESHOLD then
                    SafeTeleport(kiosAnchor.CFrame * CFrame.new(0, 5, 0))
                    myRoot.AssemblyLinearVelocity = Vector3.zero
                    task.wait(0.5)
                end

                local targetCF = CFrame.new(craftPos + Vector3.new(0, 4, 0))
                local safeY = math.max(myRoot.Position.Y, targetCF.Position.Y) + 12 
                local upPos = CFrame.new(myRoot.Position.X, safeY, myRoot.Position.Z)
                local crossPos = CFrame.new(targetCF.Position.X, safeY, targetCF.Position.Z)
                
                myRoot.Anchored = true

                local t1 = TweenService:Create(myRoot, TweenInfo.new((upPos.Position - myRoot.Position).Magnitude / 50, Enum.EasingStyle.Linear), {CFrame = upPos})
                t1:Play() t1.Completed:Wait()
                local t2 = TweenService:Create(myRoot, TweenInfo.new((crossPos.Position - upPos.Position).Magnitude / 50, Enum.EasingStyle.Linear), {CFrame = crossPos})
                t2:Play() t2.Completed:Wait()
                local t3 = TweenService:Create(myRoot, TweenInfo.new((targetCF.Position - crossPos.Position).Magnitude / 50, Enum.EasingStyle.Linear), {CFrame = targetCF})
                t3:Play() t3.Completed:Wait()
                
                myRoot.Anchored = false
                if myHum.Sit then myHum.Sit = false end 
                task.wait(0.8)

local alatId = myTool:GetAttribute("AlatId")
local repairKey

if alatId and alatId ~= "" then
    repairKey = tostring(alatId)
else
    local toolAttr = myTool:GetAttribute("ToolName")
    local rawName = string.gsub(myTool.Name, "%s+", "")
    local baseName = toolAttr or rawName
    repairKey = "toko:" .. baseName
end

pcall(function() 
    tempaRemote:InvokeServer({
        aksi = "perbaiki", 
        darurat = (AutomationSettings.RepairMethod == "Darurat (Koin Saja)"), 
        kunci = repairKey
    }) 
end)
task.wait(1)
return true
            end
        end
    end
end

            if not needsRepair then
                local targetPosCenter = targetPart.Position
                if targetPrompt.Parent and targetPrompt.Parent:IsA("Attachment") then targetPosCenter = targetPrompt.Parent.WorldPosition end

                local safeDist = 3.5
                if isBatu then
                    if string.find(string.lower(currentTargetName), "besar") then
                        safeDist = 8.5
                    elseif string.find(string.lower(currentTargetName), "sedang") then
                        safeDist = 6.5
                    else
                        safeDist = 4.5
                    end
                else
                    if string.find(string.lower(currentTargetName), "besar") then
                        safeDist = 4.5
                    elseif string.find(string.lower(currentTargetName), "sedang") then
                        safeDist = 3.5
                    else
                        safeDist = 3
                    end
                end

                local flatDir = Vector3.new(myRoot.Position.X - targetPosCenter.X, 0, myRoot.Position.Z - targetPosCenter.Z)
                if flatDir.Magnitude < 0.1 then flatDir = Vector3.new(1, 0, 0) end

                local rayOrigin = targetPosCenter + (flatDir.Unit * safeDist) + Vector3.new(0, 50, 0)
                local rayParams = RaycastParams.new()
                rayParams.FilterDescendantsInstances = {myChar, bahanFolder}
                rayParams.FilterType = Enum.RaycastFilterType.Exclude
                
                local hit = workspace:Raycast(rayOrigin, Vector3.new(0, -100, 0), rayParams)
                local groundY = hit and hit.Position.Y or (targetPosCenter.Y - (targetPart.Size.Y / 2))

                local finalPos = Vector3.new(targetPosCenter.X, groundY + 3.5, targetPosCenter.Z) + (flatDir.Unit * safeDist)

                if (myRoot.Position - finalPos).Magnitude > 6 then SafeTeleport(CFrame.new(finalPos)) end
                
                myRoot.AssemblyLinearVelocity = Vector3.zero
                if AutomationSettings.TeleportMethod ~= "Auto Walk (Smart AI)" then task.wait(0.3) end
                
                myRoot.Anchored = true
                local lookCF = CFrame.lookAt(myRoot.Position, Vector3.new(targetPosCenter.X, myRoot.Position.Y, targetPosCenter.Z))
                myRoot.CFrame = lookCF
                task.wait(0.1)
                myRoot.CFrame = lookCF
                if AutomationSettings.TeleportMethod ~= "Auto Walk (Smart AI)" then task.wait(0.2) else task.wait(0.1) end
                myRoot.Anchored = false
                task.wait(0.05)
                
                local oldDist = targetPrompt.MaxActivationDistance
                local oldLOS = targetPrompt.RequiresLineOfSight
                local holdTime = (targetPrompt.HoldDuration and targetPrompt.HoldDuration > 0) and targetPrompt.HoldDuration or 1.2
                
                targetPrompt.MaxActivationDistance = AutomationSettings.FarmingMode == "Risk (Fast/Ban Risk)" and 50 or math.max(oldDist or 10, 20)
                targetPrompt.RequiresLineOfSight = false
                task.wait(0.1)
                
                local hitTimeout = tick()
                local isDestroyed = false
                local hasSeenUI = false
                local consecutiveEmptyHits = 0
                
                while targetNode.Parent == bahanFolder do
                    if tick() - hitTimeout > 60 then break end 
                    pcall(function() 
                        local dir = (myRoot.Position - targetPosCenter).Unit
                        
                        local isBesar = string.find(string.lower(currentTargetName), "besar")
                        local jarakMundur = isBesar and 30 or 15
                        local tinggiKamera = isBesar and 45 or 25
                        
                        local camPos = myRoot.Position + (dir * jarakMundur) + Vector3.new(0, tinggiKamera, 0)
                        
                        workspace.CurrentCamera.CFrame = CFrame.lookAt(camPos, targetPosCenter) 
                    end)

                    pcall(function()
                        myRoot.CFrame = CFrame.lookAt(myRoot.Position, Vector3.new(targetPosCenter.X, myRoot.Position.Y, targetPosCenter.Z))
                    end)
                    task.wait(0.05)

                    local nodeHpBefore = targetNode:GetAttribute("Hp") or targetNode:GetAttribute("HpSisa")
                    
                    if AutomationSettings.FarmingMode == "Legit (Safe)" then
                        pcall(function() targetPrompt:InputHoldBegin() end)
                        task.wait(holdTime + 0.8)
                        pcall(function() targetPrompt:InputHoldEnd() end)
                        task.wait(AutomationSettings.MineDelay or 0.5) 
                    else
                        pcall(function() targetPrompt:InputHoldBegin() end)
                        if fireproximityprompt then pcall(function() fireproximityprompt(targetPrompt) end) end
                        task.wait(0.1)
                        pcall(function() targetPrompt:InputHoldEnd() end)
                        task.wait(AutomationSettings.MineDelay or 0.5)
                    end

                    local nodeHpAfter = targetNode:GetAttribute("Hp") or targetNode:GetAttribute("HpSisa")
                    if nodeHpBefore ~= nil and nodeHpAfter ~= nil and nodeHpAfter < nodeHpBefore then
                        consecutiveEmptyHits = 0
                    else
                        consecutiveEmptyHits = consecutiveEmptyHits + 1
                        if consecutiveEmptyHits >= 3 then
                            pcall(function()
                                local dirBack = (myRoot.Position - targetPosCenter).Unit
                                myRoot.AssemblyLinearVelocity = Vector3.zero
                                myRoot.Anchored = true
                                myRoot.CFrame = CFrame.lookAt(myRoot.Position, Vector3.new(targetPosCenter.X, myRoot.Position.Y, targetPosCenter.Z))
                                task.wait(0.15)
                                myRoot.Anchored = false
                            end)
                            consecutiveEmptyHits = 0
                        end
                    end

                    local uiActive = false
                    for _, child in ipairs(targetPart:GetChildren()) do if child:IsA("BillboardGui") or child:IsA("SurfaceGui") then uiActive = true break end end
                    if not uiActive then
                        local pGui = Players.LocalPlayer:FindFirstChild("PlayerGui")
                        if pGui then for _, gui in ipairs(pGui:GetChildren()) do if gui:IsA("BillboardGui") and (gui.Adornee == targetPart or gui.Adornee == targetNode) then uiActive = true break end end end
                    end
                    
                    if uiActive then hasSeenUI = true elseif hasSeenUI then isDestroyed = true break end
                    if targetPart.Transparency >= 1 then isDestroyed = true break end
                end

                pcall(function() targetPrompt.MaxActivationDistance = oldDist targetPrompt.RequiresLineOfSight = oldLOS end)

if isDestroyed or (tick() - hitTimeout > 60) then
    currentMineCount = currentMineCount + 1

    if AutomationSettings.AutoLeburTungku and tick() - _G.L2ForgeFullCooldown >= 300 then
        local isBusy, canQueue = CheckForgeQueue()
        if not isBusy and canQueue then
            myRoot.Anchored = false
            task.wait(0.3)
            local ok = GoToFurnaceAndForge()
            if ok then
                currentMineIndex = 1
                currentMineCount = 0
                task.wait(1)
                return false
            end
        end
    end

    if currentMineCount >= (AutomationSettings.MineQuota or 3) then
        currentMineCount = 0
        currentMineIndex = currentMineIndex + 1
        task.wait(0.5)
        return false
    end
    task.wait(0.5)
end
return true
            end
        else
            task.wait(1.5)
            currentMineCount = 0
            currentMineIndex = currentMineIndex + 1
            return false
        end
    else
        currentMineCount = 0
        currentMineIndex = currentMineIndex + 1
        if currentMineIndex > #activeTargets then
            currentMineIndex = 1
            return false
        end
        return false
    end
end

-- THE BRAIN: HYBRID TASK MANAGER
task.spawn(function()
    while task.wait(0.5) do
        local usingPriority = false
        for i = 1, 10 do
            if AutomationSettings.PriorityList[i] ~= "None" then
                usingPriority = true
                break
            end
        end

        if usingPriority then
            for i = 1, 10 do
                local taskName = AutomationSettings.PriorityList[i]
                local isBusy = false
                
                if taskName == "Auto Collect" then isBusy = RunAutoCollect()
                elseif taskName == "Auto Mine" then isBusy = RunAutoMine()
                elseif taskName == "Auto Snowflake" then isBusy = RunAutoSnowflake()
                elseif taskName == "Auto Babi" then isBusy = RunAutoBabi()
                elseif taskName == "Auto Ayam" then isBusy = RunAutoAyam()
                elseif taskName == "Auto Sapi" then isBusy = RunAutoSapi()
                elseif taskName == "Auto Kebun Kecil" then isBusy = RunAutoKebunKecil()
                elseif taskName == "Auto Kebun Besar" then isBusy = RunAutoKebunBesar()
                elseif taskName == "Auto Kebun Dimension" then isBusy = RunAutoKebunDimension()
                elseif taskName == "Auto Forge" then isBusy = RunAutoForge()
                end
                
                if isBusy then break end 
            end
        else
            if AutomationSettings.AutoFeedBabi or AutomationSettings.AutoWashBabi or AutomationSettings.AutoHarvestBabi then
                if RunAutoBabi() then continue end
            end
            if AutomationSettings.AutoFeedAyam or AutomationSettings.AutoTakeEggAyam or AutomationSettings.AutoHatchEggAyam or AutomationSettings.AutoTakeChickenAyam then
                if RunAutoAyam() then continue end
            end
            if AutomationSettings.AutoFeedSapi or AutomationSettings.AutoTakeMilkSapi then
                if RunAutoSapi() then continue end
            end
            if AutomationSettings.AutoFillStall then
                if RunAutoFillStall() then continue end
            end
            if AutomationSettings.AutoMancing then
                if RunAutoMancing() then continue end
            end
            if AutomationSettings.AutoTradeBabi then
                if RunAutoTradeBabi() then continue end
            end
            if AutomationSettings.AutoTradeAyam then
                if RunAutoTradeAyam() then continue end
            end
            if AutomationSettings.AutoPlantSmall or AutomationSettings.AutoWaterSmall or AutomationSettings.AutoHarvestSmall then
                if RunAutoKebunKecil() then continue end
            end
            if AutomationSettings.AutoPlantBig or AutomationSettings.AutoWaterBig or AutomationSettings.AutoHarvestBig then
                if RunAutoKebunBesar() then continue end
            end
            if AutomationSettings.AutoPlantPotKecil or AutomationSettings.AutoWaterPotKecil or AutomationSettings.AutoHarvestPotKecil or AutomationSettings.AutoPlantPotBesar or AutomationSettings.AutoWaterPotBesar or AutomationSettings.AutoHarvestPotBesar then
                if RunAutoKebunDimension() then continue end
            end
            
            if AutomationSettings.AutoMine then 
                RunAutoMine()
            elseif AutomationSettings.AutoLeburTungku or AutomationSettings.AutoOlahMeja then
                RunAutoForge()
            end
            if AutomationSettings.AutoFarmSnowflake then RunAutoSnowflake() end
            
            if AutomationSettings.AutoCollect then RunAutoCollect() end
        end
    end
end)

-- Tab Events
do
local EventsTab = Window:AddTab({ Name = "Events", Icon = "lucide:snowflake", Type = "Single" })
local EventsTabbox = EventsTab:AddLeftTabbox("Winter Event")
local SubTabSnowflake = EventsTabbox:AddTab({ Name = "Snowflake Farm", Icon = "lucide:snowflake" })

SubTabSnowflake:AddStatusList({
    Name       = "Snowflake Status",
    UpdateRate = 0.5,
    ShowColon  = true,
    Rows       = {},
    Update     = function()
        local Stats = _G.L2SnowflakeStats or { Collected = 0, DailyLimitReached = false }
        local Rows = {}

        table.insert(Rows, {
            Text  = "Snowflakes Claimed",
            Value = tostring(Stats.Collected or 0),
            Tone  = "Success",
        })

        table.insert(Rows, {
            Text  = "Movement Mode",
            Value = tostring(AutomationSettings.TeleportMethod or "Auto Walk (Smart AI)"),
            Tone  = "Accent",
        })

        table.insert(Rows, {
            Text  = "Daily Limit State",
            Value = Stats.DailyLimitReached and "Reached" or "Active",
            Tone  = Stats.DailyLimitReached and "Warning" or "Muted",
        })

        return Rows
    end,
})

local SnowflakeGroup = SubTabSnowflake:AddDependencyGroupbox({
    Name        = "Kepingan Salju Farm",
    Icon        = "lucide:snowflake",
    Collapsible = true,
    Collapsed   = false,
})

SnowflakeGroup:AddToggle({
    Name     = "Enable Auto Snowflake",
    Flag     = "Toggle_AutoFarmSnowflake",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoFarmSnowflake = v end,
})

SnowflakeGroup:AddToggle({
    Name     = "Stop When Daily Limit Reached",
    Flag     = "Toggle_SnowflakeStopOnLimit",
    Default  = true,
    Callback = function(v) AutomationSettings.SnowflakeStopOnLimit = v end,
})

SnowflakeGroup:AddToggle({
    Name     = "Prioritize Rain Snowflakes",
    Flag     = "Toggle_SnowflakePrioritizeRain",
    Default  = false,
    Callback = function(v) AutomationSettings.SnowflakePrioritizeRain = v end,
})

SnowflakeGroup:AddSlider({
    Name     = "Loop Delay",
    Flag     = "Slider_SnowflakeDelay",
    Min      = 0.2,
    Max      = 5,
    Default  = 1.2,
    Rounding = 1,
    Callback = function(v) AutomationSettings.SnowflakeDelay = v end,
})

SnowflakeGroup:AddSlider({
    Name     = "Post-Claim Delay",
    Flag     = "Slider_SnowflakePostDelay",
    Min      = 0.1,
    Max      = 3,
    Default  = 0.4,
    Rounding = 1,
    Callback = function(v) AutomationSettings.SnowflakePostDelay = v end,
})
end

-- Tab Main
do
local MainTab = Window:AddTab({ Name = "Main", Icon = "lucide:brain", Type = "Single" })
local MainTabbox = MainTab:AddCenterTabbox("Task Priority Manager")
local SubTabMain = MainTabbox:AddTab({ Name = "Priority Setup", Icon = "lucide:list-ordered" })

local PriorityGroup = SubTabMain:AddDependencyGroupbox({
    Name        = "Set Work Order",
    Icon        = "lucide:list-ordered",
    Collapsible = true,
    Collapsed   = false,
})

local taskOptions = {"None", "Auto Collect", "Auto Mine", "Auto Forge", "Auto Stall", "Auto Babi", "Auto Ayam", "Auto Sapi", "Auto Kebun Kecil", "Auto Kebun Besar", "Auto Kebun Dimension"}
for i = 1, 10 do
    PriorityGroup:AddDropdown({
        Name     = "Priority " .. i,
        Flag     = "Filter_Priority" .. i,
        Values   = taskOptions,
        Default  = "None",
        Multi    = false,
        Callback = function(v) AutomationSettings.PriorityList[i] = v end,
    })
end
end

-- Tab Global
do
local GlobalTab = Window:AddTab({ Name = "Global", Icon = "lucide:globe", Type = "Single" })
local GlobalTabbox = GlobalTab:AddCenterTabbox("Global Configuration")
local SubTabGlobal = GlobalTabbox:AddTab({ Name = "Farming Settings", Icon = "lucide:settings" })

local GlobalGroup = SubTabGlobal:AddDependencyGroupbox({
    Name        = "Global Farming Settings",
    Icon        = "lucide:settings",
    Collapsible = true,
    Collapsed   = false,
})

GlobalGroup:AddDropdown({
    Name     = "Farming Mode",
    Flag     = "Filter_FarmingMode",
    Values   = {"Legit (Safe)", "Risk (Fast/Ban Risk)"},
    Default  = "Legit (Safe)",
    Multi    = false,
    Callback = function(v) AutomationSettings.FarmingMode = v end,
})

GlobalGroup:AddDropdown({
    Name     = "Movement Method",
    Flag     = "Filter_TeleportMethod",
    Values   = {"Auto Walk (Smart AI)", "Instant TP (Safe 1.8s)", "Tween (Meluncur)", "Fly (Jalur Atas)"},
    Default  = "Auto Walk (Smart AI)",
    Multi    = false,
    Callback = function(v)
        AutomationSettings.TeleportMethod = v
        if v == "Instant TP (Safe 1.8s)" then
            Window:Notify({ Title = "Info", Content = "Loop Delay 1.8s recommended for Instant TP", Duration = 4 })
        end
    end,
})

GlobalGroup:AddSlider({
    Name     = "Tween/Fly Speed",
    Flag     = "Slider_TweenSpeed",
    Min      = 15,
    Max      = 300,
    Default  = 120,
    Rounding = 0,
    Callback = function(v) AutomationSettings.TweenSpeed = v end,
})

GlobalGroup:AddToggle({
    Name     = "Humanize Farming",
    Flag     = "Toggle_Humanize",
    Default  = true,
    Callback = function(v) AutomationSettings.HumanizeFarming = v end,
})

GlobalGroup:AddSlider({
    Name     = "Break Duration",
    Flag     = "Slider_HumanizeBreak",
    Min      = 5,
    Max      = 120,
    Default  = 15,
    Rounding = 0,
    Callback = function(v) AutomationSettings.HumanizeBreakDelay = v end,
})
end

-- Tab Farming
do
local FarmingTab = Window:AddTab({ Name = "Farming", Icon = "lucide:wheat", Type = "Single" })
local FarmingTabbox = FarmingTab:AddLeftTabbox("Item Farming")
local SubTabCollect = FarmingTabbox:AddTab({ Name = "Auto Collect", Icon = "lucide:package" })

local CollectGroup = SubTabCollect:AddDependencyGroupbox({
    Name        = "Item Farm",
    Icon        = "lucide:package",
    Collapsible = true,
    Collapsed   = false,
})

SubTabCollect:AddStatusList({
    Name       = "Collect Status",
    UpdateRate = 0.5,
    ShowColon  = true,
    Rows       = {},
    Update     = function()
        local Stats = _G.L2CollectStats or { Total = 0, PerItem = {} }
        local Rows  = {}

        table.insert(Rows, {
            Text  = "Total Collected",
            Value = tostring(Stats.Total or 0),
            Tone  = "Success",
        })

        local ItemList = {}
        for itemName, count in pairs(Stats.PerItem or {}) do
            table.insert(ItemList, { name = itemName, count = count })
        end
        table.sort(ItemList, function(a, b) return a.count > b.count end)

        for _, item in ipairs(ItemList) do
            table.insert(Rows, {
                Text  = item.name,
                Value = tostring(item.count),
                Tone  = "Accent",
            })
        end

        if #ItemList == 0 then
            table.insert(Rows, {
                Text  = "Items",
                Value = "Waiting...",
                Tone  = "Muted",
            })
        end

        return Rows
    end,
})

CollectGroup:AddDropdown({
    Name     = "Select Items",
    Flag     = "Filter_ItemsToCollect",
    Values   = {"All Items", "Melati", "Gagak", "Kemenyan", "Dupa", "KepitingSungai", "JamurKuburan"},
    Default  = {"All Items"},
    Multi    = true,
    Callback = function(selected) AutomationSettings.SelectedItems = selected end,
})

CollectGroup:AddToggle({
    Name     = "Enable Auto Collect",
    Flag     = "Toggle_AutoCollect",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoCollect = v end,
})

CollectGroup:AddSlider({
    Name     = "Max Quota Item",
    Flag     = "Slider_MaxCollectCycle",
    Min      = 1,
    Max      = 50,
    Default  = 10,
    Rounding = 0,
    Callback = function(v) AutomationSettings.MaxCollectPerItem = v end,
})

CollectGroup:AddToggle({
    Name     = "Use Owl Staff",
    Flag     = "Toggle_UseOwlStaff",
    Default  = false,
    Callback = function(v)
        AutomationSettings.UseOwlStaff = v
        if v then
            Window:Notify({ Title = "Owl Staff", Content = "Mode owl aktif — terbang via Kamera+W", Duration = 4 })
        else
            ResetOwlSession()
            Window:Notify({ Title = "Owl Staff", Content = "Mode owl dimatikan", Duration = 3 })
        end
    end,
})

CollectGroup:AddSlider({
    Name     = "Loop Delay",
    Flag     = "Slider_CollectDelay",
    Min      = 0.1,
    Max      = 5,
    Default  = 1.8,
    Rounding = 1,
    Callback = function(v) AutomationSettings.CollectDelay = v end,
})

CollectGroup:AddSlider({
    Name     = "Post-Collect Delay",
    Flag     = "Slider_PostCollectDelay",
    Min      = 0,
    Max      = 3,
    Default  = 0.5,
    Rounding = 1,
    Callback = function(v) AutomationSettings.PostCollectDelay = v end,
})

-- Subtab Auto Mancing
local SubTabMancing = FarmingTabbox:AddTab({ Name = "Auto Mancing", Icon = "lucide:fish" })

local MancingGroup = SubTabMancing:AddDependencyGroupbox({
    Name        = "Fishing Control",
    Icon        = "lucide:fish",
    Collapsible = true,
    Collapsed   = false,
})

MancingGroup:AddSlider({
    Name     = "Action Delay",
    Flag     = "Slider_MancingDelay",
    Min      = 0.5,
    Max      = 5,
    Default  = 0.8,
    Rounding = 1,
    Callback = function(v) AutomationSettings.MancingDelay = v end,
})

MancingGroup:AddToggle({
    Name     = "Enable Auto Mancing",
    Flag     = "Toggle_AutoMancing",
    Default  = false,
    Callback = function(v)
        AutomationSettings.AutoMancing = v
        _MancingState.phase = "diam"
        if v then
            ResetCharState()
        end
    end,
})

local PesananGroup = SubTabMancing:AddDependencyGroupbox({
    Name        = "Auto Pesanan",
    Icon        = "lucide:clipboard-list",
    Collapsible = true,
    Collapsed   = false,
})

PesananGroup:AddDropdown({
    Name     = "Select Order Tier",
    Flag     = "Filter_PesananTier",
    Values   = {"mudah", "sedang", "sulit"},
    Default  = {"mudah", "sedang", "sulit"},
    Multi    = true,
    Callback = function(v)
        AutomationSettings.SelectedPesananTier = (type(v) == "table") and v or {}
    end,
})

PesananGroup:AddSlider({
    Name     = "Refresh Delay (Detik)",
    Flag     = "Slider_PesananDelay",
    Min      = 30,
    Max      = 900,
    Default  = 600,
    Rounding = 0,
    Callback = function(v)
        AutomationSettings.PesananDelay = v
    end,
})

PesananGroup:AddToggle({
	Name     = "Enable Auto Pesanan",
	Flag     = "Toggle_AutoPesanan",
	Default  = false,
	Callback = function(v)
		AutomationSettings.AutoPesanan = v
		if v then
			_LastPesananTick = 0
			_PesananSnap = nil
			pcall(RunAutoPesanan, true)
		end
	end,
})
end

-- Tab Stall
do
local StallTab = Window:AddTab({ Name = "Stall", Icon = "lucide:store", Type = "Single" })
local StallTabbox = StallTab:AddLeftTabbox("Stall Management")
local SubTabCook = StallTabbox:AddTab({ Name = "Auto Cook", Icon = "lucide:flame" })
local SubTabOlah = StallTabbox:AddTab({ Name = "Auto Pengolahan", Icon = "lucide:factory" })
local SubTabKios = StallTabbox:AddTab({ Name = "Auto Restock", Icon = "lucide:store" })
local SubTabStallFill = StallTabbox:AddTab({ Name = "Auto Gerobak", Icon = "lucide:truck" })

-- Subtab Cook
local CookGroup = SubTabCook:AddDependencyGroupbox({
    Name        = "Cook Control",
    Icon        = "lucide:flame",
    Collapsible = true,
    Collapsed   = false,
})

CookGroup:AddDropdown({
    Name = "Select Recipe",
    Flag = "Filter_SelectedRecipe",
    Values = {
        "Sate Kepiting",
        "Tumis Kamboja",
        "Jamur Rebus Kuburan",
        "Sate Gagak",
        "Pisang Raja Rebus",
        "Kopi Kemenyan",
        "Martabak Telur Gagak",
        "Soto Jamur Kuburan",
        "Es Teler Arwah",
        "Ingkung Ayam Sesajen"
    },
    Default = {"Jamur Rebus Kuburan"},
    Multi = true,
    Callback = function(v)
        AutomationSettings.SelectedRecipe = v
    end,
})

CookGroup:AddToggle({
    Name     = "Enable Auto Cook",
    Flag     = "Toggle_AutoCook",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoCook = v end,
})

CookGroup:AddSlider({
    Name     = "Cook Delay",
    Flag     = "Slider_CookDelay",
    Min      = 1,
    Max      = 10,
    Default  = 3,
    Rounding = 1,
    Callback = function(v) AutomationSettings.CookDelay = v end,
})

CookGroup:AddSlider({
    Name     = "Cook Batch Size",
    Flag     = "Slider_CookBatchSize",
    Min      = 1,
    Max      = 10,
    Default  = 5,
    Rounding = 0,
    Callback = function(v) AutomationSettings.CookBatchSize = v end,
})

local RoastGroup = SubTabCook:AddDependencyGroupbox({
    Name        = "Roast Pig Control",
    Icon        = "pig",
    Collapsible = true,
    Collapsed   = false,
})

RoastGroup:AddToggle({
    Name     = "Enable Auto Roast Pig",
    Flag     = "Toggle_AutoPanggang",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoPanggang = v end,
})

RoastGroup:AddSlider({
    Name     = "Post-Roast Delay",
    Flag     = "Slider_PanggangDelay",
    Min      = 0.01,
    Max      = 5,
    Default  = 1,
    Rounding = 2,
    Callback = function(v) AutomationSettings.PanggangDelay = v end,
})

RoastGroup:AddSlider({
    Name     = "Full Queue Cooldown",
    Flag     = "Slider_PanggangFullDelay",
    Min      = 1,
    Max      = 30,
    Default  = 3,
    Rounding = 0,
    Callback = function(v) AutomationSettings.PanggangFullDelay = v end,
})

RoastGroup:AddSlider({
    Name     = "Min Roast Weight (KG)",
    Flag     = "Slider_MinPanggangWeight",
    Min      = 30,
    Max      = 150,
    Default  = 30,
    Rounding = 0,
    Callback = function(v) AutomationSettings.MinPanggangWeight = v end,
})

RoastGroup:AddSlider({
    Name     = "Max Roast Weight (KG)",
    Flag     = "Slider_MaxPanggangWeight",
    Min      = 30,
    Max      = 200,
    Default  = 80,
    Rounding = 0,
    Callback = function(v) AutomationSettings.MaxPanggangWeight = v end,
})

-- Subtab Olah
local OlahGroup = SubTabOlah:AddDependencyGroupbox({
    Name        = "Processing Menu",
    Icon        = "lucide:factory",
    Collapsible = true,
    Collapsed   = false,
})

OlahGroup:AddDropdown({
    Name     = "Select Item to Process",
    Flag     = "Filter_OlahItems",
    Values   = {
        "Potong Gagak",
        "Giling Biji Kopi",
        "Potong Ayam Kampung",
        "Potong Ayam Kedu",
        "Potong Ayam Pelung",
        "Potong Ayam Kate",
        "Potong Ayam Cemani",
    },
    Default  = "Potong Gagak",
    Multi    = false,
    Callback = function(v) AutomationSettings.SelectedOlah = v end,
})

OlahGroup:AddToggle({
    Name     = "Enable Auto Pengolahan",
    Flag     = "Toggle_AutoOlah",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoOlah = v end,
})

-- Subtab Restock
local RestockGroup = SubTabKios:AddDependencyGroupbox({
    Name        = "Restock Control",
    Icon        = "lucide:store",
    Collapsible = true,
    Collapsed   = false,
})

RestockGroup:AddToggle({
    Name     = "Enable Auto Restock",
    Flag     = "Toggle_AutoRestock",
    Default  = false,
    Callback = function(v)
        AutomationSettings.AutoRestock = v
        if v then
            _G.L2RakLastPhase = nil
            ResetCharState()
        end
    end,
})

RestockGroup:AddSlider({
    Name     = "Restock Delay",
    Flag     = "Slider_RestockDelay",
    Min      = 1,
    Max      = 10,
    Default  = 2,
    Rounding = 1,
    Callback = function(v) AutomationSettings.RestockDelay = v end,
})

RestockGroup:AddDropdown({
    Name = "Afternoon Stock",
    Flag = "Filter_RestockSiang",
    Values = {
        "Susu",
        "Telur",
        "Paprika",
        "Apel",
        "Jeruk",
        "Kentang",
        "Jagung",
        "Cabai",
        "Terong",
        "Kubis",
        "Pisang",
        "Sate Kepiting",
        "Babi Guling",
        "Pisang Raja Rebus",
        "Bunga Melati",
        "Es Teler Arwah",
        "Martabak Telur Gagak",
    },
    Default = {},
    Multi = true,
    Callback = function(v)
        AutomationSettings.SelectedRestockSiang = v
    end,
})

RestockGroup:AddDropdown({
    Name = "Nights Stock",
    Flag = "Filter_RestockMalam",
    Values = {
        "Kopi Kemenyan",
        "Jamur Rebus Kuburan",
        "Sate Kepiting",
        "Pisang Raja Rebus",
        "Tumis Kamboja",
        "Sate Gagak",
        "Babi Guling",
        "Bunga Melati",
        "Kepiting Sungai",
        "Kemenyan",
        "Dupa",
        "Es Teler Arwah",
        "Martabak Telur Gagak",
        "Soto Jamur Kuburan",
        "Ingkung Ayam Sesajen",
    },
    Default = {},
    Multi = true,
    Callback = function(v)
        AutomationSettings.SelectedRestockMalam = v
    end,
})

-- Subtab Stall Fill
local StallGroup = SubTabStallFill:AddDependencyGroupbox({
    Name        = "Auto Gerobak",
    Icon        = "lucide:truck",
    Collapsible = true,
    Collapsed   = false,
})

local StallItemDropdown
StallItemDropdown = StallGroup:AddDropdown({
    Name     = "Select Items",
    Flag     = "Filter_StallItems",
    Values   = {"Click Scan First"},
    Default  = {},
    Multi    = true,
    Callback = function(v) AutomationSettings.StallSelectedItems = (type(v) == "table") and v or {} end,
})

StallGroup:AddButton({
    Name     = "Scan Inventory",
    Callback = function()
        local map = ScanStallInventory()
        _G.L2StallScanMap = map

        local list = {}
        for display, _ in pairs(map) do
            table.insert(list, display)
        end
        table.sort(list)

        if #list == 0 then
            Window:Notify({ Title = "Auto Stall", Content = "Inventory is empty / no items!", Duration = 3 })
            return
        end

        StallItemDropdown:SetValues(list)
        AutomationSettings.StallSelectedItems = {}
        Window:Notify({ Title = "Auto Stall", Content = "Found " .. #list .. " Item. Check the items you want to place.", Duration = 4 })
    end,
})

StallGroup:AddSlider({
    Name     = "Max Qty Per Item",
    Flag     = "Slider_StallMaxPerItem",
    Min      = 1,
    Max      = 9999,
    Default  = 9999,
    Rounding = 0,
    Callback = function(v) AutomationSettings.StallMaxPerItem = v end,
})

StallGroup:AddTextInput({
    Name        = "Price Per Unit (Coins)",
    Flag        = "Input_StallPrice",
    Placeholder = "Example: 25000",
    Callback    = function(v)
        local digits = string.gsub(tostring(v or ""), "%D", "")
        local n = tonumber(digits)
        if n and n >= 1 then
            AutomationSettings.StallPricePerItem = math.min(n, 99999999999)
        else
            AutomationSettings.StallPricePerItem = 1
        end
    end,
})

StallGroup:AddSlider({
    Name     = "Max Slots to Fill",
    Flag     = "Slider_StallMaxSlots",
    Min      = 1,
    Max      = 9,
    Default  = 9,
    Rounding = 0,
    Callback = function(v) AutomationSettings.StallMaxSlots = v end,
})

StallGroup:AddSlider({
    Name     = "Loop Delay (s)",
    Flag     = "Slider_StallDelay",
    Min      = 0.5,
    Max      = 10,
    Default  = 2,
    Rounding = 1,
    Callback = function(v) AutomationSettings.StallDelay = v end,
})

StallGroup:AddToggle({
    Name     = "Enable Auto Stall Fill",
    Flag     = "Toggle_AutoFillStall",
    Default  = false,
    Callback = function(v)
        AutomationSettings.AutoFillStall = v
        if v then ResetCharState() end
    end,
})
end

-- Tab Mining
do
local MiningTab = Window:AddTab({ Name = "Mining", Icon = "lucide:pickaxe", Type = "Single" })
local MiningTabbox = MiningTab:AddLeftTabbox("Mining Setup")
local SubTabMining = MiningTabbox:AddTab({ Name = "Auto Mining", Icon = "lucide:pickaxe" })

local MiningGroup = SubTabMining:AddDependencyGroupbox({
    Name        = "Mining Farm",
    Icon        = "lucide:pickaxe",
    Collapsible = true,
    Collapsed   = false,
})

MiningGroup:AddDropdown({
    Name     = "Select Target",
    Flag     = "Filter_TargetMine",
    Values   = {"BatuBesar", "BatuSedang", "BatuKecil", "PohonBesar", "PohonSedang", "PohonKecil"},
    Default  = {"BatuBesar"},
    Multi    = true,
    Callback = function(v) AutomationSettings.TargetMine = v end,
})

MiningGroup:AddToggle({
    Name     = "Auto Use Kapak (Best)",
    Flag     = "Toggle_AutoUseKapak",
    Default  = true,
    Callback = function(v) AutomationSettings.AutoUseKapak = v end,
})

MiningGroup:AddToggle({
    Name     = "Auto Use Beliung (Best)",
    Flag     = "Toggle_AutoUseBeliung",
    Default  = true,
    Callback = function(v) AutomationSettings.AutoUseBeliung = v end,
})

MiningGroup:AddToggle({
    Name     = "Enable Auto Mine",
    Flag     = "Toggle_AutoMine",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoMine = v end,
})

MiningGroup:AddSlider({
    Name     = "Max Quota Target",
    Flag     = "Slider_MineQuota",
    Min      = 1,
    Max      = 20,
    Default  = 3,
    Rounding = 0,
    Callback = function(v) AutomationSettings.MineQuota = v end,
})

MiningGroup:AddSlider({
    Name     = "Mining Break",
    Flag     = "Slider_MineDelay",
    Min      = 0.1,
    Max      = 2,
    Default  = 0.5,
    Rounding = 1,
    Callback = function(v) AutomationSettings.MineDelay = v end,
})

local RepairGroup = SubTabMining:AddDependencyGroupbox({
    Name        = "Auto Repair",
    Icon        = "lucide:wrench",
    Collapsible = true,
    Collapsed   = false,
})

RepairGroup:AddToggle({
    Name     = "Enable Auto Repair",
    Flag     = "Toggle_AutoRepair",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoRepair = v end,
})

RepairGroup:AddSlider({
    Name     = "Repair When Durability is Low (%)",
    Flag     = "Slider_RepairDurability",
    Min      = 5,
    Max      = 80,
    Default  = 20,
    Rounding = 0,
    Callback = function(v) AutomationSettings.RepairPercent = v end,
})

RepairGroup:AddDropdown({
    Name     = "Payment Method",
    Flag     = "Filter_RepairMethod",
    Values   = {"Darurat (Koin Saja)", "Normal (Koin + Bahan)"},
    Default  = "Darurat (Koin Saja)",
    Multi    = false,
    Callback = function(v) AutomationSettings.RepairMethod = v end,
})

-- Subtab Forge
local SubTabAutoForge = MiningTabbox:AddTab({ Name = "Auto Forge", Icon = "lucide:flame" })

local LeburGroup = SubTabAutoForge:AddDependencyGroupbox({
    Name        = "Auto Lebur (Tungku)",
    Icon        = "lucide:flame",
    Collapsible = true,
    Collapsed   = false,
})

LeburGroup:AddDropdown({
    Name     = "Select Recipe",
    Flag     = "Filter_LeburRecipe",
    Values   = {"BatangBesi", "BatangArwah", "BatuTempaE", "BatuTempaC", "BatuTempaB", "BatuTempaA"},
    Default  = "BatuTempaA",
    Multi    = false,
    Callback = function(v) AutomationSettings.SelectedLeburTungku = v end,
})

LeburGroup:AddSlider({
    Name     = "Amount",
    Flag     = "Slider_LeburAmount",
    Min      = 1,
    Max      = 50,
    Default  = 5,
    Rounding = 0,
    Callback = function(v) AutomationSettings.LeburAmount = v end,
})

LeburGroup:AddToggle({
    Name     = "Enable Auto Lebur",
    Flag     = "Toggle_AutoLebur",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoLeburTungku = v end,
})

local OlahMejaGroup = SubTabAutoForge:AddDependencyGroupbox({
    Name        = "Auto Olah (Meja Tempa)",
    Icon        = "lucide:hammer",
    Collapsible = true,
    Collapsed   = false,
})

OlahMejaGroup:AddDropdown({
    Name     = "Select Recipe",
    Flag     = "Filter_OlahMejaRecipe",
    Values   = {"PapanKayu", "BatuAsah"},
    Default  = "BatuAsah",
    Multi    = false,
    Callback = function(v) AutomationSettings.SelectedOlahMeja = v end,
})

OlahMejaGroup:AddSlider({
    Name     = "Amount",
    Flag     = "Slider_OlahAmount",
    Min      = 1,
    Max      = 100,
    Default  = 40,
    Rounding = 0,
    Callback = function(v) AutomationSettings.OlahAmount = v end,
})

OlahMejaGroup:AddToggle({
    Name     = "Enable Auto Olah",
    Flag     = "Toggle_AutoOlahMeja",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoOlahMeja = v end,
})

OlahMejaGroup:AddSlider({
    Name     = "Loop Delay",
    Flag     = "Slider_ForgeDelay",
    Min      = 1,
    Max      = 10,
    Default  = 3,
    Rounding = 1,
    Callback = function(v) AutomationSettings.ForgeDelay = v end,
})
end

-- Tab Garden
do
local GardenTab = Window:AddTab({ Name = "Garden", Icon = "lucide:leaf", Type = "Single" })
local GardenTabbox = GardenTab:AddLeftTabbox("Gardening Setup")
local SubTabKebun = GardenTabbox:AddTab({ Name = "Auto Garden", Icon = "lucide:leaf" })
local SubTabBabi = GardenTabbox:AddTab({ Name = "Auto Babi", Icon = "pig" })
local SubTabAyam = GardenTabbox:AddTab({ Name = "Auto Ayam", Icon = "lucide:bird" })
local SubTabSapi = GardenTabbox:AddTab({ Name = "Auto Sapi", Icon = "lucide:beef" })

-- Subtab Kebun
local KebunKecilGroup = SubTabKebun:AddDependencyGroupbox({
    Name        = "Kebun Kecil (Lahan1)",
    Icon        = "lucide:leaf",
    Collapsible = true,
    Collapsed   = false,
})

KebunKecilGroup:AddDropdown({
    Name     = "Select Bibit Kecil",
    Flag     = "Filter_SelectedSeedSmall",
    Values   = {
        "Bibit Kamboja", "Bibit Melati", "Bibit Cabai", "Bibit Terong",
        "Bibit Kubis", "Bibit Paprika", "Bibit Kentang", "Bibit Jagung",
        "Bibit Padi",
    },
    Default  = "Bibit Kamboja",
    Multi    = false,
    Callback = function(v) AutomationSettings.SelectedSeedSmall = v end,
})

KebunKecilGroup:AddToggle({
    Name     = "Auto Plant (Kecil)",
    Flag     = "Toggle_AutoPlantSmall",
    Default  = false,
    Callback = function(v)
        AutomationSettings.AutoPlantSmall = v
        if v then ResetCharState() end
    end,
})

KebunKecilGroup:AddToggle({
    Name     = "Auto Water (Kecil)",
    Flag     = "Toggle_AutoWaterSmall",
    Default  = false,
    Callback = function(v)
        AutomationSettings.AutoWaterSmall = v
        if v then ResetCharState() end
    end,
})

KebunKecilGroup:AddToggle({
    Name     = "Auto Harvest (Kecil)",
    Flag     = "Toggle_AutoHarvestSmall",
    Default  = false,
    Callback = function(v)
        AutomationSettings.AutoHarvestSmall = v
        if v then ResetCharState() end
    end,
})

local KebunBesarGroup = SubTabKebun:AddDependencyGroupbox({
    Name        = "Kebun Besar (LahanBesar)",
    Icon        = "lucide:leaf",
    Collapsible = true,
    Collapsed   = false,
})

KebunBesarGroup:AddDropdown({
    Name     = "Select Bibit Besar",
    Flag     = "Filter_SelectedSeedBig",
    Values   = {"Bibit Pisang", "Bibit Kopi", "Bibit Jeruk", "Bibit Apel"},
    Default  = "Bibit Pisang",
    Multi    = false,
    Callback = function(v) AutomationSettings.SelectedSeedBig = v end,
})

KebunBesarGroup:AddToggle({
    Name     = "Auto Plant (Besar)",
    Flag     = "Toggle_AutoPlantBig",
    Default  = false,
    Callback = function(v)
        AutomationSettings.AutoPlantBig = v
        if v then ResetCharState() end
    end,
})

KebunBesarGroup:AddToggle({
    Name     = "Auto Water (Besar)",
    Flag     = "Toggle_AutoWaterBig",
    Default  = false,
    Callback = function(v)
        AutomationSettings.AutoWaterBig = v
        if v then ResetCharState() end
    end,
})

KebunBesarGroup:AddToggle({
    Name     = "Auto Harvest (Besar)",
    Flag     = "Toggle_AutoHarvestBig",
    Default  = false,
    Callback = function(v)
        AutomationSettings.AutoHarvestBig = v
        if v then ResetCharState() end
    end,
})

local KebunDelayGroup = SubTabKebun:AddDependencyGroupbox({
    Name        = "Shared Delays",
    Icon        = "lucide:clock",
    Collapsible = true,
    Collapsed   = false,
})

KebunDelayGroup:AddSlider({
    Name     = "Plant Delay",
    Flag     = "Slider_PlantDelay",
    Min      = 0.1,
    Max      = 2,
    Default  = 0.3,
    Rounding = 1,
    Callback = function(v) AutomationSettings.PlantDelay = v end,
})

KebunDelayGroup:AddSlider({
    Name     = "Water Delay",
    Flag     = "Slider_WaterDelay",
    Min      = 0.1,
    Max      = 3,
    Default  = 0.7,
    Rounding = 1,
    Callback = function(v) AutomationSettings.WaterDelay = v end,
})

KebunDelayGroup:AddSlider({
    Name     = "Harvest Delay",
    Flag     = "Slider_HarvestDelay",
    Min      = 0.1,
    Max      = 2,
    Default  = 0.3,
    Rounding = 1,
    Callback = function(v) AutomationSettings.HarvestDelay = v end,
})

-- Subtab Babi
local BabiFarmGroup = SubTabBabi:AddDependencyGroupbox({
    Name        = "Pig Pen Farm",
    Icon        = "pig",
    Collapsible = true,
    Collapsed   = false,
})

BabiFarmGroup:AddDropdown({
    Name     = "Choose Pig Food",
    Flag     = "Filter_PigFood",
    Values   = {"Sate Gagak", "Sate Kepiting", "Jamur Rebus Kuburan", "Tumis Kamboja", "Pisang Raja Rebus"},
    Default  = "Sate Gagak",
    Multi    = false,
    Callback = function(v) AutomationSettings.SelectedPigFood = v end,
})

BabiFarmGroup:AddToggle({
    Name     = "Auto Feed",
    Flag     = "Toggle_AutoFeedBabi",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoFeedBabi = v end,
})

BabiFarmGroup:AddToggle({
    Name     = "Auto Wash",
    Flag     = "Toggle_AutoWashBabi",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoWashBabi = v end,
})
BabiFarmGroup:AddToggle({
    Name     = "Auto Harvest",
    Flag     = "Toggle_AutoHarvestBabi",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoHarvestBabi = v end,
})
BabiFarmGroup:AddToggle({
    Name     = "Auto Unlock Babi",
    Flag     = "Toggle_AutoUnlockBabi",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoUnlockBabi = v end,
})
BabiFarmGroup:AddDropdown({
    Name     = "Auto Harvest Imut / Rare (Instant)",
    Flag     = "Filter_HarvestBabi",
    Values   = {
        "Babi Imut",
        "Babi Bunga",
        "Babi Ceplok",
        "Babi Boy",
        "Babi Jerami",
        "Detektif Babi",
        "Raja Babi",
        "Babi Pita",
        "Babi Daun",
        "Babi Penyihir",
        "Babi Labu",
        "Babi Gaming",
        "Babi Santa",
        "Babi ES",
        "Babi Salju",
        "Babi Rusa",
    },
    Default  = {
        "Babi Imut",
        "Babi Bunga",
        "Babi Ceplok",
        "Babi Boy",
        "Babi Jerami",
        "Detektif Babi",
        "Raja Babi",
        "Babi Pita",
        "Babi Daun",
        "Babi Penyihir",
        "Babi Labu",
        "Babi Gaming",
        "Babi Santa",
        "Babi ES",
        "Babi Salju",
        "Babi Rusa",
    },
    Multi    = true,
    Callback = function(v)
        AutomationSettings.SelectedHarvestBabi = (type(v) == "table") and v or {}
    end,
})
BabiFarmGroup:AddSlider({
    Name     = "Max Palung Capacity",
    Flag     = "Slider_MaxPakanCapacity",
    Min      = 10,
    Max      = 20,
    Default  = 10,
    Rounding = 0,
    Callback = function(v) AutomationSettings.MaxPakanCapacity = v end,
})

BabiFarmGroup:AddSlider({
    Name     = "Pause After Full",
    Flag     = "Slider_PakanFullCooldown",
    Min      = 60,
    Max      = 1800,
    Default  = 600,
    Rounding = 0,
    Callback = function(v) AutomationSettings.PakanFullCooldown = v end,
})

BabiFarmGroup:AddSlider({
    Name     = "Min Harvest % (Ngepet Dewasa)",
    Flag     = "Slider_SmartHarvestMin",
    Min      = 30,
    Max      = 100,
    Default  = 100,
    Rounding = 0,
    Callback = function(v) AutomationSettings.SmartHarvestMinPercent = v end,
})

BabiFarmGroup:AddSlider({
    Name     = "Loop Delay",
    Flag     = "Slider_BabiDelay",
    Min      = 1,
    Max      = 10,
    Default  = 2,
    Rounding = 1,
    Callback = function(v) AutomationSettings.BabiDelay = v end,
})

local BabiSellGroup = SubTabBabi:AddDependencyGroupbox({
    Name        = "Auto Sell Pig",
    Icon        = "lucide:circle-dollar-sign",
    Collapsible = true,
    Collapsed   = false,
})

BabiSellGroup:AddDropdown({
    Name     = "Choose Pig",
    Flag     = "Filter_SellBabi",
    Values   = {
        "Babi Betina Biasa",
        "Babi Jantan Biasa",
        "Babi Betina Super",
        "Babi Jantan Super",
        "Babi Betina Premium",
        "Babi Jantan Premium",
        "Babi Ngepet (<30kg)"
    },
    Default  = {
        "Babi Betina Biasa",
        "Babi Jantan Biasa",
        "Babi Ngepet (<30kg)"
    },
    Multi    = true,
    Callback = function(v)
        AutomationSettings.SelectedSellBabi = v
    end,
})

BabiSellGroup:AddSlider({
    Name     = "Max Pig Sell",
    Flag     = "Slider_MaxSellBabi",
    Min      = 1,
    Max      = 30,
    Default  = 20,
    Rounding = 0,
    Callback = function(v) AutomationSettings.MaxSellBabiBatch = v end,
})

BabiSellGroup:AddToggle({
    Name     = "Enable Auto Sell Babi",
    Flag     = "Toggle_AutoSellBabi",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoSellBabi = v end,
})

BabiSellGroup:AddSlider({
    Name     = "Sell Delay",
    Flag     = "Slider_SellBabiDelay",
    Min      = 1,
    Max      = 10,
    Default  = 2,
    Rounding = 1,
    Callback = function(v) AutomationSettings.SellBabiDelay = v end,
})

local BabiTradeGroup = SubTabBabi:AddDependencyGroupbox({
    Name        = "Auto Trade Babi",
    Icon        = "lucide:handshake",
    Collapsible = true,
    Collapsed   = false,
})

local TradeTargetDropdown
TradeTargetDropdown = BabiTradeGroup:AddDropdown({
    Name     = "Target Player",
    Flag     = "Dropdown_TradeTarget",
    Values   = {"-- Menunggu --"},
    Default  = "",
    Multi    = false,
    Callback = function(v) AutomationSettings.AutoTradeBabiTarget = v end,
})

task.spawn(function()
    while task.wait(5) do
        local list = {}
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= Players.LocalPlayer then
                table.insert(list, p.Name)
            end
        end
        if #list > 0 then
            pcall(function() TradeTargetDropdown:SetValues(list) end)
        end
    end
end)

BabiTradeGroup:AddSlider({
    Name     = "Min Weight (KG)",
    Flag     = "Slider_TradeBabiMinWeight",
    Min      = 10,
    Max      = 150,
    Default  = 30,
    Rounding = 0,
    Callback = function(v) AutomationSettings.AutoTradeBabiMinWeight = v end,
})
BabiTradeGroup:AddDropdown({
    Name     = "Trade Pig Variant / Ngepet",
    Flag     = "Filter_TradeBabi",
    Values   = {
        "Babi Ngepet",
        "Babi Imut",
        "Babi Bunga",
        "Babi Ceplok",
        "Babi Boy",
        "Babi Jerami",
        "Detektif Babi",
        "Raja Babi",
        "Babi Pita",
        "Babi Daun",
        "Babi Penyihir",
        "Babi Labu",
        "Babi Gaming",
        "Babi Santa",
        "Babi ES",
        "Babi Salju",
        "Babi Rusa",
    },
    Default  = {
        "Babi Ngepet",
        "Babi Imut",
        "Babi Bunga",
        "Babi Ceplok",
        "Babi Boy",
        "Babi Jerami",
        "Detektif Babi",
        "Raja Babi",
        "Babi Pita",
        "Babi Daun",
        "Babi Penyihir",
        "Babi Labu",
        "Babi Gaming",
        "Babi Santa",
        "Babi ES",
        "Babi Salju",
        "Babi Rusa",
    },
    Multi    = true,
    Callback = function(v)
        AutomationSettings.SelectedTradeBabi = (type(v) == "table") and v or {}
    end,
})
BabiTradeGroup:AddSlider({
    Name     = "Cooldown (detik)",
    Flag     = "Slider_TradeBabiDelay",
    Min      = 3,
    Max      = 60,
    Default  = 5,
    Rounding = 0,
    Callback = function(v) AutomationSettings.AutoTradeBabiDelay = v end,
})

BabiTradeGroup:AddToggle({
    Name     = "Enable Auto Ready",
    Flag     = "Toggle_TradeBabiReady",
    Default  = true,
    Callback = function(v) AutomationSettings.AutoTradeBabiReady = v end,
})

BabiTradeGroup:AddToggle({
    Name     = "Enable Auto Accept (Receiver)",
    Flag     = "Toggle_AutoAcceptTrade",
    Default  = false,
    Callback = function(v)
        AutomationSettings.AutoAcceptTrade = v
        if v then
            SetupAutoAcceptListener()
            Window:Notify({ Title = "Auto Accept", Content = "Listener aktif", Duration = 3 })
        end
    end,
})

BabiTradeGroup:AddToggle({
    Name     = "Enable Auto Trade Babi",
    Flag     = "Toggle_AutoTradeBabi",
    Default  = false,
    Callback = function(v)
        AutomationSettings.AutoTradeBabi = v
        if v then
            _L2LastRequestTick = 0
        else
            _L2LastTradeOfferSig = nil
        end
    end,
})

-- Subtab Ayam
local AyamGroup = SubTabAyam:AddDependencyGroupbox({
    Name        = "Chicken Coop Farm",
    Icon        = "lucide:bird",
    Collapsible = true,
    Collapsed   = false,
})

AyamGroup:AddToggle({
    Name     = "Auto Feed",
    Flag     = "Toggle_AutoFeedAyam",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoFeedAyam = v end,
})

AyamGroup:AddToggle({
    Name     = "Auto Take Egg",
    Flag     = "Toggle_AutoTakeEggAyam",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoTakeEggAyam = v end,
})

AyamGroup:AddToggle({
    Name     = "Auto Hatch Egg",
    Flag     = "Toggle_AutoHatchEggAyam",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoHatchEggAyam = v end,
})

AyamGroup:AddDropdown({
    Name     = "Select Chicken to Take",
    Flag     = "Filter_TakeAyam",
    Values   = {
        "Ayam Kampung",
        "Ayam Kedu",
        "Ayam Pelung",
        "Ayam Kate",
        "Ayam Cemani",
        "Anak Ayam Kuning",
        "Anak Ayam Merah",
        "Anak Ayam Hijau",
        "Anak Ayam Biru",
        "Anak Ayam Pink",
        "Anak Ayam Hitam",
        "Anak Ayam Imut Putih",
        "Anak Ayam Imut Kuning",
        "Anak Ayam Imut Cokelat",
        "Anak Ayam Imut Abu",
        "Anak Ayam Imut Hitam",
        "Anak Ayam Imut Pink",
        "Anak Ayam Belang",
        "Anak Ayam Kelinci",
    },
    Default  = {"Ayam Kampung"},
    Multi    = true,
    Callback = function(v)
        AutomationSettings.SelectedTakeAyam = (type(v) == "table") and v or {}
    end,
})

AyamGroup:AddToggle({
    Name     = "Auto Take Chicken",
    Flag     = "Toggle_AutoTakeChickenAyam",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoTakeChickenAyam = v end,
})

local AyamTradeGroup = SubTabAyam:AddDependencyGroupbox({
    Name        = "Auto Trade Ayam",
    Icon        = "lucide:handshake",
    Collapsible = true,
    Collapsed   = false,
})

local AyamTradeTargetDropdown
AyamTradeTargetDropdown = AyamTradeGroup:AddDropdown({
    Name     = "Target Player",
    Flag     = "Dropdown_AyamTradeTarget",
    Values   = {"-- Menunggu --"},
    Default  = "",
    Multi    = false,
    Callback = function(v) AutomationSettings.AutoTradeAyamTarget = v end,
})

task.spawn(function()
    while task.wait(5) do
        local list = {}
        for _, p in ipairs(Players:GetPlayers()) do
            if p ~= Players.LocalPlayer then
                table.insert(list, p.Name)
            end
        end
        if #list > 0 then
            pcall(function() AyamTradeTargetDropdown:SetValues(list) end)
        end
    end
end)

AyamTradeGroup:AddDropdown({
    Name     = "Select Chicken to Trade",
    Flag     = "Filter_TradeAyam",
    Values   = {
        "Ayam Kampung",
        "Ayam Kedu",
        "Ayam Pelung",
        "Ayam Kate",
        "Ayam Cemani",
        "Anak Ayam Kuning",
        "Anak Ayam Merah",
        "Anak Ayam Hijau",
        "Anak Ayam Biru",
        "Anak Ayam Pink",
        "Anak Ayam Hitam",
        "Anak Ayam Imut Putih",
        "Anak Ayam Imut Kuning",
        "Anak Ayam Imut Cokelat",
        "Anak Ayam Imut Abu",
        "Anak Ayam Imut Hitam",
        "Anak Ayam Imut Pink",
        "Anak Ayam Belang",
        "Anak Ayam Kelinci",
    },
    Default  = {"Ayam Kampung"},
    Multi    = true,
    Callback = function(v)
        AutomationSettings.SelectedTradeAyam = (type(v) == "table") and v or {}
    end,
})

AyamTradeGroup:AddSlider({
    Name     = "Cooldown (detik)",
    Flag     = "Slider_TradeAyamDelay",
    Min      = 3,
    Max      = 60,
    Default  = 5,
    Rounding = 0,
    Callback = function(v) AutomationSettings.AutoTradeAyamDelay = v end,
})

AyamTradeGroup:AddToggle({
    Name     = "Enable Auto Ready",
    Flag     = "Toggle_TradeAyamReady",
    Default  = true,
    Callback = function(v) AutomationSettings.AutoTradeAyamReady = v end,
})

AyamTradeGroup:AddToggle({
    Name     = "Enable Auto Trade Ayam",
    Flag     = "Toggle_AutoTradeAyam",
    Default  = false,
    Callback = function(v)
        AutomationSettings.AutoTradeAyam = v
        if v then
            _L2LastAyamRequestTick = 0
        else
            _L2LastAyamTradeOfferSig = nil
        end
    end,
})

-- Subtab Sapi
local SapiGroup = SubTabSapi:AddDependencyGroupbox({
    Name        = "Cow Pen Farm",
    Icon        = "lucide:beef",
    Collapsible = true,
    Collapsed   = false,
})

SapiGroup:AddToggle({
    Name     = "Auto Feed",
    Flag     = "Toggle_AutoFeedSapi",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoFeedSapi = v end,
})

SapiGroup:AddToggle({
    Name     = "Auto Take Milk",
    Flag     = "Toggle_AutoTakeMilkSapi",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoTakeMilkSapi = v end,
})
end

-- Tab Dimension
do
local DimensionTab = Window:AddTab({ Name = "Dimension", Icon = "lucide:box", Type = "Single" })
local DimensionTabbox = DimensionTab:AddLeftTabbox("Dimension Automation")
local SubTabKebunDimension = DimensionTabbox:AddTab({ Name = "Auto Kebun", Icon = "lucide:sprout" })

local PotKecilGroup = SubTabKebunDimension:AddDependencyGroupbox({
    Name        = "Pot Kecil",
    Icon        = "lucide:flower-pot",
    Collapsible = true,
    Collapsed   = false,
})

PotKecilGroup:AddDropdown({
    Name     = "Select Bibit Kecil",
    Flag     = "Filter_DimSeedSmall",
    Values   = {"Bibit Kamboja", "Bibit Melati", "Bibit Cabai", "Bibit Terong", "Bibit Kubis", "Bibit Paprika", "Bibit Kentang", "Bibit Jagung", "Bibit Padi"},
    Default  = "Bibit Kamboja",
    Multi    = false,
    Callback = function(v) AutomationSettings.SelectedSeedPotKecil = v end,
})

PotKecilGroup:AddToggle({
    Name     = "Auto Plant (Pot Kecil)",
    Flag     = "Toggle_DimPlantSmall",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoPlantPotKecil = v end,
})

PotKecilGroup:AddToggle({
    Name     = "Auto Water (Pot Kecil)",
    Flag     = "Toggle_DimWaterSmall",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoWaterPotKecil = v end,
})

PotKecilGroup:AddToggle({
    Name     = "Auto Harvest (Pot Kecil)",
    Flag     = "Toggle_DimHarvestSmall",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoHarvestPotKecil = v end,
})

local PotBesarGroup = SubTabKebunDimension:AddDependencyGroupbox({
    Name        = "Pot Besar",
    Icon        = "lucide:tree-deciduous",
    Collapsible = true,
    Collapsed   = false,
})

PotBesarGroup:AddDropdown({
    Name     = "Select Bibit Besar",
    Flag     = "Filter_DimSeedBig",
    Values   = {"Bibit Pisang", "Bibit Kopi", "Bibit Jeruk", "Bibit Apel"},
    Default  = "Bibit Pisang",
    Multi    = false,
    Callback = function(v) AutomationSettings.SelectedSeedPotBesar = v end,
})

PotBesarGroup:AddToggle({
    Name     = "Auto Plant (Pot Besar)",
    Flag     = "Toggle_DimPlantBig",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoPlantPotBesar = v end,
})

PotBesarGroup:AddToggle({
    Name     = "Auto Water (Pot Besar)",
    Flag     = "Toggle_DimWaterBig",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoWaterPotBesar = v end,
})

PotBesarGroup:AddToggle({
    Name     = "Auto Harvest (Pot Besar)",
    Flag     = "Toggle_DimHarvestBig",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoHarvestPotBesar = v end,
})
end

-- Tab Shop
do
local ShopTab = Window:AddTab({ Name = "Shop", Icon = "lucide:shopping-cart", Type = "Single" })
local ShopTabbox = ShopTab:AddCenterTabbox("Store Automation")
local SubTabShopNormal = ShopTabbox:AddTab({ Name = "Seed Shop", Icon = "lucide:store" })
local SubTabShopAlat = ShopTabbox:AddTab({ Name = "Tools Shop", Icon = "lucide:hammer" })
local SubTabShopGaib = ShopTabbox:AddTab({ Name = "Mysterious Shop", Icon = "lucide:ghost" })
local SubTabBalai = ShopTabbox:AddTab({ Name = "Auto Balai", Icon = "lucide:landmark" })

-- Subtab Seed Shop
local SeedShopGroup = SubTabShopNormal:AddDependencyGroupbox({
    Name        = "Seed Shop",
    Icon        = "lucide:store",
    Collapsible = true,
    Collapsed   = false,
})

SeedShopGroup:AddDropdown({
    Name     = "Select Seed",
    Flag     = "Filter_NormalShop",
    Values   = {
        "Bibit Kamboja",
        "Bibit Melati",
        "Bibit Cabai",
        "Bibit Terong",
        "Bibit Kubis",
        "Bibit Paprika",
        "Bibit Kentang",
        "Bibit Jagung",
        "Bibit Pisang",
        "Bibit Kopi",
        "Bibit Jeruk",
        "Bibit Apel",
        "Bibit Padi",
    },
    Default  = {"Bibit Kamboja"},
    Multi    = true,
    Callback = function(v) AutomationSettings.SelectedNormalItems = v end,
})

SeedShopGroup:AddToggle({
    Name     = "Enable Auto Buy Seed",
    Flag     = "Toggle_AutoBuyNormal",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoBuyNormal = v end,
})

SeedShopGroup:AddSlider({
    Name     = "Buy Quantity",
    Flag     = "Slider_NormalBuyQuantity",
    Min      = 1,
    Max      = 120,
    Default  = 120,
    Rounding = 0,
    Callback = function(v) AutomationSettings.NormalBuyQuantity = v end,
})

SeedShopGroup:AddSlider({
    Name     = "Buy Delay",
    Flag     = "Slider_NormalBuyDelay",
    Min      = 5,
    Max      = 600,
    Default  = 300,
    Rounding = 0,
    Callback = function(v) AutomationSettings.NormalBuyDelay = v end,
})

-- Subtab Tool Shop
local ToolsShopGroup = SubTabShopAlat:AddDependencyGroupbox({
    Name        = "Tools Shop",
    Icon        = "lucide:hammer",
    Collapsible = true,
    Collapsed   = false,
})

ToolsShopGroup:AddDropdown({
    Name     = "Select Tools",
    Flag     = "Filter_AlatShop",
    Values   = {"Gagak", "Daun Payung", "Dupa Pemikat", "Tongkat Burung Hantu", "Kapak Kayu", "Beliung Kayu"},
    Default  = {"Dupa Pemikat"},
    Multi    = true,
    Callback = function(v) AutomationSettings.SelectedAlatItems = v end,
})

ToolsShopGroup:AddToggle({
    Name     = "Enable Auto Buy Tools",
    Flag     = "Toggle_AutoBuyAlat",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoBuyAlat = v end,
})

ToolsShopGroup:AddSlider({
    Name     = "Buy Delay",
    Flag     = "Slider_AlatBuyDelay",
    Min      = 1,
    Max      = 60,
    Default  = 5,
    Rounding = 0,
    Callback = function(v) AutomationSettings.AlatBuyDelay = v end,
})

-- Subtab Mysteryous Shop
local GaibShopGroup = SubTabShopGaib:AddDependencyGroupbox({
    Name        = "Mysterious Shop",
    Icon        = "lucide:ghost",
    Collapsible = true,
    Collapsed   = false,
})

GaibShopGroup:AddDropdown({
    Name     = "Select Items",
    Flag     = "Filter_GaibShop",
    Values   = {"Minyak Jelangkung", "Air Kembang", "Kemenyan Perak", "Sandal Angin", "Arang Keramat", "Ramuan Hoki", "Coin Pasar Setan"},
    Default  = {"Minyak Jelangkung"},
    Multi    = true,
    Callback = function(v) AutomationSettings.SelectedGaibItems = v end,
})

GaibShopGroup:AddToggle({
    Name     = "Enable Auto Buy Items",
    Flag     = "Toggle_AutoBuyGaib",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoBuyGaib = v end,
})

GaibShopGroup:AddSlider({
    Name     = "Buy Delay",
    Flag     = "Slider_GaibBuyDelay",
    Min      = 1,
    Max      = 60,
    Default  = 5,
    Rounding = 0,
    Callback = function(v) AutomationSettings.GaibBuyDelay = v end,
})

-- Subtab Balai
local BalaiGroup = SubTabBalai:AddDependencyGroupbox({
    Name        = "Balai Auto Sell",
    Icon        = "lucide:landmark",
    Collapsible = true,
    Collapsed   = false,
})

local BalaiItemDropdown
BalaiItemDropdown = BalaiGroup:AddDropdown({
    Name     = "Select Items",
    Flag     = "Filter_BalaiItems",
    Values   = {"Click Scan First"},
    Default  = {},
    Multi    = true,
    Callback = function(v) AutomationSettings.BalaiSelectedItems = (type(v) == "table") and v or {} end,
})

BalaiGroup:AddButton({
    Name     = "Scan Inventory",
    Callback = function()
        local items = ScanBalaiInventory()
        if #items == 0 then
            Window:Notify({ Title = "Auto Balai", Content = "Tas kosong / tidak ada item sellable!", Duration = 3 })
            return
        end
        BalaiItemDropdown:SetValues(items)
        AutomationSettings.BalaiSelectedItems = {}
        Window:Notify({ Title = "Auto Balai", Content = "Ditemukan " .. #items .. " jenis item. Centang yang mau dijual.", Duration = 4 })
    end,
})

BalaiGroup:AddSlider({
    Name     = "Harga per Unit (Koin)",
    Flag     = "Slider_BalaiHarga",
    Min      = 1,
    Max      = 999,
    Default  = 1,
    Rounding = 0,
    Callback = function(v) AutomationSettings.BalaiHarga = v end,
})

BalaiGroup:AddSlider({
    Name     = "Max Batch per Item",
    Flag     = "Slider_BalaiMaxBatch",
    Min      = 1,
    Max      = 9999,
    Default  = 999,
    Rounding = 0,
    Callback = function(v) AutomationSettings.BalaiMaxBatch = v end,
})

BalaiGroup:AddSlider({
    Name     = "Sell Delay",
    Flag     = "Slider_BalaiDelay",
    Min      = 1,
    Max      = 30,
    Default  = 2,
    Rounding = 1,
    Callback = function(v) AutomationSettings.BalaiDelay = v end,
})

BalaiGroup:AddToggle({
    Name     = "Enable Auto Sell",
    Flag     = "Toggle_AutoBalai",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoBalai = v end,
})
end

-- Tab Misc
do
local MiscTab = Window:AddTab({ Name = "Misc", Icon = "lucide:settings", Type = "Single" })
local MiscTabbox = MiscTab:AddCenterTabbox("Miscellaneous")
local SubTabUtility = MiscTabbox:AddTab({ Name = "Utility", Icon = "lucide:wrench" })
local SubTabAvatar = MiscTabbox:AddTab({ Name = "Copy Avatar", Icon = "lucide:user" })
local SubTabBuff = MiscTabbox:AddTab({ Name = "Auto Potion", Icon = "lucide:flask-conical" })
local SubTabGacha = MiscTabbox:AddTab({ Name = "Gacha", Icon = "lucide:gem" })

-- Subtab Utility
local UtilityGroup = SubTabUtility:AddDependencyGroupbox({
    Name        = "Game Utility",
    Icon        = "lucide:wrench",
    Collapsible = true,
    Collapsed   = false,
})

UtilityGroup:AddToggle({
    Name     = "Hide Name",
    Flag     = "Toggle_HideName",
    Default  = false,
    Callback = function(v) AutomationSettings.HideName = v end,
})

UtilityGroup:AddToggle({
    Name     = "Hide Avatar",
    Flag     = "Toggle_HideAvatar",
    Default  = false,
    Callback = function(v) AutomationSettings.HideAvatar = v end,
})

UtilityGroup:AddToggle({
    Name     = "Auto Claim Quest",
    Flag     = "Toggle_AutoClaimQuest",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoClaimQuest = v end,
})

UtilityGroup:AddToggle({
    Name     = "Anti AFK",
    Flag     = "Toggle_AntiAFK",
    Default  = false,
    Callback = function(v) AutomationSettings.AntiAFK = v end,
})

UtilityGroup:AddToggle({
    Name     = "Anti Petir",
    Flag     = "Toggle_AntiPetir",
    Default  = false,
    Callback = function(v) AutomationSettings.AntiPetir = v end,
})

UtilityGroup:AddToggle({
    Name     = "Reduce Texture",
    Flag     = "Toggle_ReduceTexture",
    Default  = false,
    Callback = function(v)
        if v then
            Window:Notify({ Title = "Performance", Content = "Menghapus SurfaceAppearance & Tekstur...", Duration = 3 })
            ApplyReduceTexture()
        end
    end,
})

UtilityGroup:AddToggle({
    Name     = "No Fog & Clear Sky",
    Flag     = "Toggle_NoFog",
    Default  = false,
    Callback = function(v) AutomationSettings.NoFog = v end,
})

UtilityGroup:AddToggle({
    Name     = "Fullbright",
    Flag     = "Toggle_Fullbright",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoFullbright = v end,
})

UtilityGroup:AddSlider({
    Name     = "Brightness Fullbright",
    Flag     = "Slider_FullbrightLevel",
    Min      = 1,
    Max      = 10,
    Default  = 2,
    Rounding = 1,
    Callback = function(v) AutomationSettings.FullbrightLevel = v end,
})

-- Subtab Copy Avatar
local AvatarGroup = SubTabAvatar:AddDependencyGroupbox({
    Name        = "Copy Player Avatar",
    Icon        = "lucide:user",
    Collapsible = true,
    Collapsed   = false,
})

local TargetAvatarInput = ""

AvatarGroup:AddTextInput({
    Name        = "Username / UserID Target",
    Flag        = "Input_CopyAvatar",
    Placeholder = "Masukkan Username atau ID",
    Callback    = function(v) TargetAvatarInput = v end,
})

AvatarGroup:AddButton({
    Name     = "Execute Copy Avatar",
    Callback = function()
        if TargetAvatarInput == "" then
            Window:Notify({ Title = "Error", Content = "Masukkan Username atau ID target dulu!", Duration = 3 })
            return
        end

        task.spawn(function()
            local targetId = tonumber(TargetAvatarInput)
            if not targetId then
                local success, result = pcall(function()
                    return Players:GetUserIdFromNameAsync(TargetAvatarInput)
                end)

                if success and result then
                    targetId = result
                else
                    Window:Notify({ Title = "Error", Content = "Username tidak ditemukan!", Duration = 3 })
                    return
                end
            end

            Window:Notify({ Title = "Proses...", Content = "Sedang mengambil data Avatar...", Duration = 2 })

            local success, appearance = pcall(function()
                return Players:GetCharacterAppearanceAsync(targetId)
            end)

            if success and appearance then
                local char = Players.LocalPlayer.Character
                if char then
                    for _, v in ipairs(char:GetChildren()) do
                        if v:IsA("Accessory") or v:IsA("Shirt") or v:IsA("Pants") or v:IsA("CharacterMesh") or v:IsA("BodyColors") or v:IsA("ShirtGraphic") then
                            v:Destroy()
                        end
                    end

                    local head = char:FindFirstChild("Head")
                    if head then
                        for _, v in ipairs(head:GetChildren()) do
                            if v:IsA("Decal") then v:Destroy() end
                        end
                    end
                    for _, v in ipairs(appearance:GetChildren()) do
                        if v:IsA("Accessory") or v:IsA("Shirt") or v:IsA("Pants") or v:IsA("CharacterMesh") or v:IsA("BodyColors") or v:IsA("ShirtGraphic") then
                            v.Parent = char
                        elseif v:IsA("Decal") and head then
                            v.Parent = head
                        end
                    end

                    Window:Notify({ Title = "Success", Content = "Avatar berhasil ditiru 100%!", Duration = 3 })
                else
                    Window:Notify({ Title = "Error", Content = "Karakter lu belum spawn sepenuhnya!", Duration = 3 })
                end
            else
                Window:Notify({ Title = "Error", Content = "Gagal mengambil data Avatar target!", Duration = 3 })
            end
        end)
    end,
})

-- Subtab Buff
local PotionGroup = SubTabBuff:AddDependencyGroupbox({
    Name        = "Auto Potion",
    Icon        = "lucide:flask-conical",
    Collapsible = true,
    Collapsed   = false,
})

PotionGroup:AddDropdown({
    Name     = "Select Potion",
    Flag     = "Filter_Potion",
    Values   = {"Minyak Jelangkung", "Air Kembang", "Kemenyan Perak", "Sandal Angin", "Arang Keramat", "Ramuan Hoki"},
    Default  = {"Minyak Jelangkung"},
    Multi    = true,
    Callback = function(v) AutomationSettings.SelectedPotion = v end,
})

PotionGroup:AddToggle({
    Name     = "Enable Auto Potion",
    Flag     = "Toggle_AutoPotion",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoPotion = v end,
})

PotionGroup:AddSlider({
    Name     = "Potion Delay",
    Flag     = "Slider_PotionDelay",
    Min      = 60,
    Max      = 3600,
    Default  = 600,
    Rounding = 0,
    Callback = function(v) AutomationSettings.PotionDelay = v end,
})

-- Subtab Gacha
local GachaPetiGroup = SubTabGacha:AddDependencyGroupbox({
    Name        = "Gacha Peti Arwah",
    Icon        = "lucide:gem",
    Collapsible = true,
    Collapsed   = false,
})

GachaPetiGroup:AddDropdown({
    Name     = "Select Gacha",
    Flag     = "Filter_GachaAmount",
    Values   = {"Tarik x1 (200)", "Tarik x10 (1.800)", "Tarik x50 (8.500)"},
    Default  = "Tarik x1 (200)",
    Multi    = false,
    Callback = function(v)
        if v == "Tarik x1 (200)" then
            AutomationSettings.GachaAmount = 1
        elseif v == "Tarik x10 (1.800)" then
            AutomationSettings.GachaAmount = 10
        elseif v == "Tarik x50 (8.500)" then
            AutomationSettings.GachaAmount = 50
        end
    end,
})

GachaPetiGroup:AddToggle({
    Name     = "Enable Auto Peti Arwah",
    Flag     = "Toggle_AutoGacha",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoGachaPeti = v end,
})

GachaPetiGroup:AddSlider({
    Name     = "Gacha Delay",
    Flag     = "Slider_GachaDelay",
    Min      = 1,
    Max      = 10,
    Default  = 2,
    Rounding = 1,
    Callback = function(v) AutomationSettings.GachaDelay = v end,
})

local GachaPigGroup = SubTabGacha:AddDependencyGroupbox({
    Name        = "Gacha Pig",
    Icon        = "pig",
    Collapsible = true,
    Collapsed   = false,
})

GachaPigGroup:AddDropdown({
    Name     = "Payment Method",
    Flag     = "Filter_GachaBabiMethod",
    Values   = {
        "Koin x1 (5.000)",
        "Koin x10 (50.000)",
        "Serpihan x1 (300)",
        "Serpihan x10 (3.000)",
    },
    Default  = "Koin x1 (5.000)",
    Multi    = false,
    Callback = function(v)
        if v == "Koin x1 (5.000)" then
            AutomationSettings.GachaBabiMethod = 1
            AutomationSettings.GachaBabiAmount = 1
        elseif v == "Koin x10 (50.000)" then
            AutomationSettings.GachaBabiMethod = 1
            AutomationSettings.GachaBabiAmount = 10
        elseif v == "Serpihan x1 (300)" then
            AutomationSettings.GachaBabiMethod = 2
            AutomationSettings.GachaBabiAmount = 1
        elseif v == "Serpihan x10 (3.000)" then
            AutomationSettings.GachaBabiMethod = 2
            AutomationSettings.GachaBabiAmount = 10
        end
    end,
})

GachaPigGroup:AddToggle({
    Name     = "Enable Auto Gacha",
    Flag     = "Toggle_AutoGachaBabi",
    Default  = false,
    Callback = function(v) AutomationSettings.AutoGachaBabi = v end,
})

GachaPigGroup:AddSlider({
    Name     = "Gacha Pig Delay",
    Flag     = "Slider_GachaBabiDelay",
    Min      = 1,
    Max      = 10,
    Default  = 2,
    Rounding = 1,
    Callback = function(v) AutomationSettings.GachaBabiDelay = v end,
})
end

-- Tab Teleport
do
local TeleportTab = Window:AddTab({ Name = "Teleport", Icon = "lucide:map", Type = "Single" })
local TeleportTabbox = TeleportTab:AddCenterTabbox("Locations")
local SubTabTeleport = TeleportTabbox:AddTab({ Name = "Teleport", Icon = "lucide:map-pin" })

local TeleportGroup = SubTabTeleport:AddDependencyGroupbox({
    Name        = "Important Locations",
    Icon        = "lucide:map-pin",
    Collapsible = true,
    Collapsed   = false,
})

TeleportGroup:AddButton({
    Name     = "Teleport to NPC Shop",
    Callback = function() TeleportTo("NpcShop") end,
})

TeleportGroup:AddButton({
    Name     = "Teleport to Trading Hall Spawn",
    Callback = function() TeleportTo("SpawnLocationBalaiDagang") end,
})

TeleportGroup:AddButton({
    Name     = "Teleport to Hall Area",
    Callback = function() TeleportTo("AreaBalai") end,
})

TeleportGroup:AddButton({
    Name     = "Teleport to Festival Stage",
    Callback = function() TeleportTo("PanggungFestival") end,
})
end

-- Tab Dupe
do
local DupeTab = Window:AddTab({ Name = "Dupe", Icon = "lucide:copy", Type = "Single" })
local DupeTabbox = DupeTab:AddCenterTabbox("Inventory Duplication")
local SubTabDupe = DupeTabbox:AddTab({ Name = "Item Dupe", Icon = "lucide:boxes" })

local DupeGroup = SubTabDupe:AddDependencyGroupbox({
    Name        = "Item Dupe",
    Icon        = "lucide:boxes",
    Collapsible = true,
    Collapsed   = false,
})

local ScannedItemsList = {"Scan Item First!"}
local TargetDupeItem = ""
local DupeAmount = "99999"

local ItemDropdown
ItemDropdown = DupeGroup:AddDropdown({
    Name     = "Target Item",
    Flag     = "Dropdown_DupeItem",
    Values   = ScannedItemsList,
    Default  = "Scan Item First!",
    Multi    = false,
    Callback = function(v) TargetDupeItem = v end,
})

DupeGroup:AddButton({
    Name     = "Scan Inventory",
    Callback = function()
        local tempList = {}
        local backpack = Players.LocalPlayer:FindFirstChild("Backpack")

        if backpack then
            for _, item in ipairs(backpack:GetChildren()) do
                if not table.find(tempList, item.Name) then
                    table.insert(tempList, item.Name)
                end
            end
        end

        if #tempList > 0 then
            ItemDropdown:SetValues(tempList)
            Window:Notify({ Title = "System", Content = "Found " .. #tempList .. " items.", Duration = 3 })
        else
            Window:Notify({ Title = "System", Content = "Inventory empty!", Duration = 3 })
        end
    end,
})

DupeGroup:AddTextInput({
    Name        = "Target Amount",
    Flag        = "Input_DupeAmount",
    Placeholder = "Example: 99999",
    Callback    = function(v) DupeAmount = v end,
})

DupeGroup:AddButton({
    Name     = "Execute Dupe",
    Callback = function()
        if TargetDupeItem == "" or TargetDupeItem == "Scan Item First!" then
            Window:Notify({ Title = "Error", Content = "Select item first!", Duration = 3 })
            return
        end

        local baseItemName = string.gsub(TargetDupeItem, " x%d+", "")
        baseItemName = string.gsub(baseItemName, "\n", "")

        local playerGui = Players.LocalPlayer:FindFirstChild("PlayerGui")
        local found = false

        if playerGui then
            for _, desc in ipairs(playerGui:GetDescendants()) do
                if desc:IsA("TextLabel") then
                    local txt = desc.Text
                    if string.find(string.lower(txt), string.lower(baseItemName)) then
                        if string.find(txt, "x%d+") then
                            desc.Text = string.gsub(txt, "x%d+", "x" .. DupeAmount)
                            found = true
                        end
                    end

                    if tonumber(txt) or string.match(txt, "^x%d+$") then
                        local parent = desc.Parent
                        if parent and (string.find(string.lower(parent.Name), string.lower(baseItemName))) then
                            if tonumber(txt) then
                                desc.Text = DupeAmount
                            else
                                desc.Text = "x" .. DupeAmount
                            end
                            found = true
                        end
                    end
                end
            end
        end

        if found then
            Window:Notify({ Title = "Success", Content = baseItemName .. " duplicated to " .. DupeAmount .. "!", Duration = 3 })
        else
            Window:Notify({ Title = "Failed", Content = "Open inventory UI to sync data!", Duration = 4 })
        end
    end,
})
end

Window:Notify({Title = "L2-HUB", Content = "Play to #Dominate", Duration = 3})