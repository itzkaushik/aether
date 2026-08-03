# UI/UX DESIGN DOCUMENT
## Aetherfall: Legends of Eldoria
**UI/UX Designer**: Arena UI Design Team  
**Date**: 2026-08-02

---

## 1. Design Philosophy
- Dark fantasy aesthetic: Deep navy, gold accents, parchment textures
- Clean, readable typography
- Mobile-friendly touch targets (min 44px)
- Consistent iconography
- Responsive layouts

---

## 2. Main Screens

### 2.1 Class Selection Screen (First Join)
- Full-screen overlay with 4 class cards
- Each card: Icon + Name + Short description + "Select" button
- Background: Dramatic fantasy scene
- Top bar: Game title "AETHERFALL"

### 2.2 HUD (Always visible)
- Top-left: Level & XP bar (circular progress + numeric)
- Top-center: Current quest tracker (compact)
- Top-right: Gold + Aether Crystals icons + amounts
- Bottom-left: Health & Mana bars
- Bottom-center: Quick ability bar (4 slots)
- Bottom-right: Mini-map placeholder (future)

### 2.3 Inventory Screen (Key: I)
- Grid layout (4x5)
- Drag-and-drop equipment slots
- Item tooltip on hover
- Filters: All / Weapons / Armor / Consumables
- Close button

### 2.4 Quest Journal (Key: J)
- Tabs: Main | Side | Daily
- List of active quests
- Progress bars per quest
- Quest description panel (right side)
- Reward preview

### 2.5 Shop Screen
- NPC interaction opens modal
- Tabs: Weapons / Armor / Consumables
- Item grid with price & buy button
- Player currency display

---

## 3. Color Palette
- Primary: `#1A2533` (Dark Navy)
- Accent Gold: `#C9A227`
- Accent Purple: `#6A4C93`
- Text: `#EDE3C8`
- Success: `#2E8B57`
- Danger: `#B22222`

---

## 4. Fonts
- Headers: `GothamBold`
- Body: `Gotham`
- Fantasy flair: `FantasyFont` (custom if possible)

---

## 5. Interaction Patterns
- All buttons: Hover scale + gold border
- Notifications: Top-center toast messages
- Confirmation dialogs: For purchases
- Loading spinners: On data sync

---

## 6. Accessibility
- High contrast text
- Screen reader labels (where possible)
- Touch-friendly large buttons
- Color-blind friendly icons

---

**UI Designer Sign-off**: Ready for implementation.