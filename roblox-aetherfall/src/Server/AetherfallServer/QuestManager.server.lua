-- QuestManager.server.lua
-- Quest system logic

local QuestManager = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local Shared = ReplicatedStorage:WaitForChild("AetherfallShared")
local DataManager = require(script.Parent.DataManager)
local QuestData = require(Shared.Modules.QuestData)

local Remotes = Shared.Remotes

function QuestManager.Init()
	print("[QuestManager] Initialized.")
	
	-- Handle quest progress update
	Remotes.RemoteEvents.QuestProgress.OnServerEvent:Connect(function(player, questId, objectiveIndex)
		QuestManager.UpdateQuestProgress(player, questId, objectiveIndex)
	end)
end

function QuestManager.GiveQuest(player, questId)
	local data = DataManager.GetPlayerData(player)
	if not data then return end
	
	if not data.QuestsActive then data.QuestsActive = {} end
	
	if data.QuestsActive[questId] then return end
	
	local quest = QuestData.GetQuest(questId)
	if not quest then return end
	
	data.QuestsActive[questId] = {
		Progress = {},
		Completed = false
	}
	
	-- Initialize progress for objectives
	for i, obj in ipairs(quest.Objectives) do
		data.QuestsActive[questId].Progress[i] = 0
	end
	
	Remotes.RemoteEvents.UpdatePlayerData:FireClient(player, data)
	print("[QuestManager] Gave quest", quest.Title, "to", player.Name)
end

function QuestManager.UpdateQuestProgress(player, questId, objectiveIndex)
	local data = DataManager.GetPlayerData(player)
	if not data or not data.QuestsActive or not data.QuestsActive[questId] then return end
	
	local questProgress = data.QuestsActive[questId]
	local quest = QuestData.GetQuest(questId)
	if not quest then return end
	
	local obj = quest.Objectives[objectiveIndex]
	if not obj then return end
	
	questProgress.Progress[objectiveIndex] = (questProgress.Progress[objectiveIndex] or 0) + 1
	
	-- Check completion
	local completed = true
	for i, obj2 in ipairs(quest.Objectives) do
		if (questProgress.Progress[i] or 0) < obj2.Amount then
			completed = false
			break
		end
	end
	
	if completed then
		questProgress.Completed = true
		
		-- Give rewards
		DataManager.AddXP(player, quest.Rewards.XP)
		DataManager.AddGold(player, quest.Rewards.Gold or 0)
		
		if quest.Rewards.Item then
			DataManager.AddItem(player, quest.Rewards.Item)
		end
		
		-- Mark as completed
		data.QuestsCompleted[questId] = true
		
		-- Remove from active
		data.QuestsActive[questId] = nil
		
		-- Give next quest if applicable
		if quest.NextQuest then
			task.delay(1, function()
				QuestManager.GiveQuest(player, quest.NextQuest)
			end)
		end
	end
	
	Remotes.RemoteEvents.UpdatePlayerData:FireClient(player, data)
end

function QuestManager.GetActiveQuests(player)
	local data = DataManager.GetPlayerData(player)
	if not data then return {} end
	return data.QuestsActive or {}
end

return QuestManager