-- CorruptionUI.client.lua
-- Shows Aether Corruption bar
-- Version 1.0 - Created 2026-08-02

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local Shared = ReplicatedStorage:WaitForChild("AetherfallShared")
local Remotes = Shared:WaitForChild("Remotes")

local CorruptionUI = {}

local corruptionGui
local bar

function CorruptionUI.CreateUI()
	corruptionGui = Instance.new("ScreenGui")
	corruptionGui.Name = "CorruptionUI"
	corruptionGui.ResetOnSpawn = false
	corruptionGui.Parent = playerGui
	
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(0, 180, 0, 22)
	frame.Position = UDim2.new(0.02, 0, 0.92, 0)
	frame.BackgroundColor3 = Color3.fromRGB(40, 20, 60)
	frame.BorderSizePixel = 2
	frame.BorderColor3 = Color3.fromRGB(150, 50, 200)
	frame.Parent = corruptionGui
	
	bar = Instance.new("Frame")
	bar.Size = UDim2.new(0, 0, 1, 0)
	bar.BackgroundColor3 = Color3.fromRGB(200, 50, 220)
	bar.BorderSizePixel = 0
	bar.Parent = frame
	
	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, 0, 1, 0)
	label.Text = "Corruption"
	label.TextColor3 = Color3.fromRGB(255, 200, 255)
	label.Font = Enum.Font.GothamBold
	label.TextSize = 14
	label.BackgroundTransparency = 1
	label.Parent = frame
end

Remotes.RemoteEvents.UpdateCorruption.OnClientEvent:Connect(function(value)
	if bar then
		bar.Size = UDim2.new(value / 100, 0, 1, 0)
	end
end)

CorruptionUI.CreateUI()
return CorruptionUI