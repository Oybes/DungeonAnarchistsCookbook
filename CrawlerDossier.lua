local _, NS = ...

-- ============================================================
-- DUNGEON ANARCHIST'S COOKBOOK — CRAWLER DOSSIER, SURVIVAL WARNINGS,
-- PRINCESS DONUT COMMENTARY, FIELD NOTES & AUTO-SCREENSHOT (v1.8.0)
-- ============================================================

local function IsSecret(v)
    return issecretvalue and issecretvalue(v)
end

local function EnsureDossier()
    if not NS.DB then return nil end
    if type(NS.DB.dossier) ~= "table" then
        local priorKills = (NS.DB.achProgress and tonumber(NS.DB.achProgress.kill_1000)) or 0
        local priorQuests = (NS.DB.achProgress and tonumber(NS.DB.achProgress.quest_150)) or 0
        local priorDeaths = (NS.DB.achProgress and tonumber(NS.DB.achProgress.death_25)) or 0
        NS.DB.dossier = {
            kills = priorKills,
            deaths = priorDeaths,
            streak = 0,
            bestStreak = 0,
            quests = priorQuests,
            junkCopper = 0,
            raresLooted = 0,
            epicsLooted = 0,
            pkSkulls = 0,
        }
    end
    if NS.DB.dossier.pkSkulls == nil then
        NS.DB.dossier.pkSkulls = 0
    end
    return NS.DB.dossier
end

function NS.GetCrawlerDossier()
    return EnsureDossier() or {
        kills = 0, deaths = 0, streak = 0, bestStreak = 0,
        quests = 0, junkCopper = 0, raresLooted = 0, epicsLooted = 0,
    }
end

function NS.AddDossierJunkCopper(copper)
    local d = EnsureDossier()
    if d and type(copper) == "number" and copper > 0 then
        d.junkCopper = (d.junkCopper or 0) + copper
    end
end

local function FormatGoldPlain(copper)
    copper = math.floor(tonumber(copper) or 0)
    local g = math.floor(copper / 10000)
    local s = math.floor((copper % 10000) / 100)
    local c = copper % 100
    if g > 0 then return string.format("%dg %ds", g, s)
    elseif s > 0 then return string.format("%ds %dc", s, c)
    else return string.format("%dc", c) end
end

function NS.ShareDossierToChat()
    local d = NS.GetCrawlerDossier()
    local cEntry = NS.GetMyCrawlerEntry and NS.GetMyCrawlerEntry()
    local who = cEntry and string.format("Crawler #%d (%s)", cEntry.num or 3, NS.FormatCrawlerName(cEntry)) or (UnitName("player") or "Crawler")
    local uAch, tAch = 0, 74
    if NS.GetAchievementCounts then uAch, tAch = NS.GetAchievementCounts() end
    local boxes = (NS.DB and NS.DB.boxesOpened) or 0

    local pkPart = (d.pkSkulls and d.pkSkulls > 0) and string.format(" | PK Skulls: %d", d.pkSkulls) or ""
    local msg = string.format(
        "[Cookbook Dossier] %s | Kills: %d | Deaths: %d | Streak: %d (Best: %d)%s | Quests: %d | Ach: %d/%d | Boxes: %d | Junk: %s",
        who, d.kills or 0, d.deaths or 0, d.streak or 0, d.bestStreak or 0, pkPart,
        d.quests or 0, uAch, tAch, boxes, FormatGoldPlain(d.junkCopper or 0)
    )

    local channel = nil
    if IsInRaid and IsInRaid() then channel = "RAID"
    elseif IsInGroup and IsInGroup() then channel = "PARTY"
    elseif IsInGuild and IsInGuild() then channel = "GUILD"
    end

    if channel then
        if C_ChatInfo and C_ChatInfo.SendChatMessage then
            pcall(C_ChatInfo.SendChatMessage, msg, channel)
        elseif SendChatMessage then
            pcall(SendChatMessage, msg, channel)
        end
    else
        NS.Print("|cffffd100" .. msg .. "|r")
    end
end

-- ============================================================
-- 1. DONUT'S SURVIVAL WARNINGS (Durability, Full Bags, Safe Room)
-- ============================================================
local warnedLowDurability = false
local warnedFullBags = false
local lastSafeRoomState = nil

