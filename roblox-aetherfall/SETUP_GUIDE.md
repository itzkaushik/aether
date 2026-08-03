# AETHERFALL - Roblox Studio Setup Guide

## STEP-BY-STEP SETUP (Advanced MVP)

1. **Open Roblox Studio**
   - Create a **New Baseplate**

2. **Enable Streaming**
   - Workspace → Properties → StreamingEnabled = **true**

3. **Create Folder Structure**
   - In **ReplicatedStorage** create:
     - Folder: `AetherfallShared`
       - Folder: `Modules`
       - Folder: `Remotes`
   - In **ServerScriptService** create:
     - Folder: `AetherfallServer`

4. **Paste Scripts**

   **ReplicatedStorage/AetherfallShared/Modules/**
   - Paste `ClassData.lua`
   - Paste `Leveling.lua`
   - Paste `ItemData.lua`
   - Paste `QuestData.lua`
   - Paste `Utils.lua`

   **ReplicatedStorage/AetherfallShared/Remotes/**
   - Create Folder: `RemoteEvents`
     - Create RemoteEvent named: `UpdatePlayerData`
     - Create RemoteEvent named: `LevelUp`
     - Create RemoteEvent named: `CombatHit`
     - Create RemoteEvent named: `QuestProgress`
   - Create Folder: `RemoteFunctions`
     - Create RemoteFunction named: `PurchaseItem`
     - Create RemoteFunction named: `EquipItem`

   **ServerScriptService/AetherfallServer/**
   - Create Script named: `Main` → Paste `Main.server.lua`
   - Create Script named: `DataManager` → Paste `DataManager.server.lua`
   - Create Script named: `CombatManager` → Paste `CombatManager.server.lua`
   - Create Script named: `QuestManager` → Paste `QuestManager.server.lua`
   - Create Script named: `EconomyManager` → Paste `EconomyManager.server.lua`

   **StarterPlayer/StarterPlayerScripts/**
   - Create LocalScript: `ClientMain` → Paste `ClientMain.client.lua`
   - Create LocalScript: `UIController` → Paste `UIController.client.lua`
   - Create LocalScript: `CombatClient` → Paste `CombatClient.client.lua`

   **StarterGui/**
   - The `UIController` script creates the UIs automatically.

5. **Test the Game**
   - Press **Play**
   - Class selection screen should appear
   - You can level up, gain gold, open inventory (I), journal (J)

6. **Next Steps**
   - Add real world map, NPCs, enemies using CombatManager.SpawnEnemy()
   - Improve UI visuals
   - Add gamepasses in Monetization tab

---

**Enterprise Build Complete** - All systems are modular, scalable, and ready for iteration.