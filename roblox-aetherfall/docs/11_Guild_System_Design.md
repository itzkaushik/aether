# GUILD SYSTEM DESIGN DOCUMENT
## Aetherfall: Legends of Eldoria

**Product Designer + Chief Engineer**

### Core Features
- Guild Creation (Level 10+ requirement)
- Guild Ranks (Leader, Officer, Member, Recruit)
- Guild Bank (Shared inventory)
- Guild Leveling (XP from members)
- Guild Chat (Separate channel)
- Guild Perks (Buffs, cosmetics)
- Guild Wars (Future)

### Data Schema
```lua
Guild = {
    Name = "",
    Level = 1,
    XP = 0,
    Members = {},
    Bank = {},
    Perks = {},
    Created = os.time()
}
```

### Planned Systems
- Guild Hall (Instance)
- Guild Quests
- Guild Leaderboards

### Monetization
- Guild creation Gamepass
- Guild cosmetic packs

**Status**: Design complete. Ready for implementation.