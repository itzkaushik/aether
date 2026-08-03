-- QuestEntry.lua
-- Reusable single quest entry component
-- Version 1.0 - Created 2026-08-02

local QuestObjective = require(script.Parent.QuestObjective)

local QuestEntry = {}

function QuestEntry.Create(questData)
	local frame = Instance.new("Frame")
	frame.Name = questData.Id or "Quest"
	frame.Size = UDim2.new(1, 0, 0, 0)
	frame.BackgroundColor3 = Color3.fromRGB(35, 40, 55)
	frame.BorderSizePixel = 1
	frame.BorderColor3 = Color3.fromRGB(80, 80, 100)
	frame.AutomaticSize = Enum.AutomaticSize.Y
	frame.Parent = nil -- Will be parented later
	
	-- Quest Title
	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, 0, 0, 24)
	title.Text = questData.Title or "Quest Title"
	title.TextColor3 = Color3.fromRGB(255, 220, 150)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 15
	title.BackgroundTransparency = 1
	title.TextXAlignment = Enum.TextXAlignment.Left
	title.Parent = frame
	
	-- Objectives Container
	local objectivesContainer = Instance.new("Frame")
	objectivesContainer.Name = "Objectives"
	objectivesContainer.Size = UDim2.new(1, -10, 0, 0)
	objectivesContainer.Position = UDim2.new(0, 10, 0, 26)
	objectivesContainer.BackgroundTransparency = 1
	objectivesContainer.AutomaticSize = Enum.AutomaticSize.Y
	objectivesContainer.Parent = frame
	
	-- Add objectives
	if questData.Objectives then
		for _, obj in ipairs(questData.Objectives) do
			local objFrame = QuestObjective.Create(obj.Text, obj.Completed)
			objFrame.Parent = objectivesContainer
		end
	end
	
	-- Rewards (simple text for now)
	if questData.Rewards then
		local rewardLabel = Instance.new("TextLabel")
		rewardLabel.Size = UDim2.new(1, -10, 0, 18)
		rewardLabel.Position = UDim2.new(0, 10, 1, -20)
		rewardLabel.Text = "Rewards: " .. (questData.Rewards or "")
		rewardLabel.TextColor3 = Color3.fromRGB(200, 200, 100)
		rewardLabel.Font = Enum.Font.Gotham
		rewardLabel.TextSize = 12
		rewardLabel.BackgroundTransparency = 1
		rewardLabel.Parent = frame
	end
	
	-- Progress Bar (Low priority polish)
	if questData.Progress then
		local progressBar = Instance.new("Frame")
		progressBar.Size = UDim2.new(0.9, 0, 0, 6)
		progressBar.Position = UDim2.new(0.05, 0, 1, -8)
		progressBar.BackgroundColor3 = Color3.fromRGB(60, 60, 70)
		progressBar.BorderSizePixel = 0
		progressBar.Parent = frame
		
		local progressFill = Instance.new("Frame")
		progressFill.Size = UDim2.new(questData.Progress / 100, 0, 1, 0)
		progressFill.BackgroundColor3 = Color3.fromRGB(100, 200, 100)
		progressFill.BorderSizePixel = 0
		progressFill.Parent = progressBar
	end
	
	return frame
end

return QuestEntry