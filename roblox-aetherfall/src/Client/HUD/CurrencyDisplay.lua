-- CurrencyDisplay.lua
-- Shows Gold and Aether Crystals
-- Version 1.0 - Created 2026-08-02

local CurrencyDisplay = {}

function CurrencyDisplay.Create(parent)
	local frame = Instance.new("Frame")
	frame.Name = "CurrencyDisplay"
	frame.Size = UDim2.new(0, 140, 0, 35)
	frame.Position = UDim2.new(0.98, -150, 0.02, 0)
	frame.BackgroundTransparency = 1
	frame.Parent = parent
	
	-- Gold
	local goldLabel = Instance.new("TextLabel")
	goldLabel.Name = "GoldLabel"
	goldLabel.Size = UDim2.new(1, 0, 0.5, 0)
	goldLabel.Text = "250 Gold"
	goldLabel.TextColor3 = Color3.fromRGB(255, 215, 0)
	goldLabel.Font = Enum.Font.GothamBold
	goldLabel.TextSize = 14
	goldLabel.BackgroundTransparency = 1
	goldLabel.Parent = frame
	
	-- Aether Crystals
	local crystalLabel = Instance.new("TextLabel")
	crystalLabel.Name = "CrystalLabel"
	crystalLabel.Size = UDim2.new(1, 0, 0.5, 0)
	crystalLabel.Position = UDim2.new(0, 0, 0.5, 0)
	crystalLabel.Text = "12 Crystals"
	crystalLabel.TextColor3 = Color3.fromRGB(150, 100, 255)
	crystalLabel.Font = Enum.Font.GothamBold
	crystalLabel.TextSize = 14
	crystalLabel.BackgroundTransparency = 1
	crystalLabel.Parent = frame
	
	return {
		Frame = frame,
		Update = function(gold, crystals)
			goldLabel.Text = gold .. " Gold"
			crystalLabel.Text = crystals .. " Crystals"
		end
	}
end

return CurrencyDisplay