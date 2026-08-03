-- SynergyManager.lua
-- Handles Ability Synergy / Chaining (Easy to Learn, Hard to Master)
-- Version 1.0 - Created 2026-08-02

local SynergyManager = {}

local playerSynergies = {} -- player.UserId = { lastAbility, synergyActive, synergyType }

function SynergyManager.InitPlayer(player)
	playerSynergies[player.UserId] = {
		lastAbility = nil,
		synergyActive = false,
		synergyType = nil,
		synergyEndTime = 0
	}
end

function SynergyManager.CheckSynergy(player, abilityId)
	local synergy = playerSynergies[player.UserId]
	if not synergy then return false, 1.0 end
	
	local currentTime = os.clock()
	
	-- Check if previous synergy expired
	if synergy.synergyActive and currentTime > synergy.synergyEndTime then
		synergy.synergyActive = false
	end
	
	-- Define synergies
	local synergies = {
		-- Mage example: Frost Nova → Fireball = Extra damage
		["frost_nova_fireball"] = {
			previous = "frost_nova",
			next = "fireball",
			multiplier = 1.6,
			duration = 5
		},
		-- Warrior example: Battle Cry → Any ability = Damage boost
		["battle_cry_any"] = {
			previous = "battle_cry",
			next = "any",
			multiplier = 1.4,
			duration = 6
		}
	}
	
	for key, data in pairs(synergies) do
		if synergy.lastAbility == data.previous and 
		   (abilityId == data.next or data.next == "any") then
			
			synergy.synergyActive = true
			synergy.synergyType = key
			synergy.synergyEndTime = currentTime + data.duration
			
			return true, data.multiplier
		end
	end
	
	return false, 1.0
end

function SynergyManager.SetLastAbility(player, abilityId)
	local synergy = playerSynergies[player.UserId]
	if synergy then
		synergy.lastAbility = abilityId
	end
end

function SynergyManager.IsSynergyActive(player)
	local synergy = playerSynergies[player.UserId]
	return synergy and synergy.synergyActive
end

return SynergyManager