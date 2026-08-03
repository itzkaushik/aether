-- EconomyManager.server.lua
-- Shop, transactions, inventory management

local EconomyManager = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")

local Shared = ReplicatedStorage:WaitForChild("AetherfallShared")
local DataManager = require(script.Parent.DataManager)
local ItemData = require(Shared.Modules.ItemData)

local Remotes = Shared.Remotes

function EconomyManager.Init()
	print("[EconomyManager] Initialized.")
	
	Remotes.RemoteFunctions.PurchaseItem.OnServerInvoke = function(player, itemName)
		return EconomyManager.PurchaseItem(player, itemName)
	end
	
	Remotes.RemoteFunctions.EquipItem.OnServerInvoke = function(player, itemName)
		return EconomyManager.EquipItem(player, itemName)
	end
end

function EconomyManager.PurchaseItem(player, itemName)
	local data = DataManager.GetPlayerData(player)
	if not data then return false, "No data" end
	
	local item = ItemData.GetItem(itemName)
	if not item then return false, "Item not found" end
	
	if data.Gold < item.Price then
		return false, "Not enough gold"
	end
	
	-- Remove gold
	data.Gold -= item.Price
	
	-- Add item to inventory
	table.insert(data.Inventory, itemName)
	
	Remotes.RemoteEvents.UpdatePlayerData:FireClient(player, data)
	
	return true, "Purchase successful"
end

function EconomyManager.EquipItem(player, itemName)
	local data = DataManager.GetPlayerData(player)
	if not data then return false end
	
	local item = ItemData.GetItem(itemName)
	if not item then return false end
	
	local slot = item.Type == "Weapon" and "Weapon" or "Armor"
	
	-- Unequip previous item (optional)
	if data.Equipment[slot] then
		table.insert(data.Inventory, data.Equipment[slot])
	end
	
	data.Equipment[slot] = itemName
	
	-- Remove from inventory
	for i, invItem in ipairs(data.Inventory) do
		if invItem == itemName then
			table.remove(data.Inventory, i)
			break
		end
	end
	
	Remotes.RemoteEvents.UpdatePlayerData:FireClient(player, data)
	return true
end

return EconomyManager