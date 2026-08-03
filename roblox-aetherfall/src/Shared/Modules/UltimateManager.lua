-- UltimateManager.lua
-- Handles Ultimate Abilities (Easy to Learn, Hard to Master)
-- Version 1.0 - Created 2026-08-02

local UltimateManager = {}

local playerUltimates = {} -- player.UserId = { meter, maxMeter }

local ULTIMATE_MAX = 100
local ULTIMATE_GAIN_ON_HIT = 8
local ULTIMATE_GAIN_ON_TAKE_HIT = 3

function UltimateManager.InitPlayer(player)
	playerUltimates[player.UserId] = {
		meter = 0,
		max = ULTIMATE_MAX
	}
end

function UltimateManager.GetMeter(player)
	return playerUltimates[player.UserId]
end

function UltimateManager.AddMeter(player, amount)
	local ult = playerUltimates[player.UserId]
	if not ult then return end
	
	ult.meter = math.min(ult.meter + amount, ult.max)
	
	-- Notify client
	local Remotes = game.ReplicatedStorage.AetherfallShared.Remotes
	Remotes.RemoteEvents.UpdateUltimate:FireClient(player, ult.meter, ult.max)
end

function UltimateManager.CanUseUltimate(player)
	local ult = playerUltimates[player.UserId]
	return ult and ult.meter >= ult.max
end

function UltimateManager.ConsumeUltimate(player)
	local ult = playerUltimates[player.UserId]
	if ult then
		ult.meter = 0
		local Remotes = game.ReplicatedStorage.AetherfallShared.Remotes
		Remotes.RemoteEvents.UpdateUltimate:FireClient(player, 0, ult.max)
	end
end

-- Hook into damage dealing
function UltimateManager.OnDamageDealt(player)
	UltimateManager.AddMeter(player, ULTIMATE_GAIN_ON_HIT)
end

function UltimateManager.OnDamageTaken(player)
	UltimateManager.AddMeter(player, ULTIMATE_GAIN_ON_TAKE_HIT)
end

return UltimateManager