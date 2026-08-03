-- TalentData.lua
-- Talent Tree definitions for all classes
-- Version 1.0 - Created 2026-08-02

local TalentData = {}

TalentData.Trees = {
	["Mage"] = {
		Name = "Mage Talent Tree",
		Paths = {
			["Pyromancer"] = {
				Talents = {
					{ Id = "blazing_fury", Name = "Blazing Fury", Tier = 1, PointsRequired = 1, Effect = "+10% Fire Damage" },
					{ Id = "hot_streak", Name = "Hot Streak", Tier = 1, PointsRequired = 2, Effect = "15% chance to reset Fireball cooldown on crit" },
					{ Id = "inferno", Name = "Inferno", Tier = 2, PointsRequired = 3, Effect = "Fireball leaves burning ground" },
					{ Id = "pyroclasm", Name = "Pyroclasm", Tier = 2, PointsRequired = 4, Effect = "Every 3rd Fireball deals 50% more damage" },
					{ Id = "meteor_shower", Name = "Meteor Shower", Tier = 3, PointsRequired = 5, Effect = "Ultimate: Call down multiple meteors" }
				}
			},
			["Arcanist"] = {
				Talents = {
					{ Id = "arcane_mastery", Name = "Arcane Mastery", Tier = 1, PointsRequired = 1, Effect = "+8% Crit Chance" },
					{ Id = "echo_blast", Name = "Echo Blast", Tier = 2, PointsRequired = 3, Effect = "Arcane Bolt has 25% chance to fire twice" },
					{ Id = "reality_tear", Name = "Reality Tear", Tier = 3, PointsRequired = 5, Effect = "Ultimate: Create a damaging rift" }
				}
			}
		}
	},
	["Warrior"] = {
		Name = "Warrior Talent Tree",
		Paths = {
			["Berserker"] = {
				Talents = {
					{ Id = "bloodlust", Name = "Bloodlust", Tier = 1, PointsRequired = 1, Effect = "+5 Rage on hit" },
					{ Id = "rampage", Name = "Rampage", Tier = 2, PointsRequired = 3, Effect = "Whirlwind hits more targets" },
					{ Id = "unstoppable", Name = "Unstoppable", Tier = 3, PointsRequired = 5, Effect = "Ultimate: Become immune to CC for 8s" }
				}
			}
		}
	},
	["Archer"] = {
		Name = "Archer Talent Tree",
		Paths = {
			["Sharpshooter"] = {
				Talents = {
					{ Id = "deadeye", Name = "Deadeye", Tier = 1, PointsRequired = 1, Effect = "+10% Crit Damage" },
					{ Id = "piercing_focus", Name = "Piercing Focus", Tier = 2, PointsRequired = 3, Effect = "Piercing Arrow ignores 30% armor" },
					{ Id = "rain_master", Name = "Rain Master", Tier = 3, PointsRequired = 5, Effect = "Rain of Arrows lasts longer" }
				}
			}
		}
	},
	["Rogue"] = {
		Name = "Rogue Talent Tree",
		Paths = {
			["Assassin"] = {
				Talents = {
					{ Id = "lethal_poison", Name = "Lethal Poison", Tier = 1, PointsRequired = 1, Effect = "Poison deals 20% more damage" },
					{ Id = "shadow_mastery", Name = "Shadow Mastery", Tier = 2, PointsRequired = 3, Effect = "Shadow Strike has higher crit chance" },
					{ Id = "vanish_master", Name = "Vanish Master", Tier = 3, PointsRequired = 5, Effect = "Vanish lasts longer and grants speed" }
				}
			}
		}
	}
}

function TalentData.GetTree(className)
	return TalentData.Trees[className]
end

return TalentData