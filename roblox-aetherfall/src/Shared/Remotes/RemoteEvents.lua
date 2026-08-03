-- RemoteEvents.lua
-- Reminder of all required RemoteEvents

-- Existing:
-- UpdatePlayerData, LevelUp, CombatHit, QuestProgress, ActivateAbility
-- SurgeStarted, UpdateCombo, UpdateCorruption, EchoActivated, UpdateUltimate, RequestDodge

-- NEW for Talent System:
-- SelectTalent (RemoteEvent) - Client → Server when player selects a talent

print("[Remotes] Create 'SelectTalent' RemoteEvent in ReplicatedStorage/AetherfallShared/Remotes/RemoteEvents/")