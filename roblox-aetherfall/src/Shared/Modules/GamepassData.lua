-- GamepassData.lua
-- Monetization definitions

local GamepassData = {}

GamepassData.Gamepasses = {
	["VIP"] = {
		Name = "VIP",
		Id = 123456789, -- Replace with actual Roblox Gamepass ID
		Benefits = {"Double XP", "VIP Chat Tag", "+50% Gold"},
		Price = 199
	},
	["DoubleXP"] = {
		Name = "Double XP",
		Id = 987654321,
		Benefits = {"Permanent 2x Experience"},
		Price = 299
	},
	["ExtraSlots"] = {
		Name = "Extra Inventory Slots",
		Id = 456789123,
		Benefits = {"+10 Inventory Slots"},
		Price = 149
	},
	["CrystalDrake"] = {
		Name = "Crystal Drake Mount",
		Id = 789123456,
		Benefits = {"Unlock Crystal Drake Mount"},
		Price = 399
	}
}

return GamepassData