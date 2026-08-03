-- StatusEffectIcons.lua
-- Reusable status effect icon container
-- Version 1.0 - Created 2026-08-02

local StatusEffectIcons = {}

function StatusEffectIcons.Create(parent)
	local container = Instance.new("Frame")
	container.Name = "StatusEffects"
	container.Size = UDim2.new(0, 200, 0, 35)
	container.Position = UDim2.new(0.4, 0, 0.02, 0)
	container.BackgroundTransparency = 1
	container.Parent = parent
	
	return {
		Container = container,
		AddEffect = function(effectName, iconId)
			local icon = Instance.new("ImageLabel")
			icon.Name = effectName
			icon.Size = UDim2.new(0, 32, 0, 32)
			icon.Position = UDim2.new(0, #container:GetChildren() * 36, 0, 0)
			icon.BackgroundTransparency = 1
			icon.Image = iconId or "rbxassetid://6031075939" -- Placeholder
			icon.Parent = container
		end,
		RemoveEffect = function(effectName)
			local icon = container:FindFirstChild(effectName)
			if icon then icon:Destroy() end
		end
	}
end

return StatusEffectIcons