local function CheckSurvivalWarnings()
    if NS.DB and NS.DB.survivalWarnings == false then return end
    if UnitIsDeadOrGhost and UnitIsDeadOrGhost("player") then return end
    if UnitAffectingCombat and UnitAffectingCombat("player") then return end

    -- A. Armor Durability Check (< 25%)
    if GetInventoryItemDurability then
        local lowestPct = 100
        for slot = 1, 18 do
            local ok, cur, maxD = pcall(GetInventoryItemDurability, slot)
            if ok and type(cur) == "number" and type(maxD) == "number" and maxD > 0 then
                local pct = (cur / maxD) * 100
                if pct < lowestPct then lowestPct = pct end
            end
        end
        if lowestPct < 25 and not warnedLowDurability then
            warnedLowDurability = true
            NS.Print(string.format(NS.L("WARN_LOW_DURABILITY"), math.floor(lowestPct + 0.5)))
        elseif lowestPct >= 50 then
            warnedLowDurability = false
        end
    end

    -- B. Free Bag Slots Check (<= 2 free slots)
    local getFree = (C_Container and C_Container.GetContainerNumFreeSlots) or GetContainerNumFreeSlots
    if getFree then
        local freeTotal = 0
        for bag = 0, 4 do
            local okF, freeSlots, bagType = pcall(getFree, bag)
            if okF and type(freeSlots) == "number" and (bagType == nil or bagType == 0) then
                freeTotal = freeTotal + freeSlots
            end
        end
        if freeTotal <= 2 and not warnedFullBags then
            warnedFullBags = true
            NS.Print(string.format(NS.L("WARN_FULL_BAGS"), freeTotal))
        elseif freeTotal >= 5 then
            warnedFullBags = false
        end
    end
end

-- ============================================================
-- 2. SYSTEM AI DEATH OBITUARY & PRINCESS DONUT LOOT COMMENTARY
-- ============================================================
local DEATH_OBITUARIES = {
    "Viewership spiked 14%! Total Deaths: %d (Streak lost: %d). Remember: You will not break me.",
    "Floor texture inspection complete! Total Deaths: %d (Streak lost: %d). Princess Donut is NOT amused.",
    "The Spirit Healer just poured your usual coffee. Total Deaths: %d (Streak lost: %d).",
    "Sponsors are sending thoughts and prayers (no Platinum Box though). Total Deaths: %d (Streak lost: %d).",
    "Quick survival tip: Keep your HP above 0 next time! Total Deaths: %d (Streak lost: %d).",
}

local DONUT_RARE_QUIPS = {
    "Princess Donut: A blue item?! Finally, something mildly acceptable for my aesthetic, Carl.",
    "Princess Donut: Oh, shiny Rare loot! Don't even think about vendoring that without checking the Cookbook.",
    "Princess Donut: Mongo is impressed by that Rare drop! (I give it a generous 7/10.)",
}

local DONUT_EPIC_QUIPS = {
    "Princess Donut: AN EPIC?! CARL, STOP EVERYTHING! THE RATINGS ARE GOING THROUGH THE ROOF!",
    "Princess Donut: Purple loot! Truly worthy of a Grand Champion, Breed Winner Round-Headed Persian!",
}

local lastDonutQuipTime = 0
local lastDossierKillTime = 0

-- ============================================================
-- 3. NEW-PLAYER "FIELD NOTES" (WoW: Forever Beginner Cheat Sheet)
-- ============================================================
local CLASS_STAT_GUIDE = {
    WARLOCK = "Spell Power (Shadow/Fire) > Intellect > Spirit (scales with Life Tap in WoW: Forever!) > Stamina.",
    MAGE    = "Spell Power > Intellect (bigger mana pool + crit) > Spell Crit > Spirit (mana regen).",
    PRIEST  = "Spell/Healing Power > Spirit (5-second rule mana regen!) > Intellect > Stamina.",
    DRUID   = "Feral: Agility & Strength > Stamina. Balance/Resto: Spell Power > Intellect > Spirit.",
    HUNTER  = "Agility (ranged AP + crit) > Ranged AP > Hit/Crit > Intellect > Stamina.",
    ROGUE   = "Agility (AP + crit + dodge) > Attack Power > Hit > Strength > Stamina.",
    WARRIOR = "Weapon DPS (biggest upgrade!) > Strength > Agility/Crit > Stamina.",
    PALADIN = "Ret: Weapon DPS > Strength/Intellect (Champion of the Light!). Holy: Healing/Int/Crit. Prot: Stam/Defense/Spell Power.",
    SHAMAN  = "Enhancement: Weapon DPS > Agility/Strength > Intellect. Elemental/Resto: Spell Power > Intellect > Spirit.",
}

