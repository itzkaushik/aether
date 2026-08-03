-- AbilityIcons.lua
-- Simple ability icon references (using Roblox asset IDs or text placeholders)
-- Version 1.0 - Created 2026-08-02

local AbilityIcons = {}

AbilityIcons.Icons = {
	-- Warrior
	["rage_slash"] = "rbxassetid://6031075939",      -- Sword icon
	["shield_bash"] = "rbxassetid://6031075939",     -- Shield icon
	["whirlwind"] = "rbxassetid://6031075939",       -- Whirlwind
	["battle_cry"] = "rbxassetid://6031075939",      -- Shout
	
	-- Mage
	["fireball"] = "rbxassetid://6031075939",        -- Fire
	["arcane_bolt"] = "rbxassetid://6031075939",     -- Magic
	["frost_nova"] = "rbxassetid://6031075939",      -- Ice
	
	-- Archer
	["multi_shot"] = "rbxassetid://6031075939",      -- Bow
	["piercing_arrow"] = "rbxassetid://6031075939",  -- Arrow
	["hunters_mark"] = "rbxassetid://6031075939",    -- Target
	["rain_of_arrows"] = "rbxassetid://6031075939",  -- Rain
	
	-- Rogue
	["shadow_strike"] = "rbxassetid://6031075939",   -- Dagger
	["poison_blade"] = "rbxassetid://6031075939",    -- Poison
}

function AbilityIcons.GetIcon(abilityId)
	return AbilityIcons.Icons[abilityId] or "rbxassetid://6031075939"
end

return AbilityIcons