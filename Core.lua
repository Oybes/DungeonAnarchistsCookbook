local ADDON_NAME, NS = ...

NS.AddonName = "Dungeon Anarchist's Cookbook"
NS.ShortName = "DAC"
NS.Edition = "25th Edition"
NS.Version = "1.10.1"

NS.ClassOrder = {
    "DRUID", "HUNTER", "MAGE", "PALADIN", "PRIEST",
    "ROGUE", "SHAMAN", "WARLOCK", "WARRIOR"
}

-- Dungeon Crawler Carl flavor quotes for the footer & System AI alerts
NS.FlavorQuotes = {
    "\"You will not break me.\" — Carl",
    "\"GODDAMMIT DONUT!\" — Carl",
    "\"Carl, this build is simply FABULOUS.\" — Princess Donut",
    "\"Mongo is appalled if you skip your class quests.\" — Princess Donut",
    "\"NEW ACHIEVEMENT! You actually read the guide!\" — System AI",
    "\"Don't die out there, Crawler. Bad for ratings.\" — System AI",
    "\"Always check your milestones before pulling the whole room.\" — Cookbook Note",
    "\"Explosives sold separately. Follow the rotation.\" — Cookbook 25th Ed.",
}

NS.AlertSubtitles = {
    "System AI: \"Try not to die before you pick this up, Crawler.\"",
    "Princess Donut: \"Carl! Tell them to go get this immediately!\"",
    "Cookbook Margin Note: \"Previous owners who skipped this died on Floor 3.\"",
    "System AI: \"Reward: Not being completely useless in dungeons.\"",
}