function NS.GetFieldNotesForClass(classToken)
    local statText = CLASS_STAT_GUIDE[classToken] or "Check your Talents tab for your build's exact stat priority!"
    return {
        {
            title = NS.L("FN_STATS_TITLE"),
            body  = statText,
        },
        {
            title = NS.L("FN_LEVELS_TITLE"),
            body  = NS.L("FN_LEVELS_BODY"),
        },
        {
            title = NS.L("FN_CAMPFIRE_TITLE"),
            body  = NS.L("FN_CAMPFIRE_BODY"),
        },
        {
            title = NS.L("FN_SURVIVAL_TITLE"),
            body  = NS.L("FN_SURVIVAL_BODY"),
        },
    }
end

-- ============================================================
-- EVENT DRIVER
-- ============================================================
local dossierFrame = CreateFrame("Frame")
pcall(dossierFrame.RegisterEvent, dossierFrame, "PLAYER_LOGIN")
pcall(dossierFrame.RegisterEvent, dossierFrame, "PLAYER_DEAD")
pcall(dossierFrame.RegisterEvent, dossierFrame, "CHAT_MSG_COMBAT_HOSTILE_DEATH")
pcall(dossierFrame.RegisterEvent, dossierFrame, "CHAT_MSG_COMBAT_XP_GAIN")
pcall(dossierFrame.RegisterEvent, dossierFrame, "CHAT_MSG_COMBAT_HONOR_GAIN")
pcall(dossierFrame.RegisterEvent, dossierFrame, "PLAYER_PVP_KILLS_CHANGED")
pcall(dossierFrame.RegisterEvent, dossierFrame, "QUEST_TURNED_IN")
pcall(dossierFrame.RegisterEvent, dossierFrame, "CHAT_MSG_LOOT")
pcall(dossierFrame.RegisterEvent, dossierFrame, "PLAYER_LEVEL_UP")
pcall(dossierFrame.RegisterEvent, dossierFrame, "PLAYER_REGEN_ENABLED")
pcall(dossierFrame.RegisterEvent, dossierFrame, "BAG_UPDATE_DELAYED")
pcall(dossierFrame.RegisterEvent, dossierFrame, "PLAYER_UPDATE_RESTING")

local lastPKSkullTime = 0
local lastLifetimeHK = nil

local function GetLifetimeHK()
    if GetPVPLifetimeStats then
        local ok, hk = pcall(GetPVPLifetimeStats)
        if ok and type(hk) == "number" then return hk end
    end
    return nil
end

local function AwardPKSkull(count)
    count = math.max(1, tonumber(count) or 1)
    local now = GetTime and GetTime() or 0
    if (now - lastPKSkullTime) < 1.0 then return end
    lastPKSkullTime = now

    local d = EnsureDossier()
    if not d then return end
    d.pkSkulls = (d.pkSkulls or 0) + count

    local cEntry = NS.GetMyCrawlerEntry and NS.GetMyCrawlerEntry()
    local who = cEntry and string.format("Crawler #%d (%s)", cEntry.num or 3, cEntry.name or "?") or (UnitName("player") or "Crawler")
    NS.Print(string.format(NS.L("PK_SKULL_EARNED"), who, d.pkSkulls))

    if NS.IncrementAchievement then
        NS.IncrementAchievement("player_killer_1", count)
        NS.IncrementAchievement("player_killer_10", count)
    end
    if NS.BroadcastCrawlerHello then
        NS.BroadcastCrawlerHello(true)
    end
    if NS.RefreshUI and NS.DB and NS.DB.activeTab == "crawlers" then
        NS.RefreshUI()
    end
end

local function RecordDossierKill()
    local now = GetTime and GetTime() or 0
    if (now - lastDossierKillTime) < 0.25 then return end
    lastDossierKillTime = now
    local d = EnsureDossier()
    if d then
        d.kills = (d.kills or 0) + 1
        d.streak = (d.streak or 0) + 1
        if d.streak > (d.bestStreak or 0) then
            d.bestStreak = d.streak
        end
        if NS.RefreshUI and NS.DB and NS.DB.activeTab == "crawlers" then
            NS.RefreshUI()
        end
    end
end

