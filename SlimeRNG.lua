--[[
    YourHub - Games/SlimeRNG.lua

    Game config untuk Slime RNG.
    HANYA berisi:
    - Info game
    - Remote references
    - Folder references
    - Feature list
    - Game configuration

    JANGAN masukkan logic, loop, atau autofarm di sini.
]]

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players           = game:GetService("Players")

-- ============================================================
-- SAFE WAIT HELPER (digunakan saat load config)
-- ============================================================
local function safeWaitForChild(parent, name, timeout)
    timeout = timeout or 10
    local child = parent:WaitForChild(name, timeout)
    if not child then
        warn("[SlimeRNG] WaitForChild timeout: " .. name)
    end
    return child
end

-- ============================================================
-- GAME CONFIG
-- ============================================================
local SlimeRNG = {

    -- ========================================================
    -- IDENTITAS GAME
    -- ========================================================
    Name      = "Slime RNG",
    PlaceId   = 92416421522960,
    Developer = "Stouts Studio",
    Version   = "2026",

    -- ========================================================
    -- FEATURE LIST
    -- Hanya feature yang AKTIF di game ini
    -- ========================================================
    Features = {
        -- Universal
        "ESP",
        "Fly",
        "NoClip",
        "Teleport",

        -- Game Specific
        "AutoFarm",
        "AutoRoll",
        "AutoPotion",
        "AutoCraft",
        "AutoUpgrade",
        "AutoEquipBestPet",
        "AutoBuyZone",
        "AutoTeleportZone",
    },

    -- ========================================================
    -- WORKSPACE FOLDERS
    -- Cache system akan watch folder-folder ini
    -- ========================================================
    Folders = {
        -- Folder utama dimana mobs berada
        Mobs  = workspace:WaitForChild("Mobs",  10),

        -- Folder drops/loot
        Drops = workspace:WaitForChild("Drops", 10),

        -- Tambah folder lain yang diperlukan:
        -- Chests  = workspace:WaitForChild("Chests", 10),
        -- Zones   = workspace:WaitForChild("Zones",  10),
    },

    -- ========================================================
    -- REMOTE EVENTS / FUNCTIONS
    -- Scan sekali, cache selamanya
    -- Sesuaikan nama dengan nama actual di game
    -- ========================================================
    Remotes = {
        -- Main game remotes (sesuaikan dengan RemoteEvent name di game)
        Roll    = safeWaitForChild(ReplicatedStorage, "Roll",    10),
        Attack  = safeWaitForChild(ReplicatedStorage, "Attack",  10),
        BuyZone = safeWaitForChild(ReplicatedStorage, "BuyZone", 10),
        Upgrade = safeWaitForChild(ReplicatedStorage, "Upgrade", 10),
        Potion  = safeWaitForChild(ReplicatedStorage, "Potion",  10),
        Craft   = safeWaitForChild(ReplicatedStorage, "Craft",   10),
        EquipPet = safeWaitForChild(ReplicatedStorage, "EquipPet", 10),
        -- Tambah remotes lain sesuai kebutuhan
    },

    -- ========================================================
    -- GAME-SPECIFIC CONFIGURATION
    -- Data yang hanya relevan untuk Slime RNG
    -- ========================================================
    Config = {
        -- Zone info
        MaxZone     = 21,
        StartZone   = 1,

        -- Crafting slimes yang bisa di-auto
        CraftableSlimes = {
            "Crafty",
            "Thorn",
            "Geode",
        },

        -- Upgrade stats
        UpgradeStats = {
            "Damage",
            "Speed",
            "Luck",
        },

        -- HP threshold untuk auto potion (dalam %)
        PotionThreshold = 50,
    },

    -- ========================================================
    -- TAB LAYOUT UNTUK UI
    -- ========================================================
    UITabs = {
        { Name = "Farm",     Icon = "⚔️",  Features = {"AutoFarm", "AutoRoll"} },
        { Name = "Items",    Icon = "🧪",  Features = {"AutoPotion", "AutoCraft", "AutoUpgrade"} },
        { Name = "Pets",     Icon = "🐾",  Features = {"AutoEquipBestPet"} },
        { Name = "World",    Icon = "🌍",  Features = {"AutoBuyZone", "AutoTeleportZone"} },
        { Name = "Visual",   Icon = "👁️",  Features = {"ESP"} },
        { Name = "Movement", Icon = "✈️",  Features = {"Fly", "NoClip", "Teleport"} },
    },
}

return SlimeRNG
