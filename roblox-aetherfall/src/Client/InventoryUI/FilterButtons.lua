-- FilterButtons.lua
-- Filter buttons for inventory (All, Weapons, Armor, Consumables)
-- Version 1.0 - Created 2026-08-02

local FilterButtons = {}

function FilterButtons.Create(parent, onFilterChanged)
	local container = Instance.new("Frame")
	container.Name = "Filters"
	container.Size = UDim2.new(1, 0, 0, 30)
	container.BackgroundTransparency = 1
	container.Parent = parent
	
	local filters = {"All", "Weapons", "Armor", "Consumables"}
	
	for i, filter in ipairs(filters) do
		local btn = Instance.new("TextButton")
		btn.Name = filter
		btn.Size = UDim2.new(0.22, 0, 1, 0)
		btn.Position = UDim2.new((i-1) * 0.24, 0, 0, 0)
		btn.Text = filter
		btn.BackgroundColor3 = (i == 1) and Color3.fromRGB(80, 100, 140) or Color3.fromRGB(50, 55, 70)
		btn.TextColor3 = Color3.fromRGB(237, 227, 200)
		btn.Font = Enum.Font.GothamBold
		btn.TextSize = 12
		btn.Parent = container
		
		btn.MouseButton1Click:Connect(function()
			onFilterChanged(filter)
		end)
	end
	
	return container
end

return FilterButtons