function NS.GetRandomQuote()
    local idx = math.random(1, #NS.FlavorQuotes)
    return NS.FlavorQuotes[idx]
end

function NS.GetRandomAlertSubtitle()
    local idx = math.random(1, #NS.AlertSubtitles)
    return NS.AlertSubtitles[idx]
end

function NS.GetClassColor(classToken)
    if RAID_CLASS_COLORS and RAID_CLASS_COLORS[classToken] then
        local c = RAID_CLASS_COLORS[classToken]
        return c.r, c.g, c.b, c.colorStr or string.format("ff%02x%02x%02x", c.r * 255, c.g * 255, c.b * 255)
    end
    return 0.85, 0.65, 0.25, "ffd9a640"
end

function NS.GetSpellIcon(spellId, spellName)
    if C_Spell and C_Spell.GetSpellTexture then
        if spellId and spellId > 0 then
            local ok, tex = pcall(C_Spell.GetSpellTexture, spellId)
            if ok and tex then return tex end
        end
        if spellName and spellName ~= "" then
            local ok, tex = pcall(C_Spell.GetSpellTexture, spellName)
            if ok and tex then return tex end
        end
    end
    if GetSpellTexture then
        if spellId and spellId > 0 then
            local ok, tex = pcall(GetSpellTexture, spellId)
            if ok and tex then return tex end
        end
        if spellName and spellName ~= "" then
            local ok, tex = pcall(GetSpellTexture, spellName)
            if ok and tex then return tex end
        end
    end
    return "Interface\\Icons\\INV_Misc_QuestionMark"
end

function NS.PlayAlertSound()
    if PlaySound then
        local ok = pcall(PlaySound, (SOUNDKIT and SOUNDKIT.ACHIEVEMENT_MENU_OPEN) or 888, "Master")
        if not ok then
            pcall(PlaySound, 888)
        end
    end
end

function NS.Print(msg)
    DEFAULT_CHAT_FRAME:AddMessage("|cffff8c00[Cookbook]|r " .. tostring(msg))
end

function NS.GetPlayerInfo()
    local localizedClass, classToken = UnitClass("player")
    local level = UnitLevel("player") or 1
    local name = UnitName("player") or "Crawler"
    return classToken or "WARRIOR", localizedClass or "Warrior", level, name
end

function NS.InitDB()
    local classToken, _, level = NS.GetPlayerInfo()
    if type(DungeonAnarchistsCookbookDB) ~= "table" then
        DungeonAnarchistsCookbookDB = {}
    end
    local db = DungeonAnarchistsCookbookDB
    if db.mode == nil then
        db.mode = (level >= 60) and "endgame" or "leveling"
    end
    if db.variantIndex == nil then
        db.variantIndex = 1
    end
    if db.activeTab == nil then
        db.activeTab = "rotation"
    end
    if db.viewClass == nil then
        db.viewClass = classToken
    end
    if db.showAlerts == nil then
        db.showAlerts = true
    end
    if db.showHUD == nil then
        db.showHUD = false
    end
    if db.hidePassedMilestones == nil then
        db.hidePassedMilestones = false
    end
    if db.hudSectionIndex == nil then
        db.hudSectionIndex = 1
    end
    if db.hudMode == nil then
        db.hudMode = "flow" -- "flow" (dynamic) or "list" (full list)
    end
    if db.hudScale == nil then
        db.hudScale = 1.0
    end
    if db.showKeybinds == nil then
        db.showKeybinds = true
    end
    if db.hudCombatOnly == nil then
        db.hudCombatOnly = false
    end
    if db.showBuffReminder == nil then
        db.showBuffReminder = true
    end
    if db.gearMode == nil then
        db.gearMode = "solo" -- "solo" (Open-World Quests) or "dungeons"
    end
    if type(db.customKeybinds) ~= "table" then
        db.customKeybinds = {}
    end
    if db.lang == nil then
        db.lang = "en"
    end
    if type(db.positions) ~= "table" then
        db.positions = {}
    end
    NS.DB = db
end

function NS.GetActiveClassData()
    local token = (NS.DB and NS.DB.viewClass) or select(1, NS.GetPlayerInfo())
    return NS.Data[token], token
end

function NS.GetActiveModeData()
    local cData, token = NS.GetActiveClassData()
    if not cData then return nil, nil, token end
    local mode = (NS.DB and NS.DB.mode) or "leveling"
    local mData = cData[mode] or cData.leveling
    return mData, mode, token
end

function NS.GetActiveVariant()
    local mData = NS.GetActiveModeData()
    if not mData or not mData.variants or #mData.variants == 0 then return nil, 1 end
    local idx = (NS.DB and NS.DB.variantIndex) or 1
    if idx < 1 or idx > #mData.variants then
        idx = 1
        if NS.DB then NS.DB.variantIndex = 1 end
    end
    return mData.variants[idx], idx
end

function NS.GetActiveTalentPath()
    if not NS.TalentPaths then return nil end
    local _, mode, classToken = NS.GetActiveModeData()
    local variant = NS.GetActiveVariant()
    if not classToken or not mode or not variant then return nil end
    local cPaths = NS.TalentPaths[classToken]
    if not cPaths then return nil end
    local mPaths = cPaths[mode] or cPaths.leveling
    if not mPaths then return nil end
    return mPaths[variant.name] or mPaths["Default"]
end

function NS.DedupeMilestones(rawList)
    if not rawList then return {} end
    local out = {}
    local trainerByLevel = {}
    local seenOther = {}

    local function AddSpellsToTrainer(entry, titleStr)
        if not titleStr or titleStr == "" then return end
        local cleaned = titleStr:gsub("%.+$", ""):gsub("%s+and%s+", ", ")
        for part in cleaned:gmatch("[^,]+") do
            local spell = part:match("^%s*(.-)%s*$")
            if spell and spell ~= "" then
                local low = spell:lower()
                if not entry._seenSpells[low] then
                    entry._seenSpells[low] = true
                    table.insert(entry._spells, spell)
                end
            end
        end
    end

    for _, m in ipairs(rawList) do
        local catLow = (m.category or ""):lower()
        if catLow:find("trainer") then
            local lvl = m.level or 0
            local existing = trainerByLevel[lvl]
            if not existing then
                existing = {
                    level = m.level,
                    label = m.label,
                    category = m.category,
                    title = "",
                    detail = m.detail or "",
                    _spells = {},
                    _seenSpells = {},
                }
                trainerByLevel[lvl] = existing
                table.insert(out, existing)
            end
            AddSpellsToTrainer(existing, m.title)
        else
            local key = string.format("%d|%s|%s", m.level or 0, catLow, (m.title or ""):lower())
            if not seenOther[key] then
                seenOther[key] = true
                table.insert(out, m)
            end
        end
    end

    for _, e in pairs(trainerByLevel) do
        e.title = table.concat(e._spells, ", ")
        e._spells = nil
        e._seenSpells = nil
    end

    return out
end

function NS.GetMilestonesForLevel(classToken, targetLevel)
    local cData = NS.Data[classToken]
    if not cData or not cData.milestones then return {} end
    local hits = {}
    for _, m in ipairs(cData.milestones) do
        if m.level == targetLevel then
            table.insert(hits, m)
        end
    end
    return NS.DedupeMilestones(hits)
end

function NS.GetUpcomingMilestones(classToken, currentLevel, lookahead)
    lookahead = lookahead or 2
    local cData = NS.Data[classToken]
    if not cData or not cData.milestones then return {} end
    local hits = {}
    for _, m in ipairs(cData.milestones) do
        if m.level > 0 and m.level >= currentLevel and m.level <= (currentLevel + lookahead) then
            table.insert(hits, m)
        end
    end
    return NS.DedupeMilestones(hits)
end

function NS.CheckLevelAlerts(level, isLevelUp)
    local classToken, localizedClass = NS.GetPlayerInfo()
    local hits = NS.GetMilestonesForLevel(classToken, level)
    if #hits > 0 then
        local _, _, _, colorHex = NS.GetClassColor(classToken)
        NS.Print(string.format("|cffffd100NEW ACHIEVEMENT!|r |c%s%s Level %d|r — %s", colorHex, localizedClass, level, NS.L("CHECK_COOKBOOK_CHAT")))
        for _, m in ipairs(hits) do
            local line = string.format("  |cffff8c00[%s]|r %s", m.category or "Unlock", m.title or "")
            if m.detail and m.detail ~= "" then
                line = line .. " |cffc4b9a6(" .. m.detail .. ")|r"
            end
            DEFAULT_CHAT_FRAME:AddMessage(line)
        end
        if NS.DB and NS.DB.showAlerts and NS.ShowAlertBanner then
            NS.ShowAlertBanner(level, hits)
        end
    elseif isLevelUp then
        local upcoming = NS.GetUpcomingMilestones(classToken, level + 1, 1)
        if #upcoming > 0 then
            NS.Print(string.format(NS.L("SOON_MS_CHAT"), upcoming[1].level, upcoming[1].title))
        end
    end
end

-- Event frame
local eventFrame = CreateFrame("Frame")
eventFrame:RegisterEvent("ADDON_LOADED")
eventFrame:RegisterEvent("PLAYER_LOGIN")
eventFrame:RegisterEvent("PLAYER_LEVEL_UP")

eventFrame:SetScript("OnEvent", function(self, event, arg1)
    if event == "ADDON_LOADED" and arg1 == ADDON_NAME then
        NS.InitDB()
    elseif event == "PLAYER_LOGIN" then
        NS.InitDB()
        if NS.InitCrawlerRegistry then NS.InitCrawlerRegistry() end
        if NS.InitAchievementsDB then NS.InitAchievementsDB() end
        if NS.UpdateAchievementEvents then NS.UpdateAchievementEvents() end
        local classToken, localizedClass, level, playerName = NS.GetPlayerInfo()
        NS.DB.viewClass = classToken
        if level >= 60 and NS.DB.autoSwitchedEndgame ~= true then
            NS.DB.mode = "endgame"
            NS.DB.autoSwitchedEndgame = true
        end

        if NS.RefreshKnownSpells then NS.RefreshKnownSpells() end
        if NS.BuildUI then
            NS.BuildUI()
        end

        local _, _, _, colorHex = NS.GetClassColor(classToken)
        local variant = NS.GetActiveVariant()
        local vName = variant and variant.name or "Standard"
        local cEntry = NS.GetMyCrawlerEntry and NS.GetMyCrawlerEntry()
        local displayWho = cEntry and string.format("#%d %s", cEntry.num or 3, NS.FormatCrawlerName(cEntry)) or playerName
        NS.Print(string.format(NS.L("WELCOME_MSG"), colorHex, displayWho, localizedClass, level, vName, NS.DB.mode))

        NS.CheckLevelAlerts(level, false)
    elseif event == "PLAYER_LEVEL_UP" then
        local newLevel = tonumber(arg1) or UnitLevel("player")
        if newLevel >= 60 and NS.DB then
            NS.DB.mode = "endgame"
            NS.DB.variantIndex = 1
        end
        NS.CheckLevelAlerts(newLevel, true)
        if NS.RefreshUI then
            NS.RefreshUI()
        end
    end
end)

-- Slash commands
SLASH_DUNGEONANARCHISTSCOOKBOOK1 = "/dac"
SLASH_DUNGEONANARCHISTSCOOKBOOK2 = "/cookbook"
SlashCmdList["DUNGEONANARCHISTSCOOKBOOK"] = function(msg)
    msg = (msg or ""):lower():match("^%s*(.-)%s*$")
    if msg == "hud" then
        if NS.ToggleHUD then NS.ToggleHUD() end
    elseif msg == "flow" then
        if NS.DB then
            NS.DB.hudMode = (NS.DB.hudMode == "flow") and "list" or "flow"
            NS.DB.showHUD = true
            if NS.RefreshHUD then NS.RefreshHUD() end
            NS.Print(string.format(NS.L("HUD_SWITCHED"), NS.DB.hudMode == "flow" and NS.L("FLOW_NAME") or NS.L("LIST_NAME")))
        end
    elseif msg == "aoe" or msg == "st" then
        if NS.CycleRotationSection then
            local title = NS.CycleRotationSection()
            if title then
                NS.Print("Rotation: |cffffd100" .. title .. "|r")
            end
        end
    elseif msg == "combat" then
        if NS.DB then
            NS.DB.hudCombatOnly = not NS.DB.hudCombatOnly
            if NS.RefreshHUD then NS.RefreshHUD() end
            if NS.RefreshUI then NS.RefreshUI() end
            NS.Print(NS.DB.hudCombatOnly and NS.L("COMBAT_HUD_ON") or NS.L("COMBAT_HUD_OFF"))
        end
    elseif msg == "buffs" then
        if NS.DB then
            NS.DB.showBuffReminder = not NS.DB.showBuffReminder
            if NS.RefreshHUD then NS.RefreshHUD() end
            if NS.RefreshUI then NS.RefreshUI() end
            NS.Print(NS.DB.showBuffReminder and NS.L("BUFF_REMIND_ON") or NS.L("BUFF_REMIND_OFF"))
        end
    elseif msg == "keybinds" or msg == "kb" then
        if NS.DB then
            NS.DB.showKeybinds = not NS.DB.showKeybinds
            if NS.RefreshKeybinds then NS.RefreshKeybinds() end
            if NS.RefreshHUD then NS.RefreshHUD() end
            if NS.RefreshUI then NS.RefreshUI() end
            NS.Print(string.format(NS.L("KB_TOGGLED"), NS.DB.showKeybinds and "|cff2ee58aON|r" or "|cffff5252OFF|r"))
        end
    elseif msg:match("^scale%s+([%d%.]+)$") then
        local sc = tonumber(msg:match("^scale%s+([%d%.]+)$"))
        if sc and NS.SetHUDScale then
            NS.SetHUDScale(sc)
            NS.Print(string.format(NS.L("SCALE_SET"), math.floor((NS.DB.hudScale or 1) * 100 + 0.5)))
        end
    elseif msg == "lang en" or msg == "en" then
        if NS.SetLang then NS.SetLang("en") end
    elseif msg == "lang da" or msg == "da" then
        if NS.SetLang then NS.SetLang("da") end
    elseif msg == "alerts" or msg == "husk" then
        local classToken, _, level = NS.GetPlayerInfo()
        local upcoming = NS.GetUpcomingMilestones(classToken, level, 5)
        if #upcoming == 0 then
            NS.Print(NS.L("NO_UPCOMING_MS"))
        else
            NS.Print(string.format(NS.L("UPCOMING_MS_HDR"), level, level + 5))
            for _, m in ipairs(upcoming) do
                DEFAULT_CHAT_FRAME:AddMessage(string.format("  |cffffd100[Lvl %d - %s]|r %s %s", m.level, m.category, m.title, (m.detail ~= "" and ("|cffaaaaaa(" .. m.detail .. ")|r") or "")))
            end
        end
    elseif msg == "test" then
        local classToken, _, level = NS.GetPlayerInfo()
        local cData = NS.Data[classToken]
        local sample = (cData and cData.milestones and cData.milestones[1]) or {
            level = level, category = "System AI Test", title = "Don't forget your class quests!", detail = "Princess Donut is watching your DPS."
        }
        if NS.ShowAlertBanner then
            NS.ShowAlertBanner(sample.level > 0 and sample.level or level, { sample })
        end
    elseif msg == "testach" then
        if NS.ShowAchievementPopup and NS.AchievementById and NS.AchievementById["barefoot_kill"] then
            NS.ShowAchievementPopup(NS.AchievementById["barefoot_kill"])
        end
    elseif msg == "ach on" or msg == "achievements on" then
        if NS.SetAchievementsEnabled then NS.SetAchievementsEnabled(true) end
    elseif msg == "ach off" or msg == "achievements off" then
        if NS.SetAchievementsEnabled then NS.SetAchievementsEnabled(false) end
    elseif msg == "announce" then
        if NS.CycleAnnounceMode then NS.CycleAnnounceMode() end
    elseif msg:match("^announce%s+(%a+)$") then
        local m = msg:match("^announce%s+(%a+)$")
        if NS.DB and (m == "off" or m == "party" or m == "guild") then
            NS.DB.announceMode = m
            NS.Print(string.format(NS.L("ANNOUNCE_SET"), m:upper()))
            if NS.RefreshUI then NS.RefreshUI() end
        end
    elseif msg == "crawlers" or msg == "roster" then
        if NS.DB then NS.DB.activeTab = "crawlers" end
        if NS.ShowMainFrame then NS.ShowMainFrame() elseif NS.ToggleMainFrame then NS.ToggleMainFrame() end
        if NS.RefreshUI then NS.RefreshUI() end
    elseif msg == "sync" then
        if NS.RequestCrawlerSync then NS.RequestCrawlerSync() end
        NS.Print(NS.L("CRAWLER_SYNC_MSG"))
    elseif msg == "prep" then
        if NS.ShowFloorBossPrep then NS.ShowFloorBossPrep(true) end
    elseif msg == "junk" then
        if NS.DB then
            NS.DB.autoSellJunk = (NS.DB.autoSellJunk == false) and true or false
            NS.Print(NS.DB.autoSellJunk and NS.L("JUNK_ON") or NS.L("JUNK_OFF"))
            if NS.RefreshUI then NS.RefreshUI() end
        end
    elseif msg == "repair" then
        if NS.DB then
            NS.DB.autoRepair = (NS.DB.autoRepair == false) and true or false
            NS.Print(NS.DB.autoRepair and NS.L("REPAIR_ON") or NS.L("REPAIR_OFF"))
            if NS.RefreshUI then NS.RefreshUI() end
        end
    elseif msg == "appraisal" then
        if NS.DB then
            NS.DB.enableLootAppraisal = (NS.DB.enableLootAppraisal == false) and true or false
            NS.Print(NS.DB.enableLootAppraisal and NS.L("APPRAISAL_ON") or NS.L("APPRAISAL_OFF"))
            if NS.RefreshUI then NS.RefreshUI() end
        end
    elseif msg == "sound" then
        if NS.DB then
            NS.DB.achSound = (NS.DB.achSound == false) and true or false
            NS.Print(NS.DB.achSound and NS.L("SOUND_ON") or NS.L("SOUND_OFF"))
            if NS.RefreshUI then NS.RefreshUI() end
        end
    elseif msg == "quest" or msg == "autoquest" then
        if NS.DB then
            NS.DB.autoQuest = not (NS.DB.autoQuest == true)
            NS.Print(NS.DB.autoQuest and NS.L("AUTOQUEST_MSG_ON") or NS.L("AUTOQUEST_MSG_OFF"))
            if NS.RefreshUI then NS.RefreshUI() end
        end
    elseif msg == "dossier" then
        if NS.ShareDossierToChat then NS.ShareDossierToChat() end
    elseif msg == "notes" or msg == "guide" then
        if NS.DB then
            NS.DB.activeTab = "crawlers"
            NS.DB.showFieldNotes = true
        end
        if NS.ShowMainFrame then NS.ShowMainFrame() elseif NS.ToggleMainFrame then NS.ToggleMainFrame() end
        if NS.RefreshUI then NS.RefreshUI() end
    elseif msg == "trainers" or msg == "mordecai" then
        if NS.DB then
            NS.DB.activeTab = "gear"
            NS.DB.gearMode = "trainers"
        end
        if NS.ShowMainFrame then NS.ShowMainFrame() elseif NS.ToggleMainFrame then NS.ToggleMainFrame() end
        if NS.RefreshUI then NS.RefreshUI() end
    elseif msg == "warnings" then
        if NS.DB then
            NS.DB.survivalWarnings = (NS.DB.survivalWarnings == false) and true or false
            NS.Print(NS.DB.survivalWarnings and NS.L("WARNINGS_ON") or NS.L("WARNINGS_OFF"))
            if NS.RefreshUI then NS.RefreshUI() end
        end
    elseif msg == "donut" then
        if NS.DB then
            NS.DB.donutFlavor = (NS.DB.donutFlavor == false) and true or false
            NS.Print(NS.DB.donutFlavor and NS.L("DONUT_ON") or NS.L("DONUT_OFF"))
            if NS.RefreshUI then NS.RefreshUI() end
        end
    elseif msg == "screenshot" or msg == "autoshot" then
        if NS.DB then
            NS.DB.autoScreenshot = not (NS.DB.autoScreenshot == true)
            NS.Print(NS.DB.autoScreenshot and NS.L("AUTOSHOT_ON") or NS.L("AUTOSHOT_OFF"))
            if NS.RefreshUI then NS.RefreshUI() end
        end
    elseif msg == "resetach" then
        if NS.ResetAchievements then NS.ResetAchievements() end
    elseif msg == "reset" then
        if NS.ResetPositions then NS.ResetPositions() end
        NS.Print(NS.L("POS_RESET"))
    elseif msg == "help" then
        NS.Print("Dungeon Anarchist's Cookbook kommandoer:")
        DEFAULT_CHAT_FRAME:AddMessage("  |cffffd100/dac|r eller |cffffd100/cookbook|r — Aabn/luk Cookbook")
        DEFAULT_CHAT_FRAME:AddMessage("  |cffffd100/dac hud|r — Slaa kompakt Rotation-HUD til/fra")
        DEFAULT_CHAT_FRAME:AddMessage("  |cffffd100/dac alerts|r — Vis kommende class-milestones i chat")
        DEFAULT_CHAT_FRAME:AddMessage("  |cffffd100/dac test|r — Test level-up milestone banner")
        DEFAULT_CHAT_FRAME:AddMessage("  |cffffd100/dac testach|r — Test DCC System AI Achievement popup")
        DEFAULT_CHAT_FRAME:AddMessage("  |cffffd100/dac ach on|r / |cffffd100off|r — Slaa AI Achievements til/fra (opt-out)")
        DEFAULT_CHAT_FRAME:AddMessage("  |cffffd100/dac reset|r — Nulstil vinduespositioner")
    else
        if NS.ToggleMainFrame then NS.ToggleMainFrame() end
    end
end
