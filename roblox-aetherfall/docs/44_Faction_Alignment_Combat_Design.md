# FACTION ALIGNMENT COMBAT SYSTEM
## Aetherfall: Legends of Eldoria

**Cool Factor**: ★★★★☆  
**Category**: World + PvP  
**Difficulty**: Easy to understand, Deep world reactivity

---

## Concept

Fighting near faction NPCs or in faction-controlled territory gives **temporary buffs or debuffs** based on your faction standing.

This makes the world feel **alive** and gives meaning to faction choice.

---

## How It Works

- Each zone has a **dominant faction**
- If you're aligned with that faction → **Buff**
- If you're against that faction → **Debuff**
- Fighting near faction NPCs can trigger special events

**Beginner**: Gets small buffs/debuffs without thinking much.  
**Pro**: Uses faction standing strategically, switches factions, or avoids certain zones.

---

## Implementation

- `FactionAlignmentManager.lua`
- Track player faction standing
- Apply zone-based buffs/debuffs