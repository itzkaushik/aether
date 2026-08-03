-- QuestObjective.lua
-- Reusable quest objective component
-- Version 1.0 - Created 2026-08-02

local QuestObjective = {}

function QuestObjective.Create(objectiveText, isCompleted)
	local frame = Instance.new("Frame")
	frame.Name = "Objective"
	frame.Size = UDim2.new(1, 0, 0, 22)
	frame.BackgroundTransparency = 1
	
	local check = Instance.new("TextLabel")
	check.Size = UDim2.new(0, 20, 1, 0)
	check.Text = isCompleted and "✓" or "○"
	check.TextColor3 = isCompleted and Color3.fromRGB(100, 255, 100) or Color3.fromRGB(200, 200, 200)
	check.Font = Enum.Font.GothamBold
	check.TextSize = 14
	check.BackgroundTransparency = 1
	check.Parent = frame
	
	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, -25, 1, 0)
	label.Position = UDim2.new(0, 22, 0, 0)
	label.Text = objectiveText
	label.TextColor3 = Color3.fromRGB(237, 227, 200)
	label.Font = Enum.Font.Gotham
	label.TextSize = 13
	label.BackgroundTransparency = 1
	label.TextXAlignment = Enum.TextXAlignment.Left
	label.Parent = frame
	
	return frame
end

return QuestObjective