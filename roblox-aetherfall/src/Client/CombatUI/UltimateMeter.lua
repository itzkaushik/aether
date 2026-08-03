-- UltimateMeter.lua
-- Reusable Ultimate ability meter
-- Version 1.0 - Created 2026-08-02

local UltimateMeter = {}

function UltimateMeter.Create(parent)
	local frame = Instance.new("Frame")
	frame.Name = "UltimateMeter"
	frame.Size = UDim2.new(0, 180, 0, 22)
	frame.Position = UDim2.new(0.82, 0, 0.94, 0)
	frame.BackgroundColor3 = Color3.fromRGB(60, 40, 20)
	frame.BorderSizePixel = 2
	frame.BorderColor3 = Color3.fromRGB(255, 180, 50)
	frame.Parent = parent
	
	local fill = Instance.new("Frame")
	fill.Name = "Fill"
	fill.Size = UDim2.new(0, 0, 1, 0)
	fill.BackgroundColor3 = Color3.fromRGB(255, 200, 80)
	fill.BorderSizePixel = 0
	fill.Parent = frame
	
	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, 0, 1, 0)
	label.Text = "ULTIMATE"
	label.TextColor3 = Color3.fromRGB(255, 220, 150)
	label.Font = Enum.Font.GothamBold
	label.TextSize = 12
	label.BackgroundTransparency = 1
	label.Parent = frame
	
	return {
		Frame = frame,
		Update = function(value, max)
			fill.Size = UDim2.new(value / max, 0, 1, 0)
		end
	}
end

return UltimateMeter