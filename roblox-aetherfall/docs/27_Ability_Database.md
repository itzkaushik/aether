# ABILITY DATABASE
## Aetherfall: Legends of Eldoria

**Version**: 1.0  
**Last Updated**: 2026-08-02  
**Purpose**: Single source of truth for all abilities

---

## ABILITY DATA STRUCTURE

```lua
Ability = {
    Id = "fireball",
    Name = "Fireball",
    Class = "Mage",
    Type = "Cast",           -- Instant, Cast, Channel, Passive
    ResourceCost = { Type = "Mana", Amount = 35 },
    Cooldown = 4.5,
    CastTime = 1.2,
    Range = 40,
    Damage = { Base = 45, Scaling = { Intelligence = 1.8 } },
    StatusEffects = { "Burn" },
    VFX = "FireballProjectile",
    Animation = "Cast_Fireball",
    Description = "..."
}
```

---

## CLASS ABILITIES (Starter Set)

### WARRIOR

| Id              | Name            | Type     | Cost     | CD   | Damage     | Effect       |
|-----------------|-----------------|----------|----------|------|------------|--------------|
| rage_slash      | Rage Slash      | Instant  | Rage 20  | 3.0  | 28         | -            |
| shield_bash     | Shield Bash     | Instant  | Rage 15  | 6.0  | 18         | Stun 1.5s    |
| battle_cry      | Battle Cry      | Instant  | Rage 30  | 12.0 | -          | +Damage Buff |
| whirlwind       | Whirlwind       | Channel  | Rage 40  | 15.0 | 12/tick    | AoE          |

### MAGE

| Id              | Name            | Type     | Cost     | CD   | Damage     | Effect       |
|-----------------|-----------------|----------|----------|------|------------|--------------|
| fireball        | Fireball        | Cast     | Mana 35  | 4.5  | 45         | Burn         |
| arcane_bolt     | Arcane Bolt     | Instant  | Mana 20  | 2.0  | 22         | -            |
| frost_nova      | Frost Nova      | Instant  | Mana 40  | 8.0  | 15         | Slow + Root  |
| meteor          | Meteor          | Cast     | Mana 65  | 18.0 | 85         | AoE + Burn   |

### ARCHER

| Id              | Name            | Type     | Cost     | CD   | Damage     | Effect       |
|-----------------|-----------------|----------|----------|------|------------|--------------|
| multi_shot      | Multi-Shot      | Instant  | Focus 25 | 5.0  | 18 x3      | -            |
| piercing_arrow  | Piercing Arrow  | Cast     | Focus 30 | 7.0  | 52         | Pierce       |
| rain_of_arrows  | Rain of Arrows  | Channel  | Focus 45 | 14.0 | 10/tick    | AoE          |
| hunters_mark    | Hunter's Mark   | Instant  | Focus 15 | 10.0 | -          | +Damage Debuff |

### ROGUE

| Id              | Name            | Type     | Cost     | CD   | Damage     | Effect       |
|-----------------|-----------------|----------|----------|------|------------|--------------|
| shadow_strike   | Shadow Strike   | Instant  | Energy 25| 4.0  | 38         | Backstab     |
| poison_blade    | Poison Blade    | Instant  | Energy 20| 6.0  | 15         | Poison       |
| vanish          | Vanish          | Instant  | Energy 35| 12.0 | -          | Stealth      |
| fan_of_knives   | Fan of Knives   | Instant  | Energy 40| 10.0 | 22 x5      | AoE          |

---

## NOTES
- All abilities are stored in `AbilityData.lua`
- Damage scaling uses player stats
- Future: Add talent tree modifiers

**This is the single source of truth for abilities.**