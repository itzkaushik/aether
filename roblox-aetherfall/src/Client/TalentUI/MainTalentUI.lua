-- MainTalentUI.lua
-- Main controller for the Talent Tree UI
-- Version 1.0 - Created 2026-08-02

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local Shared = ReplicatedStorage:WaitForChild("AetherfallShared")
local TalentData = require(Shared.Modules.TalentData)

-- Modular Components
local TalentPathSelector = require(script.Parent.TalentPathSelector)
local TalentButton = require(script.Parent.TalentButton)
local TalentPointCounter = require(script.Parent.TalentPointCounter)
local RespecButton = require(script.Parent.RespecButton)

local MainTalentUI = {}

local talentGui
local pointCounter

function MainTalentUI.Create()
	talentGui = Instance.new("ScreenGui")
	talentGui.Name = "TalentTree"
	talentGui.ResetOnSpawn = false
	talentGui.Parent = playerGui
	
	local mainFrame = Instance.new("Frame")
	mainFrame.Size = UDim2.new(0.65, 0, 0.78, 0)
	mainFrame.Position = UDim2.new(0.175, 0, 0.11, 0)
	mainFrame.BackgroundColor3 = Color3.fromRGB(26, 37, 51)
	mainFrame.BorderSizePixel = 3
	mainFrame.BorderColor3 = Color3.fromRGB(201, 162, 39)
	mainFrame.Visible = false
	mainFrame.Parent = talentGui
	
	-- Title
	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, 0, 0.08, 0)
	title.Text = "TALENT TREE"
	title.TextColor3 = Color3.fromRGB(201, 162, 39)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 28
	title.BackgroundTransparency = 1
	title.Parent = mainFrame
	
	-- Point Counter (Modular)
	pointCounter = TalentPointCounter.Create(mainFrame, 5) -- Placeholder value
	
	-- Respec Button
	RespecButton.Create(mainFrame, function()
		print("[TalentUI] Respec requested")
		-- TODO: Fire RemoteEvent to server for respec
	end)
	
	-- Path Selector (Modular)
	local paths = {"Pyromancer", "Arcanist", "Sharpshooter", "Assassin"}
	TalentPathSelector.Create(mainFrame, paths, function(selectedPath)
		MainTalentUI.ShowTalents(selectedPath)
	end)
	
	-- Talent Container
	local container = Instance.new("ScrollingFrame")
	container.Name = "TalentContainer"
	container.Size = UDim2.new(0.9, 0, 0.65, 0)
	container.Position = UDim2.new(0.05, 0, 0.22, 0)
	container.CanvasSize = UDim2.new(0, 0, 4, 0)
	container.BackgroundTransparency = 1
	container.Parent = mainFrame
	
	-- Close Button
	local close = Instance.new("TextButton")
	close.Size = UDim2.new(0.08, 0, 0.08, 0)
	close.Position = UDim2.new(0.9, 0, 0.01, 0)
	close.Text = "X"
	close.BackgroundColor3 = Color3.fromRGB(178, 34, 34)
	close.TextColor3 = Color3.new(1,1,1)
	close.Parent = mainFrame
	
	close.MouseButton1Click:Connect(function()
		talentGui.Enabled = false
	end)
	
	-- Key binding
	UserInputService.InputBegan:Connect(function(input)
		if input.KeyCode == Enum.KeyCode.T then
			talentGui.Enabled = not talentGui.Enabled
		end
	end)
	
	return talentGui
end

-- Track selected talents (this should ideally come from the server)
local selectedTalents = {} -- Example: { ["blazing_fury"] = true }
local availablePoints = 5 -- This should come from the server in a real implementation

function MainTalentUI.ShowTalents(pathName)
	local container = talentGui:FindFirstChild("TalentContainer")
	if not container then return end
	container:ClearAllChildren()
	
	local playerData = _G.AetherfallPlayerData
	local class = playerData and playerData.Class or "Mage"
	
	local tree = TalentData.GetTree(class)
	if not tree or not tree.Paths[pathName] then return end
	
	local y = 0
	for _, talent in ipairs(tree.Paths[pathName].Talents) do
		local isSelected = selectedTalents[talent.Id] == true
		
		local btn = TalentButton.Create(talent, function(selectedTalent)
			if availablePoints <= 0 then
				print("[TalentUI] Not enough points!")
				return
			end
			
			print("[TalentUI] Selected:", selectedTalent.Id)
			
			-- Mark as selected locally
			selectedTalents[selectedTalent.Id] = true
			
			-- Decrease points
			availablePoints -= 1
			if pointCounter then
				pointCounter.Update(availablePoints)
			end
			
			-- Send to server
			local Remotes = Shared.Remotes
			if Remotes.RemoteEvents:FindFirstChild("SelectTalent") then
				Remotes.RemoteEvents.SelectTalent:FireServer(selectedTalent.Id, pathName)
			end
			
			-- Refresh the list to show updated selection
			MainTalentUI.ShowTalents(pathName)
		end, isSelected)
		
		btn.Position = UDim2.new(0.05, 0, y, 0)
		btn.Parent = container
		y += 0.2
	end
end

MainTalentUI.Create()

return MainTalentUI