-- TalentPointCounter.lua
-- Shows available talent points
-- Version 1.0 - Created 2026-08-02

local TalentPointCounter = {}

function TalentPointCounter.Create(parent, initialPoints)
	local frame = Instance.new("Frame")
	frame.Name = "PointCounter"
	frame.Size = UDim2.new(0.3, 0, 0.08, 0)
	frame.Position = UDim2.new(0.65, 0, 0.02, 0)
	frame.BackgroundColor3 = Color3.fromRGB(40, 60, 40)
	frame.Parent = parent
	
	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, 0, 1, 0)
	label.Text = "Points: " .. initialPoints
	label.TextColor3 = Color3.fromRGB(200, 255, 200)
	label.Font = Enum.Font.GothamBold
	label.TextSize = 18
	label.BackgroundTransparency = 1
	label.Parent = frame
	
	return {
		Frame = frame,
		Update = function(newPoints)
			label.Text = "Points: " .. newPoints
		end
	}
end

return TalentPointCounter