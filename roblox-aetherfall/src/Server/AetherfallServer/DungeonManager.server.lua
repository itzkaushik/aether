-- DungeonManager.server.lua
-- Basic instanced dungeon system with boss fight

local DungeonManager = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")
local Players = game:GetService("Players")

local Shared = ReplicatedStorage:WaitForChild("AetherfallShared")
local CombatManager = require(script.Parent.CombatManager)
local DataManager = require(script.Parent.DataManager)

local activeDungeons = {}

function DungeonManager.Init()
	print("[DungeonManager] Initialized.")
	
	-- Teleporter to dungeon (in ruins zone)
	local teleporter = Instance.new("Part")
	teleporter.Name = "Dungeon_Entrance"
	teleporter.Size = Vector3.new(10, 2, 10)
	teleporter.Position = Vector3.new(-120, 5, 80)
	teleporter.Anchored = true
	teleporter.Color = Color3.fromRGB(80, 30, 120)
	teleporter.Parent = Workspace
	
	local label = Instance.new("BillboardGui")
	label.Size = UDim2.new(0, 200, 0, 50)
	label.StudsOffset = Vector3.new(0, 4, 0)
	label.Parent = teleporter
	
	local text = Instance.new("TextLabel")
	text.Size = UDim2.new(1, 0, 1, 0)
	text.Text = "ENTER DUNGEON"
	text.TextColor3 = Color3.fromRGB(255, 215, 0)
	text.Font = Enum.Font.GothamBold
	text.TextSize = 20
	text.BackgroundTransparency = 1
	text.Parent = label
	
	teleporter.Touched:Connect(function(hit)
		local player = Players:GetPlayerFromCharacter(hit.Parent)
		if player then
			DungeonManager.EnterDungeon(player)
		end
	end)
end

function DungeonManager.EnterDungeon(player)
	if activeDungeons[player.UserId] then return end
	
	print("[Dungeon] Creating instance for", player.Name)
	
	-- Create private dungeon instance
	local dungeon = Instance.new("Model")
	dungeon.Name = "Dungeon_Instance_" .. player.UserId
	dungeon.Parent = Workspace
	
	-- Dungeon floor
	local floor = Instance.new("Part")
	floor.Size = Vector3.new(80, 4, 80)
	floor.Position = Vector3.new(0, 2, 500)
	floor.Anchored = true
	floor.Color = Color3.fromRGB(60, 55, 50)
	floor.Parent = dungeon
	
	-- Walls
	for i = 1, 4 do
		local wall = Instance.new("Part")
		wall.Size = Vector3.new(i % 2 == 0 and 80 or 4, 25, i % 2 == 0 and 4 or 80)
		wall.Anchored = true
		wall.Color = Color3.fromRGB(70, 65, 60)
		wall.Parent = dungeon
		
		if i == 1 then wall.Position = Vector3.new(0, 14, 460) end
		if i == 2 then wall.Position = Vector3.new(40, 14, 500) end
		if i == 3 then wall.Position = Vector3.new(0, 14, 540) end
		if i == 4 then wall.Position = Vector3.new(-40, 14, 500) end
	end
	
	-- Spawn player inside
	if player.Character then
		player.Character:MoveTo(Vector3.new(0, 10, 480))
	end
	
	-- Spawn boss
	local boss = CombatManager.SpawnEnemy(Vector3.new(0, 8, 520), "Ancient Golem", 450, 35)
	boss.Parent = dungeon
	
	-- Boss death reward
	local humanoid = boss:FindFirstChild("Humanoid")
	if humanoid then
		humanoid.Died:Connect(function()
			task.wait(1)
			if player.Character then
				DataManager.AddXP(player, 800)
				DataManager.AddGold(player, 450)
				print("[Dungeon] Boss defeated by", player.Name)
			end
			
			-- Teleport back to ruins
			task.delay(3, function()
				if player.Character then
					player.Character:MoveTo(Vector3.new(-130, 10, 50))
				end
				dungeon:Destroy()
				activeDungeons[player.UserId] = nil
			end)
		end)
	end
	
	activeDungeons[player.UserId] = dungeon
end

return DungeonManager