-- VFXManager.lua
-- Handles visual effects for combat
-- Version 1.0 - Created 2026-08-02

local VFXManager = {}

function VFXManager.PlayProjectile(startPos, targetPos, vfxType)
	-- Placeholder for future particle implementation
	print("[VFX] Playing projectile:", vfxType)
	
	-- In real implementation:
	-- Create part with trail + particle emitter
	-- Tween from startPos to targetPos
end

function VFXManager.PlayImpact(position, vfxType)
	print("[VFX] Playing impact at:", position, vfxType)
	
	-- Future: Create explosion effect, sparks, etc.
end

function VFXManager.PlayStatusEffect(target, effectType)
	print("[VFX] Playing status effect:", effectType, "on", target.Name)
end

return VFXManager