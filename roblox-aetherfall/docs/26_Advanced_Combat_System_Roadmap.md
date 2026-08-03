# ADVANCED COMBAT SYSTEM - MASTER ROADMAP
## Aetherfall: Legends of Eldoria

**Status**: Planning Phase → Implementation  
**Owner**: Chief Engineer + Combat Team  
**Last Updated**: 2026-08-02

---

## PHASE 0: FOUNDATION (Current)

### Goals
- Create a scalable, maintainable combat framework
- Support 4 classes with unique playstyles
- Enable future expansion (new abilities, status effects, weapons)

### Core Principles
- Server-authoritative damage
- Client prediction for responsiveness
- Modular ability system
- Data-driven (abilities defined in tables)
- Animation-first design

---

## PHASE 1: CORE FRAMEWORK (Priority 1)

### 1.1 Ability System
- Ability data structure
- Cooldown management
- Resource cost system
- Activation types (Instant, Cast, Channel)

### 1.2 Resource System
- Mana (Mage)
- Rage (Warrior)
- Focus (Archer)
- Energy (Rogue)

### 1.3 Combat State Machine
- Idle → Attacking → Casting → Channeling → Stunned → Dead

### 1.4 Basic Ability Execution
- 4 starter abilities per class

---

## PHASE 2: COMBAT FEEL (Priority 2)

### 2.1 Animation Integration
- Attack animations per weapon type
- Ability cast animations
- Hit reactions

### 2.2 VFX System
- Projectile system
- Impact effects
- Status effect visuals

### 2.3 Feedback Systems
- Damage numbers
- Hitstop
- Camera shake
- Sound hooks

---

## PHASE 3: ADVANCED FEATURES (Priority 3)

- Status Effects (Burn, Poison, Stun, Bleed)
- Combo System
- Ultimate Abilities
- Weapon-specific movesets
- Boss ability patterns

---

## PHASE 4: POLISH & EXPANSION

- Ability trees (talent system)
- PvP balance hooks
- Animation blending
- Network optimization

---

## TRACKING DOCUMENTS (Will be maintained)

- `27_Ability_Database.md`
- `28_Animation_Requirements.md`
- `29_VFX_Particle_List.md`
- `30_Combat_State_Machine.md`
- `31_Resource_System_Design.md`
- `32_Status_Effects.md`

**This roadmap ensures we build the system methodically without missing components.**