dossierFrame:SetScript("OnEvent", function(self, event, ...)
    if event == "PLAYER_LOGIN" then
        lastLifetimeHK = GetLifetimeHK()
    elseif event == "PLAYER_DEAD" then
        local d = EnsureDossier()
        if d then
            local lostStreak = d.streak or 0
            d.deaths = (d.deaths or 0) + 1
            d.streak = 0
            if not NS.DB or NS.DB.donutFlavor ~= false then
                local cEntry = NS.GetMyCrawlerEntry and NS.GetMyCrawlerEntry()
                local who = cEntry and string.format("Crawler #%d (%s)", cEntry.num or 3, cEntry.name or "?") or (UnitName("player") or "Crawler")
                local tmpl = DEATH_OBITUARIES[math.random(1, #DEATH_OBITUARIES)]
                NS.Print("|cffff5252SYSTEM AI OBITUARY:|r |cffffc857" .. who .. "|r — " .. string.format(tmpl, d.deaths, lostStreak))
            end
        end
    elseif event == "CHAT_MSG_COMBAT_HOSTILE_DEATH" then
        local msg = select(1, ...)
        if type(msg) == "string" and (msg:find("dies") or msg:find("slain")) then
            RecordDossierKill()
        end
    elseif event == "CHAT_MSG_COMBAT_XP_GAIN" then
        local msg = select(1, ...)
        if type(msg) == "string" and msg:find("dies") then
            RecordDossierKill()
        end
    elseif event == "CHAT_MSG_COMBAT_HONOR_GAIN" then
        local msg = select(1, ...)
        if type(msg) == "string" and (msg:lower():find("honorable kill") or msg:find("dies")) then
            lastLifetimeHK = GetLifetimeHK() or lastLifetimeHK
            AwardPKSkull(1)
        end
    elseif event == "PLAYER_PVP_KILLS_CHANGED" then
        local hk = GetLifetimeHK()
        if hk and lastLifetimeHK and hk > lastLifetimeHK then
            local delta = hk - lastLifetimeHK
            lastLifetimeHK = hk
            AwardPKSkull(delta)
        elseif hk then
            lastLifetimeHK = hk
        end
    elseif event == "QUEST_TURNED_IN" then
        local d = EnsureDossier()
        if d then
            d.quests = (d.quests or 0) + 1
            if NS.RefreshUI and NS.DB and NS.DB.activeTab == "crawlers" then
                NS.RefreshUI()
            end
        end
    elseif event == "CHAT_MSG_LOOT" then
        local msg = select(1, ...)
        if type(msg) == "string" and not IsSecret(msg) then
            if msg:find("^You receive loot:") or msg:find("^You won:") then
                local isEpic = msg:find("|cffa335ee", 1, true) ~= nil
                local isRare = (not isEpic) and (msg:find("|cff0070dd", 1, true) ~= nil)
                if isEpic or isRare then
                    local d = EnsureDossier()
                    if d then
                        if isEpic then d.epicsLooted = (d.epicsLooted or 0) + 1
                        else d.raresLooted = (d.raresLooted or 0) + 1 end
                    end
                    local now = GetTime and GetTime() or 0
                    if (not NS.DB or NS.DB.donutFlavor ~= false) and (now - lastDonutQuipTime) >= 15 then
                        lastDonutQuipTime = now
                        local pool = isEpic and DONUT_EPIC_QUIPS or DONUT_RARE_QUIPS
                        NS.Print("|cffffb74d" .. pool[math.random(1, #pool)] .. "|r")
                    end
                end
            end
        end
    elseif event == "PLAYER_LEVEL_UP" then
        local lvlArg = select(1, ...)
        local newLvl = tonumber(lvlArg) or (UnitLevel and UnitLevel("player")) or 1
        if NS.DB and NS.DB.autoScreenshot == true and (newLvl == 10 or newLvl == 20 or newLvl == 30 or newLvl == 40 or newLvl == 50 or newLvl == 60) then
            if Screenshot and C_Timer and C_Timer.After then
                NS.Print(string.format(NS.L("AUTOSHOT_TAKEN"), newLvl))
                C_Timer.After(1.2, function() pcall(Screenshot) end)
            end
        end
    elseif event == "PLAYER_REGEN_ENABLED" or event == "BAG_UPDATE_DELAYED" then
        CheckSurvivalWarnings()
    elseif event == "PLAYER_UPDATE_RESTING" then
        if NS.DB and NS.DB.survivalWarnings == false then return end
        local resting = IsResting and IsResting() or false
        if lastSafeRoomState ~= nil and resting and not lastSafeRoomState then
            NS.Print(NS.L("SAFE_ROOM_ENTER"))
        end
        lastSafeRoomState = resting
    end
end)
