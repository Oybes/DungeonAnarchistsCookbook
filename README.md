# Dungeon Anarchist's Cookbook *(25th Edition — WoW: Forever)*

> *"You will not break me."*

![Dungeon Anarchist's Cookbook](screenshots/showcase_main.jpg)

**Dungeon Anarchist's Cookbook** is a lightweight, zero-dependency **World of Warcraft: Forever** (`1.60.1`) companion addon designed to keep your class rotation, talent progression, chase gear, questing QoL, and leveling milestones right at your fingertips — wrapped in a dark leather-and-gold tome UI inspired by *Dungeon Crawler Carl*.

---

## Features

### Get Your Unique Crawler Number! (System AI Crawler Registry & Leaderboard)
- Every character using the Cookbook gets a persistent, unique **Crawler #** synced automatically across your account, **Guild, Party & Raid** via WoW's built-in addon messaging.
- **Companion Pets Included:** Pet classes (**Warlock** & **Hunter**) automatically display their active companion alongside their Crawler name (*Carl & Princess Donut* style!).
- **Achievement Leaderboard:** Syncs each Crawler's unlocked **System AI Achievements (`X/74`)** with a 1-click **Sort: # / Sort: Top Ach** toggle.
- Click your golden **`Crawler #`** badge in the Cookbook header (or type `/dac crawlers`) to open the Registry & QoL control bar.

### Dynamic Rotation Flow HUD, Clickable Self-Buffs & Recovery
- **Live Icon Queue** (`[PRESS NOW] » [Next 2] [Next 3] [Next 4]`) that automatically skips unlearned spells, level-gated spells, active DoTs/debuffs, active self-buffs/pets, and spells on cooldown — with full **Paladin Seal & Judgement** tracking.
- **One-Click Self-Buff & Pet Reminder Bar (All 9 Classes):** Out of combat, click the reminder bar directly below the Flow HUD to cast your missing self-buff, aura, or summon your pet.
- **One-Click Out-of-Combat Recovery Strip:** When low on Mana (<65%) or HP (<70%) out of combat, the bar seamlessly offers one-click **Drink Water / Eat Food / Create Healthstone / Conjure Water** — 100% combat-lockdown safe!
- **Combat-Only Auto-Hide & ST/AoE Toggle:** Hide the HUD outside combat/targeting, and switch between **Single Target (`ST`)** and **`AoE`** with one click.
- **Auto-Detected Keybinds** (including ElvUI) + right-click any icon for a custom keybind, plus `Ctrl + MouseWheel` HUD scaling and saved window positions.

### Smart Talent Advisor, Export Strings & Glowing `NEXT` Highlight
- **All 9 Classes, 54 Maxroll Builds** (26 Leveling + 28 Endgame) with automatic Class & Level detection.
- **Live Docked Talent Advisor:** Docks directly beside WoW's Talent Window, reads your actual learned talent ranks (`C_Traits`), skips talents you've already maxed, and updates the instant you click **Apply Changes**.
- **Glowing `NEXT` Highlight:** When you have unspent talent points, places a glowing emerald **`NEXT`** border directly on top of your next recommended talent button!
- Ready-to-copy **Talent Loadout Export Strings**, full Level 10–60 leveling order, and stat priorities.

### System AI Loot Appraisal, Chase Gear & Campfire Buffs
- **System AI Loot Appraisal (Item Tooltips):** Hovering over equippable gear appends a live **`[Cookbook AI]`** stat-match verdict tailored to your WoW: Forever class (including Warlock Spirit scaling with Life Tap!).
- **Solo / Open-World & Dungeon Chase Gear:** Toggle between **Solo / Open-World Quest Chase Gear** (auto-filtered by faction & class) and **Dungeon Chase Gear**, plus WoW: Forever **Campfire Profession** recommendations.

### Crawler QoL Suite (All Toggleable!)
- **Floor Boss Prep Checklist:** Automatically scans your readiness when entering a Dungeon or Raid (Soul Shards, Healthstone, Soulstone, Water, Poisons, Buffs/Pet, Unspent Talents) — or run `/dac prep` anytime.
- **Opt-In Auto-Accept & Auto-Turn-In Quests (`/dac quest`):** Automatically accepts non-trivial quests and turns in completed quests. **Hold `Shift`** at an NPC to pause, and automatically stops when **2+ reward choices** exist so you always pick your own loot.
- **Mordecai's Scrap & Repair (`/dac junk` & `/dac repair`):** Optional Auto-Sell Gray Junk & Auto-Repair at vendors with System AI chat commentary.

### 74 Optional "System AI" Achievements, Claimable Loot Boxes & Sound
- Sarcastic *Dungeon Crawler Carl*-style achievements for combat, professions, campfires, quests, loot, and chaotic moments (*Barefoot Brawler*, *Mongo Is Appalled!*, etc.).
- **Claimable DCC Loot Boxes & Fanfare Sound:** Achievement popups feature a **`Claim Box!`** button that rolls Bronze / Silver / Gold / Platinum / Celestial DCC Loot Boxes with hilarious rewards, plus optional fanfare sound (`Sound: ON/OFF`) and optional Party/Guild announcements.
- Completely optional — toggle off anytime in the **AI Ach** tab or with `/dac ach off` (unregisters all tracking events with zero overhead).
- **English & Danish UI (`EN / DA`)** — switch anytime via the top-right `EN / DA` button.

![System AI Achievements & Flow HUD](screenshots/showcase_achievements.jpg)

---

## Installation

### Option 1: CurseForge App (Recommended)
1. Open the **CurseForge App** and select **World of Warcraft (WoW: Forever)**.
2. Search for **Dungeon Anarchist's Cookbook** and click **Install**.

### Option 2: Manual Installation (Windows, macOS & Linux)
Download the latest release `.zip` from [GitHub Releases](https://github.com/Oybes/DungeonAnarchistsCookbook/releases) and extract the `DungeonAnarchistsCookbook` folder into your WoW: Forever `AddOns` directory:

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

> **Note:** Make sure the folder is named **`DungeonAnarchistsCookbook`** and that `DungeonAnarchistsCookbook.toc` is directly inside it. Restart WoW (or type `/reload` in-game) and enable the addon in the AddOns list.

---

## Slash Commands
- `/dac` or `/cookbook` — Open/close the Cookbook
- `/dac crawlers` — Open the System AI Crawler Registry & QoL toggles
- `/dac sync` — Sync Crawler numbers & achievement scores with Guild/Party/Raid
- `/dac hud` — Toggle the Rotation Flow HUD
- `/dac flow` — Switch between Dynamic Flow and Full List view
- `/dac aoe` — Toggle between Single Target and AoE rotation
- `/dac combat` — Toggle Combat-Only HUD auto-hide
- `/dac buffs` — Toggle clickable Self-Buff / Recovery bar
- `/dac kb` — Toggle keybind overlays on Flow icons
- `/dac scale 1.2` — Set HUD scale (`0.6` – `1.8`)
- `/dac prep` — Open the Floor Boss Prep Checklist
- `/dac quest` — Toggle Auto-Accept & Auto-Turn-In Quests
- `/dac appraisal` — Toggle System AI Loot Appraisal on item tooltips
- `/dac junk` / `/dac repair` — Toggle Mordecai's Auto-Sell Gray Junk & Auto-Repair
- `/dac alerts` — Show upcoming class milestones in chat
- `/dac ach on` / `/dac ach off` — Enable/disable System AI Achievements
- `/dac sound` — Toggle achievement fanfare sound
- `/dac announce` — Cycle achievement chat announcements (`off` / `party` / `guild`)
- `/dac lang en` / `/dac lang da` — Switch UI language
- `/dac reset` — Reset window positions

---

## Credits & Acknowledgements

- **Class Guides, Talent Builds & Rotations:** All class leveling/endgame builds, talent export strings, rotations, and unlock tables are sourced from **[Maxroll.gg — WoW: Forever Class Guides](https://maxroll.gg/wow-forever/class-guides)**. Please visit Maxroll.gg for the full in-depth written guides, gear progression, and updates!
- **Theme & Inspiration:** The name, UI flavor, quotes, loot boxes, and System AI achievement humor are an unofficial fan tribute to the ***Dungeon Crawler Carl*** book series by **Matt Dinniman** (including *The Dungeon Anarchist's Cookbook*). This addon is not affiliated with or endorsed by Matt Dinniman or Maxroll.gg.
