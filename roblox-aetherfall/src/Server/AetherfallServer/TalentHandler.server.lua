-- TalentHandler.server.lua
-- Handles talent selection from clients
-- Version 1.0 - Created 2026-08-02

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local Shared = ReplicatedStorage:WaitForChild("AetherfallShared")
local TalentManager = require(Shared.Modules.TalentManager)
local Remotes = Shared:WaitForChild("Remotes")

-- Create RemoteEvent if it doesn't exist (for Studio)
local selectTalentEvent = Remotes.RemoteEvents:FindFirstChild("SelectTalent")
if not selectTalentEvent then
	warn("SelectTalent RemoteEvent not found. Please create it manually in Studio.")
end

if selectTalentEvent then
	selectTalentEvent.OnServerEvent:Connect(function(player, talentId, path)
		local success, message = TalentManager.SelectTalent(player, talentId, path)
		
		if success then
			print("[TalentHandler] Successfully selected talent for", player.Name)
		else
			warn("[TalentHandler] Failed to select talent for", player.Name, ":", message)
		end
	end)
end

print("[TalentHandler] Talent selection handler initialized.")