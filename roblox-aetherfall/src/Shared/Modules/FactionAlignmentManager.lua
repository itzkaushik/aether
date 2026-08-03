-- FactionAlignmentManager.lua
-- Handles Faction Alignment Combat effects
-- Version 1.0 - Created 2026-08-02

local FactionAlignmentManager = {}

local playerFactions = {} -- player.UserId = factionName

local ZONE_FACTIONS = {
	["Eldoria Village"] = "The Order of the Veil",
	["Whispering Woods"] = "The Aetherbound",
	["Ancient Ruins"] = "The Iron Pact"
}

function FactionAlignmentManager.SetFaction(player, faction)
	playerFactions[player.UserId] = faction
end

function FactionAlignmentManager.GetZoneEffect(zoneName, player)
	local dominantFaction = ZONE_FACTIONS[zoneName]
	local playerFaction = playerFactions[player.UserId]
	
	if not dominantFaction or not playerFaction then
		return 1.0
	end
	
	if playerFaction == dominantFaction then
		return 1.15 -- 15% damage buff
	else
		return 0.85 -- 15% damage debuff
	end
end

return FactionAlignmentManager