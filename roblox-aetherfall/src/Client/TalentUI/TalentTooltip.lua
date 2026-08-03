-- TalentTooltip.lua
-- Simple tooltip component for talent buttons
-- Version 1.0 - Created 2026-08-02

local TalentTooltip = {}

function TalentTooltip.Create(parent, text)
	local tooltip = Instance.new("Frame")
	tooltip.Name = "Tooltip"
	tooltip.Size = UDim2.new(0, 220, 0, 60)
	tooltip.Position = UDim2.new(0, 0, 0, -65)
	tooltip.BackgroundColor3 = Color3.fromRGB(30, 30, 45)
	tooltip.BorderSizePixel = 2
	tooltip.BorderColor3 = Color3.fromRGB(201, 162, 39)
	tooltip.Visible = false
	tooltip.ZIndex = 10
	tooltip.Parent = parent
	
	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, -10, 1, -10)
	label.Position = UDim2.new(0, 5, 0, 5)
	label.Text = text
	label.TextColor3 = Color3.fromRGB(237, 227, 200)
	label.Font = Enum.Font.Gotham
	label.TextSize = 14
	label.BackgroundTransparency = 1
	label.TextWrapped = true
	label.ZIndex = 11
	label.Parent = tooltip
	
	return tooltip
end

return TalentTooltip