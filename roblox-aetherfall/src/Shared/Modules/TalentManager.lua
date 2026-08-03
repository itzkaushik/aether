-- TalentManager.lua
-- Handles Talent Tree system
-- Version 1.0 - Created 2026-08-02

local TalentManager = {}

local playerTalents = {} -- player.UserId = { path, pointsSpent, talents }

function TalentManager.InitPlayer(player, class)
	playerTalents[player.UserId] = {
		class = class,
		path = nil,
		pointsAvailable = 0,
		pointsSpent = 0,
		selectedTalents = {}
	}
end

function TalentManager.GetPlayerTalents(player)
	return playerTalents[player.UserId]
end

function TalentManager.AddTalentPoint(player)
	local talents = playerTalents[player.UserId]
	if talents then
		talents.pointsAvailable += 1
	end
end

function TalentManager.SelectTalent(player, talentId, path)
	local talents = playerTalents[player.UserId]
	if not talents then return false, "No talent data" end
	
	if talents.pointsAvailable <= 0 then return false, "No points available" end
	
	-- Prevent duplicate selection
	if talents.selectedTalents[talentId] then
		return false, "Talent already selected"
	end
	
	-- Prevent mixing paths
	if talents.path and talents.path ~= path then
		return false, "Cannot mix talent paths"
	end
	
	-- Check tier requirements (simplified)
	local tree = require(script.Parent.TalentData).GetTree(talents.class)
	if tree and tree.Paths[path] then
		for _, talent in ipairs(tree.Paths[path].Talents) do
			if talent.Id == talentId and talent.Tier > 1 then
				-- Check if player has enough points spent in this path
				if talents.pointsSpent < (talent.Tier - 1) * 2 then
					return false, "Need more points in this path first"
				end
			end
		end
	end
	
	talents.selectedTalents[talentId] = true
	talents.pointsAvailable -= 1
	talents.pointsSpent += 1
	talents.path = path
	
	print("[Talent] Player", player.Name, "selected talent:", talentId)
	return true
end

function TalentManager.GetTalentBonus(player, talentId)
	local talents = playerTalents[player.UserId]
	if talents and talents.selectedTalents[talentId] then
		return true
	end
	return false
end

-- Apply talent effects to damage
function TalentManager.ApplyTalentDamageBonus(player, abilityId, baseDamage)
	local talents = playerTalents[player.UserId]
	if not talents then return baseDamage end
	
	local finalDamage = baseDamage
	
	-- Pyromancer
	if talents.selectedTalents["blazing_fury"] and string.find(abilityId, "fire") then
		finalDamage = finalDamage * 1.10
	end
	
	if talents.selectedTalents["pyroclasm"] and abilityId == "fireball" then
		finalDamage = finalDamage * 1.5
	end
	
	-- Archer
	if talents.selectedTalents["deadeye"] then
		finalDamage = finalDamage * 1.10
	end
	
	-- Rogue
	if talents.selectedTalents["lethal_poison"] and string.find(abilityId, "poison") then
		finalDamage = finalDamage * 1.20
	end
	
	return math.floor(finalDamage)
end

function TalentManager.Respec(player)
	local talents = playerTalents[player.UserId]
	if not talents then return false end
	
	local refundedPoints = talents.pointsSpent
	
	talents.selectedTalents = {}
	talents.pointsAvailable += refundedPoints
	talents.pointsSpent = 0
	talents.path = nil
	
	print("[Talent] Player", player.Name, "respec'd. Refunded", refundedPoints, "points.")
	return true
end

function TalentManager.GetAvailablePoints(player)
	local talents = playerTalents[player.UserId]
	return talents and talents.pointsAvailable or 0
end

return TalentManager