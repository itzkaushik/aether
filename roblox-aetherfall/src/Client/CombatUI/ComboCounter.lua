-- ComboCounter.lua
-- Reusable combo counter component
-- Version 1.0 - Created 2026-08-02

local ComboCounter = {}

function ComboCounter.Create(parent)
	local frame = Instance.new("Frame")
	frame.Name = "ComboCounter"
	frame.Size = UDim2.new(0, 160, 0, 50)
	frame.Position = UDim2.new(0.5, -80, 0.12, 0)
	frame.BackgroundTransparency = 1
	frame.Parent = parent
	
	local label = Instance.new("TextLabel")
	label.Name = "ComboLabel"
	label.Size = UDim2.new(1, 0, 1, 0)
	label.Text = ""
	label.TextColor3 = Color3.fromRGB(255, 215, 0)
	label.Font = Enum.Font.GothamBold
	label.TextSize = 28
	label.BackgroundTransparency = 1
	label.Parent = frame
	
	return {
		Frame = frame,
		Update = function(count, multiplier)
			if count <= 0 then
				frame.Visible = false
				return
			end
			
			frame.Visible = true
			label.Text = "COMBO x" .. count .. "\n" .. string.format("%.0f%%", multiplier * 100)
		end
	}
end

return ComboCounter