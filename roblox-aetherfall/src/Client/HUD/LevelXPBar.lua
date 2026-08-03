-- LevelXPBar.lua
-- Reusable Level + XP bar component
-- Version 1.0 - Created 2026-08-02

local LevelXPBar = {}

function LevelXPBar.Create(parent)
	local frame = Instance.new("Frame")
	frame.Name = "LevelXPBar"
	frame.Size = UDim2.new(0, 160, 0, 28)
	frame.Position = UDim2.new(0.5, -80, 0.02, 0)
	frame.BackgroundColor3 = Color3.fromRGB(30, 30, 40)
	frame.BorderSizePixel = 2
	frame.BorderColor3 = Color3.fromRGB(201, 162, 39)
	frame.Parent = parent
	
	local levelLabel = Instance.new("TextLabel")
	levelLabel.Name = "LevelLabel"
	levelLabel.Size = UDim2.new(0.3, 0, 1, 0)
	levelLabel.Text = "Lv.1"
	levelLabel.TextColor3 = Color3.fromRGB(255, 220, 150)
	levelLabel.Font = Enum.Font.GothamBold
	levelLabel.TextSize = 16
	levelLabel.BackgroundTransparency = 1
	levelLabel.Parent = frame
	
	local xpBar = Instance.new("Frame")
	xpBar.Name = "XPBar"
	xpBar.Size = UDim2.new(0.65, 0, 0.5, 0)
	xpBar.Position = UDim2.new(0.32, 0, 0.25, 0)
	xpBar.BackgroundColor3 = Color3.fromRGB(50, 50, 60)
	xpBar.BorderSizePixel = 1
	xpBar.Parent = frame
	
	local xpFill = Instance.new("Frame")
	xpFill.Name = "Fill"
	xpFill.Size = UDim2.new(0.5, 0, 1, 0)
	xpFill.BackgroundColor3 = Color3.fromRGB(100, 200, 255)
	xpFill.BorderSizePixel = 0
	xpFill.Parent = xpBar
	
	return {
		Frame = frame,
		Update = function(level, currentXP, maxXP)
			levelLabel.Text = "Lv." .. level
			xpFill.Size = UDim2.new(currentXP / maxXP, 0, 1, 0)
		end
	}
end

return LevelXPBar