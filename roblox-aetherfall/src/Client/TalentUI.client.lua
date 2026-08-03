-- TalentUI.client.lua
-- Functional Talent Tree UI with selection
-- Version 1.1 - Created 2026-08-02

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local Shared = ReplicatedStorage:WaitForChild("AetherfallShared")
local TalentData = require(Shared.Modules.TalentData)

local TalentUI = {}

local talentGui
local selectedPath = nil

function TalentUI.CreateUI()
	talentGui = Instance.new("ScreenGui")
	talentGui.Name = "TalentTree"
	talentGui.ResetOnSpawn = false
	talentGui.Parent = playerGui
	
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(0.65, 0, 0.75, 0)
	frame.Position = UDim2.new(0.175, 0, 0.12, 0)
	frame.BackgroundColor3 = Color3.fromRGB(26, 37, 51)
	frame.BorderSizePixel = 3
	frame.BorderColor3 = Color3.fromRGB(201, 162, 39)
	frame.Visible = false
	frame.Parent = talentGui
	
	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, 0, 0.08, 0)
	title.Text = "TALENT TREE"
	title.TextColor3 = Color3.fromRGB(201, 162, 39)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 28
	title.BackgroundTransparency = 1
	title.Parent = frame
	
	-- Path selection buttons
	local paths = {"Pyromancer", "Arcanist", "Berserker"}
	
	for i, pathName in ipairs(paths) do
		local btn = Instance.new("TextButton")
		btn.Name = pathName
		btn.Size = UDim2.new(0.28, 0, 0.1, 0)
		btn.Position = UDim2.new(0.08 + (i-1) * 0.3, 0, 0.12, 0)
		btn.Text = pathName
		btn.BackgroundColor3 = Color3.fromRGB(60, 60, 80)
		btn.TextColor3 = Color3.fromRGB(237, 227, 200)
		btn.Font = Enum.Font.GothamBold
		btn.TextSize = 16
		btn.Parent = frame
		
		btn.MouseButton1Click:Connect(function()
			selectedPath = pathName
			TalentUI.ShowTalents(pathName)
		end)
	end
	
	-- Talent container
	local talentContainer = Instance.new("ScrollingFrame")
	talentContainer.Name = "TalentContainer"
	talentContainer.Size = UDim2.new(0.9, 0, 0.65, 0)
	talentContainer.Position = UDim2.new(0.05, 0, 0.25, 0)
	talentContainer.CanvasSize = UDim2.new(0, 0, 3, 0)
	talentContainer.BackgroundTransparency = 1
	talentContainer.Parent = frame
	
	-- Close button
	local close = Instance.new("TextButton")
	close.Size = UDim2.new(0.08, 0, 0.08, 0)
	close.Position = UDim2.new(0.9, 0, 0.01, 0)
	close.Text = "X"
	close.BackgroundColor3 = Color3.fromRGB(178, 34, 34)
	close.TextColor3 = Color3.new(1,1,1)
	close.Parent = frame
	
	close.MouseButton1Click:Connect(function()
		talentGui.Enabled = false
	end)
	
	-- Key binding (T key)
	UserInputService.InputBegan:Connect(function(input)
		if input.KeyCode == Enum.KeyCode.T then
			talentGui.Enabled = not talentGui.Enabled
		end
	end)
end

function TalentUI.ShowTalents(pathName)
	local container = talentGui:FindFirstChild("TalentContainer")
	if not container then return end
	
	container:ClearAllChildren()
	
	local tree = TalentData.GetTree(_G.AetherfallPlayerData and _G.AetherfallPlayerData.Class or "Mage")
	if not tree or not tree.Paths[pathName] then return end
	
	local y = 0
	for _, talent in ipairs(tree.Paths[pathName].Talents) do
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(0.9, 0, 0.18, 0)
		btn.Position = UDim2.new(0.05, 0, y, 0)
		btn.Text = talent.Name .. " (" .. talent.Effect .. ")"
		btn.BackgroundColor3 = Color3.fromRGB(50, 50, 70)
		btn.TextColor3 = Color3.fromRGB(237, 227, 200)
		btn.Font = Enum.Font.Gotham
		btn.TextSize = 14
		btn.TextWrapped = true
		btn.Parent = container
		
		btn.MouseButton1Click:Connect(function()
			print("[TalentUI] Selected:", talent.Id, "in path", pathName)
			
			-- Send to server
			local Remotes = ReplicatedStorage:WaitForChild("AetherfallShared").Remotes
			if Remotes.RemoteEvents:FindFirstChild("SelectTalent") then
				Remotes.RemoteEvents.SelectTalent:FireServer(talent.Id, pathName)
			else
				warn("SelectTalent RemoteEvent not found!")
			end
		end)
		
		y += 0.2
	end
end

TalentUI.CreateUI()
return TalentUI