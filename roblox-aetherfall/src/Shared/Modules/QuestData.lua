-- QuestData.lua
-- Shared module: Quest definitions

local QuestData = {}

QuestData.Quests = {
	-- Main Story
	["First Steps"] = {
		Id = "first_steps",
		Title = "First Steps",
		Description = "Talk to the village elder.",
		Type = "Main",
		Objectives = { { Type = "Talk", Target = "Elder", Amount = 1 } },
		Rewards = { XP = 120, Gold = 50 },
		NextQuest = "Wolf Threat"
	},
	["Wolf Threat"] = {
		Id = "wolf_threat",
		Title = "Wolf Threat",
		Description = "Defeat 5 wolves in the Whispering Woods.",
		Type = "Main",
		Objectives = { { Type = "Kill", Target = "Wolf", Amount = 5 } },
		Rewards = { XP = 250, Gold = 120 },
		NextQuest = "Ancient Ruins"
	},
	["Ancient Ruins"] = {
		Id = "ancient_ruins",
		Title = "Ancient Ruins",
		Description = "Explore the ruins and find the lost relic.",
		Type = "Main",
		Objectives = { { Type = "Collect", Target = "Ancient Relic", Amount = 1 } },
		Rewards = { XP = 400, Gold = 250, Item = "Leather Armor" },
		NextQuest = nil
	},
	-- Side
	["Gather Herbs"] = {
		Id = "gather_herbs",
		Title = "Gather Herbs",
		Description = "Collect 8 glowing mushrooms.",
		Type = "Side",
		Objectives = { { Type = "Collect", Target = "Glowing Mushroom", Amount = 8 } },
		Rewards = { XP = 80, Gold = 60 }
	},
	-- Daily
	["Daily Hunt"] = {
		Id = "daily_hunt",
		Title = "Daily Hunt",
		Description = "Defeat 10 enemies of any type.",
		Type = "Daily",
		Objectives = { { Type = "Kill", Target = "Any", Amount = 10 } },
		Rewards = { XP = 300, Gold = 200 }
	}
}

function QuestData.GetQuest(questId)
	for _, quest in pairs(QuestData.Quests) do
		if quest.Id == questId then
			return quest
		end
	end
	return nil
end

function QuestData.GetQuestsByType(qType)
	local list = {}
	for _, quest in pairs(QuestData.Quests) do
		if quest.Type == qType then
			table.insert(list, quest)
		end
	end
	return list
end

return QuestData