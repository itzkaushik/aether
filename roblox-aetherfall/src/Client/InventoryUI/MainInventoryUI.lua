-- MainInventoryUI.lua
-- Main Inventory UI Controller
-- Version 1.0 - Created 2026-08-02

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local Shared = ReplicatedStorage:WaitForChild("AetherfallShared")

local InventorySlot = require(script.Parent.InventorySlot)
local EquipmentSlot = require(script.Parent.EquipmentSlot)
local FilterButtons = require(script.Parent.FilterButtons)
local CurrencyDisplay = require(script.Parent.Parent.HUD.CurrencyDisplay)

local MainInventoryUI = {}

local inventoryGui

function MainInventoryUI.Create()
	inventoryGui = Instance.new("ScreenGui")
	inventoryGui.Name = "Inventory"
	inventoryGui.ResetOnSpawn = false
	inventoryGui.Parent = playerGui
	
	local frame = Instance.new("Frame")
	frame.Name = "InventoryFrame"
	frame.Size = UDim2.new(0.55, 0, 0.7, 0)
	frame.Position = UDim2.new(0.225, 0, 0.15, 0)
	frame.BackgroundColor3 = Color3.fromRGB(30, 35, 50)
	frame.BorderSizePixel = 3
	frame.BorderColor3 = Color3.fromRGB(201, 162, 39)
	frame.Visible = false
	frame.Parent = inventoryGui
	
	-- Title
	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, 0, 0.08, 0)
	title.Text = "INVENTORY"
	title.TextColor3 = Color3.fromRGB(201, 162, 39)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 22
	title.BackgroundTransparency = 1
	title.Parent = frame
	
	-- Currency Display
	local currencyUI = CurrencyDisplay.Create(frame)
	currencyUI.Frame.Position = UDim2.new(0.02, 0, 0.02, 0)
	currencyUI.Frame.Size = UDim2.new(0, 120, 0, 28)
	
	-- Filter Buttons
	FilterButtons.Create(frame, function(selectedFilter)
		print("[Inventory] Filter changed to:", selectedFilter)
		-- Future: Filter inventory slots
	end)
	
	-- Inventory Grid
	local grid = Instance.new("Frame")
	grid.Name = "Grid"
	grid.Size = UDim2.new(0.6, 0, 0.8, 0)
	grid.Position = UDim2.new(0.05, 0, 0.12, 0)
	grid.BackgroundTransparency = 1
	grid.Parent = frame
	
	-- Create 20 inventory slots (4x5 grid)
	for i = 1, 20 do
		local row = math.floor((i - 1) / 5)
		local col = (i - 1) % 5
		local slot = InventorySlot.Create(i)
		slot.Position = UDim2.new(0, col * 58, 0, row * 58)
		slot.Parent = grid
	end
	
	-- Equipment Panel
	local equipPanel = Instance.new("Frame")
	equipPanel.Name = "Equipment"
	equipPanel.Size = UDim2.new(0.3, 0, 0.7, 0)
	equipPanel.Position = UDim2.new(0.68, 0, 0.15, 0)
	equipPanel.BackgroundColor3 = Color3.fromRGB(40, 35, 30)
	equipPanel.BorderSizePixel = 2
	equipPanel.BorderColor3 = Color3.fromRGB(201, 162, 39)
	equipPanel.Parent = frame
	
	-- Equipment Slots
	local weaponSlot = EquipmentSlot.Create("Weapon")
	weaponSlot.Position = UDim2.new(0.2, 0, 0.1, 0)
	weaponSlot.Parent = equipPanel
	
	local armorSlot = EquipmentSlot.Create("Armor")
	armorSlot.Position = UDim2.new(0.2, 0, 0.4, 0)
	armorSlot.Parent = equipPanel
	
	-- Close Button
	local close = Instance.new("TextButton")
	close.Size = UDim2.new(0.08, 0, 0.08, 0)
	close.Position = UDim2.new(0.9, 0, 0.01, 0)
	close.Text = "X"
	close.BackgroundColor3 = Color3.fromRGB(178, 34, 34)
	close.TextColor3 = Color3.new(1,1,1)
	close.Parent = frame
	
	close.MouseButton1Click:Connect(function()
		inventoryGui.Enabled = false
	end)
	
	-- Toggle with I key
	UserInputService.InputBegan:Connect(function(input)
		if input.KeyCode == Enum.KeyCode.I then
			inventoryGui.Enabled = not inventoryGui.Enabled
		end
	end)
	
	print("[InventoryUI] Inventory UI initialized.")
end

MainInventoryUI.Create()

return MainInventoryUI