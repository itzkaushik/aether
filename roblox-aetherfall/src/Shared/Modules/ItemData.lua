-- ItemData.lua
-- Shared module: Items & Equipment

local ItemData = {}

ItemData.Items = {
	-- Weapons
	["Iron Sword"] = {
		Name = "Iron Sword",
		Type = "Weapon",
		Rarity = "Common",
		Stats = { Strength = 8 },
		Price = 150,
		Icon = "rbxassetid://6031075939"
	},
	["Arcane Staff"] = {
		Name = "Arcane Staff",
		Type = "Weapon",
		Rarity = "Common",
		Stats = { Intelligence = 12 },
		Price = 180,
		Icon = "rbxassetid://6031075939"
	},
	["Oak Bow"] = {
		Name = "Oak Bow",
		Type = "Weapon",
		Rarity = "Common",
		Stats = { Agility = 10 },
		Price = 160,
		Icon = "rbxassetid://6031075939"
	},
	["Twin Daggers"] = {
		Name = "Twin Daggers",
		Type = "Weapon",
		Rarity = "Common",
		Stats = { Strength = 5, Agility = 8 },
		Price = 170,
		Icon = "rbxassetid://6031075939"
	},
	-- Armor
	["Leather Armor"] = {
		Name = "Leather Armor",
		Type = "Armor",
		Rarity = "Common",
		Stats = { Vitality = 10 },
		Price = 120,
		Icon = "rbxassetid://6031075939"
	},
	["Mage Robes"] = {
		Name = "Mage Robes",
		Type = "Armor",
		Rarity = "Common",
		Stats = { Intelligence = 8, Vitality = 6 },
		Price = 140,
		Icon = "rbxassetid://6031075939"
	},
	-- Consumables
	["Health Potion"] = {
		Name = "Health Potion",
		Type = "Consumable",
		Rarity = "Common",
		Stats = { Heal = 50 },
		Price = 40,
		Icon = "rbxassetid://6031075939"
	}
}

function ItemData.GetItem(itemName)
	return ItemData.Items[itemName]
end

function ItemData.GetItemsByType(itemType)
	local filtered = {}
	for name, item in pairs(ItemData.Items) do
		if item.Type == itemType then
			filtered[name] = item
		end
	end
	return filtered
end

return ItemData