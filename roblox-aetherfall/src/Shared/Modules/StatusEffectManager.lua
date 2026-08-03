-- StatusEffectManager.lua
-- Handles status effects (Burn, Poison, Stun, etc.)
-- Version 1.0 - Created 2026-08-02

local StatusEffectManager = {}

local activeEffects = {} -- player.UserId = { effectId = {endTime, stacks} }

function StatusEffectManager.InitPlayer(player)
	activeEffects[player.UserId] = {}
end

function StatusEffectManager.ApplyEffect(player, effectType, duration, stacks)
	local effects = activeEffects[player.UserId]
	if not effects then return end
	
	if not effects[effectType] then
		effects[effectType] = { endTime = 0, stacks = 0 }
	end
	
	effects[effectType].endTime = os.clock() + duration
	effects[effectType].stacks = math.min((effects[effectType].stacks or 0) + (stacks or 1), 5)
	
	print("[StatusEffect] Applied", effectType, "to", player.Name)
end

function StatusEffectManager.HasEffect(player, effectType)
	local effects = activeEffects[player.UserId]
	if not effects or not effects[effectType] then return false end
	return os.clock() < effects[effectType].endTime
end

function StatusEffectManager.GetStacks(player, effectType)
	local effects = activeEffects[player.UserId]
	if not effects or not effects[effectType] then return 0 end
	return effects[effectType].stacks or 0
end

function StatusEffectManager.TickEffects(player)
	local effects = activeEffects[player.UserId]
	if not effects then return end
	
	for effectType, data in pairs(effects) do
		if os.clock() > data.endTime then
			effects[effectType] = nil
		end
	end
end

return StatusEffectManager