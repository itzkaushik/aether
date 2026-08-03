-- AbilitySlot.lua
-- Reusable ability slot component for the combat bar
-- Version 1.0 - Created 2026-08-02

local AbilitySlot = {}

function AbilitySlot.Create(index, abilityName, iconId)
	local slot = Instance.new("Frame")
	slot.Name = "AbilitySlot" .. index
	slot.Size = UDim2.new(0, 70, 0, 70)
	slot.BackgroundColor3 = Color3.fromRGB(40, 45, 60)
	slot.BorderSizePixel = 2
	slot.BorderColor3 = Color3.fromRGB(201, 162, 39)
	
	-- Icon (Placeholder for future generated icon)
	-- TODO: Replace with proper ability icons when generated
	-- Recommended size: 64x64 or 128x128
	local icon = Instance.new("ImageLabel")
	icon.Name = "Icon"
	icon.Size = UDim2.new(0.8, 0, 0.8, 0)
	icon.Position = UDim2.new(0.1, 0, 0.1, 0)
	icon.BackgroundTransparency = 1
	icon.Image = iconId or "rbxassetid://6031075939" -- Placeholder
	icon.Parent = slot
	
	-- Cooldown overlay
	local cooldown = Instance.new("Frame")
	cooldown.Name = "Cooldown"
	cooldown.Size = UDim2.new(1, 0, 0, 0)
	cooldown.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	cooldown.BackgroundTransparency = 0.4
	cooldown.BorderSizePixel = 0
	cooldown.ZIndex = 2
	cooldown.Parent = slot
	
	-- Cooldown Text
	local cooldownText = Instance.new("TextLabel")
	cooldownText.Name = "CooldownText"
	cooldownText.Size = UDim2.new(1, 0, 0.5, 0)
	cooldownText.Position = UDim2.new(0, 0, 0.25, 0)
	cooldownText.Text = ""
	cooldownText.TextColor3 = Color3.fromRGB(255, 255, 255)
	cooldownText.Font = Enum.Font.GothamBold
	cooldownText.TextSize = 16
	cooldownText.BackgroundTransparency = 1
	cooldownText.ZIndex = 3
	cooldownText.Parent = slot
	
	-- Label
	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, 0, 0.25, 0)
	label.Position = UDim2.new(0, 0, 0.75, 0)
	label.Text = abilityName or ("Ability " .. index)
	label.TextColor3 = Color3.fromRGB(237, 227, 200)
	label.Font = Enum.Font.GothamBold
	label.TextSize = 12
	label.BackgroundTransparency = 1
	label.Parent = slot
	
	-- Keybind Label (1, 2, 3, 4)
	local keyLabel = Instance.new("TextLabel")
	keyLabel.Name = "KeyLabel"
	keyLabel.Size = UDim2.new(0.3, 0, 0.25, 0)
	keyLabel.Position = UDim2.new(0.05, 0, 0.05, 0)
	keyLabel.Text = tostring(index)
	keyLabel.TextColor3 = Color3.fromRGB(255, 220, 150)
	keyLabel.Font = Enum.Font.GothamBold
	keyLabel.TextSize = 14
	keyLabel.BackgroundTransparency = 1
	keyLabel.Parent = slot
	
	return {
		Slot = slot,
		SetCooldown = function(timeLeft)
			if timeLeft > 0 then
				cooldown.Size = UDim2.new(1, 0, timeLeft / 5, 0) -- Assume max cooldown ~5s
				cooldownText.Text = string.format("%.1f", timeLeft)
			else
				cooldown.Size = UDim2.new(1, 0, 0, 0)
				cooldownText.Text = ""
			end
		end
	}
end

return AbilitySlot