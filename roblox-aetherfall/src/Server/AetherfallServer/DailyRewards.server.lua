-- DailyRewards.server.lua
-- Login streak and daily reward system

local DailyRewards = {}

local Players = game:GetService("Players")
local DataStoreService = game:GetService("DataStoreService")

local rewardStore = DataStoreService:GetDataStore("Aetherfall_DailyRewards")

local REWARDS = {
	{ Gold = 100, XP = 50 },
	{ Gold = 200, XP = 100 },
	{ Gold = 350, XP = 180 },
	{ Gold = 500, XP = 300, Item = "Health Potion" },
	{ Gold = 750, XP = 450 },
	{ Gold = 1000, XP = 600, Item = "Leather Armor" },
	{ Gold = 1500, XP = 900, Crystals = 50 }
}

function DailyRewards.Init()
	print("[DailyRewards] Initialized.")
	
	Players.PlayerAdded:Connect(function(player)
		task.delay(4, function()
			DailyRewards.CheckDailyReward(player)
		end)
	end)
end

function DailyRewards.CheckDailyReward(player)
	local userId = player.UserId
	local success, data = pcall(function()
		return rewardStore:GetAsync("Player_" .. userId)
	end)
	
	local today = os.date("%Y-%m-%d")
	local lastClaim = data and data.LastClaim or ""
	local streak = data and data.Streak or 0
	
	if lastClaim == today then
		print("[DailyRewards] Already claimed today for", player.Name)
		return
	end
	
	-- Check if consecutive day
	local yesterday = os.date("%Y-%m-%d", os.time() - 86400)
	if lastClaim == yesterday then
		streak = streak + 1
	else
		streak = 1
	end
	
	local rewardIndex = math.min(streak, #REWARDS)
	local reward = REWARDS[rewardIndex]
	
	-- Give reward
	local DataManager = require(script.Parent.DataManager)
	DataManager.AddGold(player, reward.Gold)
	DataManager.AddXP(player, reward.XP)
	
	if reward.Item then
		DataManager.AddItem(player, reward.Item)
	end
	if reward.Crystals then
		local pdata = DataManager.GetPlayerData(player)
		pdata.AetherCrystals += reward.Crystals
	end
	
	-- Save streak
	pcall(function()
		rewardStore:SetAsync("Player_" .. userId, {
			LastClaim = today,
			Streak = streak
		})
	end)
	
	print("[DailyRewards] Gave Day", streak, "reward to", player.Name)
	
	-- Notify player
	local Remotes = game.ReplicatedStorage.AetherfallShared.Remotes
	Remotes.RemoteEvents.UpdatePlayerData:FireClient(player, DataManager.GetPlayerData(player))
end

return DailyRewards