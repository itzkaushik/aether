-- CombatTest.server.lua
-- Test script for the Advanced Combat System
-- Place this in ServerScriptService to test

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("AetherfallShared")
local CombatManager = require(script.Parent.CombatManager)
local AbilityData = require(Shared.Modules.AbilityData)
local ResourceManager = require(Shared.Modules.ResourceManager)
local CombatState = require(Shared.Modules.CombatState)

print("[CombatTest] Combat System Test Script Loaded")

Players.PlayerAdded:Connect(function(player)
	task.wait(3)
	
	local playerData = require(script.Parent.DataManager).GetPlayerData(player)
	if not playerData then return end
	
	ResourceManager.InitPlayer(player, playerData.Class or "Mage")
	CombatState.InitPlayer(player)
	
	print("[CombatTest] Combat systems initialized for", player.Name)
	
	local abilities = AbilityData.GetAbilitiesByClass(playerData.Class or "Mage")
	print("[CombatTest] Available abilities for", player.Name, ":")
	for _, ability in ipairs(abilities) do
		print("  -", ability.Name)
	end
end)

-- Chat commands for testing
Players.PlayerAdded:Connect(function(player)
	player.Chatted:Connect(function(msg)
		local lower = msg:lower()
		
		if lower == "/testability" then
			local abilities = AbilityData.GetAbilitiesByClass("Mage")
			if abilities[1] then
				CombatManager.ActivateAbility(player, abilities[1].Id)
			end
		elseif lower == "/testfireball" then
			CombatManager.ActivateAbility(player, "fireball")
		elseif lower == "/testshadow" then
			CombatManager.ActivateAbility(player, "shadow_strike")
		end
	end)
end)