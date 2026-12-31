# Dungeon Anarchist's Cookbook *(25th Edition — WoW: Forever)*

> *"You will not break me."*

![Dungeon Anarchist's Cookbook](screenshots/showcase_main.jpg)

**Dungeon Anarchist's Cookbook** is a lightweight, zero-dependency **World of Warcraft: Forever** (`1.60.1`) companion addon designed to keep your class rotation, talent loadouts, and important leveling unlocks right at your fingertips — wrapped in a dark tome UI inspired by *Dungeon Crawler Carl*.

---

## Features

- **Automatic Class & Level Detection**
  - Detects your class and level automatically, switching between **Leveling** (< 60) and **Endgame** (60) guides with all **54 builds** across all 9 classes.
- **Dynamic Rotation Flow HUD**
  - Live icon queue (`[PRESS NOW] » [Next 2] [Next 3] [Next 4]`) that automatically skips unlearned spells, active DoTs/debuffs on your target, active self-buffs/pets, and spells on cooldown.
  - **Auto-detected Keybinds** from your Action Bars (including ElvUI) + right-click any icon to set a custom keybind.
  - **Resizable HUD** (`Ctrl + MouseWheel` directly on the HUD, `- / +` buttons, or `/dac scale 1.2`) and 1-click toggle between **Flow** and **Full List** view.
  - **Missing Spell Alerts:** Automatically notifies you when you've reached the level for a rotation spell you haven't trained yet.
- **Talents & One-Click Export**
  - Ready-to-copy **Talent Loadout Export Strings** for every leveling and endgame variant, plus key talent highlights and stat priorities.
- **Class Milestones & Level-Up Alerts**
  - Tracks essential class quests, forms, totems, pets, trainer visits, and recommended spec switches — with automatic chat reminders and a dismissible pop-up banner on level-up.
- **74 Optional "System AI" Achievements (Full Opt-Out)**
  - Fun, sarcastic *Dungeon Crawler Carl*-style achievements for combat, professions, campfires, quests, loot, and chaotic moments (like *Barefoot Brawler* and *Mongo Is Appalled!*).
  - Completely optional — toggle off anytime in the **AI Ach** tab or with `/dac ach off` (unregisters all tracking events with zero overhead).
- **English & Danish UI (`EN / DA`)**
  - Switch languages anytime via the top-right `EN / DA` button or `/dac lang en` / `/dac lang da`.

![System AI Achievements & Flow HUD](screenshots/showcase_achievements.jpg)

---

## Installation

### Option 1: CurseForge App (Recommended)
1. Open the **CurseForge App** and select **World of Warcraft (WoW: Forever)**.
2. Search for **Dungeon Anarchist's Cookbook** and click **Install**.

### Option 2: Manual Installation (Windows, macOS & Linux)
Download the latest release `.zip` (or clone this repository) and extract the `DungeonAnarchistsCookbook` folder into your WoW: Forever `AddOns` directory:

- **Windows:**
  ```text
  C:\Program Files (x86)\World of Warcraft\_forever_\Interface\AddOns\DungeonAnarchistsCookbook
  ```
- **macOS:**
  ```text
  /Applications/World of Warcraft/_forever_/Interface/AddOns/DungeonAnarchistsCookbook
  ```
- **Linux (Lutris / Wine):**
  ```text
  ~/Games/battlenet/drive_c/Program Files (x86)/World of Warcraft/_forever_/Interface/AddOns/DungeonAnarchistsCookbook
  ```
- **Linux / Steam Deck (Steam Proton):**
  ```text
  ~/.local/share/Steam/steamapps/compatdata/<APPID>/pfx/drive_c/Program Files (x86)/World of Warcraft/_forever_/Interface/AddOns/DungeonAnarchistsCookbook
  ```

> **Note:** Make sure the folder is named **`DungeonAnarchistsCookbook`** (not `DungeonAnarchistsCookbook-main`) and that `DungeonAnarchistsCookbook.toc` is directly inside it. Restart WoW (or type `/reload` in-game) and enable the addon in the AddOns list.

---

## Slash Commands
- `/dac` or `/cookbook` — Open/close the Cookbook
- `/dac hud` — Toggle the Rotation Flow HUD
- `/dac flow` — Switch between Dynamic Flow and Full List view
- `/dac kb` — Toggle keybind overlays on Flow icons
- `/dac scale 1.2` — Set HUD scale (`0.6` – `1.8`)
- `/dac alerts` — Show upcoming class milestones in chat
- `/dac ach on` / `/dac ach off` — Enable/disable System AI Achievements
- `/dac lang en` / `/dac lang da` — Switch UI language
- `/dac reset` — Reset window positions

---

## Credits & Acknowledgements

- **Class Guides, Talent Builds & Rotations:** All class leveling/endgame builds, talent export strings, rotations, and unlock tables are sourced from **[Maxroll.gg — WoW: Forever Class Guides](https://maxroll.gg/wow-forever/class-guides)**. Please visit Maxroll.gg for the full in-depth written guides, gear progression, and updates!
- **Theme & Inspiration:** The name, UI flavor, quotes, and System AI achievement humor are an unofficial fan tribute to the ***Dungeon Crawler Carl*** book series by **Matt Dinniman** (including *The Dungeon Anarchist's Cookbook*). This addon is not affiliated with or endorsed by Matt Dinniman or Maxroll.gg.
