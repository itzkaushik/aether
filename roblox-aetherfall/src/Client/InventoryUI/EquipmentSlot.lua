-- EquipmentSlot.lua
-- Reusable equipment slot (Weapon, Armor, etc.)
-- Version 1.0 - Created 2026-08-02

local EquipmentSlot = {}

function EquipmentSlot.Create(slotName)
	local slot = Instance.new("Frame")
	slot.Name = slotName
	slot.Size = UDim2.new(0, 60, 0, 60)
	slot.BackgroundColor3 = Color3.fromRGB(55, 45, 35)
	slot.BorderSizePixel = 2
	slot.BorderColor3 = Color3.fromRGB(201, 162, 39)
	
	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(1, 0, 0.3, 0)
	label.Text = slotName
	label.TextColor3 = Color3.fromRGB(200, 180, 140)
	label.Font = Enum.Font.GothamBold
	label.TextSize = 11
	label.BackgroundTransparency = 1
	label.Parent = slot
	
	-- Item Icon
	local icon = Instance.new("ImageLabel")
	icon.Name = "Icon"
	icon.Size = UDim2.new(0.7, 0, 0.7, 0)
	icon.Position = UDim2.new(0.15, 0, 0.25, 0)
	icon.BackgroundTransparency = 1
	icon.Image = ""
	icon.Parent = slot
	
	return slot
end

return EquipmentSlot