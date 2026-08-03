-- AbilityData.lua
-- Complete ability database for Aetherfall
-- Version 1.0 - Created 2026-08-02

local AbilityData = {}

AbilityData.Abilities = {
	-- WARRIOR
	["rage_slash"] = {
		Id = "rage_slash",
		Name = "Rage Slash",
		Class = "Warrior",
		Type = "Instant",
		ResourceCost = { Type = "Rage", Amount = 20 },
		Cooldown = 3.0,
		Damage = { Base = 28, Scaling = { Strength = 1.2 } },
		Range = 8,
		StatusEffects = {},
		VFX = "SlashTrail",
		Animation = "RageSlash",
		Description = "A powerful melee strike fueled by rage."
	},
	
	["shield_bash"] = {
		Id = "shield_bash",
		Name = "Shield Bash",
		Class = "Warrior",
		Type = "Instant",
		ResourceCost = { Type = "Rage", Amount = 15 },
		Cooldown = 6.0,
		Damage = { Base = 18, Scaling = { Strength = 0.8 } },
		Range = 6,
		StatusEffects = { "Stun" },
		VFX = "ShieldImpact",
		Animation = "ShieldBash",
		Description = "Bash with your shield, stunning the target."
	},
	
	-- MAGE
	["fireball"] = {
		Id = "fireball",
		Name = "Fireball",
		Class = "Mage",
		Type = "Cast",
		ResourceCost = { Type = "Mana", Amount = 35 },
		Cooldown = 4.5,
		CastTime = 1.2,
		Damage = { Base = 45, Scaling = { Intelligence = 1.8 } },
		Range = 40,
		StatusEffects = { "Burn" },
		VFX = "FireballProjectile",
		Animation = "Cast_Fireball",
		Description = "Hurl a ball of fire that burns the target."
	},
	
	["arcane_bolt"] = {
		Id = "arcane_bolt",
		Name = "Arcane Bolt",
		Class = "Mage",
		Type = "Instant",
		ResourceCost = { Type = "Mana", Amount = 20 },
		Cooldown = 2.0,
		Damage = { Base = 22, Scaling = { Intelligence = 1.0 } },
		Range = 45,
		StatusEffects = {},
		VFX = "ArcaneBolt",
		Animation = "Cast_Arcane",
		Description = "Launch a fast arcane projectile."
	},
	
	-- ARCHER
	["multi_shot"] = {
		Id = "multi_shot",
		Name = "Multi-Shot",
		Class = "Archer",
		Type = "Instant",
		ResourceCost = { Type = "Focus", Amount = 25 },
		Cooldown = 5.0,
		Damage = { Base = 18, Scaling = { Agility = 0.9 } },
		Range = 35,
		StatusEffects = {},
		VFX = "ArrowTrail",
		Animation = "MultiShot",
		Description = "Fire three arrows at once."
	},
	
	-- ROGUE
	["shadow_strike"] = {
		Id = "shadow_strike",
		Name = "Shadow Strike",
		Class = "Rogue",
		Type = "Instant",
		ResourceCost = { Type = "Energy", Amount = 25 },
		Cooldown = 4.0,
		Damage = { Base = 38, Scaling = { Agility = 1.5 } },
		Range = 8,
		StatusEffects = {},
		VFX = "ShadowTrail",
		Animation = "ShadowStrike",
		Description = "Strike from the shadows for high damage."
	},
	
	["poison_blade"] = {
		Id = "poison_blade",
		Name = "Poison Blade",
		Class = "Rogue",
		Type = "Instant",
		ResourceCost = { Type = "Energy", Amount = 20 },
		Cooldown = 6.0,
		Damage = { Base = 15, Scaling = { Agility = 0.8 } },
		Range = 6,
		StatusEffects = { "Poison" },
		VFX = "PoisonCloud",
		Animation = "PoisonBlade",
		Description = "Coat your blade in poison."
	},
	
	["vanish"] = {
		Id = "vanish",
		Name = "Vanish",
		Class = "Rogue",
		Type = "Instant",
		ResourceCost = { Type = "Energy", Amount = 35 },
		Cooldown = 12.0,
		Damage = { Base = 0, Scaling = {} },
		Range = 0,
		StatusEffects = {},
		VFX = "Vanish",
		Animation = "Vanish",
		Description = "Become invisible briefly."
	},
	
	["fan_of_knives"] = {
		Id = "fan_of_knives",
		Name = "Fan of Knives",
		Class = "Rogue",
		Type = "Instant",
		ResourceCost = { Type = "Energy", Amount = 40 },
		Cooldown = 10.0,
		Damage = { Base = 22, Scaling = { Agility = 0.9 } },
		Range = 10,
		StatusEffects = {},
		VFX = "FanOfKnives",
		Animation = "FanOfKnives",
		Description = "Throw knives in a cone."
	},
	
	-- ARCHER Additional
	["piercing_arrow"] = {
		Id = "piercing_arrow",
		Name = "Piercing Arrow",
		Class = "Archer",
		Type = "Cast",
		ResourceCost = { Type = "Focus", Amount = 30 },
		Cooldown = 7.0,
		CastTime = 0.8,
		Damage = { Base = 52, Scaling = { Agility = 1.6 } },
		Range = 50,
		StatusEffects = {},
		VFX = "PiercingArrow",
		Animation = "PiercingArrow",
		Description = "Fire a powerful piercing arrow."
	},
	
	["hunters_mark"] = {
		Id = "hunters_mark",
		Name = "Hunter's Mark",
		Class = "Archer",
		Type = "Instant",
		ResourceCost = { Type = "Focus", Amount = 15 },
		Cooldown = 10.0,
		Damage = { Base = 0, Scaling = {} },
		Range = 40,
		StatusEffects = {},
		VFX = "HuntersMark",
		Animation = "HuntersMark",
		Description = "Mark a target for increased damage."
	},
	
	["rain_of_arrows"] = {
		Id = "rain_of_arrows",
		Name = "Rain of Arrows",
		Class = "Archer",
		Type = "Channel",
		ResourceCost = { Type = "Focus", Amount = 45 },
		Cooldown = 14.0,
		Damage = { Base = 10, Scaling = { Agility = 0.6 } },
		Range = 25,
		StatusEffects = {},
		VFX = "RainOfArrows",
		Animation = "RainOfArrows",
		Description = "Call down a rain of arrows in an area."
	},
	
	-- MAGE Additional
	["frost_nova"] = {
		Id = "frost_nova",
		Name = "Frost Nova",
		Class = "Mage",
		Type = "Instant",
		ResourceCost = { Type = "Mana", Amount = 40 },
		Cooldown = 8.0,
		Damage = { Base = 15, Scaling = { Intelligence = 0.9 } },
		Range = 12,
		StatusEffects = { "Slow", "Root" },
		VFX = "FrostNova",
		Animation = "FrostNova",
		Description = "Freeze nearby enemies."
	},
	
	-- WARRIOR Additional
	["whirlwind"] = {
		Id = "whirlwind",
		Name = "Whirlwind",
		Class = "Warrior",
		Type = "Channel",
		ResourceCost = { Type = "Rage", Amount = 40 },
		Cooldown = 15.0,
		Damage = { Base = 12, Scaling = { Strength = 0.7 } },
		Range = 10,
		StatusEffects = {},
		VFX = "Whirlwind",
		Animation = "Whirlwind",
		Description = "Spin and damage all nearby enemies."
	},
	
	["battle_cry"] = {
		Id = "battle_cry",
		Name = "Battle Cry",
		Class = "Warrior",
		Type = "Instant",
		ResourceCost = { Type = "Rage", Amount = 30 },
		Cooldown = 12.0,
		Damage = { Base = 0, Scaling = {} },
		Range = 0,
		StatusEffects = {},
		VFX = "BattleCry",
		Animation = "BattleCry",
		Description = "Boost nearby allies' damage."
	}
}

function AbilityData.GetAbility(abilityId)
	return AbilityData.Abilities[abilityId]
end

function AbilityData.GetAbilitiesByClass(className)
	local list = {}
	for id, ability in pairs(AbilityData.Abilities) do
		if ability.Class == className then
			table.insert(list, ability)
		end
	end
	return list
end

return AbilityData