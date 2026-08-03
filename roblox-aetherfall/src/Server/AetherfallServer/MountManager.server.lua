-- MountManager.server.lua
-- Handles mount unlocking, summoning, and speed boost

local MountManager = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Players = game:GetService("Players")

local Shared = ReplicatedStorage:WaitForChild("AetherfallShared")
local DataManager = require(script.Parent.DataManager)
local MountData = require(Shared.Modules.MountData)

local Remotes = Shared.Remotes

function MountManager.Init()
	print("[MountManager] Initialized.")
	
	Remotes.RemoteFunctions.PurchaseMount.OnServerInvoke = function(player, mountName)
		return MountManager.PurchaseMount(player, mountName)
	end
	
	Remotes.RemoteEvents.SummonMount.OnServerEvent:Connect(function(player, mountName)
		MountManager.SummonMount(player, mountName)
	end)
end

function MountManager.PurchaseMount(player, mountName)
	local data = DataManager.GetPlayerData(player)
	if not data then return false end
	
	local mount = MountData.GetMount(mountName)
	if not mount then return false end
	
	if data.Level < mount.UnlockLevel then
		return false, "Level too low"
	end
	
	if mount.Price > 0 and data.Gold < mount.Price then
		return false, "Not enough gold"
	end
	
	-- Deduct price
	if mount.Price > 0 then
		data.Gold -= mount.Price
	end
	
	if not data.MountsOwned then data.MountsOwned = {} end
	data.MountsOwned[mountName] = true
	
	Remotes.RemoteEvents.UpdatePlayerData:FireClient(player, data)
	return true
end

function MountManager.SummonMount(player, mountName)
	local data = DataManager.GetPlayerData(player)
	if not data or not data.MountsOwned or not data.MountsOwned[mountName] then return end
	
	local mountInfo = MountData.GetMount(mountName)
	if not mountInfo then return end
	
	local character = player.Character
	if not character then return end
	
	-- Remove existing mount
	local existing = character:FindFirstChild("ActiveMount")
	if existing then existing:Destroy() end
	
	-- Create mount model (placeholder)
	local mountPart = Instance.new("Part")
	mountPart.Name = "ActiveMount"
	mountPart.Size = Vector3.new(4, 3, 6)
	mountPart.Position = character.HumanoidRootPart.Position - Vector3.new(0, 3, 0)
	mountPart.Anchored = false
	mountPart.CanCollide = false
	mountPart.BrickColor = BrickColor.new("Bright green")
	mountPart.Parent = character
	
	-- Weld to character
	local weld = Instance.new("WeldConstraint")
	weld.Part0 = character.HumanoidRootPart
	weld.Part1 = mountPart
	weld.Parent = mountPart
	
	-- Apply speed boost
	local humanoid = character:FindFirstChild("Humanoid")
	if humanoid then
		humanoid.WalkSpeed = 16 * mountInfo.SpeedBoost
	end
	
	-- Auto-dismount after 30 seconds (demo)
	task.delay(30, function()
		if mountPart and mountPart.Parent then
			mountPart:Destroy()
			if humanoid then humanoid.WalkSpeed = 16 end
		end
	end)
	
	print("[MountManager]", player.Name, "summoned", mountName)
end

return MountManager