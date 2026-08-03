-- CooldownText.lua
-- Shows numerical cooldown on ability slots
-- Version 1.0 - Created 2026-08-02

local CooldownText = {}

function CooldownText.Create(parent)
	local label = Instance.new("TextLabel")
	label.Name = "CooldownText"
	label.Size = UDim2.new(1, 0, 0.4, 0)
	label.Position = UDim2.new(0, 0, 0.3, 0)
	label.Text = ""
	label.TextColor3 = Color3.fromRGB(255, 255, 255)
	label.Font = Enum.Font.GothamBold
	label.TextSize = 18
	label.BackgroundTransparency = 1
	label.ZIndex = 3
	label.Parent = parent
	
	return {
		Label = label,
		Update = function(timeLeft)
			if timeLeft > 0 then
				label.Text = string.format("%.1f", timeLeft)
			else
				label.Text = ""
			end
		end
	}
end

return CooldownText