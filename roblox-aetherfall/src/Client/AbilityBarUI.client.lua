-- AbilityBarUI.client.lua
-- Visual ability bar with cooldowns
-- Version 1.0 - Created 2026-08-02

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local Shared = ReplicatedStorage:WaitForChild("AetherfallShared")
local AbilityData = require(Shared.Modules.AbilityData)

local AbilityBarUI = {}

local abilityBar
local abilityButtons = {}

function AbilityBarUI.CreateUI()
	abilityBar = Instance.new("ScreenGui")
	abilityBar.Name = "AbilityBar"
	abilityBar.ResetOnSpawn = false
	abilityBar.Parent = playerGui
	
	local container = Instance.new("Frame")
	container.Name = "Container"
	container.Size = UDim2.new(0, 380, 0, 70)
	container.Position = UDim2.new(0.5, -190, 1, -90)
	container.BackgroundColor3 = Color3.fromRGB(26, 37, 51)
	container.BorderSizePixel = 2
	container.BorderColor3 = Color3.fromRGB(201, 162, 39)
	container.Parent = abilityBar
	
	-- Create 4 ability slots
	for i = 1, 4 do
		local slot = Instance.new("Frame")
		slot.Name = "Slot" .. i
		slot.Size = UDim2.new(0, 80, 0, 55)
		slot.Position = UDim2.new(0, 10 + (i-1) * 90, 0, 8)
		slot.BackgroundColor3 = Color3.fromRGB(45, 55, 70)
		slot.BorderSizePixel = 1
		slot.BorderColor3 = Color3.fromRGB(100, 100, 100)
		slot.Parent = container
		
		local label = Instance.new("TextLabel")
		label.Name = "Label"
		label.Size = UDim2.new(1, 0, 0.45, 0)
		label.Position = UDim2.new(0, 0, 0, 0)
		label.Text = "Ability " .. i
		label.TextColor3 = Color3.fromRGB(237, 227, 200)
		label.Font = Enum.Font.GothamBold
		label.TextSize = 14
		label.BackgroundTransparency = 1
		label.Parent = slot
		
		-- Icon
		local icon = Instance.new("ImageLabel")
		icon.Name = "Icon"
		icon.Size = UDim2.new(0.6, 0, 0.6, 0)
		icon.Position = UDim2.new(0.2, 0, 0.35, 0)
		icon.BackgroundTransparency = 1
		icon.Parent = slot
		
		local cooldown = Instance.new("Frame")
		cooldown.Name = "Cooldown"
		cooldown.Size = UDim2.new(1, 0, 0, 0)
		cooldown.Position = UDim2.new(0, 0, 1, 0)
		cooldown.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
		cooldown.BackgroundTransparency = 0.3
		cooldown.BorderSizePixel = 0
		cooldown.Parent = slot
		
		abilityButtons[i] = {
			Frame = slot,
			Label = label,
			Cooldown = cooldown
		}
	end
	
	print("[AbilityBarUI] Ability bar created.")
end

function AbilityBarUI.UpdateAbilityBar()
	local playerData = _G.AetherfallPlayerData
	if not playerData or not playerData.Class then return end
	
	local abilities = AbilityData.GetAbilitiesByClass(playerData.Class)
	local AbilityIcons = require(Shared.Modules.AbilityIcons)
	
	for i = 1, 4 do
		local ability = abilities[i]
		local btn = abilityButtons[i]
		
		if ability and btn then
			btn.Label.Text = ability.Name
			
			-- Set icon
			if btn.Frame:FindFirstChild("Icon") then
				btn.Frame.Icon.Image = AbilityIcons.GetIcon(ability.Id)
			end
			
			-- Update cooldown overlay
			local AbilityController = require(script.Parent.AbilityController)
			local endTime = AbilityController.GetCooldown(ability.Id)
			
			if endTime and os.clock() < endTime then
				local remaining = endTime - os.clock()
				local percent = remaining / ability.Cooldown
				btn.Cooldown.Size = UDim2.new(1, 0, percent, 0)
			else
				btn.Cooldown.Size = UDim2.new(1, 0, 0, 0)
			end
		end
	end
end

-- Run loop for cooldown visuals
RunService.RenderStepped:Connect(function()
	if abilityBar then
		AbilityBarUI.UpdateAbilityBar()
	end
end)

-- Initialize
AbilityBarUI.CreateUI()

return AbilityBarUI