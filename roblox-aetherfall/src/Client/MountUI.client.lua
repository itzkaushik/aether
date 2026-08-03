-- MountUI.client.lua
-- Mount selection and summoning UI

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local Shared = ReplicatedStorage:WaitForChild("AetherfallShared")
local Remotes = Shared:WaitForChild("Remotes")
local RemoteFunctions = Remotes:WaitForChild("RemoteFunctions")
local RemoteEvents = Remotes:WaitForChild("RemoteEvents")

local MountUI = {}

local mountGui

function MountUI.CreateUI()
	mountGui = Instance.new("ScreenGui")
	mountGui.Name = "Mounts"
	mountGui.ResetOnSpawn = false
	mountGui.Parent = playerGui
	
	local frame = Instance.new("Frame")
	frame.Size = UDim2.new(0.45, 0, 0.55, 0)
	frame.Position = UDim2.new(0.275, 0, 0.22, 0)
	frame.BackgroundColor3 = Color3.fromRGB(26, 37, 51)
	frame.BorderSizePixel = 4
	frame.BorderColor3 = Color3.fromRGB(201, 162, 39)
	frame.Visible = false
	frame.Parent = mountGui
	
	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, 0, 0.12, 0)
	title.Text = "MOUNTS & TRAVEL"
	title.TextColor3 = Color3.fromRGB(201, 162, 39)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 26
	title.BackgroundTransparency = 1
	title.Parent = frame
	
	-- Close button
	local close = Instance.new("TextButton")
	close.Size = UDim2.new(0.1, 0, 0.1, 0)
	close.Position = UDim2.new(0.88, 0, 0.02, 0)
	close.Text = "X"
	close.BackgroundColor3 = Color3.fromRGB(178, 34, 34)
	close.TextColor3 = Color3.new(1,1,1)
	close.Parent = frame
	
	close.MouseButton1Click:Connect(function()
		mountGui.Enabled = false
	end)
	
	-- Mount grid placeholder
	local grid = Instance.new("ScrollingFrame")
	grid.Name = "MountGrid"
	grid.Size = UDim2.new(0.9, 0, 0.75, 0)
	grid.Position = UDim2.new(0.05, 0, 0.18, 0)
	grid.CanvasSize = UDim2.new(0, 0, 2, 0)
	grid.BackgroundTransparency = 1
	grid.Parent = frame
end

function MountUI.PopulateMounts()
	if not mountGui then return end
	
	local grid = mountGui.Frame.MountGrid
	grid:ClearAllChildren()
	
	local data = _G.AetherfallPlayerData
	if not data then return end
	
	local mountsOwned = data.MountsOwned or {}
	local allMounts = require(Shared.Modules.MountData).GetAllMounts()
	
	local y = 0
	for _, mountEntry in ipairs(allMounts) do
		local mountName = mountEntry.Name
		local mount = mountEntry.Data
		
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(0.9, 0, 0.22, 0)
		btn.Position = UDim2.new(0.05, 0, 0.05 + y * 0.25, 0)
		btn.BackgroundColor3 = Color3.fromRGB(45, 55, 70)
		btn.Text = ""
		btn.Parent = grid
		
		local nameLabel = Instance.new("TextLabel")
		nameLabel.Size = UDim2.new(0.6, 0, 0.6, 0)
		nameLabel.Position = UDim2.new(0.05, 0, 0.2, 0)
		nameLabel.Text = mountName
		nameLabel.TextColor3 = Color3.fromRGB(237, 227, 200)
		nameLabel.Font = Enum.Font.GothamBold
		nameLabel.TextSize = 18
		nameLabel.BackgroundTransparency = 1
		nameLabel.Parent = btn
		
		local infoLabel = Instance.new("TextLabel")
		infoLabel.Size = UDim2.new(0.3, 0, 0.6, 0)
		infoLabel.Position = UDim2.new(0.65, 0, 0.2, 0)
		infoLabel.Text = "+" .. math.floor((mount.SpeedBoost - 1) * 100) .. "% Speed"
		infoLabel.TextColor3 = Color3.fromRGB(100, 200, 100)
		infoLabel.Font = Enum.Font.Gotham
		infoLabel.TextSize = 16
		infoLabel.BackgroundTransparency = 1
		infoLabel.Parent = btn
		
		if mountsOwned[mountName] then
			btn.BackgroundColor3 = Color3.fromRGB(40, 80, 40)
			btn.Text = "SUMMON"
			
			btn.MouseButton1Click:Connect(function()
				RemoteEvents.SummonMount:FireServer(mountName)
				mountGui.Enabled = false
			end)
		else
			local price = mount.Price > 0 and (mount.Price .. " Gold") or "Quest Reward"
			local btnText = "Unlock (" .. price .. ")"
			
			btn.Text = btnText
			btn.MouseButton1Click:Connect(function()
				local success = RemoteFunctions.PurchaseMount:InvokeServer(mountName)
				if success then
					print("Purchased mount:", mountName)
					MountUI.PopulateMounts()
				end
			end)
		end
		
		y += 1
	end
end

function MountUI.Toggle()
	if not mountGui then
		MountUI.CreateUI()
	end
	
	mountGui.Enabled = not mountGui.Enabled
	
	if mountGui.Enabled then
		MountUI.PopulateMounts()
	end
end

-- Bind to key "M"
UserInputService.InputBegan:Connect(function(input, processed)
	if processed then return end
	if input.KeyCode == Enum.KeyCode.M then
		MountUI.Toggle()
	end
end)

return MountUI