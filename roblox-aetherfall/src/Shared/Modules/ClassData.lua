-- ClassData.lua
-- Shared Module: Class definitions

local ClassData = {}

ClassData.Classes = {
	Warrior = {
		Name = "Warrior",
		Description = "A mighty tank who excels in melee combat.",
		BaseStats = { Strength = 12, Agility = 6, Intelligence = 4, Vitality = 14 },
		StartingWeapon = "Iron Sword",
		Abilities = { "Rage Slash", "Shield Bash" },
		Color = Color3.fromRGB(139, 69, 19)
	},
	Mage = {
		Name = "Mage",
		Description = "Master of arcane magic and fireballs.",
		BaseStats = { Strength = 4, Agility = 8, Intelligence = 16, Vitality = 8 },
		StartingWeapon = "Arcane Staff",
		Abilities = { "Fireball", "Arcane Bolt" },
		Color = Color3.fromRGB(75, 0, 130)
	},
	Archer = {
		Name = "Archer",
		Description = "Swift ranged fighter with deadly accuracy.",
		BaseStats = { Strength = 8, Agility = 14, Intelligence = 6, Vitality = 10 },
		StartingWeapon = "Oak Bow",
		Abilities = { "Multi-Shot", "Piercing Arrow" },
		Color = Color3.fromRGB(34, 139, 34)
	},
	Rogue = {
		Name = "Rogue",
		Description = "Stealthy assassin specializing in burst damage.",
		BaseStats = { Strength = 10, Agility = 16, Intelligence = 8, Vitality = 7 },
		StartingWeapon = "Twin Daggers",
		Abilities = { "Shadow Strike", "Poison Blade" },
		Color = Color3.fromRGB(105, 105, 105)
	}
}

function ClassData.GetClass(className)
	return ClassData.Classes[className]
end

function ClassData.GetAllClasses()
	local list = {}
	for name, data in pairs(ClassData.Classes) do
		table.insert(list, {Name = name, Data = data})
	end
	return list
end

return ClassData