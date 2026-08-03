-- PartyMemberSlot.lua
-- Reusable party member card
-- Version 1.0 - Created 2026-08-02

local PartyMemberSlot = {}

function PartyMemberSlot.Create()
	local frame = Instance.new("Frame")
	frame.Name = "PartyMember"
	frame.Size = UDim2.new(1, 0, 0, 55)
	frame.BackgroundColor3 = Color3.fromRGB(40, 45, 60)
	frame.BorderSizePixel = 2
	frame.BorderColor3 = Color3.fromRGB(100, 100, 120)
	
	-- Class Icon (Placeholder)
	local classIcon = Instance.new("ImageLabel")
	classIcon.Name = "ClassIcon"
	classIcon.Size = UDim2.new(0, 40, 0, 40)
	classIcon.Position = UDim2.new(0.02, 0, 0.1, 0)
	classIcon.BackgroundTransparency = 1
	classIcon.Image = "" -- TODO: Replace with class icon when generated
	classIcon.Parent = frame
	
	-- Name + Level
	local nameLabel = Instance.new("TextLabel")
	nameLabel.Name = "NameLabel"
	nameLabel.Size = UDim2.new(0.55, 0, 0.45, 0)
	nameLabel.Position = UDim2.new(0.15, 0, 0.08, 0)
	nameLabel.Text = "PlayerName"
	nameLabel.TextColor3 = Color3.fromRGB(237, 227, 200)
	nameLabel.Font = Enum.Font.GothamBold
	nameLabel.TextSize = 14
	nameLabel.BackgroundTransparency = 1
	nameLabel.TextXAlignment = Enum.TextXAlignment.Left
	nameLabel.Parent = frame
	
	local levelLabel = Instance.new("TextLabel")
	levelLabel.Name = "LevelLabel"
	levelLabel.Size = UDim2.new(0.3, 0, 0.4, 0)
	levelLabel.Position = UDim2.new(0.7, 0, 0.08, 0)
	levelLabel.Text = "Lv.10"
	levelLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
	levelLabel.Font = Enum.Font.Gotham
	levelLabel.TextSize = 12
	levelLabel.BackgroundTransparency = 1
	levelLabel.Parent = frame
	
	-- Health Bar
	local healthBar = Instance.new("Frame")
	healthBar.Name = "HealthBar"
	healthBar.Size = UDim2.new(0.8, 0, 0.25, 0)
	healthBar.Position = UDim2.new(0.15, 0, 0.6, 0)
	healthBar.BackgroundColor3 = Color3.fromRGB(60, 20, 20)
	healthBar.BorderSizePixel = 1
	healthBar.Parent = frame
	
	local healthFill = Instance.new("Frame")
	healthFill.Name = "Fill"
	healthFill.Size = UDim2.new(0.8, 0, 1, 0)
	healthFill.BackgroundColor3 = Color3.fromRGB(220, 60, 60)
	healthFill.BorderSizePixel = 0
	healthFill.Parent = healthBar
	
	-- Leader Crown (Placeholder)
	local leaderIcon = Instance.new("TextLabel")
	leaderIcon.Name = "LeaderIcon"
	leaderIcon.Size = UDim2.new(0, 18, 0, 18)
	leaderIcon.Position = UDim2.new(0.88, 0, 0.1, 0)
	leaderIcon.Text = "👑"
	leaderIcon.TextColor3 = Color3.fromRGB(255, 215, 0)
	leaderIcon.Font = Enum.Font.GothamBold
	leaderIcon.TextSize = 14
	leaderIcon.BackgroundTransparency = 1
	leaderIcon.Visible = false
	leaderIcon.Parent = frame
	
	-- Kick Button (only visible to leader)
	local kickBtn = Instance.new("TextButton")
	kickBtn.Name = "KickButton"
	kickBtn.Size = UDim2.new(0, 50, 0, 20)
	kickBtn.Position = UDim2.new(0.7, 0, 0.7, 0)
	kickBtn.Text = "Kick"
	kickBtn.BackgroundColor3 = Color3.fromRGB(180, 60, 60)
	kickBtn.TextColor3 = Color3.fromRGB(255, 200, 200)
	kickBtn.Font = Enum.Font.GothamBold
	kickBtn.TextSize = 11
	kickBtn.Visible = false
	kickBtn.Parent = frame
	
	return {
		Frame = frame,
		SetData = function(data)
			nameLabel.Text = data.Name or "Unknown"
			levelLabel.Text = "Lv." .. (data.Level or 1)
			healthFill.Size = UDim2.new((data.Health or 100) / 100, 0, 1, 0)
			leaderIcon.Visible = data.IsLeader or false
			
			-- Show kick button only if current player is leader
			kickBtn.Visible = data.CanKick or false
		end,
		OnKick = function(callback)
			kickBtn.MouseButton1Click:Connect(callback)
		end
	}
end

return PartyMemberSlot