-- MainSettingsUI.lua
-- Main Settings / Options Menu
-- Version 1.0 - Created 2026-08-02

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local Shared = ReplicatedStorage:WaitForChild("AetherfallShared")

-- Components
local VolumeSlider = require(script.Parent.VolumeSlider)
local GraphicsSelector = require(script.Parent.GraphicsSelector)

local MainSettingsUI = {}

local settingsGui

function MainSettingsUI.Create()
	settingsGui = Instance.new("ScreenGui")
	settingsGui.Name = "SettingsMenu"
	settingsGui.ResetOnSpawn = false
	settingsGui.Parent = playerGui
	
	local frame = Instance.new("Frame")
	frame.Name = "SettingsFrame"
	frame.Size = UDim2.new(0.45, 0, 0.75, 0)
	frame.Position = UDim2.new(0.275, 0, 0.12, 0)
	frame.BackgroundColor3 = Color3.fromRGB(30, 35, 50)
	frame.BorderSizePixel = 3
	frame.BorderColor3 = Color3.fromRGB(201, 162, 39)
	frame.Visible = false
	frame.Parent = settingsGui
	
	-- Title
	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, 0, 0.08, 0)
	title.Text = "SETTINGS"
	title.TextColor3 = Color3.fromRGB(201, 162, 39)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 24
	title.BackgroundTransparency = 1
	title.Parent = frame
	
	-- Volume Controls
	local volumeSection = Instance.new("Frame")
	volumeSection.Size = UDim2.new(1, -20, 0, 140)
	volumeSection.Position = UDim2.new(0, 10, 0.12, 0)
	volumeSection.BackgroundTransparency = 1
	volumeSection.Parent = frame
	
	VolumeSlider.Create(volumeSection, "Master Volume", 0.8)
	VolumeSlider.Create(volumeSection, "Music", 0.7)
	VolumeSlider.Create(volumeSection, "Sound Effects", 0.9)
	
	-- Graphics Quality
	local graphicsSection = Instance.new("Frame")
	graphicsSection.Size = UDim2.new(1, -20, 0, 50)
	graphicsSection.Position = UDim2.new(0, 10, 0.38, 0)
	graphicsSection.BackgroundTransparency = 1
	graphicsSection.Parent = frame
	
	GraphicsSelector.Create(graphicsSection)
	
	-- Gameplay Toggles
	local gameplaySection = Instance.new("Frame")
	gameplaySection.Size = UDim2.new(1, -20, 0, 100)
	gameplaySection.Position = UDim2.new(0, 10, 0.52, 0)
	gameplaySection.BackgroundTransparency = 1
	gameplaySection.Parent = frame
	
	local toggles = {
		"Auto-Run",
		"Show Damage Numbers",
		"Show Quest Tracker",
		"Camera Shake"
	}
	
	for i, toggleName in ipairs(toggles) do
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(0.45, 0, 0.22, 0)
		btn.Position = UDim2.new(0, 0, (i-1) * 0.24, 0)
		btn.Text = "☑ " .. toggleName
		btn.BackgroundTransparency = 1
		btn.TextColor3 = Color3.fromRGB(200, 255, 200)
		btn.Font = Enum.Font.Gotham
		btn.TextSize = 14
		btn.TextXAlignment = Enum.TextXAlignment.Left
		btn.Parent = gameplaySection
		
		btn.MouseButton1Click:Connect(function()
			if btn.Text:find("☑") then
				btn.Text = "☐ " .. toggleName
			else
				btn.Text = "☑ " .. toggleName
			end
		end)
	end
	
	-- Buttons
	local resetBtn = Instance.new("TextButton")
	resetBtn.Size = UDim2.new(0.4, 0, 0.08, 0)
	resetBtn.Position = UDim2.new(0.1, 0, 0.88, 0)
	resetBtn.Text = "Reset to Default"
	resetBtn.BackgroundColor3 = Color3.fromRGB(120, 60, 60)
	resetBtn.TextColor3 = Color3.fromRGB(255, 200, 200)
	resetBtn.Font = Enum.Font.GothamBold
	resetBtn.TextSize = 14
	resetBtn.Parent = frame
	
	local closeBtn = Instance.new("TextButton")
	closeBtn.Size = UDim2.new(0.4, 0, 0.08, 0)
	closeBtn.Position = UDim2.new(0.52, 0, 0.88, 0)
	closeBtn.Text = "Close"
	closeBtn.BackgroundColor3 = Color3.fromRGB(60, 100, 140)
	closeBtn.TextColor3 = Color3.fromRGB(237, 227, 200)
	closeBtn.Font = Enum.Font.GothamBold
	closeBtn.TextSize = 14
	closeBtn.Parent = frame
	
	closeBtn.MouseButton1Click:Connect(function()
		settingsGui.Enabled = false
	end)
	
	-- Toggle with Escape or Settings key
	UserInputService.InputBegan:Connect(function(input)
		if input.KeyCode == Enum.KeyCode.Escape then
			settingsGui.Enabled = not settingsGui.Enabled
		end
	end)
	
	print("[SettingsUI] Settings Menu initialized.")
end

MainSettingsUI.Create()

return MainSettingsUI