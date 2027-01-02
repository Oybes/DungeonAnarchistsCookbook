local _, NS = ...

-- ============================================================
-- DYNAMIC ROTATION FLOW ENGINE
-- Evaluates known spells, cooldowns, active DoTs/Buffs, resources,
-- and notifies when unlocked rotation spells haven't been learned!
-- ============================================================

local knownByName = {}
local knownById = {}
local knownCount = 0
local keybindBySpell = {}

local function IsSecret(v)
    return issecretvalue and issecretvalue(v)
end

-- Format WoW keybind strings cleanly (e.g. SHIFT-Q -> S-Q, BUTTON4 -> M4)
local function FormatKeybind(key)
    if not key or key == "" then return nil end
    key = key:gsub("SHIFT%-", "S-")
    key = key:gsub("CTRL%-", "C-")
    key = key:gsub("ALT%-", "A-")
    key = key:gsub("NUMPAD", "N")
    key = key:gsub("MOUSEWHEELUP", "MWU")
    key = key:gsub("MOUSEWHEELDOWN", "MWD")
    key = key:gsub("BUTTON(%d+)", "M%1")
    key = key:gsub("SPACE", "SPC")
    key = key:gsub("MIDDLEBUTTON", "M3")
    return key
end

local function GetSlotBinding(slot)
    local bindName
    if slot >= 1 and slot <= 12 then
        bindName = "ACTIONBUTTON" .. slot
    elseif slot >= 25 and slot <= 36 then
        bindName = "MULTIACTIONBAR3BUTTON" .. (slot - 24)
    elseif slot >= 37 and slot <= 48 then
        bindName = "MULTIACTIONBAR4BUTTON" .. (slot - 36)
    elseif slot >= 49 and slot <= 60 then
        bindName = "MULTIACTIONBAR2BUTTON" .. (slot - 48)
    elseif slot >= 61 and slot <= 72 then
        bindName = "MULTIACTIONBAR1BUTTON" .. (slot - 60)
    end
    if bindName and GetBindingKey then
        local k = GetBindingKey(bindName)
        if k and k ~= "" then return FormatKeybind(k) end
    end
    return nil
end

function NS.RefreshKeybinds()
    wipe(keybindBySpell)
    if not GetActionInfo then return end

    for slot = 1, 120 do
        local ok, aType, id = pcall(GetActionInfo, slot)
        if ok and aType and id then
            local spellName
            if aType == "spell" then
                if C_Spell and C_Spell.GetSpellName then
                    local okN, n = pcall(C_Spell.GetSpellName, id)
                    if okN then spellName = n end
                elseif GetSpellInfo then
                    spellName = GetSpellInfo(id)
                end
            elseif aType == "macro" and GetMacroSpell then
                local mSpell = GetMacroSpell(id)
                if type(mSpell) == "number" then
                    if C_Spell and C_Spell.GetSpellName then
                        local okN, n = pcall(C_Spell.GetSpellName, mSpell)
                        if okN then spellName = n end
                    elseif GetSpellInfo then
                        spellName = GetSpellInfo(mSpell)
                    end
                elseif type(mSpell) == "string" then
                    spellName = mSpell
                end
            end

            if spellName and spellName ~= "" then
                local low = spellName:lower()
                if not keybindBySpell[low] then
                    -- Try standard action bar binding first
                    local kb = GetSlotBinding(slot)
                    -- Also check ElvUI action bar buttons if ElvUI is installed
                    if not kb and _G["ElvUI_Bar1Button1"] then
                        local barIdx = math.floor((slot - 1) / 12) + 1
                        local btnIdx = ((slot - 1) % 12) + 1
                        local elvBtn = _G["ElvUI_Bar" .. barIdx .. "Button" .. btnIdx]
                        if elvBtn and elvBtn.GetHotkey then
                            local okH, hk = pcall(elvBtn.GetHotkey, elvBtn)
                            if okH and type(hk) == "string" and hk ~= "" then
                                kb = hk
                            end
                        end
                    end
                    if kb and kb ~= "" then
                        keybindBySpell[low] = kb
                    end
                end
            end
        end
    end
end

function NS.GetSpellKeybind(spellName)
    if not spellName or spellName == "" then return "" end
    local low = spellName:lower()
    if NS.DB and NS.DB.customKeybinds and NS.DB.customKeybinds[low] and NS.DB.customKeybinds[low] ~= "" then
        return NS.DB.customKeybinds[low]
    end
    return keybindBySpell[low] or ""
end

function NS.SetCustomKeybind(spellName, bindText)
    if not NS.DB or not spellName or spellName == "" then return end
    if type(NS.DB.customKeybinds) ~= "table" then
        NS.DB.customKeybinds = {}
    end
    local low = spellName:lower()
    bindText = (bindText or ""):match("^%s*(.-)%s*$")
    if bindText == "" then
        NS.DB.customKeybinds[low] = nil
    else
        NS.DB.customKeybinds[low] = bindText
    end
    if NS.RefreshHUD then NS.RefreshHUD() end
end

