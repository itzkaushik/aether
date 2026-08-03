-- ClientMain.client.lua
-- Main client entry point

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()

local Shared = ReplicatedStorage:WaitForChild("AetherfallShared")
local Remotes = Shared:WaitForChild("Remotes")
local RemoteEvents = Remotes:WaitForChild("RemoteEvents")

local UIController = require(script.Parent:WaitForChild("UIController"))

print("[Aetherfall Client] Client initialized.")

-- Handle player data updates
RemoteEvents.UpdatePlayerData.OnClientEvent:Connect(function(newData)
	-- Store data in a global table for easy access
	_G.AetherfallPlayerData = newData
	UIController.UpdateHUD(newData)
end)

RemoteEvents.LevelUp.OnClientEvent:Connect(function(newLevel)
	print("LEVEL UP! You are now level", newLevel)
	-- Play level up particle effect if available
end)

-- Key bindings
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	
	if input.KeyCode == Enum.KeyCode.I then
		UIController.ToggleInventory()
	elseif input.KeyCode == Enum.KeyCode.J then
		UIController.ToggleQuestJournal()
	end
end)

-- Request initial data sync if needed
task.wait(1)
if _G.AetherfallPlayerData then
	UIController.UpdateHUD(_G.AetherfallPlayerData)
end