-- LeaderboardManager.server.lua
-- Global leaderboards for Level and Gold

local LeaderboardManager = {}

local DataStoreService = game:GetService("DataStoreService")
local Players = game:GetService("Players")

local levelLeaderboard = DataStoreService:GetOrderedDataStore("Aetherfall_Leaderboards_Level")
local goldLeaderboard = DataStoreService:GetOrderedDataStore("Aetherfall_Leaderboards_Gold")

function LeaderboardManager.Init()
	print("[LeaderboardManager] Initialized.")
	
	-- Update leaderboards every 5 minutes
	task.spawn(function()
		while true do
			task.wait(300)
			LeaderboardManager.UpdateLeaderboards()
		end
	end)
	
	-- Update on level up or gold change (via DataManager hooks)
	Players.PlayerRemoving:Connect(function(player)
		LeaderboardManager.UpdatePlayerStats(player)
	end)
end

function LeaderboardManager.UpdatePlayerStats(player)
	local data = require(script.Parent.DataManager).GetPlayerData(player)
	if not data then return end
	
	pcall(function()
		levelLeaderboard:SetAsync(player.UserId, data.Level)
		goldLeaderboard:SetAsync(player.UserId, data.Gold)
	end)
end

function LeaderboardManager.UpdateLeaderboards()
	print("[LeaderboardManager] Updating global leaderboards...")
	
	for _, player in ipairs(Players:GetPlayers()) do
		LeaderboardManager.UpdatePlayerStats(player)
	end
end

function LeaderboardManager.GetTopPlayers(statType, count)
	count = count or 10
	local store = statType == "Level" and levelLeaderboard or goldLeaderboard
	
	local success, pages = pcall(function()
		return store:GetSortedAsync(false, count)
	end)
	
	if not success then return {} end
	
	local top = {}
	local page = pages:GetCurrentPage()
	
	for _, entry in ipairs(page) do
		table.insert(top, {
			UserId = entry.key,
			Value = entry.value,
			Username = Players:GetNameFromUserIdAsync(entry.key) or "Unknown"
		})
	end
	
	return top
end

return LeaderboardManager