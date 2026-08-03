-- AetherfallSurgeManager.lua
-- Manages Aetherfall Surge events (Unique World + Combat Feature)
-- Version 1.0 - Created 2026-08-02

local AetherfallSurgeManager = {}

local activeSurges = {} -- zoneName = { type, endTime, players }

local SURGE_DURATION = 75
local SURGE_CHANCE = 0.35 -- 35% chance every check

local SURGE_TYPES = {
	"Blazing Surge",
	"Arcane Surge", 
	"Frost Surge",
	"Rage Surge",
	"Shadow Surge"
}

function AetherfallSurgeManager.CheckForSurge(zoneName)
	if activeSurges[zoneName] then return end
	
	if math.random() < SURGE_CHANCE then
		local surgeType = SURGE_TYPES[math.random(#SURGE_TYPES)]
		
		activeSurges[zoneName] = {
			type = surgeType,
			endTime = os.clock() + SURGE_DURATION,
			players = {}
		}
		
		print("[AetherfallSurge] Surge started in", zoneName, ":", surgeType)
		
		-- Notify all players in zone
		local Remotes = game.ReplicatedStorage.AetherfallShared.Remotes
		Remotes.RemoteEvents.SurgeStarted:FireAllClients(zoneName, surgeType)
	end
end

function AetherfallSurgeManager.IsSurgeActive(zoneName)
	local surge = activeSurges[zoneName]
	if not surge then return false end
	
	if os.clock() > surge.endTime then
		activeSurges[zoneName] = nil
		return false
	end
	
	return true, surge.type
end

function AetherfallSurgeManager.GetSurgeMultiplier(player, abilityId)
	local surge = activeSurges["current_zone"] -- placeholder
	if not surge then return 1.0 end
	
	-- Example multipliers
	if surge.type == "Blazing Surge" and string.find(abilityId, "fire") then
		return 1.6
	elseif surge.type == "Arcane Surge" then
		return 1.3
	end
	
	return 1.0
end

return AetherfallSurgeManager