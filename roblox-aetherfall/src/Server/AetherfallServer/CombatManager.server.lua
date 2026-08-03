-- CombatManager.server.lua
-- Handles combat, damage, enemies, abilities
-- Updated: 2026-08-02 - Integrated Advanced Combat System

local CombatManager = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local Shared = ReplicatedStorage:WaitForChild("AetherfallShared")
local DataManager = require(script.Parent.DataManager)
local AbilityData = require(Shared.Modules.AbilityData)
local ResourceManager = require(Shared.Modules.ResourceManager)
local CombatState = require(Shared.Modules.CombatState)
local StatusEffectManager = require(Shared.Modules.StatusEffectManager)
local VFXManager = require(Shared.Modules.VFXManager)
local AnimationManager = require(Shared.Modules.AnimationManager)
local ComboManager = require(Shared.Modules.ComboManager)
local CritManager = require(Shared.Modules.CritManager)
local UltimateManager = require(Shared.Modules.UltimateManager)
local DodgeBlockManager = require(Shared.Modules.DodgeBlockManager)
local SynergyManager = require(Shared.Modules.SynergyManager)
local CombatEnhancementManager = require(Shared.Modules.CombatEnhancementManager)
local ItemData = require(Shared.Modules.ItemData)

local Remotes = Shared.Remotes

function CombatManager.Init()
	print("[CombatManager] Initialized (Advanced Combat System v1.0).")
	
	-- Handle basic combat hits
	Remotes.RemoteEvents.CombatHit.OnServerEvent:Connect(function(player, target, damage)
		CombatManager.DealDamage(player, target, damage)
	end)
	
	-- Handle ability activation requests from client
	Remotes.RemoteEvents.ActivateAbility.OnServerEvent:Connect(function(player, abilityId, target)
		CombatManager.ActivateAbility(player, abilityId, target)
	end)
	
	-- Handle Dodge requests
	Remotes.RemoteEvents.RequestDodge.OnServerEvent:Connect(function(player)
		local success = DodgeBlockManager.PerformDodge(player)
		if success then
			print("[Combat] Dodge performed by", player.Name)
			-- Future: Apply brief invulnerability
		end
	end)
end

function CombatManager.DealDamage(attacker, target, baseDamage)
	if not target or not target.Parent then return end
	
	local humanoid = target:FindFirstChild("Humanoid")
	if not humanoid or humanoid.Health <= 0 then return end
	
	-- Calculate damage
	local playerData = DataManager.GetPlayerData(attacker)
	local finalDamage = baseDamage
	
	if playerData then
		finalDamage = math.floor(baseDamage * (1 + (playerData.Level * 0.05)))
		
		-- Add stat bonus
		if playerData.Stats.Strength then
			finalDamage += math.floor(playerData.Stats.Strength * 0.3)
		end
	end
	
	humanoid:TakeDamage(finalDamage)
	
	-- Send damage number to client
	local Remotes = Shared.Remotes
	Remotes.RemoteEvents.ShowDamageNumber:FireClient(attacker, target, finalDamage, false)
	
	-- Warrior Rage Generation
	local attackerData = DataManager.GetPlayerData(attacker)
	if attackerData and attackerData.Class == "Warrior" then
		local resources = ResourceManager.GetResources(attacker)
		if resources and resources.Type == "Rage" then
			ResourceManager.Gain(attacker, 8) -- Rage on hit
		end
	end
	
	-- === CENTRAL ENHANCEMENT LAYER ===
	local enhancedDamage, isCrit = CombatEnhancementManager.ModifyDamage(attacker, finalDamage, abilityId or "basic_attack", target)
	finalDamage = enhancedDamage
	
	-- Send damage number with crit info
	Remotes.RemoteEvents.ShowDamageNumber:FireClient(attacker, target, finalDamage, isCrit)
	
	-- Track ability usage for unique systems
	if abilityId then
		CombatEnhancementManager.OnAbilityUsed(attacker, abilityId)
	else
		CombatEnhancementManager.OnBasicAttack(attacker)
	end
	
	-- Give XP for kill if enemy dies
	if humanoid.Health <= 0 then
		DataManager.AddXP(attacker, 35)
		DataManager.AddGold(attacker, 15)
		ComboManager.ResetCombo(attacker)
	end
end

