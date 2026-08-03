# COMBAT SYSTEM IMPLEMENTATION PLAN
## Aetherfall: Legends of Eldoria

**Current Phase**: Planning Complete → Implementation Starting

---

## IMPLEMENTATION ORDER (Strict)

### Step 1: Core Modules (Today)
1. Create `AbilityData.lua` (from database)
2. Create `ResourceManager.lua`
3. Create `CombatState.lua`
4. Update `CombatManager.server.lua`

### Step 2: Ability Execution
1. Server function to activate abilities
2. Cooldown tracking per player
3. Resource deduction
4. Damage calculation

### Step 3: Client Integration
1. `AbilityController.client.lua`
2. Input binding (number keys)
3. Ability UI (cooldowns)

### Step 4: Animation + VFX
1. Basic attack animations
2. Ability cast animations
3. Projectile VFX
4. Impact effects

### Step 5: Polish
1. Damage numbers
2. Hitstop
3. Camera shake
4. Status effect visuals

---

## TRACKING RULES

- Every file created will be logged here
- Every function will have comments
- All changes will be tracked in this document

**We will not skip steps.**