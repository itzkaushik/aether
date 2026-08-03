# STATUS EFFECTS SYSTEM
## Aetherfall: Legends of Eldoria

**Version**: 1.0  
**Last Updated**: 2026-08-02

---

## STATUS EFFECTS

| Effect   | Type     | Duration | Stacks | Effect                          |
|----------|----------|----------|--------|---------------------------------|
| Burn     | DoT      | 4s       | Yes    | 8 damage per second             |
| Poison   | DoT      | 6s       | Yes    | 5 damage per second             |
| Bleed    | DoT      | 5s       | Yes    | 12 damage per second            |
| Stun     | CC       | 1.5s     | No     | Cannot act or move              |
| Slow     | CC       | 3s       | Yes    | -40% movement speed             |
| Root     | CC       | 2s       | No     | Cannot move                     |
| Silence  | CC       | 3s       | No     | Cannot cast abilities           |

---

## IMPLEMENTATION RULES

- Effects have unique IDs
- Effects can stack (with max stack limit)
- Effects have visual indicators
- Effects are removed on death
- Server authoritative

---

## FUTURE EFFECTS
- Fear, Charm, Knockback, Vulnerability, etc.

**Status effects will be stored in a module and applied via CombatManager.**