-- QuestTabs.lua
-- Tab system for Main / Side / Daily quests
-- Version 1.0 - Created 2026-08-02

local QuestTabs = {}

function QuestTabs.Create(parent, onTabChanged)
	local container = Instance.new("Frame")
	container.Name = "QuestTabs"
	container.Size = UDim2.new(1, 0, 0, 28)
	container.BackgroundTransparency = 1
	container.Parent = parent
	
	local tabs = {"Main", "Side", "Daily"}
	local buttons = {}
	
	for i, tabName in ipairs(tabs) do
		local btn = Instance.new("TextButton")
		btn.Name = tabName
		btn.Size = UDim2.new(0.3, 0, 1, 0)
		btn.Position = UDim2.new((i-1) * 0.32, 0, 0, 0)
		btn.Text = tabName
		btn.BackgroundColor3 = (i == 1) and Color3.fromRGB(80, 100, 140) or Color3.fromRGB(50, 55, 70)
		btn.TextColor3 = Color3.fromRGB(237, 227, 200)
		btn.Font = Enum.Font.GothamBold
		btn.TextSize = 13
		btn.Parent = container
		
		btn.MouseButton1Click:Connect(function()
			-- Deselect all
			for _, b in pairs(buttons) do
				b.BackgroundColor3 = Color3.fromRGB(50, 55, 70)
			end
			btn.BackgroundColor3 = Color3.fromRGB(80, 100, 140)
			onTabChanged(tabName)
		end)
		
		buttons[tabName] = btn
	end
	
	return container
end

return QuestTabs