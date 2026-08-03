# AETHERFALL SURGE SYSTEM
## Aetherfall: Legends of Eldoria

**Cool Factor**: ★★★★★  
**Category**: World + Combat  
**Difficulty**: Easy to understand, Hard to master

---

## Concept

During combat, random **Aetherfall Storms** can occur in the area. These storms temporarily **mutate or empower** player abilities, creating chaotic and exciting moments.

This directly ties into the core lore of the **Heart of Aether** shattering and magic raining from the sky.

---

## How It Works (Easy to Learn)

- Every 3–8 minutes, there is a chance for an **Aetherfall Surge** to trigger in the current zone.
- When active, all players in the area get a **Surge buff** for 45–90 seconds.
- The buff **randomly enhances** one of their abilities (different for each player).

**Beginner Experience**:  
“Cool! My Fireball is now bigger and has extra burn!”

**Pro Experience**:  
Players learn to:
- Position themselves to trigger surges
- Save powerful abilities for when a surge is active
- Coordinate with teammates during surges
- Predict surge timing based on zone danger level

---

## Surge Types (Examples)

| Surge Type       | Effect                                      | Visual                  | Class Synergy      |
|------------------|---------------------------------------------|-------------------------|--------------------|
| **Blazing Surge**    | Fire abilities deal +60% damage             | Red/orange aura         | Pyromancer         |
| **Arcane Surge**     | Cast times reduced by 50%                   | Purple glow             | Arcanist           |
| **Frost Surge**      | Frost abilities apply **Root**              | Blue crystals           | Cryomancer         |
| **Rage Surge**       | Warrior gains double Rage                   | Red aura                | Berserker          |
| **Shadow Surge**     | Rogue abilities have 30% chance to crit     | Dark smoke              | Assassin           |

---

## Technical Implementation Plan

1. **AetherfallSurgeManager.lua** (Server)
   - Zone-based surge scheduler
   - Random surge type selection
   - Apply temporary buffs to players in zone

2. **Client Visual Feedback**
   - Screen effect + particle storm
   - Ability icons glow when surged

3. **Integration**
   - Hook into `CombatManager`
   - Modify ability damage/cast time when surge is active

---

## Future Expansion

- Rare **Legendary Surges** (very powerful, very rare)
- **Negative Surges** (risk vs reward)
- **Surge Events** with bosses that only appear during surges

This system makes every fight feel potentially different.