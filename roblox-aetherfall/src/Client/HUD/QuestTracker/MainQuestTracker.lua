-- MainQuestTracker.lua
-- Main Quest Tracker UI
-- Version 1.0 - Created 2026-08-02

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local Shared = ReplicatedStorage:WaitForChild("AetherfallShared")

local QuestEntry = require(script.Parent.QuestEntry)
local QuestTabs = require(script.Parent.QuestTabs)
local QuestDetailsPanel = require(script.Parent.QuestDetailsPanel)

local MainQuestTracker = {}

local trackerGui
local questContainer

function MainQuestTracker.Create()
	trackerGui = Instance.new("ScreenGui")
	trackerGui.Name = "QuestTracker"
	trackerGui.ResetOnSpawn = false
	trackerGui.Parent = playerGui
	
	local frame = Instance.new("Frame")
	frame.Name = "QuestFrame"
	frame.Size = UDim2.new(0, 280, 0, 0)
	frame.Position = UDim2.new(0.98, -290, 0.25, 0)
	frame.BackgroundColor3 = Color3.fromRGB(30, 35, 50)
	frame.BorderSizePixel = 2
	frame.BorderColor3 = Color3.fromRGB(201, 162, 39)
	frame.AutomaticSize = Enum.AutomaticSize.Y
	frame.Parent = trackerGui
	
	-- Title
	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, 0, 0, 28)
	title.Text = "ACTIVE QUESTS"
	title.TextColor3 = Color3.fromRGB(201, 162, 39)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 16
	title.BackgroundTransparency = 1
	title.Parent = frame
	
	-- Quest Tabs
	QuestTabs.Create(frame, function(selectedTab)
		print("[QuestTracker] Switched to tab:", selectedTab)
		-- Future: Filter quests by type
	end)
	
	-- Quest Container
	questContainer = Instance.new("Frame")
	questContainer.Name = "QuestContainer"
	questContainer.Size = UDim2.new(1, -10, 0, 0)
	questContainer.Position = UDim2.new(0, 5, 0, 60)
	questContainer.BackgroundTransparency = 1
	questContainer.AutomaticSize = Enum.AutomaticSize.Y
	questContainer.Parent = frame
	
	-- Details Panel
	local detailsPanel = QuestDetailsPanel.Create(frame)
	
	-- Toggle with J key
	UserInputService.InputBegan:Connect(function(input)
		if input.KeyCode == Enum.KeyCode.J then
			frame.Visible = not frame.Visible
		end
	end)
	
	print("[QuestTracker] Quest Tracker initialized.")
end

function MainQuestTracker.AddQuest(questData)
	if not questContainer then return end
	
	local questEntry = QuestEntry.Create(questData)
	questEntry.Parent = questContainer
end

function MainQuestTracker.ClearQuests()
	if questContainer then
		questContainer:ClearAllChildren()
	end
end

MainQuestTracker.Create()

return MainQuestTracker