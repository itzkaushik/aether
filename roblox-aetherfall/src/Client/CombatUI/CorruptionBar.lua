-- CorruptionBar.lua
-- Reusable Aether Corruption bar
-- Version 1.0 - Created 2026-08-02

local CorruptionBar = {}

function CorruptionBar.Create(parent)
	local frame = Instance.new("Frame")
	frame.Name = "CorruptionBar"
	frame.Size = UDim2.new(0, 200, 0, 18)
	frame.Position = UDim2.new(0.02, 0, 0.94, 0)
	frame.BackgroundColor3 = Color3.fromRGB(50, 20, 70)
	frame.BorderSizePixel = 2
	frame.BorderColor3 = Color3.fromRGB(180, 80, 220)
	frame.Parent = parent
	
	local fill = Instance.new("Frame")
	fill.Name = "Fill"
	fill.Size = UDim2.new(0, 0, 1, 0)
	fill.BackgroundColor3 = Color3.fromRGB(220, 80, 240)
	fill.BorderSizePixel = 0
	fill.Parent = frame
	
	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, 0, 1, 0)
	label.Text = "Corruption"
	label.TextColor3 = Color3.fromRGB(255, 200, 255)
	label.Font = Enum.Font.GothamBold
	label.TextSize = 12
	label.BackgroundTransparency = 1
	label.Parent = frame
	
	return {
		Frame = frame,
		Update = function(value)
			fill.Size = UDim2.new(value / 100, 0, 1, 0)
		end
	}
end

return CorruptionBar