-- ResonanceChainManager.lua
-- Handles Resonance Chain (Multiplayer synergy system)
-- Version 1.0 - Created 2026-08-02

local ResonanceChainManager = {}

local RESONANCE_COMBOS = {
	["fireball_piercing_arrow"] = {
		effect = "Explosive Arrow",
		multiplier = 1.8,
		description = "Fireball + Piercing Arrow = Massive explosion"
	},
	["battle_cry_shadow_strike"] = {
		effect = "Guaranteed Crit",
		multiplier = 2.0,
		description = "Battle Cry empowers Shadow Strike"
	}
}

function ResonanceChainManager.CheckResonance(player1, ability1, player2, ability2)
	local key1 = ability1 .. "_" .. ability2
	local key2 = ability2 .. "_" .. ability1
	
	if RESONANCE_COMBOS[key1] then
		return RESONANCE_COMBOS[key1]
	elseif RESONANCE_COMBOS[key2] then
		return RESONANCE_COMBOS[key2]
	end
	
	return nil
end

return ResonanceChainManager