-- NEW: Advanced Ability Activation
function CombatManager.ActivateAbility(player, abilityId, target)
	local ability = AbilityData.GetAbility(abilityId)
	if not ability then
		warn("[CombatManager] Ability not found:", abilityId)
		return
	end
	
	local playerData = DataManager.GetPlayerData(player)
	if not playerData or playerData.Class ~= ability.Class then
		return
	end
	
	-- Check state
	if not CombatState.CanPerformAction(player) or CombatState.IsStunned(player) then
		return
	end
	
	-- Check resources
	local resources = ResourceManager.GetResources(player)
	if not resources then return end
	
	local cost = ability.ResourceCost
	if cost and not ResourceManager.CanSpend(player, cost.Amount) then
		return
	end
	
	-- Handle cast time
	if ability.Type == "Cast" and ability.CastTime then
		CombatState.StartCast(player, ability.CastTime)
		
		task.delay(ability.CastTime, function()
			if CombatState.IsCasting(player) then
				CombatManager.ExecuteAbility(player, ability, target)
			end
		end)
	else
		-- Instant ability
		CombatManager.ExecuteAbility(player, ability, target)
	end
end

function CombatManager.ExecuteAbility(player, ability, target)
	-- Deduct resource
	local cost = ability.ResourceCost
	if cost then
		ResourceManager.Spend(player, cost.Amount)
	end
	
	-- Apply damage
	if ability.Damage then
		local baseDamage = ability.Damage.Base
		local playerData = DataManager.GetPlayerData(player)
		
		if playerData then
			local stat = ability.Damage.Scaling and next(ability.Damage.Scaling) or "Strength"
			local statValue = playerData.Stats[stat] or 5
			baseDamage = baseDamage + (statValue * (ability.Damage.Scaling[stat] or 1))
		end
		
		if target and target.Parent then
			CombatManager.DealDamage(player, target, baseDamage)
		end
	end
	
	-- Apply status effects
	if ability.StatusEffects then
		for _, effect in ipairs(ability.StatusEffects) do
			if target and target.Parent then
				local targetPlayer = Players:GetPlayerFromCharacter(target.Parent)
				if targetPlayer then
					StatusEffectManager.ApplyEffect(targetPlayer, effect, 4, 1)
				end
			end
		end
	end
	
	-- Play ability animation (if available)
	if ability.Animation then
		local character = player.Character
		if character then
			local humanoid = character:FindFirstChild("Humanoid")
			if humanoid then
				AnimationManager.PlayAnimation(humanoid, ability.Animation)
			end
		end
	end
	
	-- Play VFX
	if ability.VFX then
		VFXManager.PlayProjectile(player.Character.HumanoidRootPart.Position, target and target.Position or player.Character.HumanoidRootPart.Position, ability.VFX)
	end
	
	-- Set cooldown (handled client-side for now)
	CombatState.SetState(player, CombatState.States.Idle)
	
	print("[CombatManager] Executed ability:", ability.Name, "by", player.Name)
end

-- Spawn simple enemy helper (used in map creation)
function CombatManager.SpawnEnemy(position, name, health, damage)
	local enemy = Instance.new("Part")
	enemy.Name = name
	enemy.Size = Vector3.new(4, 6, 4)
	enemy.Position = position
	enemy.Anchored = false
	enemy.CanCollide = true
	enemy.BrickColor = BrickColor.new("Really red")
	enemy.Material = Enum.Material.SmoothPlastic
	
	local humanoid = Instance.new("Humanoid")
	humanoid.Parent = enemy
	humanoid.MaxHealth = health
	humanoid.Health = health
	
	-- Simple AI script
	local aiScript = Instance.new("Script")
	aiScript.Name = "EnemyAI"
	aiScript.Source = [[
		local humanoid = script.Parent.Humanoid
		local part = script.Parent
		
		local function findTarget()
			local closest = nil
			local dist = 40
			
			for _, plr in pairs(game.Players:GetPlayers()) do
				if plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
					local d = (plr.Character.HumanoidRootPart.Position - part.Position).Magnitude
					if d < dist then
						dist = d
						closest = plr.Character
					end
				end
			end
			return closest
		end
		
		while true do
			task.wait(1)
			local target = findTarget()
			if target and target:FindFirstChild("HumanoidRootPart") then
				local dir = (target.HumanoidRootPart.Position - part.Position).Unit
				part.CFrame = CFrame.new(part.Position, part.Position + dir)
				
				if (part.Position - target.HumanoidRootPart.Position).Magnitude < 6 then
					target.Humanoid:TakeDamage(]] .. damage .. [[)
				end
			end
		end
	]]
	aiScript.Parent = enemy
	
	enemy.Parent = workspace
	
	return enemy
end

return CombatManager