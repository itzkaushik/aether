-- Utils.lua
-- Shared utility functions

local Utils = {}

function Utils.FormatNumber(num)
	if num >= 1000000 then
		return string.format("%.1fM", num / 1000000)
	elseif num >= 10000 then
		return string.format("%.1fK", num / 1000)
	else
		return tostring(math.floor(num))
	end
end

function Utils.DeepCopy(original)
	local copy = {}
	for k, v in pairs(original) do
		if type(v) == "table" then
			copy[k] = Utils.DeepCopy(v)
		else
			copy[k] = v
		end
	end
	return copy
end

function Utils.GenerateId()
	return tostring(os.time()) .. "-" .. tostring(math.random(1000, 9999))
end

function Utils.Round(num, decimals)
	local mult = 10 ^ (decimals or 0)
	return math.floor(num * mult + 0.5) / mult
end

return Utils