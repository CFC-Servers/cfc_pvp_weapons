AddCSLuaFile()

SWEP.PrintName = "Random Weapon"
SWEP.Category = "CFC"
SWEP.SubCategory = "Other"
SWEP.Spawnable = true

SWEP.ViewModel = "models/weapons/c_crowbar.mdl"
SWEP.UseHands = true

-- weapon_base defaults to a pistol with pistol ammo, so make sure this gives none and can't shoot.
SWEP.Primary.ClipSize = -1
SWEP.Primary.Ammo = "none"
SWEP.Secondary.ClipSize = -1
SWEP.Secondary.Ammo = "none"

if CLIENT then return end

-- Default non-combat weapons that should never be rolled.
local excludedClasses = {
    cfc_random_weapon = true,
    weapon_physgun = true,
    gmod_tool = true,
    gmod_camera = true,
    weapon_physcannon = true,
    weapon_medkit = true,
    weapon_fists = true,
    weapon_bugbait = true,
}

-- Builds the list of weapon classes a regular player could spawn from the spawnmenu.
local function getCandidates()
    local candidates = {}

    for class, swep in pairs(list.Get("Weapon")) do
        if swep.Spawnable and not swep.AdminOnly and not excludedClasses[class] then
            table.insert(candidates, class)
        end
    end

    return candidates
end

local candidates

function SWEP:Equip(owner)
    if not IsValid(owner) or not owner:IsPlayer() then return end

    timer.Simple(0, function()
        if IsValid(owner) then
            owner:StripWeapon("cfc_random_weapon")
        end

        if not IsValid(owner) or not owner:Alive() then return end

        if not candidates then
            candidates = getCandidates()
        end
        if #candidates == 0 then return end

        local class = candidates[math.random(#candidates)]

        owner:ConCommand("gm_giveswep " .. class)
    end)
end
