-- DodgeCooldown.lua
-- Reusable Dodge cooldown indicator
-- Version 1.0 - Created 2026-08-02

local DodgeCooldown = {}

function DodgeCooldown.Create(parent)
	local frame = Instance.new("Frame")
	frame.Name = "DodgeCooldown"
	frame.Size = UDim2.new(0, 60, 0, 60)
	frame.Position = UDim2.new(0.02, 0, 0.82, 0)
	frame.BackgroundColor3 = Color3.fromRGB(40, 60, 80)
	frame.BorderSizePixel = 2
	frame.BorderColor3 = Color3.fromRGB(100, 180, 255)
	frame.Parent = parent
	
	local icon = Instance.new("TextLabel")
	icon.Size = UDim2.new(1, 0, 1, 0)
	icon.Text = "DODGE\n(E)"
	icon.TextColor3 = Color3.fromRGB(150, 200, 255)
	icon.Font = Enum.Font.GothamBold
	icon.TextSize = 14
	icon.BackgroundTransparency = 1
	icon.Parent = frame
	
	local cooldown = Instance.new("Frame")
	cooldown.Name = "Cooldown"
	cooldown.Size = UDim2.new(1, 0, 0, 0)
	cooldown.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	cooldown.BackgroundTransparency = 0.5
	cooldown.BorderSizePixel = 0
	cooldown.ZIndex = 2
	cooldown.Parent = frame
	
	return {
		Frame = frame,
		StartCooldown = function(duration)
			cooldown.Size = UDim2.new(1, 0, 1, 0)
			
			local tween = game:GetService("TweenService"):Create(cooldown, 
				TweenInfo.new(duration, Enum.EasingStyle.Linear), 
				{Size = UDim2.new(1, 0, 0, 0)})
			tween:Play()
		end
	}
end

return DodgeCooldown