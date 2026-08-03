-- CritManager.lua
-- Handles Critical Hit system (Easy to Learn, Hard to Master)
-- Version 1.0 - Created 2026-08-02

local CritManager = {}

local BASE_CRIT_CHANCE = 0.05      -- 5%
local BASE_CRIT_MULTIPLIER = 1.5   -- 150% damage

function CritManager.CalculateCrit(player, baseDamage)
	local playerData = _G.AetherfallPlayerData or {}
	local bonusCrit = (playerData.Stats and playerData.Stats.Agility or 0) * 0.002  -- +0.2% per Agility
	
	local critChance = BASE_CRIT_CHANCE + bonusCrit
	local isCrit = math.random() < critChance
	
	if isCrit then
		return math.floor(baseDamage * BASE_CRIT_MULTIPLIER), true
	else
		return baseDamage, false
	end
end

return CritManager