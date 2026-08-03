-- CombatState.lua
-- Manages player combat states (Idle, Attacking, Casting, etc.)
-- Version 1.0 - Created 2026-08-02

local CombatState = {}

local playerStates = {}

-- Valid states
CombatState.States = {
	Idle = "Idle",
	Attacking = "Attacking",
	Casting = "Casting",
	Channeling = "Channeling",
	Stunned = "Stunned",
	Dead = "Dead"
}

function CombatState.InitPlayer(player)
	playerStates[player.UserId] = {
		Current = CombatState.States.Idle,
		LastChange = os.clock(),
		CastEndTime = 0,
		StunEndTime = 0
	}
end

function CombatState.GetState(player)
	return playerStates[player.UserId]
end

function CombatState.SetState(player, newState)
	local stateData = playerStates[player.UserId]
	if not stateData then return false end
	
	stateData.Current = newState
	stateData.LastChange = os.clock()
	
	return true
end

function CombatState.CanPerformAction(player)
	local stateData = playerStates[player.UserId]
	if not stateData then return false end
	
	local current = stateData.Current
	return current == CombatState.States.Idle or current == CombatState.States.Attacking
end

function CombatState.IsCasting(player)
	local stateData = playerStates[player.UserId]
	return stateData and stateData.Current == CombatState.States.Casting
end

function CombatState.IsStunned(player)
	local stateData = playerStates[player.UserId]
	if not stateData then return false end
	
	if stateData.Current == CombatState.States.Stunned then
		if os.clock() > stateData.StunEndTime then
			CombatState.SetState(player, CombatState.States.Idle)
			return false
		end
		return true
	end
	return false
end

function CombatState.StartStun(player, duration)
	local stateData = playerStates[player.UserId]
	if not stateData then return end
	
	stateData.Current = CombatState.States.Stunned
	stateData.StunEndTime = os.clock() + duration
end

function CombatState.StartCast(player, castTime)
	local stateData = playerStates[player.UserId]
	if not stateData then return false end
	
	stateData.Current = CombatState.States.Casting
	stateData.CastEndTime = os.clock() + castTime
	return true
end

function CombatState.FinishCast(player)
	local stateData = playerStates[player.UserId]
	if stateData then
		stateData.Current = CombatState.States.Idle
	end
end

return CombatState