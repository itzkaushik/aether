-- TalentButton.lua
-- Reusable individual talent button component
-- Version 1.1 - Added Tooltip support

local TalentTooltip = require(script.Parent.TalentTooltip)

local TalentButton = {}

function TalentButton.Create(talentData, onSelected, isSelected)
	local btn = Instance.new("TextButton")
	btn.Name = talentData.Id
	btn.Size = UDim2.new(0.9, 0, 0.18, 0)
	
	-- Visual state based on selection
	if isSelected then
		btn.BackgroundColor3 = Color3.fromRGB(80, 140, 80) -- Green for selected
		btn.BorderSizePixel = 3
		btn.BorderColor3 = Color3.fromRGB(150, 255, 150)
	else
		btn.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
	end
	
	btn.TextColor3 = Color3.fromRGB(237, 227, 200)
	btn.Font = Enum.Font.Gotham
	btn.TextSize = 14
	btn.TextWrapped = true
	
	-- Placeholder for future icon
	-- TODO: Replace with actual icon image when generated
	-- Example: btn.Icon.Image = "rbxassetid://[FUTURE_ICON_ID]"
	
	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, 0, 1, 0)
	label.Text = talentData.Name .. "\n" .. talentData.Effect
	label.TextColor3 = Color3.fromRGB(237, 227, 200)
	label.Font = Enum.Font.Gotham
	label.TextSize = 14
	label.BackgroundTransparency = 1
	label.TextWrapped = true
	label.Parent = btn
	
	-- Tooltip
	local tooltip = TalentTooltip.Create(btn, talentData.Description or "No description available.")
	
	btn.MouseEnter:Connect(function()
		tooltip.Visible = true
	end)
	
	btn.MouseLeave:Connect(function()
		tooltip.Visible = false
	end)
	
	btn.MouseButton1Click:Connect(function()
		onSelected(talentData)
	end)
	
	return btn
end

return TalentButton