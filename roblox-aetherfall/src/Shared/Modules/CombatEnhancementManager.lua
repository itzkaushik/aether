-- CombatEnhancementManager.lua
-- Central Integration Layer for all Unique Combat Features
-- Version 1.0 - Created 2026-08-02

local CombatEnhancementManager = {}

-- Load all unique systems
local AetherfallSurgeManager = require(script.Parent.AetherfallSurgeManager)
local FracturedEchoManager = require(script.Parent.FracturedEchoManager)
local AetherCorruptionManager = require(script.Parent.AetherCorruptionManager)
local ResonanceChainManager = require(script.Parent.ResonanceChainManager)
local MemoryBladeManager = require(script.Parent.MemoryBladeManager)
local FactionAlignmentManager = require(script.Parent.FactionAlignmentManager)
local ComboManager = require(script.Parent.ComboManager)
local CritManager = require(script.Parent.CritManager)
local UltimateManager = require(script.Parent.UltimateManager)
local DodgeBlockManager = require(script.Parent.DodgeBlockManager)
local SynergyManager = require(script.Parent.SynergyManager)
local TalentManager = require(script.Parent.TalentManager)

function CombatEnhancementManager.InitPlayer(player, class)
	-- Initialize all systems for a new player
	AetherfallSurgeManager = AetherfallSurgeManager -- placeholder
	FracturedEchoManager.InitPlayer(player)
	AetherCorruptionManager.InitPlayer(player)
	MemoryBladeManager.InitPlayer(player)
	FactionAlignmentManager.SetFaction(player, "The Order of the Veil") -- Default faction
	ComboManager.InitPlayer(player)
	UltimateManager.InitPlayer(player)
	DodgeBlockManager.InitPlayer(player)
	SynergyManager.InitPlayer(player)
	
	print("[CombatEnhancement] All unique systems initialized for", player.Name)
end

-- Called when calculating final damage
function CombatEnhancementManager.ModifyDamage(player, baseDamage, abilityId, target)
	local finalDamage = baseDamage
	local isCrit = false
	
	-- 1. Combo Multiplier
	local comboMult = ComboManager.GetDamageMultiplier(player)
	finalDamage = finalDamage * comboMult
	
	-- 2. Critical Hit
	finalDamage, isCrit = CritManager.CalculateCrit(player, finalDamage)
	
	-- 3. Aether Corruption (Risk vs Reward)
	local corruption = AetherCorruptionManager.GetCorruptionLevel(player)
	if corruption > 60 then
		finalDamage = finalDamage * (1 + (corruption / 200)) -- Up to +50% at 100 corruption
	end
	
	-- 4. Aetherfall Surge
	local surgeMult = AetherfallSurgeManager.GetSurgeMultiplier(player, abilityId)
	finalDamage = finalDamage * surgeMult
	
	-- 5. Faction Alignment
	local factionMult = FactionAlignmentManager.GetZoneEffect("current_zone", player)
	finalDamage = finalDamage * factionMult
	
	-- 6. Ability Synergy
	local synergyActive, synergyMult = SynergyManager.CheckSynergy(player, abilityId)
	if synergyActive then
		finalDamage = finalDamage * synergyMult
	end
	
	-- 7. Talent Tree Bonuses
	finalDamage = TalentManager.ApplyTalentDamageBonus(player, abilityId or "basic_attack", finalDamage)
	
	-- 8. Aether Corruption Damage Multiplier (Balance Pass)
	local corruptionMult = AetherCorruptionManager.GetDamageMultiplier(player)
	finalDamage = finalDamage * corruptionMult
	
	return math.floor(finalDamage), isCrit
end

-- Called when an ability is successfully executed
function CombatEnhancementManager.OnAbilityUsed(player, abilityId)
	-- Record for Memory Blade
	MemoryBladeManager.RecordAbility(player, abilityId)
	
	-- Add Corruption
	AetherCorruptionManager.AddCorruption(player, 12)
	
	-- Update Echo system
	FracturedEchoManager.UpdateEchoes(player)
	
	-- Update Ultimate
	UltimateManager.OnDamageDealt(player)
	
	-- Set last ability for synergy
	SynergyManager.SetLastAbility(player, abilityId)
end

-- Called when basic attack hits
function CombatEnhancementManager.OnBasicAttack(player)
	ComboManager.AddHit(player)
	UltimateManager.OnDamageDealt(player)
end

return CombatEnhancementManager