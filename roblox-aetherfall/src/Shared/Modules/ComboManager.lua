-- ComboManager.lua
-- Handles combo system for combat (Easy to Learn, Hard to Master)
-- Version 1.0 - Created 2026-08-02

local ComboManager = {}

local playerCombos = {} -- player.UserId = { count, multiplier, lastHitTime }

local COMBO_DECAY_TIME = 4.0          -- Seconds before combo resets
local MAX_COMBO = 20
local BASE_MULTIPLIER = 1.0
local MULTIPLIER_PER_COMBO = 0.05     -- +5% damage per combo

function ComboManager.InitPlayer(player)
	playerCombos[player.UserId] = {
		count = 0,
		multiplier = BASE_MULTIPLIER,
		lastHitTime = 0
	}
end

function ComboManager.GetCombo(player)
	return playerCombos[player.UserId]
end

function ComboManager.AddHit(player)
	local combo = playerCombos[player.UserId]
	if not combo then return end
	
	local currentTime = os.clock()
	
	-- Check if combo decayed
	if currentTime - combo.lastHitTime > COMBO_DECAY_TIME then
		combo.count = 0
	end
	
	combo.count = math.min(combo.count + 1, MAX_COMBO)
	combo.multiplier = BASE_MULTIPLIER + (combo.count * 0.03) -- Changed to +3% per combo (Balance Pass)
	combo.lastHitTime = currentTime
	
	-- Notify client for UI
	local Remotes = game.ReplicatedStorage.AetherfallShared.Remotes
	Remotes.RemoteEvents.UpdateCombo:FireClient(player, combo.count, combo.multiplier)
end

function ComboManager.ResetCombo(player)
	local combo = playerCombos[player.UserId]
	if combo then
		combo.count = 0
		combo.multiplier = BASE_MULTIPLIER
		local Remotes = game.ReplicatedStorage.AetherfallShared.Remotes
		Remotes.RemoteEvents.UpdateCombo:FireClient(player, 0, BASE_MULTIPLIER)
	end
end

function ComboManager.GetDamageMultiplier(player)
	local combo = playerCombos[player.UserId]
	return combo and combo.multiplier or BASE_MULTIPLIER
end

return ComboManager