-- Fallback minimum learn levels for key WoW: Forever / Classic class spells
-- (Also dynamically augmented by WoW's GetSpellLevelLearned(spellId) when available)
local SPELL_MIN_LEVEL = {
    -- Warlock
    ["shadow bolt"] = 1, ["immolate"] = 1, ["summon imp"] = 1,
    ["corruption"] = 4, ["curse of weakness"] = 4, ["life tap"] = 6,
    ["bane of agony"] = 8, ["curse of agony"] = 8, ["fear"] = 8,
    ["summon voidwalker"] = 10, ["drain soul"] = 10, ["drain life"] = 14,
    ["summon succubus"] = 20, ["rain of fire"] = 20, ["hellfire"] = 30,
    ["summon felhunter"] = 30, ["searing pain"] = 18, ["soul fire"] = 48,
    -- Druid
    ["wrath"] = 1, ["moonfire"] = 4, ["thorns"] = 6, ["bear form"] = 10,
    ["maul"] = 10, ["demoralizing roar"] = 10, ["growl"] = 10,
    ["cure poison"] = 14, ["swipe"] = 16, ["aquatic form"] = 16,
    ["faerie fire"] = 18, ["starfire"] = 20, ["cat form"] = 20,
    ["claw"] = 20, ["prowl"] = 20, ["rip"] = 20, ["shred"] = 22,
    ["rake"] = 24, ["ferocious bite"] = 32, ["ravage"] = 32, ["pounce"] = 36,
    ["hurricane"] = 40, ["rejuvenation"] = 4, ["regrowth"] = 12,
    ["healing touch"] = 1, ["tranquility"] = 30,
    -- Hunter
    ["raptor strike"] = 1, ["auto shot"] = 1, ["serpent sting"] = 4,
    ["arcane shot"] = 6, ["concussive shot"] = 8, ["tame beast"] = 10,
    ["hunter's mark"] = 6, ["multi-shot"] = 18, ["aimed shot"] = 20,
    ["feign death"] = 30, ["rapid fire"] = 26, ["mongoose bite"] = 16,
    ["wing clip"] = 12, ["explosive trap"] = 34, ["immolation trap"] = 16,
    -- Mage
    ["fireball"] = 1, ["frost armor"] = 1, ["frostbolt"] = 4,
    ["fire blast"] = 6, ["arcane missiles"] = 8, ["frost nova"] = 10,
    ["arcane explosion"] = 14, ["flamestrike"] = 16, ["blizzard"] = 20,
    ["evocation"] = 20, ["cone of cold"] = 26, ["scorch"] = 22,
    ["ice armor"] = 30, ["pyroblast"] = 20, ["blast wave"] = 30,
    -- Paladin
    ["seal of righteousness"] = 1, ["holy light"] = 1, ["holy strike"] = 1,
    ["judgement"] = 4, ["blessing of might"] = 4, ["seal of the crusader"] = 6,
    ["divine protection"] = 6, ["hammer of justice"] = 8, ["seal of fury"] = 10,
    ["redemption"] = 12, ["consecration"] = 20, ["flash of light"] = 20,
    ["exorcism"] = 20, ["seal of command"] = 20, ["holy shield"] = 40,
    ["hammer of wrath"] = 44, ["holy shock"] = 40, ["avenger's shield"] = 40,
    -- Priest
    ["smite"] = 1, ["lesser heal"] = 1, ["power word: fortitude"] = 1,
    ["shadow word: pain"] = 4, ["power word: shield"] = 6, ["renew"] = 8,
    ["mind blast"] = 10, ["psychic scream"] = 14, ["heal"] = 16,
    ["mind flay"] = 20, ["flash heal"] = 20, ["holy fire"] = 20,
    ["prayer of healing"] = 30, ["shadowform"] = 40, ["greater heal"] = 40,
    ["vampiric embrace"] = 30,
    -- Rogue
    ["sinister strike"] = 1, ["eviscerate"] = 1, ["stealth"] = 1,
    ["backstab"] = 4, ["gouge"] = 6, ["evasion"] = 8, ["slice and dice"] = 10,
    ["sprint"] = 10, ["kick"] = 12, ["garrote"] = 14, ["feint"] = 16,
    ["ambush"] = 18, ["rupture"] = 20, ["cheap shot"] = 26, ["kidney shot"] = 30,
    ["vanish"] = 22, ["blade flurry"] = 30, ["adrenaline rush"] = 40,
    -- Shaman
    ["lightning bolt"] = 1, ["rockbiter weapon"] = 1, ["earth shock"] = 4,
    ["healing wave"] = 1, ["searing totem"] = 10, ["flame shock"] = 10,
    ["lightning shield"] = 8, ["flametongue weapon"] = 10, ["frost shock"] = 20,
    ["ghost wolf"] = 20, ["lesser healing wave"] = 20, ["windfury weapon"] = 30,
    ["chain lightning"] = 32, ["chain heal"] = 40, ["stormstrike"] = 40,
    -- Warrior
    ["heroic strike"] = 1, ["battle shout"] = 1, ["charge"] = 4, ["rend"] = 4,
    ["thunder clap"] = 6, ["hamstring"] = 8, ["defensive stance"] = 10,
    ["sunder armor"] = 10, ["taunt"] = 10, ["bloodrage"] = 10,
    ["overpower"] = 12, ["revenge"] = 14, ["cleave"] = 20, ["slam"] = 20,
    ["execute"] = 24, ["berserker stance"] = 30, ["intercept"] = 30,
    ["berserker rage"] = 32, ["whirlwind"] = 36, ["mortal strike"] = 40,
    ["bloodthirst"] = 40, ["shield slam"] = 40, ["recklessness"] = 50,
}

-- Spells that apply a debuff to the target with approximate duration in seconds
-- (Used both with UnitDebuff AND as a secret-value-proof client cast tracker in WoW 1.60.1!)
local TARGET_DEBUFF_SPELLS = {
    ["corruption"] = 18, ["bane of agony"] = 24, ["curse of agony"] = 24,
    ["immolate"] = 15, ["curse of elements"] = 60, ["curse of the elements"] = 60,
    ["curse of shadow"] = 60, ["curse of recklessness"] = 60, ["curse of weakness"] = 60,
    ["siphon life"] = 30, ["unstable affliction"] = 18, ["haunt"] = 12,
    ["moonfire"] = 12, ["insect swarm"] = 12, ["faerie fire"] = 40,
    ["rake"] = 9, ["rip"] = 12, ["lacerate"] = 15,
    ["serpent sting"] = 15, ["hunter's mark"] = 60, ["viper sting"] = 8,
    ["shadow word: pain"] = 18, ["vampiric touch"] = 15, ["vampiric embrace"] = 60,
    ["devouring plague"] = 24, ["holy fire"] = 10,
    ["rend"] = 15, ["sunder armor"] = 30, ["thunder clap"] = 10, ["demoralizing shout"] = 30,
    ["rupture"] = 16, ["garrote"] = 18, ["hemorrhage"] = 15,
    ["flame shock"] = 12,
}

-- Self-buff / stance / form spells with approximate duration in seconds
local PLAYER_BUFF_SPELLS = {
    ["moonkin form"] = 3600, ["cat form"] = 3600, ["bear form"] = 3600, ["dire bear form"] = 3600,
    ["shadowform"] = 3600, ["battle shout"] = 120, ["lightning shield"] = 600,
    ["water shield"] = 600, ["slice and dice"] = 15, ["thorns"] = 600,
    ["seal of righteousness"] = 30, ["seal of command"] = 30, ["seal of the crusader"] = 30,
    ["seal of fury"] = 30, ["seal of wisdom"] = 30, ["seal of light"] = 30,
    ["seal of blood"] = 30, ["seal of vengeance"] = 30, ["holy shield"] = 10,
    ["righteous fury"] = 1800, ["inner fire"] = 600, ["frost armor"] = 1800,
    ["ice armor"] = 1800, ["mage armor"] = 1800, ["molten armor"] = 1800,
    ["demon armor"] = 1800, ["demon skin"] = 1800, ["fel armor"] = 1800,
    ["arcane intellect"] = 1800, ["arcane brilliance"] = 3600,
    ["power word: fortitude"] = 1800, ["prayer of fortitude"] = 3600,
    ["mark of the wild"] = 1800, ["gift of the wild"] = 3600,
    ["aspect of the hawk"] = 3600, ["aspect of the monkey"] = 3600, ["aspect of the viper"] = 3600,
}

-- Client-side cast state (100% immune to WoW 1.60.1 secret aura/GUID values!)
local targetSessionId = 1
local targetDebuffExpires = {}   -- [spellLower] = GetTime() + dur (for current target)
local targetOpenerCast = {}      -- [spellLower] = true (already cast in opener on current target)
local playerBuffExpires = {}     -- [spellLower] = GetTime() + dur
local lastCastSpell = nil
local lastCastTime = 0

local function ResetTargetTracking()
    targetSessionId = targetSessionId + 1
    wipe(targetDebuffExpires)
    wipe(targetOpenerCast)
end

-- Refresh cached spellbook lookup (supports both modern C_SpellBook 11.x/1.60.1 and legacy Classic)
function NS.RefreshKnownSpells()
    wipe(knownByName)
    wipe(knownById)
    knownCount = 0

    -- Modern C_SpellBook API (WoW: Forever 1.60.1 / Retail 11.x+)
    if C_SpellBook and C_SpellBook.GetNumSpellBookSkillLines and C_SpellBook.GetSpellBookSkillLineInfo then
        local bank = (Enum and Enum.SpellBookSpellBank and Enum.SpellBookSpellBank.Player) or 0
        local numLines = C_SpellBook.GetNumSpellBookSkillLines() or 0
        for line = 1, numLines do
            local ok, info = pcall(C_SpellBook.GetSpellBookSkillLineInfo, line)
            if ok and info and info.itemIndexOffset and info.numSpellBookItems then
                for i = info.itemIndexOffset + 1, info.itemIndexOffset + info.numSpellBookItems do
                    local okItem, itemInfo = pcall(C_SpellBook.GetSpellBookItemInfo, i, bank)
                    local okName, spellName = pcall(C_SpellBook.GetSpellBookItemName, i, bank)
                    if okName and spellName and spellName ~= "" then
                        knownByName[spellName:lower()] = spellName
                        knownCount = knownCount + 1
                    end
                    if okItem and itemInfo and itemInfo.spellID then
                        knownById[itemInfo.spellID] = (okName and spellName) or true
                    end
                end
            end
        end
    end

    -- Legacy Classic API fallback
    if knownCount == 0 and GetNumSpellTabs and GetSpellTabInfo and GetSpellBookItemName then
        local numTabs = GetNumSpellTabs() or 0
        for tab = 1, numTabs do
            local _, _, offset, numSpells = GetSpellTabInfo(tab)
            if offset and numSpells then
                for i = offset + 1, offset + numSpells do
                    local spellName, _, spellId = GetSpellBookItemName(i, BOOKTYPE_SPELL or "spell")
                    if spellName and spellName ~= "" then
                        knownByName[spellName:lower()] = spellName
                        knownCount = knownCount + 1
                    end
                    if spellId then
                        knownById[spellId] = spellName or true
                    end
                end
            end
        end
    end
end

function NS.IsAbilityKnown(spellId, spellName)
    if not spellName or spellName == "" then return false end
    local low = spellName:lower()

    -- Special pseudo-abilities
    if low == "attack" or low == "auto attack" or low == "melee" then
        return true
    end
    if low == "wands" or low == "shoot" then
        if knownByName["shoot"] or (GetInventoryItemID and GetInventoryItemID("player", 18) ~= nil) then
            return true
        end
        return false
    end

    if spellId and spellId > 0 then
        if knownById[spellId] then return true end
        if IsPlayerSpell then
            local ok, res = pcall(IsPlayerSpell, spellId)
            if ok and res then return true end
        end
        if IsSpellKnown then
            local ok, res = pcall(IsSpellKnown, spellId)
            if ok and res then return true end
        end
    end

    if knownByName[low] then return true end

    -- Modern C_Spell.GetSpellInfo fallback (only if spellbook wasn't populated)
    if knownCount == 0 then
        if C_Spell and C_Spell.IsSpellUsable then
            local ok, usable, noMana = pcall(C_Spell.IsSpellUsable, spellName)
            if ok and (usable or noMana) then return true end
        end
        if GetSpellInfo then
            local ok, name = pcall(GetSpellInfo, spellName)
            if ok and name then return true end
        end
    end

    return false
end

function NS.GetSpellCooldownRemaining(spellId, spellName)
    local start, duration
    if C_Spell and C_Spell.GetSpellCooldown then
        local ok, info = pcall(C_Spell.GetSpellCooldown, spellName)
        if not ok or not info then
            if spellId and spellId > 0 then
                ok, info = pcall(C_Spell.GetSpellCooldown, spellId)
            end
        end
        if ok and info then
            start, duration = info.startTime, info.duration
        end
    end
    if not start and GetSpellCooldown then
        local ok, s, d = pcall(GetSpellCooldown, spellName)
        if ok then start, duration = s, d end
    end
    -- Guard against secret values / non-numbers in WoW 1.60.1
    if IsSecret(start) or IsSecret(duration) then
        return 0
    end
    local okCalc, rem = pcall(function()
        if not start or start == 0 or not duration or duration <= 1.5 then
            return 0
        end
        local r = (start + duration) - GetTime()
        return r > 0 and r or 0
    end)
    return (okCalc and type(rem) == "number" and not IsSecret(rem)) and rem or 0
end

function NS.IsAbilityUsable(spellId, spellName)
    local low = (spellName or ""):lower()
    if low == "attack" or low == "auto attack" or low == "wands" or low == "shoot" then
        return true, false
    end
    if C_Spell and C_Spell.IsSpellUsable then
        local ok, usable, noMana = pcall(C_Spell.IsSpellUsable, spellName)
        if ok and usable ~= nil and not IsSecret(usable) and not IsSecret(noMana) then
            return usable, noMana
        end
    end
    if IsUsableSpell then
        local ok, usable, noMana = pcall(IsUsableSpell, spellName)
        if ok and usable ~= nil and not IsSecret(usable) and not IsSecret(noMana) then
            return usable, noMana
        end
    end
    return true, false
end

-- Check if target has player's debuff active with > threshold seconds left
-- Checks BOTH client-side cast tracker (secret-safe) AND Blizzard aura API
local function TargetHasMyDebuff(spellName, threshold)
    threshold = threshold or 2.5
    local low = spellName:lower()
    local now = GetTime()

    -- 1. Client-side cast tracker (works even when WoW 1.60.1 hides combat auras as secret values)
    local expLocal = targetDebuffExpires[low]
    if expLocal and (expLocal - now) > threshold then
        return true
    end

    if not UnitExists("target") or UnitIsDead("target") then return false end

    -- 2. Live Aura API check (when not secret)
    for i = 1, 40 do
        local ok, name, expTime, source = pcall(function()
            if C_UnitAuras and C_UnitAuras.GetDebuffDataByIndex then
                local data = C_UnitAuras.GetDebuffDataByIndex("target", i, "PLAYER")
                if not data then return nil end
                return data.name, data.expirationTime, data.sourceUnit
            elseif UnitDebuff then
                local n, _, _, _, _, e, s = UnitDebuff("target", i, "PLAYER")
                return n, e, s
            end
            return nil
        end)
        if not ok or not name then break end
        local okMatch, matched = pcall(function()
            if not IsSecret(name) and type(name) == "string" and name:lower() == low and (source == "player" or source == nil) then
                if not expTime or IsSecret(expTime) or expTime == 0 or (expTime - now) > threshold then
                    return true
                end
            end
            return false
        end)
        if okMatch and matched then return true end
    end
    return false
end

-- Check if player already has a self-buff/form active
local function PlayerHasBuff(spellName)
    local low = spellName:lower()
    local now = GetTime()

    -- 1. Client-side cast tracker
    local expLocal = playerBuffExpires[low]
    if expLocal and expLocal > now then
        return true
    end

    -- 2. Live Aura API check
    for i = 1, 40 do
        local ok, name = pcall(function()
            if C_UnitAuras and C_UnitAuras.GetBuffDataByIndex then
                local data = C_UnitAuras.GetBuffDataByIndex("player", i)
                return data and data.name or nil
            elseif UnitBuff then
                return UnitBuff("player", i)
            end
            return nil
        end)
        if not ok or not name then break end
        local okMatch, matched = pcall(function()
            return not IsSecret(name) and type(name) == "string" and name:lower() == low
        end)
        if okMatch and matched then return true end
    end
    return false
end

-- Determine minimum learn level for a spell (API + fallback table)
function NS.GetSpellMinLevel(spellId, spellName)
    if spellId and spellId > 0 and GetSpellLevelLearned then
        local lvl = GetSpellLevelLearned(spellId)
        if lvl and lvl > 0 then
            return lvl
        end
    end
    if spellName then
        local low = spellName:lower()
        if SPELL_MIN_LEVEL[low] then
            return SPELL_MIN_LEVEL[low]
        end
    end
    return nil
end

-- Scan active variant for rotation spells that player has unlocked by level, but hasn't learned yet
function NS.GetMissingUnlockedSpells(variant)
    local missing = {}
    local seen = {}
    if not variant or not variant.rotations then return missing end

    local _, _, playerLevel = NS.GetPlayerInfo()

    local function CheckList(list)
        if not list then return end
        for _, st in ipairs(list) do
            local name = st.spell
            if name and name ~= "" then
                local low = name:lower()
                if not seen[low] and low ~= "attack" and low ~= "wands" and low ~= "shoot" then
                    seen[low] = true
                    if not NS.IsAbilityKnown(st.id, name) then
                        local reqLvl = NS.GetSpellMinLevel(st.id, name)
                        if reqLvl and reqLvl <= playerLevel then
                            table.insert(missing, {
                                spell = name,
                                id = st.id,
                                reqLevel = reqLvl,
                            })
                        end
                    end
                end
            end
        end
    end

    for _, sec in ipairs(variant.rotations) do
        CheckList(sec.opener)
        CheckList(sec.loop)
    end

    table.sort(missing, function(a, b) return (a.reqLevel or 0) < (b.reqLevel or 0) end)
    return missing
end

-- ============================================================
-- LIVE ROTATION FLOW EVALUATION
-- Returns: queue (ordered next spells), missingUnlocked (untrained spells), allSteps
-- ============================================================
function NS.EvaluateRotationFlow(variant, secIdx)
    local result = {
        queue = {},
        missingUnlocked = {},
        sectionTitle = "Rotation",
        totalSections = 0,
    }
    if not variant or not variant.rotations or #variant.rotations == 0 then
        return result
    end

    result.totalSections = #variant.rotations
    secIdx = secIdx or 1
    if secIdx < 1 or secIdx > #variant.rotations then secIdx = 1 end
    local sec = variant.rotations[secIdx]
    result.sectionTitle = sec.title or variant.name or "Rotation"
    result.missingUnlocked = NS.GetMissingUnlockedSpells(variant)

    local readyNow = {}
    local onCooldown = {}
    local lowResource = {}
    local deferred = {}
    local seenSpell = {}

    local playerManaPct = 100
    if UnitPower and UnitPowerMax then
        local okM, pct = pcall(function()
            local curM = UnitPower("player", 0)
            local maxM = UnitPowerMax("player", 0)
            if IsSecret(curM) or IsSecret(maxM) then return 100 end
            if type(curM) == "number" and type(maxM) == "number" and maxM > 0 then
                return (curM / maxM) * 100
            end
            return 100
        end)
        if okM and type(pct) == "number" and not IsSecret(pct) then
            playerManaPct = pct
        end
    end

    local playerLevel = (UnitLevel and UnitLevel("player")) or 1

    local function ProcessSteps(steps, phaseTag)
        if not steps then return end
        for _, st in ipairs(steps) do
            local name = st.spell
            if name and name ~= "" then
                local low = name:lower()
                if not seenSpell[low] and NS.IsAbilityKnown(st.id, name) then
                    local skip = false
                    local hintLow = (st.hint or ""):lower()
                    -- Skip level-gated spells outside their level range (e.g. "Up until lvl 20", "if level 25 or above")
                    local untilLvl = tonumber(hintLow:match("until%s+l[ve]*l%s*(%d+)"))
                    if untilLvl and playerLevel >= untilLvl then
                        skip = true
                    end
                    local minHintLvl = tonumber(hintLow:match("level%s*(%d+)%s+or%s+above"))
                    if minHintLvl and playerLevel < minHintLvl then
                        skip = true
                    end
                    -- Skip summon pet if pet already exists
                    if not skip and low:find("^summon ") and UnitExists("pet") and not UnitIsDead("pet") then
                        skip = true
                    end
                    -- Paladin: Judgement requires an active Seal! Defer Judgement if no Seal is up.
                    if not skip and low == "judgement" then
                        local hasSeal = false
                        local nowT = GetTime()
                        for sName, _ in pairs(PLAYER_BUFF_SPELLS) do
                            if sName:find("^seal of ") then
                                if (playerBuffExpires[sName] and playerBuffExpires[sName] > nowT) or PlayerHasBuff(sName) then
                                    hasSeal = true
                                    break
                                end
                            end
                        end
                        if not hasSeal then
                            skip = true
                        end
                    end
                    -- Skip active player self-buff/form
                    if not skip and PLAYER_BUFF_SPELLS[low] and PlayerHasBuff(name) then
                        skip = true
                    end
                    -- Skip active target DoT/debuff with >2.5s remaining
                    if not skip and TARGET_DEBUFF_SPELLS[low] and TargetHasMyDebuff(name, 2.5) then
                        skip = true
                    end
                    -- Skip opener-only step if already cast on this target
                    if not skip and phaseTag == "OPENER" and targetOpenerCast[low] then
                        skip = true
                    end

                    if not skip then
                        seenSpell[low] = true
                        local cdLeft = NS.GetSpellCooldownRemaining(st.id, name)
                        local usable, noMana = NS.IsAbilityUsable(st.id, name)
                        local hintLow = (st.hint or ""):lower()

                        local entry = {
                            spell = name,
                            id = st.id,
                            hint = st.hint or "",
                            desc = st.desc or "",
                            phase = phaseTag,
                            cdLeft = cdLeft,
                            usable = usable,
                            noMana = noMana,
                            icon = NS.GetSpellIcon(st.id, name),
                        }

                        -- Defer mana-saver (Wands/Attack) when player still has plenty of mana (>40%)
                        if (low == "wands" or low == "shoot" or low == "attack") and hintLow:find("mana") and playerManaPct > 40 then
                            entry.state = "deferred"
                            table.insert(deferred, entry)
                        elseif cdLeft > 0 then
                            entry.state = "cooldown"
                            table.insert(onCooldown, entry)
                        elseif not usable then
                            entry.state = "unusable"
                            table.insert(lowResource, entry)
                        else
                            entry.state = "ready"
                            table.insert(readyNow, entry)
                        end
                    end
                end
            end
        end
    end

    -- Opener spells have top priority while their DoTs/buffs aren't up, then Loop!
    ProcessSteps(sec.opener, "OPENER")
    ProcessSteps(sec.loop, "LOOP")

    -- Sort cooldowns by soonest available
    table.sort(onCooldown, function(a, b) return a.cdLeft < b.cdLeft end)

    -- Assemble live flow queue: Ready -> Soonest Cooldown -> Deferred (Wands/Auto) -> Unusable
    for _, e in ipairs(readyNow) do table.insert(result.queue, e) end
    for _, e in ipairs(onCooldown) do table.insert(result.queue, e) end
    for _, e in ipairs(deferred) do table.insert(result.queue, e) end
    for _, e in ipairs(lowResource) do table.insert(result.queue, e) end

    -- Auto-fallback if the selected section has 0 learned spells (e.g. Level 1-19 Feral Druid on Cat Form -> Bear/Caster!)
    if #result.queue == 0 and #variant.rotations > 1 and not variant._dacEvaluatingFallback then
        variant._dacEvaluatingFallback = true
        for altIdx = 1, #variant.rotations do
            if altIdx ~= secIdx then
                local alt = NS.EvaluateRotationFlow(variant, altIdx)
                if alt and alt.queue and #alt.queue > 0 then
                    variant._dacEvaluatingFallback = nil
                    return alt
                end
            end
        end
        variant._dacEvaluatingFallback = nil
    end

    return result
end

-- ============================================================
-- SELF-BUFF & PET REMINDER + UNSPENT TALENT POINTS + ST/AOE CYCLE
-- ============================================================
local CLASS_BUFF_GROUPS = {
    WARLOCK = {
        petSpells = { "Summon Succubus", "Summon Voidwalker", "Summon Imp", "Summon Felhunter" },
        buffs = { "Fel Armor", "Demon Armor", "Demon Skin" },
    },
    HUNTER = {
        petSpells = { "Call Pet" },
        buffs = { "Aspect of the Hawk", "Aspect of the Monkey", "Aspect of the Viper", "Aspect of the Cheetah" },
    },
    MAGE = {
        buffs = { "Arcane Intellect", "Arcane Brilliance" },
        buffsSelf = true,
        buffs2 = { "Molten Armor", "Ice Armor", "Mage Armor", "Frost Armor" },
    },
    PRIEST = {
        buffs = { "Power Word: Fortitude", "Prayer of Fortitude" },
        buffsSelf = true,
        buffs2 = { "Inner Fire" },
    },
    DRUID = {
        buffs = { "Mark of the Wild", "Gift of the Wild" },
        buffsSelf = true,
        buffs2 = { "Thorns" },
        buffs2Self = true,
    },
    WARRIOR = {
        buffs = { "Battle Shout" },
    },
    SHAMAN = {
        buffs = { "Lightning Shield", "Water Shield" },
    },
    PALADIN = {
        buffs = { "Blessing of Might", "Blessing of Wisdom", "Blessing of Kings", "Greater Blessing of Might", "Greater Blessing of Wisdom", "Greater Blessing of Kings" },
        buffsSelf = true,
        buffs2 = { "Retribution Aura", "Devotion Aura", "Concentration Aura", "Sanctity Aura", "Shadow Resistance Aura", "Frost Resistance Aura", "Fire Resistance Aura" },
    },
    ROGUE = {
        needPoison = true,
    },
}

local function CheckBuffGroup(buffNames)
    if not buffNames then return nil end
    local knownAny = nil
    for _, bName in ipairs(buffNames) do
        if PlayerHasBuff(bName) then
            return nil -- Already has one of these buffs!
        end
        if not knownAny and NS.IsAbilityKnown(0, bName) then
            knownAny = bName
        end
    end
    return knownAny -- Missing this learned buff!
end

function NS.GetMissingClassReminders()
    local reminders = {}
    if NS.DB and NS.DB.showBuffReminder == false then return reminders end
    if UnitIsDeadOrGhost and UnitIsDeadOrGhost("player") then return reminders end
    -- Only check long-term self-buffs/pet out of combat (avoids 1.60.1 secret auras + combat lockdown)
    if UnitAffectingCombat and UnitAffectingCombat("player") then return reminders end

    local classToken, _, playerLevel = NS.GetPlayerInfo()
    local cfg = CLASS_BUFF_GROUPS[classToken]
    if not cfg then return reminders end

    -- Pet check (Warlock / Hunter — skip Hunter Lone Wolf variant!)
    if cfg.petSpells then
        local variant = NS.GetActiveVariant and NS.GetActiveVariant()
        local isLoneWolf = variant and variant.name and variant.name:lower():find("lone wolf")
        if not isLoneWolf and (not UnitExists("pet") or UnitIsDead("pet")) then
            for _, pSpell in ipairs(cfg.petSpells) do
                if NS.IsAbilityKnown(0, pSpell) then
                    table.insert(reminders, {
                        label = NS.L("MISSING_PET"),
                        spell = pSpell,
                        selfTarget = false,
                    })
                    break
                end
            end
        end
    end

    -- Rogue Weapon Poison check (Level 20+)
    if cfg.needPoison and playerLevel >= 20 and GetWeaponEnchantInfo then
        local ok, hasMH = pcall(GetWeaponEnchantInfo)
        if ok and not hasMH then
            table.insert(reminders, {
                label = "Weapon Poison",
                spell = nil,
                selfTarget = false,
            })
        end
    end

    local m1 = CheckBuffGroup(cfg.buffs)
    if m1 then
        table.insert(reminders, { label = m1, spell = m1, selfTarget = cfg.buffsSelf == true })
    end
    local m2 = CheckBuffGroup(cfg.buffs2)
    if m2 then
        table.insert(reminders, { label = m2, spell = m2, selfTarget = cfg.buffs2Self == true })
    end

    return reminders
end

-- Out-of-Combat Recovery Helper (Drink / Eat / Create Healthstone / Conjure Water)
local function FindBestBagConsumable(patterns)
    local getNumSlots = (C_Container and C_Container.GetContainerNumSlots) or GetContainerNumSlots
    local getItemInfo = (C_Container and C_Container.GetContainerItemInfo) or nil
    if not getNumSlots then return nil end
    local bestName, bestReq = nil, -1
    local playerLvl = (UnitLevel and UnitLevel("player")) or 1

    for bag = 0, 4 do
        local okS, numSlots = pcall(getNumSlots, bag)
        if okS and type(numSlots) == "number" then
            for slot = 1, numSlots do
                local link = nil
                if getItemInfo then
                    local okI, info = pcall(getItemInfo, bag, slot)
                    if okI and info then link = info.hyperlink end
                elseif GetContainerItemLink then
                    local okI, l = pcall(GetContainerItemLink, bag, slot)
                    if okI then link = l end
                end
                if link and type(link) == "string" then
                    local getInfo = (C_Item and C_Item.GetItemInfo) or GetItemInfo
                    local itemName, _, _, _, minLvl, itemType, itemSubType
                    if getInfo then
                        itemName, _, _, _, minLvl, itemType, itemSubType = getInfo(link)
                    end
                    if itemName and (not minLvl or minLvl <= playerLvl) then
                        local low = itemName:lower()
                        local isConsumable = (itemType == "Consumable") or (itemSubType == "Food & Drink")
                        if isConsumable then
                            for _, pat in ipairs(patterns) do
                                if low:find(pat, 1, true) then
                                    local score = minLvl or 0
                                    if score > bestReq then
                                        bestReq = score
                                        bestName = itemName
                                    end
                                    break
                                end
                            end
                        end
                    end
                end
            end
        end
    end
    return bestName
end

function NS.GetOutOfCombatRecovery()
    if NS.DB and NS.DB.showBuffReminder == false then return nil end
    if UnitIsDeadOrGhost and UnitIsDeadOrGhost("player") then return nil end
    if UnitAffectingCombat and UnitAffectingCombat("player") then return nil end
    if IsMounted and IsMounted() then return nil end
    if PlayerHasBuff("Drink") or PlayerHasBuff("Food") or PlayerHasBuff("Refreshment") then return nil end

    local classToken = select(1, NS.GetPlayerInfo())
    local hpPct, manaPct = 100, 100

    pcall(function()
        local hp, maxHp = UnitHealth("player"), UnitHealthMax("player")
        if not IsSecret(hp) and not IsSecret(maxHp) and type(hp) == "number" and type(maxHp) == "number" and maxHp > 0 then
            hpPct = (hp / maxHp) * 100
        end
    end)

    local powerType = UnitPowerType and UnitPowerType("player")
    if powerType == 0 then
        pcall(function()
            local mp, maxMp = UnitPower("player", 0), UnitPowerMax("player", 0)
            if not IsSecret(mp) and not IsSecret(maxMp) and type(mp) == "number" and type(maxMp) == "number" and maxMp > 0 then
                manaPct = (mp / maxMp) * 100
            end
        end)
    end

    -- Low Mana -> Drink Water (or Conjure Water for Mage)
    if powerType == 0 and manaPct < 65 then
        local drink = FindBestBagConsumable({ "water", "nectar", "milk", "melon juice", "moonberry", "morning glory", "crystal water", "glacier water", "sparkling", "tea" })
        if drink then
            return { label = "Drink: " .. drink, actionType = "item", target = drink }
        elseif classToken == "MAGE" and NS.IsAbilityKnown(0, "Conjure Water") then
            return { label = "Conjure Water", actionType = "spell", target = "Conjure Water" }
        end
    end

    -- Low HP -> Eat Food (or Healthstone / Conjure Food)
    if hpPct < 70 then
        local food = FindBestBagConsumable({ "bread", "meat", "cheese", "steak", "jerky", "fish", "muffin", "pie", "boar", "haunch", "mutton", "pork", "wolf", "roast", "stew", "soup", "cake", "roll", "bisque", "crab", "snapper", "quail", "banana", "apple", "melon" })
        if food then
            return { label = "Eat: " .. food, actionType = "item", target = food }
        elseif classToken == "WARLOCK" and NS.IsAbilityKnown(0, "Create Healthstone") then
            return { label = "Create Healthstone", actionType = "spell", target = "Create Healthstone" }
        end
    end

    return nil
end

function NS.GetUnspentTalentPoints()
    if UnitCharacterPoints then
        local ok, pts = pcall(UnitCharacterPoints, "player")
        if ok and type(pts) == "number" and not IsSecret(pts) and pts > 0 then
            return pts
        end
    end
    if C_Traits and C_Traits.GetConfigInfo and C_ClassTalents and C_ClassTalents.GetActiveConfigID then
        local ok, pts = pcall(function()
            local cid = C_ClassTalents.GetActiveConfigID()
            if not cid then return 0 end
            local info = C_Traits.GetConfigInfo(cid)
            if not info or not info.treeIDs or not info.treeIDs[1] then return 0 end
            local curr = C_Traits.GetTreeCurrencyInfo(cid, info.treeIDs[1], true)
            if curr and curr[1] and type(curr[1].quantity) == "number" then
                return curr[1].quantity
            end
            return 0
        end)
        if ok and type(pts) == "number" and not IsSecret(pts) and pts > 0 then
            return pts
        end
    end
    return 0
end

-- Read actual learned talent ranks by lowercase talent name (C_Traits + Classic fallback)
function NS.GetLearnedTalentRanks()
    local ranks = {}
    if C_Traits and C_ClassTalents and C_ClassTalents.GetActiveConfigID then
        pcall(function()
            local cid = C_ClassTalents.GetActiveConfigID()
            if not cid then return end
            local cfgInfo = C_Traits.GetConfigInfo(cid)
            if not cfgInfo or not cfgInfo.treeIDs then return end
            for _, treeID in ipairs(cfgInfo.treeIDs) do
                local nodes = C_Traits.GetTreeNodes(treeID)
                if nodes then
                    for _, nodeID in ipairs(nodes) do
                        local nInfo = C_Traits.GetNodeInfo(cid, nodeID)
                        if nInfo and nInfo.entryIDs then
                            local curRank = nInfo.currentRank or nInfo.activeRank or 0
                            local maxRank = nInfo.maxRanks or 1
                            for _, entryID in ipairs(nInfo.entryIDs) do
                                local eInfo = C_Traits.GetEntryInfo(cid, entryID)
                                if eInfo and eInfo.definitionID then
                                    local dInfo = C_Traits.GetDefinitionInfo(eInfo.definitionID)
                                    local tName = dInfo and dInfo.overrideName
                                    if (not tName or tName == "") and dInfo and dInfo.spellID then
                                        if C_Spell and C_Spell.GetSpellName then
                                            tName = C_Spell.GetSpellName(dInfo.spellID)
                                        elseif GetSpellInfo then
                                            tName = GetSpellInfo(dInfo.spellID)
                                        end
                                    end
                                    if tName and tName ~= "" and not IsSecret(tName) then
                                        local low = tName:lower()
                                        local prev = ranks[low]
                                        if not prev or curRank > prev.cur then
                                            ranks[low] = { cur = curRank, max = maxRank }
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end
        end)
    end
    if next(ranks) == nil and GetNumTalentTabs and GetNumTalents and GetTalentInfo then
        pcall(function()
            for tab = 1, GetNumTalentTabs() do
                for idx = 1, GetNumTalents(tab) do
                    local name, _, _, _, curRank, maxRank = GetTalentInfo(tab, idx)
                    if name and name ~= "" and type(curRank) == "number" then
                        ranks[name:lower()] = { cur = curRank, max = maxRank or 1 }
                    end
                end
            end
        end)
    end
    return ranks
end

function NS.GetShortSectionLabel(title, idx, total)
    local low = (title or ""):lower()
    if low:find("multi") or low:find("aoe") or low:find("cleave") then
        return "AoE"
    elseif low:find("single") then
        return "ST"
    elseif low:find("cat") then
        return "Cat"
    elseif low:find("bear") then
        return "Bear"
    elseif low:find("caster") then
        return "Cast"
    elseif low:find("tank") then
        return "Tank"
    elseif low:find("group") or low:find("heal") then
        return "Heal"
    end
    return string.format("%d/%d", idx or 1, total or 1)
end

function NS.CycleRotationSection()
    local variant = NS.GetActiveVariant and NS.GetActiveVariant()
    if not variant or not variant.rotations or #variant.rotations <= 1 then return nil end
    NS.DB.hudSectionIndex = ((NS.DB.hudSectionIndex or 1) % #variant.rotations) + 1
    if NS.RefreshHUD then NS.RefreshHUD() end
    local sec = variant.rotations[NS.DB.hudSectionIndex]
    return sec and sec.title or ("Section " .. NS.DB.hudSectionIndex)
end

-- Check & notify player in chat if they forgot to learn unlocked rotation spells
function NS.NotifyMissingSpells(isLevelUp)
    local playerClass = select(1, NS.GetPlayerInfo())
    if NS.DB and NS.DB.viewClass ~= playerClass then return end
    local variant = NS.GetActiveVariant()
    if not variant then return end

    local missing = NS.GetMissingUnlockedSpells(variant)
    if #missing > 0 then
        local names = {}
        for _, m in ipairs(missing) do
            table.insert(names, string.format("%s (Lvl %d)", m.spell, m.reqLevel))
        end
        NS.Print(string.format(NS.L("MISSING_CHAT"), table.concat(names, ", ")))
        if isLevelUp and NS.DB and NS.DB.showAlerts and NS.ShowAlertBanner then
            local hits = {}
            for _, m in ipairs(missing) do
                table.insert(hits, {
                    category = "Mangler Spell!",
                    title = m.spell .. " (Laast op paa Lvl " .. m.reqLevel .. ")",
                    detail = "Indgaar i din aktive rotation (" .. variant.name .. ") — besoeg din Class Trainer!",
                })
            end
            NS.ShowAlertBanner(UnitLevel("player") or 1, hits)
        end
    end
end

-- Keep spellbook, keybinds & live cast-flow state always up-to-date
local spellFrame = CreateFrame("Frame")
pcall(spellFrame.RegisterEvent, spellFrame, "PLAYER_LOGIN")
pcall(spellFrame.RegisterEvent, spellFrame, "SPELLS_CHANGED")
pcall(spellFrame.RegisterEvent, spellFrame, "PLAYER_LEVEL_UP")
pcall(spellFrame.RegisterEvent, spellFrame, "ACTIONBAR_SLOT_CHANGED")
pcall(spellFrame.RegisterEvent, spellFrame, "UPDATE_BINDINGS")
pcall(spellFrame.RegisterEvent, spellFrame, "UNIT_SPELLCAST_SUCCEEDED")
pcall(spellFrame.RegisterEvent, spellFrame, "PLAYER_TARGET_CHANGED")
pcall(spellFrame.RegisterEvent, spellFrame, "PLAYER_REGEN_ENABLED")

spellFrame:SetScript("OnEvent", function(self, event, arg1, arg2, arg3)
    if event == "UNIT_SPELLCAST_SUCCEEDED" then
        if arg1 ~= "player" then return end
        local spellId = arg3
        local spellName
        if spellId and C_Spell and C_Spell.GetSpellName then
            local ok, n = pcall(C_Spell.GetSpellName, spellId)
            if ok and type(n) == "string" and not IsSecret(n) then spellName = n end
        elseif spellId and GetSpellInfo then
            local ok, n = pcall(GetSpellInfo, spellId)
            if ok and type(n) == "string" and not IsSecret(n) then spellName = n end
        end
        if spellName and spellName ~= "" then
            local low = spellName:lower()
            local now = GetTime()
            lastCastSpell = low
            lastCastTime = now
            targetOpenerCast[low] = true
            if TARGET_DEBUFF_SPELLS[low] then
                targetDebuffExpires[low] = now + TARGET_DEBUFF_SPELLS[low]
            end
            if PLAYER_BUFF_SPELLS[low] then
                -- Casting any Paladin Seal replaces any previously active Seal
                if low:find("^seal of ") then
                    for sName, _ in pairs(playerBuffExpires) do
                        if sName:find("^seal of ") then
                            playerBuffExpires[sName] = nil
                        end
                    end
                end
                playerBuffExpires[low] = now + PLAYER_BUFF_SPELLS[low]
            end
            -- Casting Judgement consumes the active Paladin Seal!
            if low == "judgement" then
                for sName, _ in pairs(playerBuffExpires) do
                    if sName:find("^seal of ") then
                        playerBuffExpires[sName] = nil
                    end
                end
            end
            if NS.RefreshHUD then NS.RefreshHUD() end
        end
        return
    elseif event == "PLAYER_TARGET_CHANGED" or event == "PLAYER_REGEN_ENABLED" then
        ResetTargetTracking()
        if NS.RefreshHUD then NS.RefreshHUD() end
        return
    elseif event == "ACTIONBAR_SLOT_CHANGED" or event == "UPDATE_BINDINGS" then
        NS.RefreshKeybinds()
        if NS.RefreshHUD then NS.RefreshHUD() end
        return
    end
    NS.RefreshKnownSpells()
    NS.RefreshKeybinds()
    if event == "PLAYER_LOGIN" then
        C_Timer.After(2.0, function()
            NS.RefreshKnownSpells()
            NS.RefreshKeybinds()
            NS.NotifyMissingSpells(false)
            if NS.RefreshHUD then NS.RefreshHUD() end
        end)
    elseif event == "PLAYER_LEVEL_UP" then
        C_Timer.After(1.5, function()
            NS.RefreshKnownSpells()
            NS.NotifyMissingSpells(true)
            if NS.RefreshHUD then NS.RefreshHUD() end
        end)
    elseif event == "SPELLS_CHANGED" then
        if NS.RefreshHUD then NS.RefreshHUD() end
    end
end)
