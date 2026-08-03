# ENEMY AI BEHAVIOR DOCUMENT
## Aetherfall: Legends of Eldoria

### Enemy Types & Behavior

| Enemy          | Type     | Behavior                          | Special Ability          |
|----------------|----------|-----------------------------------|--------------------------|
| Wolf           | Melee    | Pack hunter, fast attacks         | Bleed                    |
| Skeleton       | Melee    | Slow but tanky                    | Shield Bash              |
| Goblin         | Ranged   | Throws rocks, runs away when low  | Poison darts             |
| Troll          | Tank     | High health, slow                 | Ground slam (AoE)        |
| Dire Bear      | Melee    | Charges player                    | Stun on hit              |
| Wyvern         | Flying   | Swoops down                       | Fire breath              |

### AI States
1. Idle / Patrol
2. Aggro (detect player)
3. Chase
4. Attack
5. Flee (low health)
6. Dead

### Implementation
- State machine in CombatManager
- Line of sight + hearing
- Different difficulty scaling by zone

**Ready for implementation.**