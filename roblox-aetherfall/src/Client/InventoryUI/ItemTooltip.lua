-- ItemTooltip.lua
-- Reusable item tooltip component
-- Version 1.0 - Created 2026-08-02

local ItemTooltip = {}

function ItemTooltip.Create(parent, itemData)
	local tooltip = Instance.new("Frame")
	tooltip.Name = "Tooltip"
	tooltip.Size = UDim2.new(0, 200, 0, 90)
	tooltip.BackgroundColor3 = Color3.fromRGB(30, 35, 50)
	tooltip.BorderSizePixel = 2
	tooltip.BorderColor3 = Color3.fromRGB(201, 162, 39)
	tooltip.Visible = false
	tooltip.ZIndex = 10
	tooltip.Parent = parent
	
	local nameLabel = Instance.new("TextLabel")
	nameLabel.Size = UDim2.new(1, -10, 0.3, 0)
	nameLabel.Position = UDim2.new(0, 5, 0, 5)
	nameLabel.Text = itemData.Name or "Item"
	nameLabel.TextColor3 = Color3.fromRGB(255, 220, 150)
	nameLabel.Font = Enum.Font.GothamBold
	nameLabel.TextSize = 15
	nameLabel.BackgroundTransparency = 1
	nameLabel.Parent = tooltip
	
	local statsLabel = Instance.new("TextLabel")
	statsLabel.Size = UDim2.new(1, -10, 0.5, 0)
	statsLabel.Position = UDim2.new(0, 5, 0.3, 0)
	statsLabel.Text = itemData.Stats or ""
	statsLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
	statsLabel.Font = Enum.Font.Gotham
	statsLabel.TextSize = 12
	statsLabel.BackgroundTransparency = 1
	statsLabel.TextWrapped = true
	statsLabel.Parent = tooltip
	
	return tooltip
end

return ItemTooltip