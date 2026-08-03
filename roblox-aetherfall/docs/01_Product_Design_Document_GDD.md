# PRODUCT DESIGN DOCUMENT (GDD)
## Aetherfall: Legends of Eldoria
**Product Designer**: Arena.ai Product Design Team  
**Date**: 2026-08-02  
**Version**: 1.0

---

## 1. Executive Summary
Aetherfall is an immersive fantasy adventure RPG where players become legendary heroes in the world of Eldoria. Players explore vast magical realms, complete epic quests, level up, gather powerful artifacts, and battle mythical creatures in a beautiful, story-rich environment.

**Vision**: Become the premier Roblox fantasy RPG experience with deep progression, social gameplay, and monetization-ready systems.

**Target Audience**: 9-18 years old, Roblox players who enjoy RPGs, adventure, and fantasy games.

---

## 2. Core Gameplay Loop
1. **Spawn in Hub** (Eldoria Village)
2. **Explore World** (Forest, Ruins, Caves, Mountains)
3. **Engage Quests** & Combat
4. **Level Up + Loot**
5. **Return to Hub** to upgrade gear, sell loot, accept new quests
6. **Repeat** with increasing challenge

---

## 3. Key Features (Advanced MVP Scope)

### 3.1 Player Progression
- Character creation: Choose class (Warrior, Mage, Archer, Rogue)
- Level 1–50 system
- Skill trees per class
- Experience (XP) from quests + combat

### 3.2 World & Exploration
- Multiple zones:
  - Eldoria Village (Hub)
  - Whispering Woods
  - Ancient Ruins
  - Dragonspire Mountains
- Teleporters between zones
- Collectibles & hidden secrets

### 3.3 Quest System
- Main Story Quests
- Side Quests
- Daily Quests
- Quest journal UI

### 3.4 Combat
- Melee (Warrior)
- Ranged + Magic (Archer/Mage)
- Basic combos & abilities
- Enemy AI (Aggro, patrol, attack)
- Simple damage + health system

### 3.5 Inventory & Economy
- 20-slot inventory
- Equipment slots (Weapon, Armor, Accessories)
- Sell & Buy system at shop
- Currency: Gold + Aether Crystals (premium)

### 3.6 Multiplayer
- Up to 8 players in a server
- Party system (future)
- Shared world events

### 3.7 Monetization (Hooks Ready)
- Gamepasses: Double XP, VIP, Extra Inventory Slots
- Developer Products: Aether Crystals packs
- Limited-time cosmetics

---

## 4. Core Mechanics

### Classes
| Class    | Playstyle       | Starting Weapon | Signature Ability   |
|----------|-----------------|-----------------|---------------------|
| Warrior  | Tank / Melee    | Sword           | Rage Slash          |
| Mage     | Ranged Magic    | Staff           | Fireball            |
| Archer   | Ranged DPS      | Bow             | Multi-Shot          |
| Rogue    | Stealth / Burst | Daggers         | Shadow Strike       |

### Leveling
- XP needed: `Level * 100 + 50`
- Rewards: Stat points + new abilities

### Health & Damage
- Base health: 100 + (Level * 10)
- Damage formula: BaseDamage * (1 + Level * 0.05)

---

## 5. Monetization & Retention
- 3 Gamepasses
- 2 Dev Products
- Daily login rewards
- Leaderboards (Top Level, Top Wealth)

---

## 6. Technical Constraints
- Must be performant on mobile
- Use RemoteEvents for all client-server communication
- Data persistence via DataStores
- No external dependencies

---

## 7. Success Metrics (KPIs)
- Average session time > 15 minutes
- Retention D1: 35%, D7: 15%
- Average level reached > 12
- 10% conversion to Gamepass

---

## 8. Future Roadmap (Post-MVP)
- Dungeon instances
- Mounts & pets
- PvP arenas
- Guilds & housing
- Boss raids

---

**Approved by Orchestrator & Chief Engineer**