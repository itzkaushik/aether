-- RespecButton.lua
-- Reusable Respec button component
-- Version 1.0 - Created 2026-08-02

local RespecButton = {}

function RespecButton.Create(parent, onRespec)
	local btn = Instance.new("TextButton")
	btn.Name = "RespecButton"
	btn.Size = UDim2.new(0.25, 0, 0.08, 0)
	btn.Position = UDim2.new(0.7, 0, 0.9, 0)
	btn.Text = "RESPEC (Free)"
	btn.BackgroundColor3 = Color3.fromRGB(120, 60, 60)
	btn.TextColor3 = Color3.fromRGB(255, 200, 200)
	btn.Font = Enum.Font.GothamBold
	btn.TextSize = 16
	btn.Parent = parent
	
	btn.MouseButton1Click:Connect(function()
		onRespec()
	end)
	
	return btn
end

return RespecButton