-- TalentPathSelector.lua
-- Reusable component for selecting talent paths
-- Version 1.0 - Created 2026-08-02

local TalentPathSelector = {}

function TalentPathSelector.Create(parent, paths, onPathSelected)
	local container = Instance.new("Frame")
	container.Name = "PathSelector"
	container.Size = UDim2.new(1, 0, 0.12, 0)
	container.BackgroundTransparency = 1
	container.Parent = parent
	
	for i, pathName in ipairs(paths) do
		local btn = Instance.new("TextButton")
		btn.Name = pathName
		btn.Size = UDim2.new(0.28, 0, 1, 0)
		btn.Position = UDim2.new(0.08 + (i-1) * 0.3, 0, 0, 0)
		btn.Text = pathName
		btn.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
		btn.TextColor3 = Color3.fromRGB(237, 227, 200)
		btn.Font = Enum.Font.GothamBold
		btn.TextSize = 16
		btn.Parent = container
		
		btn.MouseButton1Click:Connect(function()
			onPathSelected(pathName)
		end)
	end
	
	return container
end

return TalentPathSelector