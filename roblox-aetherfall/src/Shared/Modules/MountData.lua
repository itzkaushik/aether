-- MountData.lua
-- Shared module: Mount definitions

local MountData = {}

MountData.Mounts = {
	["Swift Stag"] = {
		Name = "Swift Stag",
		SpeedBoost = 1.4,
		Rarity = "Common",
		Price = 0, -- Quest reward
		UnlockLevel = 10,
		ModelName = "SwiftStag"
	},
	["Ember Wolf"] = {
		Name = "Ember Wolf",
		SpeedBoost = 1.55,
		Rarity = "Rare",
		Price = 500,
		UnlockLevel = 15,
		ModelName = "EmberWolf"
	},
	["Crystal Drake"] = {
		Name = "Crystal Drake",
		SpeedBoost = 1.75,
		Rarity = "Epic",
		Price = 1200,
		UnlockLevel = 25,
		ModelName = "CrystalDrake"
	}
}

function MountData.GetMount(name)
	return MountData.Mounts[name]
end

function MountData.GetAllMounts()
	local list = {}
	for name, data in pairs(MountData.Mounts) do
		table.insert(list, {Name = name, Data = data})
	end
	return list
end

return MountData