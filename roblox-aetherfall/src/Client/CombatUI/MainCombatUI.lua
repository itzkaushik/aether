-- MainCombatUI.lua
-- Main controller for all combat-related UI
-- Version 1.0 - Created 2026-08-02

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local Shared = ReplicatedStorage:WaitForChild("AetherfallShared")

-- Modular Components
local AbilitySlot = require(script.Parent.AbilitySlot)
local ComboCounter = require(script.Parent.ComboCounter)
local CorruptionBar = require(script.Parent.CorruptionBar)
local UltimateMeter = require(script.Parent.UltimateMeter)
local DodgeCooldown = require(script.Parent.DodgeCooldown)
local StatusEffectIcons = require(script.Parent.StatusEffectIcons)
local ResourceBar = require(script.Parent.ResourceBar)
local HealthBar = require(script.Parent.HealthBar)

local MainCombatUI = {}

local combatGui
local comboUI
local corruptionUI
local ultimateUI

function MainCombatUI.Create()
	combatGui = Instance.new("ScreenGui")
	combatGui.Name = "CombatUI"
	combatGui.ResetOnSpawn = false
	combatGui.Parent = playerGui
	
	-- Ability Bar Container
	local abilityBar = Instance.new("Frame")
	abilityBar.Name = "AbilityBar"
	abilityBar.Size = UDim2.new(0, 320, 0, 80)
	abilityBar.Position = UDim2.new(0.5, -160, 1, -100)
	abilityBar.BackgroundTransparency = 1
	abilityBar.Parent = combatGui
	
	-- Create 4 ability slots (modular)
	for i = 1, 4 do
		local slot = AbilitySlot.Create(i, "Ability " .. i)
		slot.Position = UDim2.new(0, 10 + (i-1) * 78, 0, 5)
		slot.Parent = abilityBar
	end
	
	-- Combo Counter
	comboUI = ComboCounter.Create(combatGui)
	
	-- Corruption Bar
	corruptionUI = CorruptionBar.Create(combatGui)
	
	-- Ultimate Meter
	ultimateUI = UltimateMeter.Create(combatGui)
	
	-- Dodge Cooldown
	local dodgeUI = DodgeCooldown.Create(combatGui)
	
	-- Status Effects
	local statusUI = StatusEffectIcons.Create(combatGui)
	
	-- Health Bar
	local healthUI = HealthBar.Create(combatGui)
	
	-- Resource Bar (example: Mana)
	local resourceUI = ResourceBar.Create(combatGui, "Mana", Color3.fromRGB(80, 140, 255))
	
	print("[CombatUI] Combat UI initialized.")
end

-- Public update functions
function MainCombatUI.UpdateCombo(count, multiplier)
	if comboUI then
		comboUI.Update(count, multiplier)
	end
end

function MainCombatUI.UpdateCorruption(value)
	if corruptionUI then
		corruptionUI.Update(value)
	end
end

function MainCombatUI.UpdateUltimate(value, max)
	if ultimateUI then
		ultimateUI.Update(value, max)
	end
end

MainCombatUI.Create()

return MainCombatUI