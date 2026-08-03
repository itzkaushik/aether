-- MainHUD.lua
-- Main controller for the core HUD
-- Version 1.0 - Created 2026-08-02

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local Shared = ReplicatedStorage:WaitForChild("AetherfallShared")

-- Components
local HealthBar = require(script.Parent.Parent.CombatUI.HealthBar)
local ResourceBar = require(script.Parent.Parent.CombatUI.ResourceBar)
local LevelXPBar = require(script.Parent.LevelXPBar)
local CurrencyDisplay = require(script.Parent.CurrencyDisplay)

local MainHUD = {}

function MainHUD.Create()
	local hudGui = Instance.new("ScreenGui")
	hudGui.Name = "MainHUD"
	hudGui.ResetOnSpawn = false
	hudGui.Parent = playerGui
	
	-- Health Bar
	local healthUI = HealthBar.Create(hudGui)
	
	-- Resource Bar (will be updated based on class)
	local resourceUI = ResourceBar.Create(hudGui, "Resource", Color3.fromRGB(100, 150, 255))
	
	-- Level + XP
	local levelUI = LevelXPBar.Create(hudGui)
	
	-- Currency
	local currencyUI = CurrencyDisplay.Create(hudGui)
	
	print("[MainHUD] Main HUD initialized.")
	
	return {
		UpdateHealth = function(current, max)
			healthUI.Update(current, max)
		end,
		UpdateResource = function(current, max)
			resourceUI.Update(current, max)
		end,
		UpdateLevelXP = function(level, currentXP, maxXP)
			levelUI.Update(level, currentXP, maxXP)
		end,
		UpdateCurrency = function(gold, crystals)
			currencyUI.Update(gold, crystals)
		end
	}
end

return MainHUD