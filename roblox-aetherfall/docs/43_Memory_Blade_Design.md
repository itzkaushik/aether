# MEMORY BLADE / LIVING WEAPONS SYSTEM
## Aetherfall: Legends of Eldoria

**Cool Factor**: ★★★★☆  
**Category**: Combat + Items  
**Difficulty**: Easy to use, Hard to master

---

## Concept

Weapons **remember** the last 3 abilities used by the player. After using 3 abilities, the weapon can **replay** them as a powerful finisher.

This makes weapons feel **alive** and gives players a reason to think about ability order.

---

## How It Works

- Every ability used is stored in the weapon's "memory"
- After 3 abilities, the player can activate **Memory Strike**
- Memory Strike replays the 3 abilities in sequence with bonus damage

**Beginner**: Uses it occasionally for big damage.  
**Pro**: Carefully plans ability order to create the strongest Memory Strikes.

---

## Implementation

- `MemoryBladeManager.lua`
- Track last 3 abilities per player
- Memory Strike ability (shared or class-specific)