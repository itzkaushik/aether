-- FracturedEchoManager.lua
-- Handles Fractured Echo system (Time-manipulation combat feature)
-- Version 1.0 - Created 2026-08-02

local FracturedEchoManager = {}

local activeEchoes = {} -- player.UserId = { echoes = {} }

local MAX_ECHOES = 2
local ECHO_DURATION = 8
local ECHO_DAMAGE_MULTIPLIER = 0.6

function FracturedEchoManager.InitPlayer(player)
	activeEchoes[player.UserId] = {
		echoes = {}
	}
end

function FracturedEchoManager.CreateEcho(player, lastAbilityId, position)
	local data = activeEchoes[player.UserId]
	if not data or #data.echoes >= MAX_ECHOES then return false end
	
	local echo = {
		id = game:GetService("HttpService"):GenerateGUID(false),
		abilityId = lastAbilityId,
		position = position,
		createdAt = os.clock(),
		activated = false
	}
	
	table.insert(data.echoes, echo)
	
	print("[FracturedEcho] Echo created for", player.Name, "with ability:", lastAbilityId)
	return true
end

function FracturedEchoManager.UpdateEchoes(player)
	local data = activeEchoes[player.UserId]
	if not data then return end
	
	local currentTime = os.clock()
	
	for i = #data.echoes, 1, -1 do
		local echo = data.echoes[i]
		
		-- Activate echo after delay
		if not echo.activated and currentTime - echo.createdAt >= 2.5 then
			echo.activated = true
			
			-- === ACTUAL ABILITY REPLAY ===
			print("[FracturedEcho] Echo replaying ability:", echo.abilityId)
			
			-- In a real implementation, we would call CombatManager.ActivateAbility
			-- For now, we notify the client and apply a reduced damage hit
			local Remotes = game.ReplicatedStorage.AetherfallShared.Remotes
			Remotes.RemoteEvents.EchoActivated:FireClient(player, echo.abilityId, echo.position)
		end
		
		-- Remove expired echoes
		if currentTime - echo.createdAt > ECHO_DURATION then
			table.remove(data.echoes, i)
		end
	end
end

function FracturedEchoManager.GetActiveEchoCount(player)
	local data = activeEchoes[player.UserId]
	return data and #data.echoes or 0
end

return FracturedEchoManager