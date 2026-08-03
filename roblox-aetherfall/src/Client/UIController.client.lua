-- UIController.client.lua
-- Controls all UI screens: HUD, Inventory, Quests, Shop, Class Select

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local Shared = ReplicatedStorage:WaitForChild("AetherfallShared")
local Remotes = Shared:WaitForChild("Remotes")
local RemoteEvents = Remotes:WaitForChild("RemoteEvents")
local RemoteFunctions = Remotes:WaitForChild("RemoteFunctions")

local UIController = {}

-- Store references to UI elements
local hudGui
local inventoryGui
local questGui
local shopGui
local classSelectGui

-- Helper to create a basic GUI if not present
local function createBasicUI()
	-- HUD
	hudGui = Instance.new("ScreenGui")
	hudGui.Name = "AetherfallHUD"
	hudGui.ResetOnSpawn = false
	hudGui.Parent = playerGui
	
	-- Simple HUD elements
	local hudFrame = Instance.new("Frame")
	hudFrame.Size = UDim2.new(1, 0, 0.12, 0)
	hudFrame.Position = UDim2.new(0, 0, 0, 0)
	hudFrame.BackgroundTransparency = 1
	hudFrame.Parent = hudGui
	
	-- Level label
	local levelLabel = Instance.new("TextLabel")
	levelLabel.Name = "LevelLabel"
	levelLabel.Size = UDim2.new(0.15, 0, 1, 0)
	levelLabel.Position = UDim2.new(0.02, 0, 0, 0)
	levelLabel.BackgroundTransparency = 0.3
	levelLabel.BackgroundColor3 = Color3.fromRGB(26, 37, 51)
	levelLabel.TextColor3 = Color3.fromRGB(237, 227, 200)
	levelLabel.Text = "Lv. 1"
	levelLabel.Font = Enum.Font.GothamBold
	levelLabel.TextSize = 22
	levelLabel.Parent = hudFrame
	
	-- XP Bar
	local xpFrame = Instance.new("Frame")
	xpFrame.Name = "XPBar"
	xpFrame.Size = UDim2.new(0.25, 0, 0.4, 0)
	xpFrame.Position = UDim2.new(0.18, 0, 0.3, 0)
	xpFrame.BackgroundColor3 = Color3.fromRGB(26, 37, 51)
	xpFrame.Parent = hudFrame
	
	local xpFill = Instance.new("Frame")
	xpFill.Name = "Fill"
	xpFill.Size = UDim2.new(0.5, 0, 1, 0)
	xpFill.BackgroundColor3 = Color3.fromRGB(201, 162, 39)
	xpFill.Parent = xpFrame
	
	-- Gold
	local goldLabel = Instance.new("TextLabel")
	goldLabel.Name = "GoldLabel"
	goldLabel.Size = UDim2.new(0.12, 0, 1, 0)
	goldLabel.Position = UDim2.new(0.6, 0, 0, 0)
	goldLabel.BackgroundTransparency = 1
	goldLabel.TextColor3 = Color3.fromRGB(237, 227, 200)
	goldLabel.Text = "250 Gold"
	goldLabel.Font = Enum.Font.GothamBold
	goldLabel.TextSize = 18
	goldLabel.Parent = hudFrame
	
	-- Health bar placeholder
	local healthBar = Instance.new("Frame")
	healthBar.Name = "HealthBar"
	healthBar.Size = UDim2.new(0.2, 0, 0.35, 0)
	healthBar.Position = UDim2.new(0.02, 0, 0.65, 0)
	healthBar.BackgroundColor3 = Color3.fromRGB(178, 34, 34)
	healthBar.Parent = hudFrame
	
	-- Class select GUI
	classSelectGui = Instance.new("ScreenGui")
	classSelectGui.Name = "ClassSelect"
	classSelectGui.ResetOnSpawn = false
	classSelectGui.Parent = playerGui
	
	local bg = Instance.new("Frame")
	bg.Size = UDim2.new(1, 0, 1, 0)
	bg.BackgroundColor3 = Color3.fromRGB(10, 15, 25)
	bg.BackgroundTransparency = 0.2
	bg.Parent = classSelectGui
	
	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, 0, 0.15, 0)
	title.Position = UDim2.new(0, 0, 0.08, 0)
	title.Text = "CHOOSE YOUR CLASS"
	title.TextColor3 = Color3.fromRGB(201, 162, 39)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 42
	title.BackgroundTransparency = 1
	title.Parent = bg
	
	-- Create class buttons
	local classes = {"Warrior", "Mage", "Archer", "Rogue"}
	local colors = {
		Warrior = Color3.fromRGB(139, 69, 19),
		Mage = Color3.fromRGB(75, 0, 130),
		Archer = Color3.fromRGB(34, 139, 34),
		Rogue = Color3.fromRGB(105, 105, 105)
	}
	
	for i, className in ipairs(classes) do
		local btn = Instance.new("TextButton")
		btn.Name = className
		btn.Size = UDim2.new(0.2, 0, 0.45, 0)
		btn.Position = UDim2.new(0.08 + (i-1) * 0.23, 0, 0.32, 0)
		btn.BackgroundColor3 = colors[className]
		btn.Text = className
		btn.TextColor3 = Color3.fromRGB(255, 255, 255)
		btn.Font = Enum.Font.GothamBold
		btn.TextSize = 28
		btn.Parent = bg
		
		btn.MouseButton1Click:Connect(function()
			-- Send class selection to server
			RemoteEvents.UpdatePlayerData:FireServer({Class = className}) -- Placeholder - actual call to DataManager needed
			
			-- Hide class select
			classSelectGui.Enabled = false
			
			-- Give starter item / set class on server (we'll simulate)
			print("Class selected:", className)
		end)
	end
	
	classSelectGui.Enabled = false
	
	-- Inventory GUI
	inventoryGui = Instance.new("ScreenGui")
	inventoryGui.Name = "Inventory"
	inventoryGui.ResetOnSpawn = false
	inventoryGui.Parent = playerGui
	
	local invFrame = Instance.new("Frame")
	invFrame.Name = "MainFrame"
	invFrame.Size = UDim2.new(0.55, 0, 0.7, 0)
	invFrame.Position = UDim2.new(0.225, 0, 0.15, 0)
	invFrame.BackgroundColor3 = Color3.fromRGB(26, 37, 51)
	invFrame.BorderSizePixel = 3
	invFrame.BorderColor3 = Color3.fromRGB(201, 162, 39)
	invFrame.Visible = false
	invFrame.Parent = inventoryGui
	
	local invTitle = Instance.new("TextLabel")
	invTitle.Size = UDim2.new(1, 0, 0.1, 0)
	invTitle.Text = "INVENTORY"
	invTitle.TextColor3 = Color3.fromRGB(201, 162, 39)
	invTitle.Font = Enum.Font.GothamBold
	invTitle.TextSize = 26
	invTitle.BackgroundTransparency = 1
	invTitle.Parent = invFrame
	
	-- Inventory grid placeholder
	local grid = Instance.new("ScrollingFrame")
	grid.Name = "Grid"
	grid.Size = UDim2.new(0.9, 0, 0.75, 0)
	grid.Position = UDim2.new(0.05, 0, 0.15, 0)
	grid.CanvasSize = UDim2.new(0, 0, 3, 0)
	grid.BackgroundTransparency = 1
	grid.Parent = invFrame
	
	-- Close button
	local closeBtn = Instance.new("TextButton")
	closeBtn.Size = UDim2.new(0.1, 0, 0.1, 0)
	closeBtn.Position = UDim2.new(0.88, 0, 0.02, 0)
	closeBtn.Text = "X"
	closeBtn.BackgroundColor3 = Color3.fromRGB(178, 34, 34)
	closeBtn.TextColor3 = Color3.new(1,1,1)
	closeBtn.Parent = invFrame
	
	closeBtn.MouseButton1Click:Connect(function()
		inventoryGui.Enabled = false
	end)
	
	inventoryGui.Enabled = false
	
	-- Quest Journal GUI
	questGui = Instance.new("ScreenGui")
	questGui.Name = "QuestJournal"
	questGui.ResetOnSpawn = false
	questGui.Parent = playerGui
	
	local qFrame = Instance.new("Frame")
	qFrame.Size = UDim2.new(0.6, 0, 0.75, 0)
	qFrame.Position = UDim2.new(0.2, 0, 0.12, 0)
	qFrame.BackgroundColor3 = Color3.fromRGB(26, 37, 51)
	qFrame.BorderSizePixel = 3
	qFrame.BorderColor3 = Color3.fromRGB(201, 162, 39)
	qFrame.Visible = false
	qFrame.Parent = questGui
	
	local qTitle = Instance.new("TextLabel")
	qTitle.Size = UDim2.new(1, 0, 0.1, 0)
	qTitle.Text = "QUEST JOURNAL"
	qTitle.TextColor3 = Color3.fromRGB(201, 162, 39)
	qTitle.Font = Enum.Font.GothamBold
	qTitle.TextSize = 26
	qTitle.BackgroundTransparency = 1
	qTitle.Parent = qFrame
	
	questGui.Enabled = false
	
	-- Simple shop placeholder
	shopGui = Instance.new("ScreenGui")
	shopGui.Name = "Shop"
	shopGui.ResetOnSpawn = false
	shopGui.Parent = playerGui
	
	local shopFrame = Instance.new("Frame")
	shopFrame.Size = UDim2.new(0.5, 0, 0.65, 0)
	shopFrame.Position = UDim2.new(0.25, 0, 0.18, 0)
	shopFrame.BackgroundColor3 = Color3.fromRGB(26, 37, 51)
	shopFrame.BorderSizePixel = 3
	shopFrame.BorderColor3 = Color3.fromRGB(201, 162, 39)
	shopFrame.Visible = false
	shopFrame.Parent = shopGui
	
	local shopTitle = Instance.new("TextLabel")
	shopTitle.Size = UDim2.new(1, 0, 0.12, 0)
	shopTitle.Text = "VILLAGE SHOP"
	shopTitle.TextColor3 = Color3.fromRGB(201, 162, 39)
	shopTitle.Font = Enum.Font.GothamBold
	shopTitle.TextSize = 28
	shopTitle.BackgroundTransparency = 1
	shopTitle.Parent = shopFrame
	
	shopGui.Enabled = false
end

function UIController.UpdateHUD(data)
	if not hudGui then return end
	
	local levelLabel = hudGui:FindFirstChild("LevelLabel", true)
	if levelLabel then
		levelLabel.Text = "Lv. " .. (data.Level or 1)
	end
	
	local goldLabel = hudGui:FindFirstChild("GoldLabel", true)
	if goldLabel then
		goldLabel.Text = (data.Gold or 0) .. " Gold"
	end
	
	-- Update XP bar if present
	local xpFill = hudGui:FindFirstChild("Fill", true)
	if xpFill and data.XP and data.Level then
		local needed = (data.Level * 100) + 50
		local percent = math.clamp(data.XP / needed, 0, 1)
		xpFill.Size = UDim2.new(percent, 0, 1, 0)
	end
end

function UIController.ToggleInventory()
	if inventoryGui then
		inventoryGui.Enabled = not inventoryGui.Enabled
		
		-- Populate inventory grid if opening
		if inventoryGui.Enabled then
			UIController.PopulateInventory()
		end
	end
end

function UIController.PopulateInventory()
	if not inventoryGui then return end
	local grid = inventoryGui.MainFrame.Grid
	grid:ClearAllChildren()
	
	local data = _G.AetherfallPlayerData
	if not data or not data.Inventory then return end
	
	local x, y = 0, 0
	for i, itemName in ipairs(data.Inventory) do
		local slot = Instance.new("TextButton")
		slot.Size = UDim2.new(0.18, 0, 0.18, 0)
		slot.Position = UDim2.new(0.03 + x * 0.2, 0, 0.03 + y * 0.2, 0)
		slot.Text = itemName
		slot.BackgroundColor3 = Color3.fromRGB(45, 55, 70)
		slot.TextColor3 = Color3.fromRGB(237, 227, 200)
		slot.TextSize = 13
		slot.Font = Enum.Font.Gotham
		slot.Parent = grid
		
		-- Tooltip
		slot.MouseEnter:Connect(function()
			UIController.ShowTooltip(slot, itemName)
		end)
		
		slot.MouseLeave:Connect(function()
			UIController.HideTooltip()
		end)
		
		slot.MouseButton1Click:Connect(function()
			local success = RemoteFunctions.EquipItem:InvokeServer(itemName)
			if success then
				print("Equipped:", itemName)
				UIController.PopulateInventory()
			end
		end)
		
		x += 1
		if x >= 5 then
			x = 0
			y += 1
		end
	end
end

-- Simple tooltip system
local tooltip = nil

function UIController.ShowTooltip(parent, itemName)
	if tooltip then tooltip:Destroy() end
	
	local item = require(ReplicatedStorage.AetherfallShared.Modules.ItemData).GetItem(itemName)
	
	tooltip = Instance.new("Frame")
	tooltip.Size = UDim2.new(0, 220, 0, 110)
	tooltip.Position = UDim2.new(0, parent.AbsolutePosition.X + 50, 0, parent.AbsolutePosition.Y - 30)
	tooltip.BackgroundColor3 = Color3.fromRGB(30, 35, 50)
	tooltip.BorderSizePixel = 2
	tooltip.BorderColor3 = Color3.fromRGB(201, 162, 39)
	tooltip.Parent = inventoryGui
	
	local nameLabel = Instance.new("TextLabel")
	nameLabel.Size = UDim2.new(1, 0, 0.3, 0)
	nameLabel.Text = itemName
	nameLabel.TextColor3 = Color3.fromRGB(201, 162, 39)
	nameLabel.Font = Enum.Font.GothamBold
	nameLabel.TextSize = 18
	nameLabel.BackgroundTransparency = 1
	nameLabel.Parent = tooltip
	
	if item then
		local statsLabel = Instance.new("TextLabel")
		statsLabel.Size = UDim2.new(1, 0, 0.5, 0)
		statsLabel.Position = UDim2.new(0, 0, 0.3, 0)
		statsLabel.Text = ""
		for stat, val in pairs(item.Stats) do
			statsLabel.Text = statsLabel.Text .. stat .. ": +" .. val .. "\n"
		end
		statsLabel.TextColor3 = Color3.fromRGB(237, 227, 200)
		statsLabel.Font = Enum.Font.Gotham
		statsLabel.TextSize = 14
		statsLabel.BackgroundTransparency = 1
		statsLabel.Parent = tooltip
		
		local priceLabel = Instance.new("TextLabel")
		priceLabel.Size = UDim2.new(1, 0, 0.2, 0)
		priceLabel.Position = UDim2.new(0, 0, 0.8, 0)
		priceLabel.Text = item.Price and (item.Price .. " Gold") or ""
		priceLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
		priceLabel.Font = Enum.Font.GothamBold
		priceLabel.TextSize = 14
		priceLabel.BackgroundTransparency = 1
		priceLabel.Parent = tooltip
	end
end

function UIController.HideTooltip()
	if tooltip then
		tooltip:Destroy()
		tooltip = nil
	end
end

function UIController.ToggleQuestJournal()
	if questGui then
		questGui.Enabled = not questGui.Enabled
		if questGui.Enabled then
			UIController.PopulateQuests()
		end
	end
end

function UIController.PopulateQuests()
	if not questGui then return end
	local qFrame = questGui:FindFirstChild("MainFrame") or questGui:FindFirstChildWhichIsA("Frame")
	
	-- Clear old content
	for _, child in ipairs(qFrame:GetChildren()) do
		if child:IsA("TextLabel") or child:IsA("TextButton") then
			child:Destroy()
		end
	end
	
	local data = _G.AetherfallPlayerData
	if not data then return end
	
	local yOffset = 0.15
	
	-- Show active quests
	if data.QuestsActive then
		for questId, progressInfo in pairs(data.QuestsActive) do
			local questLabel = Instance.new("TextLabel")
			questLabel.Size = UDim2.new(0.95, 0, 0.08, 0)
			questLabel.Position = UDim2.new(0.025, 0, yOffset, 0)
			questLabel.Text = questId .. "  (In Progress)"
			questLabel.TextColor3 = Color3.fromRGB(237, 227, 200)
			questLabel.Font = Enum.Font.Gotham
			questLabel.TextSize = 18
			questLabel.BackgroundTransparency = 1
			questLabel.Parent = qFrame
			
			yOffset += 0.1
		end
	end
end

function UIController.ShowClassSelect()
	if classSelectGui then
		classSelectGui.Enabled = true
	end
end

function UIController.ShowShop()
	if shopGui then
		shopGui.Enabled = not shopGui.Enabled
	end
end

-- Initialize UI
createBasicUI()

-- Auto show class select if no class
task.delay(2, function()
	local data = _G.AetherfallPlayerData
	if data and not data.Class then
		UIController.ShowClassSelect()
	end
end)

return UIController