-- CombatClient.client.lua
-- Client-side combat handling, attack inputs, animations
-- Updated: 2026-08-02 - Integrated with Advanced Combat System

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local character = player.Character or player.CharacterAdded:Wait()

local Shared = ReplicatedStorage:WaitForChild("AetherfallShared")
local Remotes = Shared:WaitForChild("Remotes")
local RemoteEvents = Remotes:WaitForChild("RemoteEvents")

local CombatClient = {}

local attackCooldown = 0.8
local lastAttack = 0

-- Enhanced Attack function
function CombatClient.Attack(targetPart)
	if tick() - lastAttack < attackCooldown then return end
	lastAttack = tick()
	
	if not targetPart or not targetPart.Parent then return end
	
	-- Check if target has Humanoid
	local humanoid = targetPart.Parent:FindFirstChild("Humanoid")
	if not humanoid or humanoid.Health <= 0 then return end
	
	-- Send hit to server
	local baseDamage = 12
	RemoteEvents.CombatHit:FireServer(targetPart.Parent, baseDamage)
	
	print("[CombatClient] Basic Attack on:", targetPart.Parent.Name)
end

-- Input for attacking (Left Click)
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then return end
	
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		local mouse = player:GetMouse()
		local target = mouse.Target
		
		if target and target.Parent:FindFirstChild("Humanoid") then
			CombatClient.Attack(target)
		end
	end
end)

return CombatClient