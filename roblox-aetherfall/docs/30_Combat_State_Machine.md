# COMBAT STATE MACHINE
## Aetherfall: Legends of Eldoria

**Version**: 1.0  
**Last Updated**: 2026-08-02

---

## STATES

| State          | Description                        | Allowed Transitions                  |
|----------------|------------------------------------|--------------------------------------|
| Idle           | Default state                      | Attack, Cast, Move                   |
| Attacking      | Performing basic attack            | Idle, Stunned                        |
| Casting        | Channeling cast time               | CastComplete, Interrupted            |
| Channeling     | Maintaining channel                | ChannelEnd, Interrupted              |
| Stunned        | Cannot act                         | Idle (after duration)                |
| Dead           | Health = 0                         | None                                 |

---

## STATE MACHINE LOGIC

```lua
CombatState = {
    Current = "Idle",
    Transitions = {
        Idle = {"Attacking", "Casting", "Stunned"},
        Attacking = {"Idle", "Stunned"},
        Casting = {"Idle", "Stunned"},
        -- etc
    }
}
```

---

## IMPLEMENTATION
- Server will be the source of truth for state
- Client will predict state changes
- State changes fire events to sync animations and VFX

**Document will be updated during implementation.**