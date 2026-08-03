-- QuestDetailsPanel.lua
-- Shows full quest description and details
-- Version 1.0 - Created 2026-08-02

local QuestDetailsPanel = {}

function QuestDetailsPanel.Create(parent)
	local panel = Instance.new("Frame")
	panel.Name = "DetailsPanel"
	panel.Size = UDim2.new(0, 260, 0, 140)
	panel.Position = UDim2.new(0, -270, 0, 0)
	panel.BackgroundColor3 = Color3.fromRGB(30, 35, 50)
	panel.BorderSizePixel = 2
	panel.BorderColor3 = Color3.fromRGB(201, 162, 39)
	panel.Visible = false
	panel.Parent = parent
	
	local desc = Instance.new("TextLabel")
	desc.Name = "Description"
	desc.Size = UDim2.new(1, -10, 0.6, 0)
	desc.Position = UDim2.new(0, 5, 0, 5)
	desc.Text = "Quest description will appear here."
	desc.TextColor3 = Color3.fromRGB(237, 227, 200)
	desc.Font = Enum.Font.Gotham
	desc.TextSize = 13
	desc.BackgroundTransparency = 1
	desc.TextWrapped = true
	desc.TextXAlignment = Enum.TextXAlignment.Left
	desc.TextYAlignment = Enum.TextYAlignment.Top
	desc.Parent = panel
	
	local rewards = Instance.new("TextLabel")
	rewards.Name = "Rewards"
	rewards.Size = UDim2.new(1, -10, 0.35, 0)
	rewards.Position = UDim2.new(0, 5, 0.65, 0)
	rewards.Text = "Rewards: "
	rewards.TextColor3 = Color3.fromRGB(200, 200, 100)
	rewards.Font = Enum.Font.GothamBold
	rewards.TextSize = 12
	rewards.BackgroundTransparency = 1
	rewards.Parent = panel
	
	return {
		Panel = panel,
		Show = function(questData)
			desc.Text = questData.Description or "No description."
			rewards.Text = "Rewards: " .. (questData.Rewards or "None")
			panel.Visible = true
		end,
		Hide = function()
			panel.Visible = false
		end
	}
end

return QuestDetailsPanel