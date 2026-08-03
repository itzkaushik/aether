# ANIMATION REQUIREMENTS
## Aetherfall: Legends of Eldoria

**Version**: 1.0  
**Last Updated**: 2026-08-02

---

## PLAYER ANIMATIONS NEEDED

### Universal
- Idle
- Walk
- Run
- Jump
- Fall
- Land
- Death
- Victory

### Class-Specific Attack Animations
| Class    | Weapon       | Animations Needed                     |
|----------|--------------|---------------------------------------|
| Warrior  | Sword        | Light Attack, Heavy Attack, Block     |
| Mage     | Staff        | Cast 1, Cast 2, Channel               |
| Archer   | Bow          | Draw, Release, Quick Shot             |
| Rogue    | Daggers      | Stab, Slash, Backstab                 |

### Ability Animations (Per Class)
- Warrior: RageSlash, ShieldBash, Whirlwind
- Mage: FireballCast, FrostNova, MeteorCast
- Archer: MultiShot, PiercingArrow, RainOfArrows
- Rogue: ShadowStrike, PoisonBlade, Vanish

### Mount Animations
- Mount_Idle
- Mount_Walk
- Mount_Run
- Mount_Jump
- Mount_Summon
- Mount_Despawn

---

## ENEMY ANIMATIONS
- Idle
- Walk
- Attack (melee/ranged)
- Special Attack
- Death
- Hit Reaction

---

## IMPLEMENTATION PLAN
1. Create Animation folders in ReplicatedStorage
2. Use `AnimationTrack` system
3. Priority system: Action > Movement
4. Blend between animations

**Document will be updated as animations are created.**