-- WorldManager.server.lua
-- Handles world zones, enemy spawning, and basic map setup

local WorldManager = {}

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Workspace = game:GetService("Workspace")

local Shared = ReplicatedStorage:WaitForChild("AetherfallShared")
local CombatManager = require(script.Parent.CombatManager)

function WorldManager.Init()
	print("[WorldManager] Initializing world zones...")
	
	-- Clear any existing test parts
	for _, obj in ipairs(Workspace:GetChildren()) do
		if obj.Name:match("Zone_") or obj.Name == "Aetherfall_Enemy" then
			obj:Destroy()
		end
	end
	
	-- Create Hub
	WorldManager.CreateHub()
	
	-- Create Whispering Woods
	WorldManager.CreateWhisperingWoods()
	
	-- Create Ruins
	WorldManager.CreateAncientRuins()
	
	print("[WorldManager] World zones created.")
end

function WorldManager.CreateHub()
	local hub = Instance.new("Part")
	hub.Name = "Zone_EldoriaHub"
	hub.Size = Vector3.new(120, 5, 120)
	hub.Position = Vector3.new(0, 2, 0)
	hub.Anchored = true
	hub.Material = Enum.Material.Grass
	hub.Color = Color3.fromRGB(76, 115, 66)
	hub.Parent = Workspace
	
	-- Fountain center
	local fountain = Instance.new("Part")
	fountain.Size = Vector3.new(12, 8, 12)
	fountain.Position = Vector3.new(0, 6, 0)
	fountain.Shape = Enum.PartType.Cylinder
	fountain.Anchored = true
	fountain.Color = Color3.fromRGB(120, 120, 140)
	fountain.Parent = hub
	
	-- Spawn point
	local spawn = Instance.new("SpawnLocation")
	spawn.Position = Vector3.new(0, 10, -30)
	spawn.Parent = Workspace
end

function WorldManager.CreateWhisperingWoods()
	local woods = Instance.new("Part")
	woods.Name = "Zone_WhisperingWoods"
	woods.Size = Vector3.new(200, 5, 180)
	woods.Position = Vector3.new(180, 2, 40)
	woods.Anchored = true
	woods.Material = Enum.Material.Grass
	woods.Color = Color3.fromRGB(34, 85, 34)
	woods.Parent = Workspace
	
	-- Spawn wolves
	for i = 1, 8 do
		local pos = woods.Position + Vector3.new(math.random(-80, 80), 8, math.random(-60, 60))
		CombatManager.SpawnEnemy(pos, "Wolf", 65, 12)
	end
	
	-- Teleporter to hub
	local teleporter = Instance.new("Part")
	teleporter.Name = "Teleporter_Hub"
	teleporter.Size = Vector3.new(8, 1, 8)
	teleporter.Position = Vector3.new(180, 5, -20)
	teleporter.Anchored = true
	teleporter.Color = Color3.fromRGB(201, 162, 39)
	teleporter.Parent = woods
	
	local tpScript = Instance.new("Script")
	tpScript.Source = [[
		local part = script.Parent
		part.Touched:Connect(function(hit)
			local player = game.Players:GetPlayerFromCharacter(hit.Parent)
			if player and player.Character then
				player.Character:MoveTo(Vector3.new(0, 15, -30))
			end
		end)
	]]
	tpScript.Parent = teleporter
end

function WorldManager.CreateAncientRuins()
	local ruins = Instance.new("Part")
	ruins.Name = "Zone_AncientRuins"
	ruins.Size = Vector3.new(160, 6, 140)
	ruins.Position = Vector3.new(-160, 3, 50)
	ruins.Anchored = true
	ruins.Material = Enum.Material.Slate
	ruins.Color = Color3.fromRGB(110, 100, 90)
	ruins.Parent = Workspace
	
	-- Spawn skeletons
	for i = 1, 6 do
		local pos = ruins.Position + Vector3.new(math.random(-70, 70), 8, math.random(-50, 50))
		CombatManager.SpawnEnemy(pos, "Skeleton", 85, 18)
	end
end

return WorldManager