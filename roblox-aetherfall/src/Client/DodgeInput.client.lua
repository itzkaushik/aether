-- DodgeInput.client.lua
-- Handles Dodge input (E key)
-- Version 1.0 - Created 2026-08-02

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer

local Shared = ReplicatedStorage:WaitForChild("AetherfallShared")
local Remotes = Shared:WaitForChild("Remotes")

UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	
	if input.KeyCode == Enum.KeyCode.E then
		-- Send dodge request to server
		Remotes.RemoteEvents.RequestDodge:FireServer()
		print("[Dodge] Dodge requested")
	end
end)