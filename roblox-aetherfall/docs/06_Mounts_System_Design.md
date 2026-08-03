# MOUNTS & TRAVEL SYSTEM
## Aetherfall: Legends of Eldoria

**Product Designer & Chief Engineer**

### Overview
Players can unlock and ride majestic mounts to travel faster across the world of Eldoria. Mounts also provide cosmetic flair and status.

### Mount Types (MVP)
| Mount Name         | Speed Boost | Rarity     | Unlock Method          | Model Key     |
|--------------------|-------------|------------|------------------------|---------------|
| Swift Stag         | +40%        | Common     | Level 10 Quest         | stag          |
| Ember Wolf         | +55%        | Rare       | 500 Gold + Level 15    | wolf          |
| Crystal Drake      | +75%        | Epic       | Gamepass / Crystals    | drake         |

### Features
- Mount selection UI (accessed via NPC or hotkey M)
- Mount summoning / unsummoning
- Speed boost applied to character
- Mounts persist across sessions
- Mount animations (idle, walk, gallop)

### Technical Implementation
- `MountData.lua` module
- MountManager.server.lua
- Client mount controller
- RemoteFunction for purchasing mounts

### Monetization
- Crystal Drake sold as Gamepass or Dev Product
- Limited-time special mounts

### Future Expansion
- Mount customization (colors, saddles)
- Flying mounts
- Mount combat abilities