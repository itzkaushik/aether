-- Main.server.lua
-- Entry point for server-side systems

print("[Aetherfall] Initializing Aetherfall Server...")

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

-- Load shared modules
local Shared = ReplicatedStorage:WaitForChild("AetherfallShared")
local DataManager = require(script.Parent:WaitForChild("DataManager"))
local QuestManager = require(script.Parent:WaitForChild("QuestManager"))
local CombatManager = require(script.Parent:WaitForChild("CombatManager"))
local EconomyManager = require(script.Parent:WaitForChild("EconomyManager"))
local MountManager = require(script.Parent:WaitForChild("MountManager"))
local WorldManager = require(script.Parent:WaitForChild("WorldManager"))
local GamepassHandler = require(script.Parent:WaitForChild("GamepassHandler"))
local DemoMapBuilder = require(script.Parent:WaitForChild("DemoMapBuilder"))
local DungeonManager = require(script.Parent:WaitForChild("DungeonManager"))
local LeaderboardManager = require(script.Parent:WaitForChild("LeaderboardManager"))
local DailyRewards = require(script.Parent:WaitForChild("DailyRewards"))
local ResourceManager = require(Shared.Modules.ResourceManager)
local CombatState = require(Shared.Modules.CombatState)
local CombatEnhancementManager = require(Shared.Modules.CombatEnhancementManager)
local TalentManager = require(Shared.Modules.TalentManager)

-- Setup Remotes
local Remotes = Shared:WaitForChild("Remotes")
local RemoteEvents = Remotes:WaitForChild("RemoteEvents")
local RemoteFunctions = Remotes:WaitForChild("RemoteFunctions")

-- Initialize managers
DataManager.Init()
QuestManager.Init()
CombatManager.Init()
EconomyManager.Init()
MountManager.Init()
WorldManager.Init()
GamepassHandler.Init()
DemoMapBuilder.Build()
DungeonManager.Init()
LeaderboardManager.Init()
DailyRewards.Init()

-- Initialize Combat Systems
ResourceManager = ResourceManager
CombatState = CombatState
CombatEnhancementManager = CombatEnhancementManager

-- Player join handling
Players.PlayerAdded:Connect(function(player)
	print("[Aetherfall] Player joined:", player.Name)
	
	-- Load or create data
	local success = DataManager.LoadPlayerData(player)
	if success then
		-- Fire initial data sync
		RemoteEvents.UpdatePlayerData:FireClient(player, DataManager.GetPlayerData(player))
		
		-- Give starter class if none
		local pdata = DataManager.GetPlayerData(player)
		if not pdata.Class then
			-- Default to Warrior if no class (class select will be handled by client)
			DataManager.SetPlayerClass(player, "Warrior")
		end
		
		-- Initialize all unique combat enhancement systems
		local class = pdata.Class or "Warrior"
		CombatEnhancementManager.InitPlayer(player, class)
		
		-- Initialize Talent System
		TalentManager.InitPlayer(player, class)
	end
end)

Players.PlayerRemoving:Connect(function(player)
	print("[Aetherfall] Player leaving:", player.Name)
	DataManager.SavePlayerData(player)
end)

-- Periodic autosave
task.spawn(function()
	while true do
		task.wait(300) -- 5 minutes
		for _, player in ipairs(Players:GetPlayers()) do
			DataManager.SavePlayerData(player)
		end
		print("[Aetherfall] Auto-saved all player data.")
	end
end)

print("[Aetherfall] Server initialization complete.")