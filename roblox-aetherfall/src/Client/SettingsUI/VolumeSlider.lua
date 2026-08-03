-- VolumeSlider.lua
-- Reusable volume slider component
-- Version 1.0 - Created 2026-08-02

local VolumeSlider = {}

function VolumeSlider.Create(parent, labelText, defaultValue)
	local frame = Instance.new("Frame")
	frame.Name = labelText .. "Slider"
	frame.Size = UDim2.new(1, 0, 0, 40)
	frame.BackgroundTransparency = 1
	frame.Parent = parent
	
	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(0.4, 0, 1, 0)
	label.Text = labelText
	label.TextColor3 = Color3.fromRGB(237, 227, 200)
	label.Font = Enum.Font.GothamBold
	label.TextSize = 14
	label.BackgroundTransparency = 1
	label.Parent = frame
	
	local slider = Instance.new("Frame")
	slider.Size = UDim2.new(0.5, 0, 0.3, 0)
	slider.Position = UDim2.new(0.45, 0, 0.35, 0)
	slider.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
	slider.BorderSizePixel = 1
	slider.Parent = frame
	
	local fill = Instance.new("Frame")
	fill.Size = UDim2.new(defaultValue or 0.7, 0, 1, 0)
	fill.BackgroundColor3 = Color3.fromRGB(100, 200, 255)
	fill.BorderSizePixel = 0
	fill.Parent = slider
	
	local valueLabel = Instance.new("TextLabel")
	valueLabel.Size = UDim2.new(0.2, 0, 1, 0)
	valueLabel.Position = UDim2.new(0.78, 0, 0, 0)
	valueLabel.Text = math.floor((defaultValue or 0.7) * 100) .. "%"
	valueLabel.TextColor3 = Color3.fromRGB(237, 227, 200)
	valueLabel.Font = Enum.Font.Gotham
	valueLabel.TextSize = 13
	valueLabel.BackgroundTransparency = 1
	valueLabel.Parent = frame
	
	return {
		Frame = frame,
		Update = function(newValue)
			fill.Size = UDim2.new(newValue, 0, 1, 0)
			valueLabel.Text = math.floor(newValue * 100) .. "%"
		end
	}
end

return VolumeSlider