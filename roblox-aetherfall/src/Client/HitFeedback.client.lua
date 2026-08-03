-- HitFeedback.client.lua
-- Camera shake and hitstop effects
-- Version 1.0 - Created 2026-08-02

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local TweenService = game:GetService("TweenService")

local player = Players.LocalPlayer
local camera = workspace.CurrentCamera

local HitFeedback = {}

function HitFeedback.CameraShake(intensity, duration)
	local originalCFrame = camera.CFrame
	
	local shakeTween = TweenService:Create(camera, TweenInfo.new(duration, Enum.EasingStyle.Quad), {
		CFrame = originalCFrame * CFrame.new(math.random(-intensity, intensity), math.random(-intensity, intensity), 0)
	})
	
	shakeTween:Play()
	
	task.delay(duration, function()
		if camera then
			camera.CFrame = originalCFrame
		end
	end)
end

function HitFeedback.Hitstop(duration)
	local originalTimeScale = game:GetService("RunService").Heartbeat:Wait()
	
	-- Simple hitstop simulation
	task.wait(duration)
end

-- Example usage from CombatClient or CombatManager
-- HitFeedback.CameraShake(0.8, 0.25)

return HitFeedback