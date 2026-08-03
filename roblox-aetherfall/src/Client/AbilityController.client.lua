-- AbilityController.client.lua
-- Client-side ability input and cooldown handling
-- Version 1.0 - Created 2026-08-02

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer

local Shared = ReplicatedStorage:WaitForChild("AetherfallShared")
local Remotes = Shared:WaitForChild("Remotes")
local AbilityData = require(Shared.Modules.AbilityData)

local AbilityController = {}

local cooldowns = {} -- abilityId = endTime

function AbilityController.Init()
	print("[AbilityController] Client ability system initialized.")
	
	-- Number key bindings (1-4)
	UserInputService.InputBegan:Connect(function(input, gameProcessed)
		if gameProcessed then return end
		
		local key = input.KeyCode
		local abilityIndex = nil
		
		if key == Enum.KeyCode.One then abilityIndex = 1
		elseif key == Enum.KeyCode.Two then abilityIndex = 2
		elseif key == Enum.KeyCode.Three then abilityIndex = 3
		elseif key == Enum.KeyCode.Four then abilityIndex = 4
		end
		
		if abilityIndex then
			AbilityController.TryActivateAbility(abilityIndex)
		end
	end)
end

function AbilityController.TryActivateAbility(index)
	local playerData = _G.AetherfallPlayerData
	if not playerData or not playerData.Class then return end
	
	local abilities = AbilityData.GetAbilitiesByClass(playerData.Class)
	local ability = abilities[index]
	
	if not ability then return end
	
	-- Check cooldown
	if cooldowns[ability.Id] and os.clock() < cooldowns[ability.Id] then
		return
	end
	
	-- Send to server
	Remotes.RemoteEvents.ActivateAbility:FireServer(ability.Id)
	
	-- Start cooldown on client (prediction)
	cooldowns[ability.Id] = os.clock() + ability.Cooldown
	
	print("[AbilityController] Activated:", ability.Name)
end

-- Future: Cooldown UI display
function AbilityController.GetCooldown(abilityId)
	return cooldowns[abilityId]
end

AbilityController.Init()

return AbilityController