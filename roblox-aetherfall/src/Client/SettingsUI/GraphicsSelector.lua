-- GraphicsSelector.lua
-- Quality settings selector
-- Version 1.0 - Created 2026-08-02

local GraphicsSelector = {}

function GraphicsSelector.Create(parent)
	local frame = Instance.new("Frame")
	frame.Name = "GraphicsSelector"
	frame.Size = UDim2.new(1, 0, 0, 40)
	frame.BackgroundTransparency = 1
	frame.Parent = parent
	
	local label = Instance.new("TextLabel")
	label.Size = UDim2.new(0.4, 0, 1, 0)
	label.Text = "Graphics Quality"
	label.TextColor3 = Color3.fromRGB(237, 227, 200)
	label.Font = Enum.Font.GothamBold
	label.TextSize = 14
	label.BackgroundTransparency = 1
	label.Parent = frame
	
	local options = {"Low", "Medium", "High", "Ultra"}
	local buttons = {}
	
	for i, quality in ipairs(options) do
		local btn = Instance.new("TextButton")
		btn.Size = UDim2.new(0.12, 0, 0.7, 0)
		btn.Position = UDim2.new(0.45 + (i-1) * 0.13, 0, 0.15, 0)
		btn.Text = quality
		btn.BackgroundColor3 = (i == 3) and Color3.fromRGB(80, 140, 80) or Color3.fromRGB(50, 55, 70)
		btn.TextColor3 = Color3.fromRGB(237, 227, 200)
		btn.Font = Enum.Font.GothamBold
		btn.TextSize = 12
		btn.Parent = frame
		
		btn.MouseButton1Click:Connect(function()
			for _, b in pairs(buttons) do
				b.BackgroundColor3 = Color3.fromRGB(50, 55, 70)
			end
			btn.BackgroundColor3 = Color3.fromRGB(80, 140, 80)
			print("[Settings] Graphics set to:", quality)
		end)
		
		buttons[quality] = btn
	end
	
	return frame
end

return GraphicsSelector