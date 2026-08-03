-- GamepassHandler.server.lua
-- Handles gamepass purchases and benefits

local GamepassHandler = {}

local MarketplaceService = game:GetService("MarketplaceService")
local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("AetherfallShared")
local DataManager = require(script.Parent.DataManager)
local GamepassData = require(Shared.Modules.GamepassData)

function GamepassHandler.Init()
	print("[GamepassHandler] Initialized.")
	
	MarketplaceService.PromptGamePassPurchaseFinished:Connect(function(player, gamepassId, purchased)
		if purchased then
			GamepassHandler.ApplyBenefits(player, gamepassId)
		end
	end)
	
	-- Apply benefits on join
	Players.PlayerAdded:Connect(function(player)
		task.delay(3, function()
			GamepassHandler.ApplyAllBenefits(player)
		end)
	end)
end

function GamepassHandler.ApplyBenefits(player, gamepassId)
	local data = DataManager.GetPlayerData(player)
	if not data then return end
	
	-- Example: DoubleXP
	if gamepassId == 987654321 then -- Replace with real ID
		print("[Gamepass] DoubleXP applied to", player.Name)
		-- Future: multiplier stored in player data
	end
	
	-- Crystal Drake Mount
	if gamepassId == 789123456 then
		if not data.MountsOwned then data.MountsOwned = {} end
		data.MountsOwned["Crystal Drake"] = true
		Remotes.RemoteEvents.UpdatePlayerData:FireClient(player, data)
	end
end

function GamepassHandler.ApplyAllBenefits(player)
	local data = DataManager.GetPlayerData(player)
	if not data then return end
	
	-- Check ownership of each gamepass
	for name, gp in pairs(GamepassData.Gamepasses) do
		local owns = MarketplaceService:UserOwnsGamePassAsync(player.UserId, gp.Id)
		if owns then
			print("[Gamepass] Applying", name, "to", player.Name)
			-- Apply corresponding benefit here
		end
	end
end

return GamepassHandler