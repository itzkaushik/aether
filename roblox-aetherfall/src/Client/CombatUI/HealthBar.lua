-- HealthBar.lua
-- Reusable Health Bar component
-- Version 1.0 - Created 2026-08-02

local HealthBar = {}

function HealthBar.Create(parent)
	local frame = Instance.new("Frame")
	frame.Name = "HealthBar"
	frame.Size = UDim2.new(0, 200, 0, 20)
	frame.Position = UDim2.new(0.02, 0, 0.85, 0)
	frame.BackgroundColor3 = Color3.fromRGB(60, 20, 20)
	frame.BorderSizePixel = 2
	frame.BorderColor3 = Color3.fromRGB(200, 50, 50)
	frame.Parent = parent
	
	local fill = Instance.new("Frame")
	fill.Name = "Fill"
	fill.Size = UDim2.new(1, 0, 1, 0)
	fill.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
	fill.BorderSizePixel = 0
	fill.Parent = frame
	
	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, 0, 1, 0)
	label.Text = "HP"
	label.TextColor3 = Color3.fromRGB(255, 200, 200)
	label.Font = Enum.Font.GothamBold
	label.TextSize = 12
	label.BackgroundTransparency = 1
	label.Parent = frame
	
	return {
		Frame = frame,
		Update = function(current, max)
			fill.Size = UDim2.new(current / max, 0, 1, 0)
		end
	}
end

return HealthBar