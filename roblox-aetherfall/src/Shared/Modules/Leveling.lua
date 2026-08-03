-- Leveling.lua
-- Shared module for experience and leveling system

local Leveling = {}

Leveling.MAX_LEVEL = 50

function Leveling.GetXPForLevel(level)
	return math.floor(level * 100 + 50)
end

function Leveling.GetTotalXPForLevel(level)
	local total = 0
	for i = 1, level - 1 do
		total += Leveling.GetXPForLevel(i)
	end
	return total
end

function Leveling.CanLevelUp(currentLevel, currentXP)
	if currentLevel >= Leveling.MAX_LEVEL then
		return false
	end
	local needed = Leveling.GetXPForLevel(currentLevel)
	return currentXP >= needed
end

function Leveling.GetLevelFromTotalXP(totalXP)
	local level = 1
	local xpLeft = totalXP
	
	while Leveling.CanLevelUp(level, xpLeft) do
		local needed = Leveling.GetXPForLevel(level)
		xpLeft -= needed
		level += 1
	end
	
	return level, xpLeft
end

function Leveling.GetStatPoints(level)
	return math.floor(level * 2)
end

return Leveling