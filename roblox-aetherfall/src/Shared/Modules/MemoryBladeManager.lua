-- MemoryBladeManager.lua
-- Handles Memory Blade / Living Weapons system
-- Version 1.0 - Created 2026-08-02

local MemoryBladeManager = {}

local playerMemory = {} -- player.UserId = { abilities = {} }

local MEMORY_SIZE = 3

function MemoryBladeManager.InitPlayer(player)
	playerMemory[player.UserId] = {
		abilities = {}
	}
end

function MemoryBladeManager.RecordAbility(player, abilityId)
	local memory = playerMemory[player.UserId]
	if not memory then return end
	
	table.insert(memory.abilities, abilityId)
	
	if #memory.abilities > MEMORY_SIZE then
		table.remove(memory.abilities, 1)
	end
end

function MemoryBladeManager.GetMemory(player)
	return playerMemory[player.UserId] and playerMemory[player.UserId].abilities or {}
end

function MemoryBladeManager.CanUseMemoryStrike(player)
	local memory = playerMemory[player.UserId]
	return memory and #memory.abilities >= MEMORY_SIZE
end

function MemoryBladeManager.UseMemoryStrike(player)
	local memory = playerMemory[player.UserId]
	if not memory or #memory.abilities < MEMORY_SIZE then return {} end
	
	local abilities = memory.abilities
	memory.abilities = {} -- Clear after use
	
	return abilities
end

return MemoryBladeManager