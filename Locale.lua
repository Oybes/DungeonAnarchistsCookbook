local _, NS = ...

-- ============================================================
-- LOCALIZATION: English (en) & Danish (da)
-- ============================================================
NS.Locales = {
    en = {
        -- Tabs & Modes
        TAB_ROTATION       = "Rotation",
        TAB_TALENTS        = "Talents",
        TAB_GEAR           = "Gear",
        TAB_MILESTONES     = "Milestones",
        TAB_ACHIEVEMENTS   = "AI Ach",
        MODE_LEVELING      = "Leveling",
        MODE_ENDGAME       = "Endgame",
        MY_CLASS           = "My Class",
        MINI_HUD           = "Mini HUD",
        FLOW               = "Flow",
        LIST               = "List",

        -- Header & Footer
        CRAWLER_SUB        = "Crawler: |c%s%s|r  •  |c%s%s|r (Lvl %d)  •  |cffc4b9a6%s|r",
        PREVIEW_SUB        = "Preview: |c%s%s|r  •  |cffc4b9a6(Your class: %s Lvl %d)|r",
        AI_ALERTS_ON       = "AI Alerts: ON",
        AI_ALERTS_OFF      = "AI Alerts: OFF",
        KEYBINDS_ON        = "Keybinds: ON",
        KEYBINDS_OFF       = "Keybinds: OFF",
        COMBAT_HUD_ON      = "Combat-Only: ON",
        COMBAT_HUD_OFF     = "Combat-Only: OFF",
        BUFF_REMIND_ON     = "Buff Alerts: ON",
        BUFF_REMIND_OFF    = "Buff Alerts: OFF",
        MISSING_BUFF       = "Buff up:",
        CLICK_TO_CAST      = "Click to cast: %s",
        MISSING_PET        = "Mongo is missing! (Summon Pet)",
        UNSPENT_TALENTS    = "System AI: %d unspent Talent Pt(s)! (N)",
        GEAR_CAMP_REC_HDR  = "Safe Room Campfire Setup (Recommended Professions):",
        GEAR_DUNGEONS_HDR  = "Sponsor Loot Boxes — Dungeon Chase Gear:",
        GEAR_SOLO_HDR      = "Solo Crawler Loot — Open-World Quest Gear:",
        GEAR_SOLO_TIP      = "Don't vendor 'This Item Begins a Quest' drops — System AI says they hide big XP & unique loot!",
        GEAR_MODE_DUNGEON  = "Dungeons",
        GEAR_MODE_SOLO     = "Solo / Open-World",
        GEAR_CAMP_REF_HDR  = "Safe Room Buff Menu (WoW: Forever Campfires):",
        HUD_LABEL          = "HUD:",

        -- Rotation Tab
        NO_ROTATION        = "No rotation found for this variant, Crawler.",
        HOVER_SPELLS       = "Hover spells for Cookbook intel",
        OPENER_HDR         = "OPENER (Light the Fuse!):",
        LOOP_HDR           = "MAIN LOOP (Keep 'em Burning!):",
        TACTIC_NOTES       = "Cookbook Margin Notes (Previous Owners):",

        -- Talents Tab
        EXPORT_HDR         = "Talent Loadout Export String:",
        SELECT_ALL         = "Select All",
        EXPORT_HINT        = "Ctrl+C -> Open Talents (N) -> Import -> Ctrl+V. Don't mess it up, Crawler.",
        TALENT_NOTES_HDR   = "Key Talents, Strengths & Weaknesses:",
        STAT_PRIO_HDR      = "Crawler Stat Priority:",
        TALENT_ORDER_HDR   = "Cookbook Talent Path (Lvl 10 -> 60):",
        TALENT_NEXT_HDR    = "COOKBOOK PICK (Lvl %d):",
        TALENT_PRE10       = "Talents unlock at Level 10 — first pick:",
        TALENT_DOCK_TITLE  = "Cookbook Talent Advisor",
        TALENT_DOCK_NEXT   = "PUT POINT HERE (Lvl %d):",
        TALENT_DOCK_UP     = "Next Floor Picks:",

        -- Milestones Tab
        FILTER_UPCOMING    = "Filter: Current & Upcoming",
        FILTER_ALL         = "Filter: Show All Milestones",
        TEST_ALERT         = "Test Alert Popup",
        NO_MILESTONES      = "No specific milestones recorded for this class.",
        ALL_DONE_MS        = "All level milestones completed for your current level, Crawler!",
        TAG_NOW            = "[NOW!]",
        TAG_SOON           = "[SOON]",
        TAG_OK             = "[OK]",

        -- Achievements Tab
        ACH_HEADER         = "|cffffc857System AI Achievements:|r |cffffffff%d / %d unlocked|r",
        ACH_ACTIVE_SUB     = "Active — tracking kills, professions, campfires & chaos.",
        ACH_DISABLED_SUB   = "Disabled (opt-out) — 0 event tracking and no popups.",
        ACH_ON             = "Achievements: ON",
        ACH_OFF            = "Achievements: OFF",
        ANNOUNCE_OFF       = "Chat Announce: OFF",
        ANNOUNCE_PARTY     = "Announce: Party/Raid",
        ANNOUNCE_GUILD     = "Announce: Guild",
        ANNOUNCE_SAY       = "Announce: Say",
        ANNOUNCE_SET       = "Achievement chat announce set to: |cffffd100%s|r.",
        TEST_POPUP         = "Test Popup",
        RESET_ACH          = "Reset Ach",
        RESET_ACH_CONFIRM  = "Click again!",
        ACH_RESET_MSG      = "All System AI Achievements have been reset.",
        ACH_UNLOCKED       = "[UNLOCKED]",
        ACH_LOCKED         = "[LOCKED]",
        CAT_ALL            = "All",

        -- HUD & Flow
        PRESS_NOW          = "PRESS NOW",
        WAIT_CD            = "WAIT %.1fs",
        NEXT_UP            = "NEXT",
        READY              = "READY",
        NO_ACTIVE_SPELLS   = "No active spells",
        CHECK_TRAINER      = "Check Class Trainer or switch variant",
        MISSING_SHORT      = "! Trainer:",
        MISSING_TRAINER    = "System AI: Visit your Class Trainer, Crawler!",
        MISSING_UNLOCK_AT  = "• %s (Unlocked at Level %d)",
        HUD_TOOLTIP_HINT   = "(Right-click: Set keybind  •  Ctrl+Scroll: Scale HUD)",
        NOT_LEARNED        = "Not learned",
        MISSING_TAG        = "[MISSING! Lvl %d]",

        -- Popups & Minimap
        UNDERSTOOD         = "Got it",
        OPEN_COOKBOOK      = "Open Cookbook",
        KB_TITLE           = "|cffffc857Keybind for:|r |cffffffff%s|r",
        SAVE               = "Save",
        AUTO               = "Auto",
        CANCEL             = "Cancel",
        MM_LEFT            = "Left-click: Open/close Cookbook",
        MM_RIGHT           = "Right-click: Toggle Mini-Rotation HUD",
        MM_DRAG            = "Drag to move button",

        -- Chat Messages
        WELCOME_MSG        = "Welcome back, Crawler |c%s%s|r (%s Lvl %d) — active build: |cffffd100%s (%s)|r. Type |cff00ff00/dac|r or |cff00ff00/cookbook|r.",
        POS_RESET          = "Window positions reset.",
        HUD_SWITCHED       = "HUD view switched to: |cffffd100%s|r",
        FLOW_NAME          = "Dynamic Flow",
        LIST_NAME          = "Full List",
        KB_TOGGLED         = "Keybinds on Flow icons: %s",
        SCALE_SET          = "HUD scale set to |cffffd100%d%%|r.",
        LANG_SET           = "Language set to |cffffd100English|r.",
        ACH_ENABLED_MSG    = "System AI Achievements are now |cff2ee58aENABLED|r. (Opt-out with |cffffd100/dac ach off|r)",
        ACH_DISABLED_MSG   = "System AI Achievements are now |cffff5252DISABLED|r (0 tracking / no popups).",
        MISSING_CHAT       = "|cffff5252Missing rotation spells:|r |cffffd100%s|r — Visit your Class Trainer!",
        NO_UPCOMING_MS     = "System AI: No upcoming milestones within the next 5 levels.",
        UPCOMING_MS_HDR    = "Current & upcoming milestones (Lvl %d-%d):",
        SOON_MS_CHAT       = "System AI: Coming up at Level %d — |cffffd100%s|r. Type |cff00ff00/dac|r for details.",
    },

    da = {
        -- Tabs & Modes
        TAB_ROTATION       = "Rotation",
        TAB_TALENTS        = "Talents",
        TAB_GEAR           = "Gear",
        TAB_MILESTONES     = "Milestones",
        TAB_ACHIEVEMENTS   = "AI Ach",
        MODE_LEVELING      = "Leveling",
        MODE_ENDGAME       = "Endgame",
        MY_CLASS           = "Min Class",
        MINI_HUD           = "Mini HUD",
        FLOW               = "Flow",
        LIST               = "Liste",

        -- Header & Footer
        CRAWLER_SUB        = "Crawler: |c%s%s|r  •  |c%s%s|r (Lvl %d)  •  |cffc4b9a6%s|r",
        PREVIEW_SUB        = "Preview: |c%s%s|r  •  |cffc4b9a6(Din class er %s Lvl %d)|r",
        AI_ALERTS_ON       = "AI Alerts: TIL",
        AI_ALERTS_OFF      = "AI Alerts: FRA",
        KEYBINDS_ON        = "Keybinds: TIL",
        KEYBINDS_OFF       = "Keybinds: FRA",
        COMBAT_HUD_ON      = "Kun i Kamp: TIL",
        COMBAT_HUD_OFF     = "Kun i Kamp: FRA",
        BUFF_REMIND_ON     = "Buff-Tjek: TIL",
        BUFF_REMIND_OFF    = "Buff-Tjek: FRA",
        MISSING_BUFF       = "Husk Buff:",
        CLICK_TO_CAST      = "Klik for at kaste: %s",
        MISSING_PET        = "Mongo mangler! (Tilkald Pet)",
        UNSPENT_TALENTS    = "System AI: %d ubrugt(e) Talent Point(s)! (N)",
        GEAR_CAMP_REC_HDR  = "Safe Room Campfire-Setup (Anbefalede Professions):",
        GEAR_DUNGEONS_HDR  = "Sponsor Loot Boxes — Dungeon Chase Gear:",
        GEAR_SOLO_HDR      = "Solo Crawler Loot — Open-World Quest Gear:",
        GEAR_SOLO_TIP      = "Saelg aldrig 'This Item Begins a Quest'-drops — System AI siger de gemmer paa stor XP & unikt loot!",
        GEAR_MODE_DUNGEON  = "Dungeons",
        GEAR_MODE_SOLO     = "Solo / Open-World",
        GEAR_CAMP_REF_HDR  = "Safe Room Buff-Menu (WoW: Forever Campfires):",
        HUD_LABEL          = "HUD:",

        -- Rotation Tab
        NO_ROTATION        = "Ingen rotation fundet for denne variant, Crawler.",
        HOVER_SPELLS       = "Hover spells for Cookbook-noter",
        OPENER_HDR         = "OPENER (Taend Lunten!):",
        LOOP_HDR           = "ROTATION (Hold Trykket!):",
        TACTIC_NOTES       = "Cookbook Margin-noter (Fra Tidligere Ejere):",

        -- Talents Tab
        EXPORT_HDR         = "Talent Loadout Export-streng:",
        SELECT_ALL         = "Marker alt",
        EXPORT_HINT        = "Ctrl+C -> Aabn Talents (N) -> Import -> Ctrl+V. Lad vaere med at do, Crawler.",
        TALENT_NOTES_HDR   = "Vigtige Talents, Styrker & Svagheder:",
        STAT_PRIO_HDR      = "Crawler Stat-Prioritet:",
        TALENT_ORDER_HDR   = "Cookbook Talent-Sti (Lvl 10 -> 60):",
        TALENT_NEXT_HDR    = "COOKBOOK VALG (Lvl %d):",
        TALENT_PRE10       = "Talents laases op paa Level 10 — foerste valg:",
        TALENT_DOCK_TITLE  = "Cookbook Talent-Guide",
        TALENT_DOCK_NEXT   = "SAET POINT HER (Lvl %d):",
        TALENT_DOCK_UP     = "Naeste Etape Talents:",

        -- Milestones Tab
        FILTER_UPCOMING    = "Filter: Aktuelle & Kommende",
        FILTER_ALL         = "Filter: Vis alle Milestones",
        TEST_ALERT         = "Test Alert-Popup",
        NO_MILESTONES      = "Ingen specifikke milestones registreret for denne class.",
        ALL_DONE_MS        = "Alle level-milestones er klaret for dit nuvaerende level, Crawler!",
        TAG_NOW            = "[NU!]",
        TAG_SOON           = "[SNART]",
        TAG_OK             = "[OK]",

        -- Achievements Tab
        ACH_HEADER         = "|cffffc857System AI Achievements:|r |cffffffff%d / %d laast op|r",
        ACH_ACTIVE_SUB     = "Aktiv — sporer kills, professions, campfires & kaos.",
        ACH_DISABLED_SUB   = "Deaktiveret (opt-out) — 0 event-tracking og ingen popups.",
        ACH_ON             = "Achievements: TIL",
        ACH_OFF            = "Achievements: FRA",
        ANNOUNCE_OFF       = "Skriv i Chat: FRA",
        ANNOUNCE_PARTY     = "Chat: Party/Raid",
        ANNOUNCE_GUILD     = "Chat: Guild",
        ANNOUNCE_SAY       = "Chat: Say",
        ANNOUNCE_SET       = "Achievement chat-annoncering sat til: |cffffd100%s|r.",
        TEST_POPUP         = "Test Popup",
        RESET_ACH          = "Nulstil Ach",
        RESET_ACH_CONFIRM  = "Klik igen!",
        ACH_RESET_MSG      = "Alle System AI Achievements er nu nulstillet.",
        ACH_UNLOCKED       = "[LAAST OP]",
        ACH_LOCKED         = "[LAAST]",
        CAT_ALL            = "Alle",

        -- HUD & Flow
        PRESS_NOW          = "TRYK NU",
        WAIT_CD            = "VENT %.1fs",
        NEXT_UP            = "NAESTE",
        READY              = "KLAR",
        NO_ACTIVE_SPELLS   = "Ingen aktive spells",
        CHECK_TRAINER      = "Tjek Trainer eller skift variant",
        MISSING_SHORT      = "! Trainer:",
        MISSING_TRAINER    = "System AI: Besoeg din Class Trainer, Crawler!",
        MISSING_UNLOCK_AT  = "• %s (Laast op paa Level %d)",
        HUD_TOOLTIP_HINT   = "(Hoejreklik: Saet keybind  •  Ctrl+Scroll: Skaler HUD)",
        NOT_LEARNED        = "Ikke laert",
        MISSING_TAG        = "[MANGLER! Lvl %d]",

        -- Popups & Minimap
        UNDERSTOOD         = "Forstaaet",
        OPEN_COOKBOOK      = "Aabn Cookbook",
        KB_TITLE           = "|cffffc857Keybind for:|r |cffffffff%s|r",
        SAVE               = "Gem",
        AUTO               = "Auto",
        CANCEL             = "Annuller",
        MM_LEFT            = "Venstreklik: Aabn/luk Cookbook",
        MM_RIGHT           = "Hoejreklik: Toggle Mini-Rotation HUD",
        MM_DRAG            = "Traek for at flytte knappen",

        -- Chat Messages
        WELCOME_MSG        = "Velkommen tilbage, Crawler |c%s%s|r (%s Lvl %d) — aktiv build: |cffffd100%s (%s)|r. Skriv |cff00ff00/dac|r eller |cff00ff00/cookbook|r.",
        POS_RESET          = "Vinduespositioner nulstillet.",
        HUD_SWITCHED       = "HUD-visning skiftet til: |cffffd100%s|r",
        FLOW_NAME          = "Dynamisk Flow",
        LIST_NAME          = "Fuld Liste",
        KB_TOGGLED         = "Keybinds paa Flow-ikoner: %s",
        SCALE_SET          = "HUD stoerrelse sat til |cffffd100%d%%|r.",
        LANG_SET           = "Sprog sat til |cffffd100Dansk|r.",
        ACH_ENABLED_MSG    = "System AI Achievements er nu |cff2ee58aAKTIVERET|r. (Opt-out med |cffffd100/dac ach off|r)",
        ACH_DISABLED_MSG   = "System AI Achievements er nu |cffff5252DEAKTIVERET|r (0 tracking / ingen popups).",
        MISSING_CHAT       = "|cffff5252Mangler at laere rotation-spells:|r |cffffd100%s|r — Besoeg din Class Trainer!",
        NO_UPCOMING_MS     = "System AI: Ingen kommende milestones inden for de naeste 5 levels.",
        UPCOMING_MS_HDR    = "Aktuelle & kommende milestones (Lvl %d-%d):",
        SOON_MS_CHAT       = "System AI: Snart paa Level %d — |cffffd100%s|r. Skriv |cff00ff00/dac|r for detaljer.",
    },
}

