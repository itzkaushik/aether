-- DodgeBlockManager.lua
-- Handles Dodge and Block mechanics (Easy to Learn, Hard to Master)
-- Version 1.0 - Created 2026-08-02

local DodgeBlockManager = {}

local playerDefenses = {} -- player.UserId = { dodgeCooldown, blockActive }

local DODGE_COOLDOWN = 6.0
local BLOCK_DURATION = 2.0
local PERFECT_DODGE_WINDOW = 0.3

function DodgeBlockManager.InitPlayer(player)
	playerDefenses[player.UserId] = {
		lastDodge = 0,
		isBlocking = false,
		blockStartTime = 0
	}
end

function DodgeBlockManager.CanDodge(player)
	local defense = playerDefenses[player.UserId]
	if not defense then return false end
	return os.clock() - defense.lastDodge >= DODGE_COOLDOWN
end

function DodgeBlockManager.PerformDodge(player)
	local defense = playerDefenses[player.UserId]
	if not defense then return false end
	
	defense.lastDodge = os.clock()
	
	-- Give brief invulnerability (handled by server)
	return true
end

function DodgeBlockManager.StartBlock(player)
	local defense = playerDefenses[player.UserId]
	if not defense then return end
	
	defense.isBlocking = true
	defense.blockStartTime = os.clock()
end

function DodgeBlockManager.StopBlock(player)
	local defense = playerDefenses[player.UserId]
	if not defense then return end
	defense.isBlocking = false
end

function DodgeBlockManager.IsBlocking(player)
	local defense = playerDefenses[player.UserId]
	return defense and defense.isBlocking
end

function DodgeBlockManager.IsPerfectDodge(player)
	local defense = playerDefenses[player.UserId]
	if not defense then return false end
	return os.clock() - defense.lastDodge <= PERFECT_DODGE_WINDOW
end

return DodgeBlockManager