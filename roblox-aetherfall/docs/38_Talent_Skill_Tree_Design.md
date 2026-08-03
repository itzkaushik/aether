# TALENT & SKILL TREE DESIGN
## Aetherfall: Legends of Eldoria

**Philosophy**: Easy to Learn, Hard to Master

---

## Overview

A **Talent Tree** gives players long-term progression and meaningful choices. It should feel rewarding at every level without overwhelming new players.

---

## Core Design Principles

### Beginner Friendly
- Simple choices with clear descriptions
- Visual tree with clear paths
- No "wrong" choices (respec available)

### Pro Depth
- Multiple viable builds per class
- Synergies between talents
- Powerful late-game choices
- Build-crafting potential

---

## Talent Tree Structure

### 3 Paths per Class (Choose 1 Main Path + Hybrid Options)

**Example: Mage Talent Tree**

| Path          | Focus                     | Playstyle                     | Difficulty |
|---------------|---------------------------|-------------------------------|------------|
| **Pyromancer**    | Fire damage + Burn        | Aggressive AoE                | Easy       |
| **Arcanist**      | Arcane + Crit             | Precision + Burst             | Medium     |
| **Cryomancer**    | Frost + Control           | Crowd Control + Utility       | Medium     |

Each path has **3 Tiers** (5 points each = 15 points total per path)

### Talent Example (Mage - Pyromancer)

**Tier 1**
- **Blazing Fury** — +10% Fire damage
- **Hot Streak** — 15% chance to reset Fireball cooldown on crit

**Tier 2**
- **Inferno** — Fireball leaves burning ground
- **Pyroclasm** — Every 3rd Fireball deals 50% more damage

**Tier 3 (Ultimate Talent)**
- **Meteor Shower** — Ultimate ability: Call down multiple meteors

---

## Implementation Plan

### Phase 1: Foundation
- Talent Data structure
- Points system (1 point per level after 10)
- Basic UI (3 columns)

### Phase 2: Depth
- Talent synergies
- Respec system
- Visual feedback when talents are active

### Phase 3: Polish
- Talent tooltips with numbers
- Build saving
- Visual tree with lines connecting talents

---

## Tracking

Progress will be recorded in the main tracker.