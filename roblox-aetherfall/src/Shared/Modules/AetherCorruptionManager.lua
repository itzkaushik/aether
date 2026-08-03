-- AetherCorruptionManager.lua
-- Handles Aether Corruption (Risk vs Reward system)
-- Version 1.0 - Created 2026-08-02

local AetherCorruptionManager = {}

local playerCorruption = {} -- player.UserId = { value, lastCastTime }

local MAX_CORRUPTION = 100
local CORRUPTION_PER_ABILITY = 12
local DECAY_RATE = 3               -- per second
local BACKLASH_CHANCE = 0.10       -- at high corruption

function AetherCorruptionManager.InitPlayer(player)
	playerCorruption[player.UserId] = {
		value = 0,
		lastCastTime = 0
	}
end

function AetherCorruptionManager.AddCorruption(player, amount)
	local data = playerCorruption[player.UserId]
	if not data then return end
	
	data.value = math.min(data.value + amount, MAX_CORRUPTION)
	data.lastCastTime = os.clock()
	
	-- Notify client
	local Remotes = game.ReplicatedStorage.AetherfallShared.Remotes
	Remotes.RemoteEvents.UpdateCorruption:FireClient(player, data.value)
	
	-- Visual corruption feedback (placeholder)
	if data.value > 70 then
		print("[Corruption] High corruption on", player.Name)
	end
end

function AetherCorruptionManager.GetDamageMultiplier(player)
	local corruption = AetherCorruptionManager.GetCorruptionLevel(player)
	
	if corruption > 85 then
		return 1.3 + (math.random() < 0.10 and -0.4 or 0) -- Backlash chance
	elseif corruption > 60 then
		return 1.15
	else
		return 1.0
	end
end

function AetherCorruptionManager.DecayCorruption(player, deltaTime)
	local data = playerCorruption[player.UserId]
	if not data then return end
	
	if os.clock() - data.lastCastTime > 3 then
		data.value = math.max(data.value - (DECAY_RATE * deltaTime), 0)
	end
end

function AetherCorruptionManager.GetCorruptionLevel(player)
	local data = playerCorruption[player.UserId]
	if not data then return 0 end
	return data.value
end

function AetherCorruptionManager.ShouldBacklash(player)
	local corruption = AetherCorruptionManager.GetCorruptionLevel(player)
	return corruption > 85 and math.random() < BACKLASH_CHANCE
end

return AetherCorruptionManager