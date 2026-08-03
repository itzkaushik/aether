-- DamageNumber.client.lua
-- Floating damage numbers for combat feedback
-- Version 1.1 - Connected to server

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer

local Shared = ReplicatedStorage:WaitForChild("AetherfallShared")
local Remotes = Shared:WaitForChild("Remotes")

local DamageNumber = {}

function DamageNumber.ShowDamage(target, amount, isCritical)
	if not target or not target.Parent then return end
	
	local part = target:FindFirstChild("HumanoidRootPart") or target
	if not part then return end
	
	local billboard = Instance.new("BillboardGui")
	billboard.Size = UDim2.new(0, 100, 0, 40)
	billboard.StudsOffset = Vector3.new(0, 3, 0)
	billboard.AlwaysOnTop = true
	billboard.Parent = part
	
	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, 0, 1, 0)
	label.Text = tostring(math.floor(amount))
	label.TextColor3 = isCritical and Color3.fromRGB(255, 215, 0) or Color3.fromRGB(255, 80, 80)
	label.Font = Enum.Font.GothamBold
	label.TextSize = isCritical and 28 or 22
	label.BackgroundTransparency = 1
	label.Parent = billboard
	
	-- Animate upward and fade
	local tweenInfo = TweenInfo.new(1.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
	local goal = {
		StudsOffset = Vector3.new(0, 6, 0),
		Size = UDim2.new(0, 120, 0, 50)
	}
	
	local tween = TweenService:Create(billboard, tweenInfo, goal)
	tween:Play()
	
	tween.Completed:Connect(function()
		billboard:Destroy()
	end)
	
	-- Fade out
	task.delay(0.6, function()
		if label and label.Parent then
			local fadeTween = TweenService:Create(label, TweenInfo.new(0.6), {TextTransparency = 1})
			fadeTween:Play()
		end
	end)
end

-- Connect to server event
Remotes.RemoteEvents.ShowDamageNumber.OnClientEvent:Connect(function(target, amount, isCritical)
	DamageNumber.ShowDamage(target, amount, isCritical)
end)

return DamageNumber