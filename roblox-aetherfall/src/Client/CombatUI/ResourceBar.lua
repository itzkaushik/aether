-- ResourceBar.lua
-- Reusable resource bar (Mana, Rage, Focus, Energy)
-- Version 1.0 - Created 2026-08-02

local ResourceBar = {}

function ResourceBar.Create(parent, resourceName, color)
	local frame = Instance.new("Frame")
	frame.Name = resourceName .. "Bar"
	frame.Size = UDim2.new(0, 180, 0, 16)
	frame.Position = UDim2.new(0.02, 0, 0.88, 0)
	frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
	frame.BorderSizePixel = 1
	frame.BorderColor3 = color or Color3.fromRGB(100, 100, 255)
	frame.Parent = parent
	
	local fill = Instance.new("Frame")
	fill.Name = "Fill"
	fill.Size = UDim2.new(1, 0, 1, 0)
	fill.BackgroundColor3 = color or Color3.fromRGB(100, 150, 255)
	fill.BorderSizePixel = 0
	fill.Parent = frame
	
	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, 0, 1, 0)
	label.Text = resourceName
	label.TextColor3 = Color3.fromRGB(255, 255, 255)
	label.Font = Enum.Font.GothamBold
	label.TextSize = 11
	label.BackgroundTransparency = 1
	label.Parent = frame
	
	return {
		Frame = frame,
		Update = function(current, max)
			fill.Size = UDim2.new(current / max, 0, 1, 0)
		end,
		-- Simple regen glow effect (can be improved later)
		ShowRegen = function(isRegenerating)
			if isRegenerating then
				frame.BorderColor3 = Color3.fromRGB(150, 255, 200)
			else
				frame.BorderColor3 = color or Color3.fromRGB(100, 100, 255)
			end
		end
	}
end

-- Helper function to get correct resource bar by class
function ResourceBar.GetResourceForClass(class)
	if class == "Warrior" then
		return "Rage", Color3.fromRGB(220, 80, 80)
	elseif class == "Mage" then
		return "Mana", Color3.fromRGB(80, 140, 255)
	elseif class == "Archer" then
		return "Focus", Color3.fromRGB(100, 200, 100)
	elseif class == "Rogue" then
		return "Energy", Color3.fromRGB(255, 200, 100)
	else
		return "Resource", Color3.fromRGB(200, 200, 200)
	end
end

return ResourceBar