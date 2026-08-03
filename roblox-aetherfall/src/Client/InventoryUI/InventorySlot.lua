-- InventorySlot.lua
-- Reusable inventory slot component
-- Version 1.0 - Created 2026-08-02

local InventorySlot = {}

function InventorySlot.Create(index)
	local slot = Instance.new("Frame")
	slot.Name = "Slot" .. index
	slot.Size = UDim2.new(0, 50, 0, 50)
	slot.BackgroundColor3 = Color3.fromRGB(45, 50, 65)
	slot.BorderSizePixel = 2
	slot.BorderColor3 = Color3.fromRGB(100, 100, 120)
	
	-- Item Icon (Placeholder)
	local icon = Instance.new("ImageLabel")
	icon.Name = "Icon"
	icon.Size = UDim2.new(0.85, 0, 0.85, 0)
	icon.Position = UDim2.new(0.075, 0, 0.075, 0)
	icon.BackgroundTransparency = 1
	icon.Image = "" -- Placeholder for future item icons
	icon.Parent = slot
	
	-- Quantity Label
	local quantity = Instance.new("TextLabel")
	quantity.Name = "Quantity"
	quantity.Size = UDim2.new(0.4, 0, 0.35, 0)
	quantity.Position = UDim2.new(0.55, 0, 0.6, 0)
	quantity.Text = ""
	quantity.TextColor3 = Color3.fromRGB(255, 255, 255)
	quantity.Font = Enum.Font.GothamBold
	quantity.TextSize = 12
	quantity.BackgroundTransparency = 1
	quantity.Parent = slot
	
	-- Rarity Border (placeholder)
	local rarityBorder = Instance.new("UIStroke")
	rarityBorder.Thickness = 2
	rarityBorder.Color = Color3.fromRGB(150, 150, 150) -- Default = Common
	rarityBorder.Parent = slot
	
	return {
		Slot = slot,
		SetItem = function(itemData)
			if itemData then
				icon.Image = itemData.Icon or ""
				quantity.Text = itemData.Quantity or ""
				
				-- Set rarity color
				if itemData.Rarity == "Rare" then
					rarityBorder.Color = Color3.fromRGB(80, 200, 120)
				elseif itemData.Rarity == "Epic" then
					rarityBorder.Color = Color3.fromRGB(150, 80, 220)
				elseif itemData.Rarity == "Legendary" then
					rarityBorder.Color = Color3.fromRGB(255, 180, 50)
				else
					rarityBorder.Color = Color3.fromRGB(150, 150, 150)
				end
			else
				icon.Image = ""
				quantity.Text = ""
				rarityBorder.Color = Color3.fromRGB(150, 150, 150)
			end
		end
	}
end

return InventorySlot