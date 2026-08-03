-- DataManager.server.lua
-- Handles player data loading, saving, and management

local DataManager = {}

local Players = game:GetService("Players")
local DataStoreService = game:GetService("DataStoreService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local playerDataStore = DataStoreService:GetDataStore("Aetherfall_PlayerData_v1")
local playerDataCache = {} -- In-memory cache

local Shared = ReplicatedStorage:WaitForChild("AetherfallShared")
local Leveling = require(Shared.Modules.Leveling)
local ClassData = require(Shared.Modules.ClassData)
local Remotes = Shared:WaitForChild("Remotes")

local DEFAULT_DATA = {
	Level = 1,
	XP = 0,
	Class = nil,
	Gold = 250,
	AetherCrystals = 0,
	Inventory = {},
	Equipment = { Weapon = nil, Armor = nil },
	QuestsCompleted = {},
	Stats = { Strength = 5, Agility = 5, Intelligence = 5, Vitality = 5 },
	QuestsActive = {}
}

function DataManager.Init()
	print("[DataManager] Initialized.")
end

function DataManager.GetPlayerData(player)
	return playerDataCache[player.UserId]
end

function DataManager.SetPlayerData(player, newData)
	playerDataCache[player.UserId] = newData
end

function DataManager.LoadPlayerData(player)
	local userId = player.UserId
	local success, data = pcall(function()
		return playerDataStore:GetAsync("Player_" .. userId)
	end)

	if success and data then
		-- Merge with defaults
		local mergedData = {}
		for k, v in pairs(DEFAULT_DATA) do
			mergedData[k] = data[k] or v
		end
		playerDataCache[userId] = mergedData
		print("[DataManager] Loaded data for", player.Name)
	else
		-- New player
		playerDataCache[userId] = table.clone(DEFAULT_DATA)
		print("[DataManager] New player data created for", player.Name)
	end

	return true
end

function DataManager.SavePlayerData(player)
	local userId = player.UserId
	local data = playerDataCache[userId]
	if not data then return end

	local success, err = pcall(function()
		playerDataStore:SetAsync("Player_" .. userId, data)
	end)

	if success then
		print("[DataManager] Saved data for", player.Name)
	else
		warn("[DataManager] Failed to save data:", err)
	end
end

function DataManager.SetPlayerClass(player, className)
	local data = DataManager.GetPlayerData(player)
	if not data or data.Class then return end
	
	local classInfo = ClassData.GetClass(className)
	if not classInfo then return end
	
	data.Class = className
	
	-- Apply base stats
	for stat, value in pairs(classInfo.BaseStats) do
		data.Stats[stat] = value
	end
	
	-- Give starting weapon
	if classInfo.StartingWeapon then
		table.insert(data.Inventory, classInfo.StartingWeapon)
	end
	
	print("[DataManager] Class set for", player.Name, "to", className)
end

function DataManager.AddXP(player, amount)
	local data = DataManager.GetPlayerData(player)
	if not data then return end
	
	data.XP += amount
	
	local currentLevel = data.Level
	local canLevel = Leveling.CanLevelUp(currentLevel, data.XP)
	
	if canLevel then
		data.Level += 1
		data.XP = data.XP - Leveling.GetXPForLevel(currentLevel)
		
		-- Give stat points
		local points = Leveling.GetStatPoints(data.Level)
		data.Stats.Strength += math.floor(points / 4)
		data.Stats.Agility += math.floor(points / 4)
		data.Stats.Intelligence += math.floor(points / 4)
		data.Stats.Vitality += math.floor(points / 4)
		
		-- Fire level up event
		local Remotes = ReplicatedStorage.AetherfallShared.Remotes
		Remotes.RemoteEvents.LevelUp:FireClient(player, data.Level)
		
		-- Give Talent Point every level after 10
		if data.Level >= 10 then
			local TalentManager = require(ReplicatedStorage.AetherfallShared.Modules.TalentManager)
			TalentManager.AddTalentPoint(player)
		end
	end
	
	-- Sync data
	local Remotes = ReplicatedStorage.AetherfallShared.Remotes
	Remotes.RemoteEvents.UpdatePlayerData:FireClient(player, data)
end

function DataManager.AddGold(player, amount)
	local data = DataManager.GetPlayerData(player)
	if not data then return end
	data.Gold += amount
	Remotes.RemoteEvents.UpdatePlayerData:FireClient(player, data)
end

function DataManager.AddItem(player, itemName)
	local data = DataManager.GetPlayerData(player)
	if not data then return end
	table.insert(data.Inventory, itemName)
	Remotes.RemoteEvents.UpdatePlayerData:FireClient(player, data)
end

return DataManager