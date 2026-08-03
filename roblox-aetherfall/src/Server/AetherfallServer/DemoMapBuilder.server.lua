-- DemoMapBuilder.server.lua
-- Creates a visually rich playable demo world with trees, buildings, and decorations

local DemoMapBuilder = {}

local Workspace = game:GetService("Workspace")

function DemoMapBuilder.Build()
	print("[DemoMapBuilder] Building rich demo map...")
	
	-- Clear previous demo objects
	for _, child in ipairs(Workspace:GetChildren()) do
		if child.Name:match("Demo_") then
			child:Destroy()
		end
	end
	
	-- Hub buildings
	DemoMapBuilder.CreateBuilding(Vector3.new(40, 8, 20), "Village House 1")
	DemoMapBuilder.CreateBuilding(Vector3.new(-35, 8, 25), "Village House 2")
	DemoMapBuilder.CreateBuilding(Vector3.new(10, 8, -45), "Blacksmith")
	
	-- Trees in hub
	for i = 1, 12 do
		local pos = Vector3.new(math.random(-50, 50), 5, math.random(-55, 55))
		DemoMapBuilder.CreateTree(pos)
	end
	
	-- Whispering Woods trees
	for i = 1, 25 do
		local pos = Vector3.new(140 + math.random(-60, 60), 5, -20 + math.random(-70, 70))
		DemoMapBuilder.CreateTree(pos, true)
	end
	
	-- Ruins pillars
	for i = 1, 6 do
		local pillar = Instance.new("Part")
		pillar.Name = "Demo_RuinPillar"
		pillar.Size = Vector3.new(6, 18, 6)
		pillar.Position = Vector3.new(-140 + math.random(-40, 40), 11, 30 + math.random(-30, 30))
		pillar.Anchored = true
		pillar.Material = Enum.Material.Slate
		pillar.Color = Color3.fromRGB(90, 85, 80)
		pillar.Parent = Workspace
	end
	
	-- Shop NPC platform
	local shopPlatform = Instance.new("Part")
	shopPlatform.Name = "Demo_ShopPlatform"
	shopPlatform.Size = Vector3.new(14, 2, 14)
	shopPlatform.Position = Vector3.new(55, 3, -15)
	shopPlatform.Anchored = true
	shopPlatform.Color = Color3.fromRGB(120, 100, 70)
	shopPlatform.Parent = Workspace
	
	print("[DemoMapBuilder] Demo map complete!")
end

function DemoMapBuilder.CreateBuilding(position, name)
	local building = Instance.new("Part")
	building.Name = "Demo_" .. name
	building.Size = Vector3.new(18, 14, 22)
	building.Position = position
	building.Anchored = true
	building.Material = Enum.Material.Wood
	building.Color = Color3.fromRGB(110, 80, 50)
	building.Parent = Workspace
	
	-- Roof
	local roof = Instance.new("Part")
	roof.Size = Vector3.new(20, 6, 24)
	roof.Position = position + Vector3.new(0, 10, 0)
	roof.Anchored = true
	roof.Material = Enum.Material.Wood
	roof.Color = Color3.fromRGB(80, 50, 30)
	roof.Parent = Workspace
end

function DemoMapBuilder.CreateTree(position, isDark)
	local trunk = Instance.new("Part")
	trunk.Name = "Demo_TreeTrunk"
	trunk.Size = Vector3.new(3, 12, 3)
	trunk.Position = position
	trunk.Anchored = true
	trunk.Material = Enum.Material.Wood
	trunk.Color = Color3.fromRGB(90, 60, 35)
	trunk.Parent = Workspace
	
	local foliage = Instance.new("Part")
	foliage.Name = "Demo_TreeFoliage"
	foliage.Size = Vector3.new(14, 10, 14)
	foliage.Position = position + Vector3.new(0, 10, 0)
	foliage.Anchored = true
	foliage.Shape = Enum.PartType.Ball
	foliage.Material = Enum.Material.Grass
	foliage.Color = isDark and Color3.fromRGB(25, 70, 25) or Color3.fromRGB(45, 110, 35)
	foliage.Parent = Workspace
end

return DemoMapBuilder