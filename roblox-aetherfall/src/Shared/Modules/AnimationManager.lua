-- AnimationManager.lua
-- Handles animation loading and playing for combat
-- Version 1.0 - Created 2026-08-02

local AnimationManager = {}

local loadedAnimations = {}

function AnimationManager.LoadAnimation(humanoid, animationId, name)
	if not humanoid then return nil end
	
	local animator = humanoid:FindFirstChild("Animator")
	if not animator then
		animator = Instance.new("Animator")
		animator.Parent = humanoid
	end
	
	local animation = Instance.new("Animation")
	animation.AnimationId = animationId
	animation.Name = name
	
	local track = animator:LoadAnimation(animation)
	loadedAnimations[name] = track
	
	return track
end

function AnimationManager.PlayAnimation(humanoid, name, priority)
	local track = loadedAnimations[name]
	if track then
		track:Play()
		if priority then
			track.Priority = priority
		end
	end
end

function AnimationManager.StopAnimation(name)
	local track = loadedAnimations[name]
	if track then
		track:Stop()
	end
end

return AnimationManager