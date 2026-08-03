-- MainPartyUI.lua
-- Main Party / Group UI Controller
-- Version 1.0 - Created 2026-08-02

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local Shared = ReplicatedStorage:WaitForChild("AetherfallShared")

local PartyMemberSlot = require(script.Parent.PartyMemberSlot)

local MainPartyUI = {}

local partyGui
local memberContainer

function MainPartyUI.Create()
	partyGui = Instance.new("ScreenGui")
	partyGui.Name = "PartyUI"
	partyGui.ResetOnSpawn = false
	partyGui.Parent = playerGui
	
	local frame = Instance.new("Frame")
	frame.Name = "PartyFrame"
	frame.Size = UDim2.new(0, 220, 0, 0)
	frame.Position = UDim2.new(0.02, 0, 0.35, 0)
	frame.BackgroundColor3 = Color3.fromRGB(35, 40, 55)
	frame.BorderSizePixel = 2
	frame.BorderColor3 = Color3.fromRGB(100, 150, 200)
	frame.AutomaticSize = Enum.AutomaticSize.Y
	frame.Parent = partyGui
	
	-- Title
	local title = Instance.new("TextLabel")
	title.Size = UDim2.new(1, 0, 0, 26)
	title.Text = "PARTY"
	title.TextColor3 = Color3.fromRGB(150, 200, 255)
	title.Font = Enum.Font.GothamBold
	title.TextSize = 16
	title.BackgroundTransparency = 1
	title.Parent = frame
	
	-- Member Container
	memberContainer = Instance.new("Frame")
	memberContainer.Name = "Members"
	memberContainer.Size = UDim2.new(1, -10, 0, 0)
	memberContainer.Position = UDim2.new(0, 5, 0, 30)
	memberContainer.BackgroundTransparency = 1
	memberContainer.AutomaticSize = Enum.AutomaticSize.Y
	memberContainer.Parent = frame
	
	-- Invite Button
	local inviteBtn = Instance.new("TextButton")
	inviteBtn.Size = UDim2.new(1, -10, 0, 26)
	inviteBtn.Position = UDim2.new(0, 5, 1, -30)
	inviteBtn.Text = "Invite Player"
	inviteBtn.BackgroundColor3 = Color3.fromRGB(60, 100, 140)
	inviteBtn.TextColor3 = Color3.fromRGB(237, 227, 200)
	inviteBtn.Font = Enum.Font.GothamBold
	inviteBtn.TextSize = 13
	inviteBtn.Parent = frame
	
	inviteBtn.MouseButton1Click:Connect(function()
		print("[PartyUI] Invite button clicked")
		-- Future: Open player list or prompt
	end)
	
	-- Toggle with P key
	UserInputService.InputBegan:Connect(function(input)
		if input.KeyCode == Enum.KeyCode.P then
			frame.Visible = not frame.Visible
		end
	end)
	
	print("[PartyUI] Party UI initialized.")
end

function MainPartyUI.AddMember(memberData, isLeader)
	if not memberContainer then return end
	
	local slot = PartyMemberSlot.Create()
	slot.Frame.Parent = memberContainer
	slot.SetData({
		Name = memberData.Name,
		Level = memberData.Level,
		Health = memberData.Health,
		IsLeader = memberData.IsLeader,
		CanKick = isLeader -- Only leader can see kick buttons
	})
	
	-- Kick functionality
	slot.OnKick(function()
		print("[PartyUI] Kicking player:", memberData.Name)
		-- Future: Fire RemoteEvent to server
	end)
end

function MainPartyUI.ClearParty()
	if memberContainer then
		memberContainer:ClearAllChildren()
	end
end

MainPartyUI.Create()

return MainPartyUI