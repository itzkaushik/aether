-- LeaderboardUI.client.lua
-- Displays top players for Level and Gold

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local LeaderboardUI = {}

function LeaderboardUI.CreateUI()
	local gui = Instance.new("ScreenGui")
	gui.Name = "Leaderboards"
	gui.ResetOnSpawn = false
	gui.Parent = playerGui
	
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(0.38, 0, 0.65, 0)
	frame.Position = UDim2.new(0.31, 0, 0.17, 0)
	frame.BackgroundColor3 = Color3.fromRGB(26, 37, 51)
	frame.BorderSizePixel = 3
	frame.BorderColor3 = Color3.fromRGB(201, 162, 39)
	frame.Visible = false
	frame.Parent = gui
	
	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, 0, 0.1, 0)
	title.Text = "LEADERBOARDS"
	title.TextColor3 = Color3.fromRGB(201, 162, 39)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 26
	title.BackgroundTransparency = 1
	title.Parent = frame
	
	-- Level leaderboard
	local levelTitle = Instance.new("TextLabel")
	levelTitle.Size = UDim2.new(0.45, 0, 0.08, 0)
	levelTitle.Position = UDim2.new(0.05, 0, 0.12, 0)
	levelTitle.Text = "TOP LEVEL"
	levelTitle.TextColor3 = Color3.fromRGB(100, 200, 255)
	levelTitle.Font = Enum.Font.GothamBold
	levelTitle.TextSize = 18
	levelTitle.BackgroundTransparency = 1
	levelTitle.Parent = frame
	
	local levelList = Instance.new("ScrollingFrame")
	levelList.Size = UDim2.new(0.45, 0, 0.7, 0)
	levelList.Position = UDim2.new(0.05, 0, 0.22, 0)
	levelList.CanvasSize = UDim2.new(0, 0, 3, 0)
	levelList.BackgroundTransparency = 1
	levelList.Parent = frame
	
	-- Gold leaderboard
	local goldTitle = Instance.new("TextLabel")
	goldTitle.Size = UDim2.new(0.45, 0, 0.08, 0)
	goldTitle.Position = UDim2.new(0.5, 0, 0.12, 0)
	goldTitle.Text = "TOP WEALTH"
	goldTitle.TextColor3 = Color3.fromRGB(255, 215, 0)
	goldTitle.Font = Enum.Font.GothamBold
	goldTitle.TextSize = 18
	goldTitle.BackgroundTransparency = 1
	goldTitle.Parent = frame
	
	local goldList = Instance.new("ScrollingFrame")
	goldList.Size = UDim2.new(0.45, 0, 0.7, 0)
	goldList.Position = UDim2.new(0.5, 0, 0.22, 0)
	goldList.CanvasSize = UDim2.new(0, 0, 3, 0)
	goldList.BackgroundTransparency = 1
	goldList.Parent = frame
	
	-- Close button
	local close = Instance.new("TextButton")
	close.Size = UDim2.new(0.1, 0, 0.08, 0)
	close.Position = UDim2.new(0.88, 0, 0.02, 0)
	close.Text = "X"
	close.BackgroundColor3 = Color3.fromRGB(178, 34, 34)
	close.TextColor3 = Color3.new(1,1,1)
	close.Parent = frame
	
	close.MouseButton1Click:Connect(function()
		gui.Enabled = false
	end)
	
	-- Key binding "L"
	local UserInputService = game:GetService("UserInputService")
	UserInputService.InputBegan:Connect(function(input)
		if input.KeyCode == Enum.KeyCode.L then
			gui.Enabled = not gui.Enabled
			if gui.Enabled then
				LeaderboardUI.RefreshLeaderboards(levelList, goldList)
			end
		end
	end)
end

function LeaderboardUI.RefreshLeaderboards(levelList, goldList)
	-- In a real game, this would call a RemoteFunction
	-- For demo, we show placeholder data
	levelList:ClearAllChildren()
	goldList:ClearAllChildren()
	
	local demoLevel = {"PlayerOne", "DragonSlayer92", "MagicQueen", "ShadowBlade"}
	local demoGold = {"RichKing", "GoldDigger", "MerchantLord", "CrystalLord"}
	
	for i = 1, 4 do
		local lvlEntry = Instance.new("TextLabel")
		lvlEntry.Size = UDim2.new(1, 0, 0.18, 0)
		lvlEntry.Position = UDim2.new(0, 0, (i-1) * 0.2, 0)
		lvlEntry.Text = i .. ". " .. demoLevel[i] .. "  —  Lv " .. (45 - i*3)
		lvlEntry.TextColor3 = Color3.fromRGB(237, 227, 200)
		lvlEntry.Font = Enum.Font.Gotham
		lvlEntry.TextSize = 16
		lvlEntry.BackgroundTransparency = 1
		lvlEntry.Parent = levelList
		
		local goldEntry = Instance.new("TextLabel")
		goldEntry.Size = UDim2.new(1, 0, 0.18, 0)
		goldEntry.Position = UDim2.new(0, 0, (i-1) * 0.2, 0)
		goldEntry.Text = i .. ". " .. demoGold[i] .. "  —  " .. (25000 - i*4000) .. " Gold"
		goldEntry.TextColor3 = Color3.fromRGB(237, 227, 200)
		goldEntry.Font = Enum.Font.Gotham
		goldEntry.TextSize = 16
		goldEntry.BackgroundTransparency = 1
		goldEntry.Parent = goldList
	end
end

LeaderboardUI.CreateUI()
return LeaderboardUI