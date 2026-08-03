-- ComboUI.client.lua
-- Displays combo counter and multiplier
-- Version 1.0 - Created 2026-08-02

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local Shared = ReplicatedStorage:WaitForChild("AetherfallShared")
local Remotes = Shared:WaitForChild("Remotes")

local ComboUI = {}

local comboGui
local comboLabel
local multiplierLabel

function ComboUI.CreateUI()
	comboGui = Instance.new("ScreenGui")
	comboGui.Name = "ComboUI"
	comboGui.ResetOnSpawn = false
	comboGui.Parent = playerGui
	
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(0, 200, 0, 60)
	frame.Position = UDim2.new(0.5, -100, 0.15, 0)
	frame.BackgroundTransparency = 1
	frame.Parent = comboGui
	
	comboLabel = Instance.new("TextLabel")
	comboLabel.Size = UDim2.new(1, 0, 0.6, 0)
	comboLabel.Text = ""
	comboLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
	comboLabel.Font = Enum.Font.GothamBold
	comboLabel.TextSize = 32
	comboLabel.BackgroundTransparency = 1
	comboLabel.Parent = frame
	
	multiplierLabel = Instance.new("TextLabel")
	multiplierLabel.Size = UDim2.new(1, 0, 0.4, 0)
	multiplierLabel.Position = UDim2.new(0, 0, 0.55, 0)
	multiplierLabel.Text = ""
	multiplierLabel.TextColor3 = Color3.fromRGB(255, 200, 100)
	multiplierLabel.Font = Enum.Font.GothamBold
	multiplierLabel.TextSize = 18
	multiplierLabel.BackgroundTransparency = 1
	multiplierLabel.Parent = frame
	
	comboGui.Enabled = false
end

function ComboUI.UpdateCombo(count, multiplier)
	if count <= 0 then
		comboGui.Enabled = false
		return
	end
	
	comboGui.Enabled = true
	comboLabel.Text = "COMBO x" .. count
	multiplierLabel.Text = string.format("%.0f%% Damage", multiplier * 100)
	
	-- Pop animation
	comboLabel.TextSize = 42
	local tween = TweenService:Create(comboLabel, TweenInfo.new(0.2), {TextSize = 32})
	tween:Play()
end

-- Connect to server
Remotes.RemoteEvents.UpdateCombo.OnClientEvent:Connect(function(count, multiplier)
	ComboUI.UpdateCombo(count, multiplier)
end)

ComboUI.CreateUI()

return ComboUI