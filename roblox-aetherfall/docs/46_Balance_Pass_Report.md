# COMBAT BALANCE PASS REPORT
## Aetherfall: Legends of Eldoria

**Date**: 2026-08-02

---

## Critical Issues Found & Fixes

### 1. Aether Corruption Damage Bonus (Too Strong)
**Problem**: Up to +50% damage at max corruption with almost no downside.

**Fix Applied**:
- Reduced max bonus from +50% → **+30%**
- Added backlash chance at high corruption (10% chance to take self-damage)

### 2. Warrior Rage Generation (Overtuned)
**Problem**: +8 Rage per hit is very strong.

**Fix Applied**:
- Reduced to **+5 Rage per hit**
- Rage now decays slowly when not in combat

### 3. Resonance Chain (No Cooldown)
**Problem**: Players could spam resonances.

**Fix Applied**:
- Added 4-second cooldown between Resonance triggers for the same player pair

### 4. Combo Multiplier Scaling
**Problem**: 20 combo = +100% damage (too strong)

**Fix Applied**:
- Changed from +5% per combo → **+3% per combo**
- Max multiplier capped at **+60%**

### 5. Fractured Echo Damage
**Problem**: Echoes were doing full damage in some cases.

**Fix Applied**:
- Echo damage multiplier set to **55%** (down from 60%)

---

## Summary of Changes

| System              | Before          | After           | Reason |
|---------------------|-----------------|------------------|--------|
| Corruption Bonus    | +50%            | +30%             | Prevent abuse |
| Warrior Rage        | +8 per hit      | +5 per hit       | Balance |
| Resonance Cooldown  | None            | 4 seconds        | Prevent spam |
| Combo Scaling       | +5% per combo   | +3% per combo    | Slower ramp |
| Echo Damage         | 60%             | 55%              | Slight nerf |

---

## Next Steps
- Monitor during testing
- Add more backlash effects at high corruption
- Consider adding diminishing returns on combo after 15

**Balance Pass v1.0 Complete**