function NS.GetLang()
    return (NS.DB and NS.DB.lang) or "en"
end

function NS.L(key)
    local lang = NS.GetLang()
    local tbl = NS.Locales[lang] or NS.Locales.en
    return tbl[key] or NS.Locales.en[key] or key
end

function NS.SetLang(lang)
    if lang ~= "en" and lang ~= "da" then return end
    if not NS.DB then return end
    NS.DB.lang = lang
    NS.Print(NS.L("LANG_SET"))
    if NS.RefreshUI then NS.RefreshUI() end
    if NS.RefreshHUD then NS.RefreshHUD() end
end

-- English requirement descriptions for all 74 System AI Achievements
NS.AchDescEN = {
    open_cookbook = "Open Dungeon Anarchist's Cookbook for the first time.",
    barefoot_kill = "Kill an enemy with NO boots equipped (empty Feet slot).",
    barefoot_10 = "Kill 10 enemies with no boots equipped.",
    naked_kill = "Kill an enemy with NO pants equipped (empty Legs slot).",
    close_call = "Kill an enemy while below 10% HP.",
    fall_damage = "Take falling damage in the world.",
    drown_damage = "Take drowning damage underwater.",
    hearthstone_use = "Use your Hearthstone.",
    jump_100 = "Jump 100 times.",
    dance_emote = "Use /dance in-game.",
    yell_chat = "Yell something in /yell chat.",
    big_crit_500 = "Land a single hit/crit of at least 500 damage.",
    big_crit_1500 = "Land a single hit/crit of at least 1,500 damage.",
    kill_1 = "Kill your first enemy.",
    kill_50 = "Kill 50 enemies.",
    kill_250 = "Kill 250 enemies.",
    kill_1000 = "Kill 1,000 enemies.",
    critter_10 = "Kill 10 innocent Critters.",
    critter_50 = "Kill 50 Critters.",
    boss_1 = "Kill a Rare, Rare-Elite, or Boss.",
    boss_10 = "Kill 10 Rares or Bosses.",
    beast_25 = "Kill 25 Beasts.",
    beast_100 = "Kill 100 Beasts.",
    undead_25 = "Kill 25 Undead.",
    undead_100 = "Kill 100 Undead.",
    demon_15 = "Kill 15 Demons.",
    demon_50 = "Kill 50 Demons.",
    humanoid_50 = "Kill 50 Humanoids.",
    humanoid_200 = "Kill 200 Humanoids.",
    elemental_20 = "Kill 20 Elementals.",
    dragonkin_15 = "Kill 15 Dragonkin.",
    giant_10 = "Kill 10 Giants.",
    mechanical_15 = "Kill 15 Mechanicals.",
    campfire_1 = "Light a Campfire or skill up Cooking.",
    campfire_10 = "Light 10 Campfires.",
    cooking_50 = "Reach Cooking skill 50.",
    cooking_150 = "Reach Cooking skill 150.",
    firstaid_1 = "Use a Bandage or skill up First Aid.",
    firstaid_150 = "Reach First Aid skill 150.",
    fishing_1 = "Cast Fishing or skill up Fishing.",
    fishing_100 = "Reach Fishing skill 100.",
    prof_skill_75 = "Reach skill 75 in any profession.",
    prof_skill_150 = "Reach skill 150 in any profession.",
    prof_skill_225 = "Reach skill 225 in any profession.",
    prof_skill_300 = "Reach skill 300 in any profession.",
    gather_herb = "Skill up Herbalism or gather an herb.",
    gather_mine = "Skill up Mining or mine a node.",
    gather_skin = "Skill up Skinning or skin a beast.",
    craft_engineering = "Skill up Engineering.",
    craft_alchemy = "Skill up Alchemy.",
    craft_enchanting = "Skill up Enchanting.",
    craft_blacksmithing = "Skill up Blacksmithing.",
    craft_tailoring = "Skill up Tailoring.",
    craft_leatherworking = "Skill up Leatherworking.",
    death_1 = "Die for the first time.",
    death_10 = "Die 10 times.",
    death_25 = "Die 25 times.",
    level_up_1 = "Gain 1 level.",
    level_10 = "Reach Level 10.",
    level_20 = "Reach Level 20.",
    level_30 = "Reach Level 30.",
    level_40 = "Reach Level 40.",
    level_50 = "Reach Level 50.",
    level_60 = "Reach Level 60.",
    quest_10 = "Turn in 10 quests.",
    quest_50 = "Turn in 50 quests.",
    quest_150 = "Turn in 150 quests.",
    loot_rare = "Loot a Rare (blue) or Epic (purple) item.",
    loot_epic = "Loot an Epic (purple) item.",
    gold_10 = "Hold at least 10 Gold.",
    gold_100 = "Hold at least 100 Gold.",
    enter_dungeon = "Enter a 5-player Dungeon.",
    enter_raid = "Enter a Raid instance.",
    join_group = "Join a Party or Raid.",
}

function NS.GetAchDesc(ach)
    if not ach then return "" end
    if NS.GetLang() == "en" and NS.AchDescEN[ach.id] then
        return NS.AchDescEN[ach.id]
    end
    return ach.desc or ""
end
