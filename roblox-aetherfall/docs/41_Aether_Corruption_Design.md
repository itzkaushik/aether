# AETHER CORRUPTION SYSTEM
## Aetherfall: Legends of Eldoria

**Cool Factor**: ★★★★☆  
**Category**: Progression + Combat  
**Difficulty**: Easy to ignore, Hard to master

---

## Concept

Every time a player uses an ability, they gain **Aether Corruption**. 

At high corruption levels, abilities become **stronger but riskier** (random mutations, backlash, or visual corruption effects).

This creates a **Risk vs Reward** gameplay loop.

---

## How It Works

### Beginner Experience
- Most players can ignore it and play normally.
- Corruption slowly builds but resets over time.

### Pro Experience
- Players learn when to **push corruption** for big power spikes
- Manage corruption before it reaches dangerous levels
- Use talents to benefit from corruption instead of suffering from it
- Time big abilities right before corruption peaks

---

## Corruption Levels

| Level       | Corruption % | Effect                              | Visual          |
|-------------|--------------|-------------------------------------|-----------------|
| Low         | 0–30%        | Normal                              | None            |
| Medium      | 31–60%       | +15% ability damage                 | Slight glow     |
| High        | 61–85%       | +35% damage, 10% chance of backlash | Red/purple aura |
| Critical    | 86–100%      | Massive power + random mutation     | Heavy corruption|

---

## Implementation Plan

- `AetherCorruptionManager.lua`
- Corruption builds on ability use
- Decay over time when not casting
- Visual corruption effects on player
- Random mutations at high corruption

This system rewards players who understand their limits.