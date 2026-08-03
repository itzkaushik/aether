-- GamepassUI.client.lua
-- Simple Gamepass purchase buttons

local Players = game:GetService("Players")
local MarketplaceService = game:GetService("MarketplaceService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local GamepassUI = {}

function GamepassUI.CreateUI()
	local gui = Instance.new("ScreenGui")
	gui.Name = "Gamepasses"
	gui.ResetOnSpawn = false
	gui.Parent = playerGui
	
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(0.35, 0, 0.6, 0)
	frame.Position = UDim2.new(0.32, 0, 0.2, 0)
	frame.BackgroundColor3 = Color3.fromRGB(26, 37, 51)
	frame.BorderSizePixel = 3
	frame.BorderColor3 = Color3.fromRGB(201, 162, 39)
	frame.Visible = false
	frame.Parent = gui
	
	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, 0, 0.1, 0)
	title.Text = "GAMEPASSES & UPGRADES"
	title.TextColor3 = Color3.fromRGB(201, 162, 39)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 24
	title.BackgroundTransparency = 1
	title.Parent = frame
	
	local gamepasses = {
		{name = "VIP", id = 123456789, price = "199 R$"},
		{name = "Double XP", id = 987654321, price = "299 R$"},
		{name = "Extra Slots", id = 456789123, price = "149 R$"},
		{name = "Crystal Drake", id = 789123456, price = "399 R$"}
	}
	
	for i, gp in ipairs(gamepasses) do
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(0.9, 0, 0.15, 0)
		btn.Position = UDim2.new(0.05, 0, 0.15 + (i-1) * 0.18, 0)
		btn.BackgroundColor3 = Color3.fromRGB(45, 55, 70)
		btn.Text = gp.name .. "  •  " .. gp.price
		btn.TextColor3 = Color3.fromRGB(237, 227, 200)
		btn.Font = Enum.Font.GothamBold
		btn.TextSize = 18
		btn.Parent = frame
		
		btn.MouseButton1Click:Connect(function()
			MarketplaceService:PromptGamePassPurchase(player, gp.id)
		end)
	end
	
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
	
	-- Open with key "G"
	local UserInputService = game:GetService("UserInputService")
	UserInputService.InputBegan:Connect(function(input)
		if input.KeyCode == Enum.KeyCode.G then
			gui.Enabled = not gui.Enabled
		end
	end)
end

GamepassUI.CreateUI()

return GamepassUI