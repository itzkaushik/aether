-- ResourceManager.lua
-- Handles all resource types (Mana, Rage, Focus, Energy)
-- Version 1.0 - Created 2026-08-02

local ResourceManager = {}

-- Resource data per player (stored on server)
local playerResources = {}

-- Default max resources by class
local DEFAULT_MAX = {
	Warrior = 100,  -- Rage
	Mage    = 120,  -- Mana
	Archer  = 80,   -- Focus
	Rogue   = 100   -- Energy
}

-- Regeneration rates per second
local REGEN_RATES = {
	Warrior = 0,    -- Rage builds on damage taken
	Mage    = 3,
	Archer  = 5,
	Rogue   = 6
}

function ResourceManager.InitPlayer(player, class)
	playerResources[player.UserId] = {
		Type = ResourceManager.GetResourceType(class),
		Current = DEFAULT_MAX[class] or 100,
		Max = DEFAULT_MAX[class] or 100,
		RegenRate = REGEN_RATES[class] or 3
	}
end

function ResourceManager.GetResourceType(class)
	if class == "Warrior" then return "Rage"
	elseif class == "Mage" then return "Mana"
	elseif class == "Archer" then return "Focus"
	elseif class == "Rogue" then return "Energy"
	end
	return "Mana"
end

function ResourceManager.GetResources(player)
	return playerResources[player.UserId]
end

function ResourceManager.CanSpend(player, amount)
	local res = playerResources[player.UserId]
	if not res then return false end
	return res.Current >= amount
end

function ResourceManager.Spend(player, amount)
	local res = playerResources[player.UserId]
	if not res then return false end
	
	if res.Current >= amount then
		res.Current -= amount
		return true
	end
	return false
end

function ResourceManager.Gain(player, amount)
	local res = playerResources[player.UserId]
	if not res then return end
	
	res.Current = math.min(res.Current + amount, res.Max)
end

function ResourceManager.Regenerate(player, deltaTime)
	local res = playerResources[player.UserId]
	if not res or res.RegenRate <= 0 then return end
	
	res.Current = math.min(res.Current + (res.RegenRate * deltaTime), res.Max)
end

function ResourceManager.Reset(player)
	local res = playerResources[player.UserId]
	if res then
		res.Current = res.Max
	end
end

return ResourceManager