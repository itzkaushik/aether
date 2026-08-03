# TECHNICAL ARCHITECTURE DOCUMENT
## Aetherfall: Legends of Eldoria
**Chief Engineer**: Arena Chief Engineer  
**Date**: 2026-08-02  
**Version**: 1.0

---

## 1. Architecture Overview

**Core Principles**:
- Modular design using ModuleScripts
- Client-Server separation via RemoteEvents & RemoteFunctions
- DataStore persistence
- ReplicatedStorage for shared code
- StarterPlayerScripts + StarterGui for client
- ServerScriptService for server authority

---

## 2. Folder Structure in Roblox Studio

```
Workspace
├── ServerScriptService
│   ├── AetherfallServer
│   │   ├── Main.server.lua
│   │   ├── DataManager.server.lua
│   │   ├── QuestManager.server.lua
│   │   ├── CombatManager.server.lua
│   │   └── EconomyManager.server.lua
├── ReplicatedStorage
│   ├── AetherfallShared
│   │   ├── Modules/
│   │   │   ├── ClassData.lua
│   │   │   ├── Leveling.lua
│   │   │   ├── QuestData.lua
│   │   │   ├── ItemData.lua
│   │   │   └── Utils.lua
│   │   └── Remotes/
│   │       ├── RemoteEvents (folder)
│   │       └── RemoteFunctions (folder)
├── StarterGui
│   └── AetherfallUI
│       ├── HUD (ScreenGui)
│       ├── InventoryUI (ScreenGui)
│       ├── QuestJournal (ScreenGui)
│       ├── ShopUI (ScreenGui)
│       └── ClassSelect (ScreenGui)
├── StarterPlayer
│   └── StarterPlayerScripts
│       ├── ClientMain.client.lua
│       ├── CombatClient.client.lua
│       └── UIController.client.lua
```

---

## 3. Systems Breakdown

### 3.1 Data Layer (DataManager)
- Player data schema:
```lua
{
    Level = 1,
    XP = 0,
    Class = "Warrior",
    Gold = 100,
    AetherCrystals = 0,
    Inventory = {},
    Equipment = { Weapon = nil, Armor = nil },
    QuestsCompleted = {},
    Stats = { Strength = 5, ... }
}
```

### 3.2 Class System
- Data-driven via `ClassData.lua` module
- Each class defines:
  - Base stats
  - Abilities table
  - Starter weapon

### 3.3 Combat System
- Server authoritative damage
- Client prediction for animations
- Enemies as NPC models with Humanoid

### 3.4 Quest System
- QuestData table-driven
- Progress tracked server-side
- Quest journal synced to client

### 3.5 Inventory & Economy
- Inventory as array of item IDs
- Equipment is separate table
- Shop uses RemoteFunctions for transactions

---

## 4. Remote Communication

### RemoteEvents
- `UpdatePlayerData`
- `QuestProgress`
- `CombatHit`
- `LevelUp`

### RemoteFunctions
- `GetPlayerData`
- `PurchaseItem`
- `EquipItem`

---

## 5. Data Persistence
- Use `DataStoreService`
- Key: `Player_UserId`
- Save on:
  - Player leaving
  - Every 5 minutes (autosave)
  - Level up events

---

## 6. Performance Considerations
- Use CollectionService for tagging entities
- StreamingEnabled = true
- Limit remote calls (throttle)
- ReplicatedStorage modules only for pure logic

---

## 7. Implementation Order (Recommended)
1. Shared Modules (ClassData, Leveling, Utils)
2. Remotes setup
3. DataManager
4. Player spawning + class selection
5. CombatManager
6. QuestManager
7. UI + Client controllers
8. Economy & Shop

---

**Chief Engineer Sign-off**: Architecture ready for implementation.