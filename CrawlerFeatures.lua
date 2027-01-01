local _, NS = ...

-- ============================================================
-- DUNGEON ANARCHIST'S COOKBOOK — CRAWLER FEATURES (v1.6.0)
-- 1. System AI Loot Appraisal (Item Tooltips with WoW: Forever class weights)
-- 2. Floor Boss Prep Checklist (Auto Dungeon/Raid readiness check)
-- 3. Mordecai's Scrap & Repair (Auto-Sell Gray Junk + Auto-Repair)
-- ============================================================

local function IsSecret(v)
    return issecretvalue and issecretvalue(v)
end

local function SafeGetItemInfo(item)
    if C_Item and C_Item.GetItemInfo then
        return C_Item.GetItemInfo(item)
    elseif GetItemInfo then
        return GetItemInfo(item)
    end
end

-- ============================================================
-- 1. SYSTEM AI LOOT APPRAISAL (ITEM TOOLTIPS)
-- ============================================================
local CLASS_STAT_PRIORITIES = {
    WARLOCK = {
        label = "Spell Power, Intellect, Spirit (Life Tap!), Stamina",
        weights = {
            ITEM_MOD_SPELL_POWER_SHORT = 3.0,
            ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = 3.0,
            ITEM_MOD_SHADOW_DAMAGE_SHORT = 3.2,
            ITEM_MOD_FIRE_DAMAGE_SHORT = 2.6,
            ITEM_MOD_SPELL_HIT_RATING_SHORT = 2.8,
            ITEM_MOD_SPELL_CRIT_RATING_SHORT = 2.2,
            ITEM_MOD_INTELLECT_SHORT = 1.8,
            ITEM_MOD_SPIRIT_SHORT = 1.5, -- WoW: Forever Life Tap scaling!
            ITEM_MOD_STAMINA_SHORT = 1.2,
        },
        statNames = {
            ITEM_MOD_SPELL_POWER_SHORT = "Spell Power",
            ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = "Spell Power",
            ITEM_MOD_SHADOW_DAMAGE_SHORT = "Shadow Power",
            ITEM_MOD_FIRE_DAMAGE_SHORT = "Fire Power",
            ITEM_MOD_SPELL_HIT_RATING_SHORT = "Spell Hit",
            ITEM_MOD_SPELL_CRIT_RATING_SHORT = "Spell Crit",
            ITEM_MOD_INTELLECT_SHORT = "Int",
            ITEM_MOD_SPIRIT_SHORT = "Spirit (Life Tap)",
            ITEM_MOD_STAMINA_SHORT = "Stam",
        },
    },
    MAGE = {
        label = "Spell Power, Intellect, Spell Crit, Spirit",
        weights = {
            ITEM_MOD_SPELL_POWER_SHORT = 3.0,
            ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = 3.0,
            ITEM_MOD_FROST_DAMAGE_SHORT = 3.0,
            ITEM_MOD_FIRE_DAMAGE_SHORT = 3.0,
            ITEM_MOD_ARCANE_DAMAGE_SHORT = 3.0,
            ITEM_MOD_SPELL_HIT_RATING_SHORT = 2.8,
            ITEM_MOD_SPELL_CRIT_RATING_SHORT = 2.4,
            ITEM_MOD_INTELLECT_SHORT = 2.0,
            ITEM_MOD_SPIRIT_SHORT = 1.1,
            ITEM_MOD_STAMINA_SHORT = 0.8,
        },
    },
    PRIEST = {
        label = "Spell/Healing Power, Spirit, Intellect",
        weights = {
            ITEM_MOD_SPELL_POWER_SHORT = 3.0,
            ITEM_MOD_SPELL_HEALING_DONE_SHORT = 2.8,
            ITEM_MOD_SHADOW_DAMAGE_SHORT = 2.8,
            ITEM_MOD_SPIRIT_SHORT = 2.2,
            ITEM_MOD_INTELLECT_SHORT = 1.9,
            ITEM_MOD_STAMINA_SHORT = 1.0,
        },
    },
    DRUID = {
        label = "Agility/Strength (Feral) or Spell Power/Int/Spirit (Balance/Resto)",
        weights = {
            ITEM_MOD_AGILITY_SHORT = 2.2,
            ITEM_MOD_STRENGTH_SHORT = 1.8,
            ITEM_MOD_ATTACK_POWER_SHORT = 2.0,
            ITEM_MOD_SPELL_POWER_SHORT = 2.5,
            ITEM_MOD_SPELL_HEALING_DONE_SHORT = 2.4,
            ITEM_MOD_INTELLECT_SHORT = 1.8,
            ITEM_MOD_SPIRIT_SHORT = 1.4,
            ITEM_MOD_STAMINA_SHORT = 1.2,
        },
    },
    HUNTER = {
        label = "Agility, Ranged Attack Power, Crit, Intellect",
        weights = {
            ITEM_MOD_AGILITY_SHORT = 3.0,
            ITEM_MOD_RANGED_ATTACK_POWER_SHORT = 2.6,
            ITEM_MOD_ATTACK_POWER_SHORT = 2.2,
            ITEM_MOD_CRIT_RATING_SHORT = 2.4,
            ITEM_MOD_HIT_RATING_SHORT = 2.4,
            ITEM_MOD_INTELLECT_SHORT = 1.2,
            ITEM_MOD_STAMINA_SHORT = 1.0,
        },
    },
    ROGUE = {
        label = "Agility, Attack Power, Hit, Crit, Strength",
        weights = {
            ITEM_MOD_AGILITY_SHORT = 3.0,
            ITEM_MOD_ATTACK_POWER_SHORT = 2.5,
            ITEM_MOD_HIT_RATING_SHORT = 2.6,
            ITEM_MOD_CRIT_RATING_SHORT = 2.4,
            ITEM_MOD_STRENGTH_SHORT = 1.6,
            ITEM_MOD_STAMINA_SHORT = 0.9,
        },
    },
    WARRIOR = {
        label = "Strength, Agility, Stamina, Attack Power, Crit",
        weights = {
            ITEM_MOD_STRENGTH_SHORT = 3.0,
            ITEM_MOD_ATTACK_POWER_SHORT = 2.4,
            ITEM_MOD_AGILITY_SHORT = 2.0,
            ITEM_MOD_CRIT_RATING_SHORT = 2.5,
            ITEM_MOD_HIT_RATING_SHORT = 2.5,
            ITEM_MOD_STAMINA_SHORT = 1.6,
        },
    },
    PALADIN = {
        label = "Strength/AP (Ret) or Int/Spell Power (Holy/Prot)",
        weights = {
            ITEM_MOD_STRENGTH_SHORT = 2.5,
            ITEM_MOD_INTELLECT_SHORT = 2.2,
            ITEM_MOD_SPELL_POWER_SHORT = 2.4,
            ITEM_MOD_SPELL_HEALING_DONE_SHORT = 2.2,
            ITEM_MOD_STAMINA_SHORT = 1.6,
            ITEM_MOD_AGILITY_SHORT = 1.4,
            ITEM_MOD_SPIRIT_SHORT = 1.0,
        },
    },
    SHAMAN = {
        label = "Intellect/Spell Power (Ele/Resto) or Agi/Str (Enh)",
        weights = {
            ITEM_MOD_SPELL_POWER_SHORT = 2.6,
            ITEM_MOD_INTELLECT_SHORT = 2.2,
            ITEM_MOD_AGILITY_SHORT = 2.1,
            ITEM_MOD_STRENGTH_SHORT = 2.0,
            ITEM_MOD_SPIRIT_SHORT = 1.3,
            ITEM_MOD_STAMINA_SHORT = 1.2,
        },
    },
}

local GENERIC_STAT_LABELS = {
    ITEM_MOD_SPELL_POWER_SHORT = "Spell Power",
    ITEM_MOD_SPELL_DAMAGE_DONE_SHORT = "Spell Power",
    ITEM_MOD_SPELL_HEALING_DONE_SHORT = "Healing",
    ITEM_MOD_SHADOW_DAMAGE_SHORT = "Shadow",
    ITEM_MOD_FROST_DAMAGE_SHORT = "Frost",
    ITEM_MOD_FIRE_DAMAGE_SHORT = "Fire",
    ITEM_MOD_ARCANE_DAMAGE_SHORT = "Arcane",
    ITEM_MOD_SPELL_HIT_RATING_SHORT = "Spell Hit",
    ITEM_MOD_SPELL_CRIT_RATING_SHORT = "Spell Crit",
    ITEM_MOD_INTELLECT_SHORT = "Int",
    ITEM_MOD_SPIRIT_SHORT = "Spirit",
    ITEM_MOD_STAMINA_SHORT = "Stam",
    ITEM_MOD_STRENGTH_SHORT = "Str",
    ITEM_MOD_AGILITY_SHORT = "Agi",
    ITEM_MOD_ATTACK_POWER_SHORT = "AP",
    ITEM_MOD_RANGED_ATTACK_POWER_SHORT = "Ranged AP",
    ITEM_MOD_CRIT_RATING_SHORT = "Crit",
    ITEM_MOD_HIT_RATING_SHORT = "Hit",
}

local function AppendLootAppraisal(tooltip, itemLink)
    if not tooltip or not itemLink or IsSecret(itemLink) then return end
    if NS.DB and NS.DB.enableLootAppraisal == false then return end
    if InCombatLockdown and InCombatLockdown() then return end

    local classToken = select(1, NS.GetPlayerInfo())
    local cfg = CLASS_STAT_PRIORITIES[classToken]
    if not cfg then return end

    -- Only appraise equippable gear
    local equipLoc = select(9, SafeGetItemInfo(itemLink))
    if not equipLoc or equipLoc == "" or equipLoc == "INVTYPE_BAG" or equipLoc == "INVTYPE_QUIVER" then
        return
    end

    local ok, stats = pcall(function()
        if C_Item and C_Item.GetItemStats then
            return C_Item.GetItemStats(itemLink)
        elseif GetItemStats then
            return GetItemStats(itemLink)
        end
        return nil
    end)
    if not ok or type(stats) ~= "table" then return end

    local score = 0
    local matched = {}
    for statKey, val in pairs(stats) do
        local w = cfg.weights[statKey]
        if w and type(val) == "number" and val > 0 then
            score = score + (val * w)
            local lbl = (cfg.statNames and cfg.statNames[statKey]) or GENERIC_STAT_LABELS[statKey]
            if lbl then
                table.insert(matched, { lbl = lbl, score = val * w })
            end
        end
    end

    if #matched == 0 then return end
    table.sort(matched, function(a, b) return a.score > b.score end)
    local topNames = {}
    for i = 1, math.min(3, #matched) do
        table.insert(topNames, matched[i].lbl)
    end

    local variant = NS.GetActiveVariant and NS.GetActiveVariant()
    local buildName = (variant and variant.name) or classToken
    local tierColor, verdict
    if score >= 35 then
        tierColor = "|cff2ee58a"
        verdict = NS.L("APPRAISAL_GREAT")
    elseif score >= 14 then
        tierColor = "|cffffd100"
        verdict = NS.L("APPRAISAL_GOOD")
    else
        tierColor = "|cff66e0ff"
        verdict = NS.L("APPRAISAL_OK")
    end

    tooltip:AddLine(" ")
    tooltip:AddLine(string.format("|cffff8c00[Cookbook AI]|r %s%s|r |cffc4b9a6(%s)|r", tierColor, verdict, buildName))
    tooltip:AddLine(string.format("  |cffd8cfc2%s: %s|r", NS.L("APPRAISAL_STATS"), table.concat(topNames, ", ")))
end

local function InitTooltipHook()
    if TooltipDataProcessor and TooltipDataProcessor.AddTooltipPostCall and Enum and Enum.TooltipDataType then
        pcall(TooltipDataProcessor.AddTooltipPostCall, Enum.TooltipDataType.Item, function(tooltip, data)
            if tooltip ~= GameTooltip and tooltip ~= ItemRefTooltip then return end
            local ok, _, link = pcall(tooltip.GetItem, tooltip)
            if ok and link then
                AppendLootAppraisal(tooltip, link)
            end
        end)
    elseif GameTooltip and GameTooltip.HookScript then
        pcall(function()
            GameTooltip:HookScript("OnTooltipSetItem", function(self)
                local ok, _, link = pcall(self.GetItem, self)
                if ok and link then
                    AppendLootAppraisal(self, link)
                end
            end)
        end)
    end
end

-- ============================================================
-- 2. MORDECAI'S SCRAP & REPAIR (AUTO-SELL GRAY + AUTO-REPAIR)
-- ============================================================
local function FormatCopper(copper)
    copper = math.floor(tonumber(copper) or 0)
    local g = math.floor(copper / 10000)
    local s = math.floor((copper % 10000) / 100)
    local c = copper % 100
    if g > 0 then
        return string.format("|cffffd700%dg|r |cffc7c7cf%ds|r |cffeda55f%dc|r", g, s, c)
    elseif s > 0 then
        return string.format("|cffc7c7cf%ds|r |cffeda55f%dc|r", s, c)
    else
        return string.format("|cffeda55f%dc|r", c)
    end
end

local function HandleMerchantShow()
    if not NS.DB then return end

    -- Auto-Sell Gray Junk
    if NS.DB.autoSellJunk ~= false then
        local soldCount = 0
        local totalCopper = 0
        local getNumSlots = (C_Container and C_Container.GetContainerNumSlots) or GetContainerNumSlots
        local getItemInfo = (C_Container and C_Container.GetContainerItemInfo) or nil
        local useItem = (C_Container and C_Container.UseContainerItem) or UseContainerItem

        if getNumSlots and useItem then
            for bag = 0, 4 do
                local okS, numSlots = pcall(getNumSlots, bag)
                if okS and type(numSlots) == "number" then
                    for slot = 1, numSlots do
                        local quality, stackCount, itemLink, isLocked
                        if getItemInfo then
                            local okI, info = pcall(getItemInfo, bag, slot)
                            if okI and type(info) == "table" then
                                quality = info.quality
                                stackCount = info.stackCount or 1
                                itemLink = info.hyperlink
                                isLocked = info.isLocked
                            end
                        elseif GetContainerItemInfo then
                            local okI, _, cnt, lkd, qual, _, _, link = pcall(GetContainerItemInfo, bag, slot)
                            if okI then
                                quality = qual
                                stackCount = cnt or 1
                                itemLink = link
                                isLocked = lkd
                            end
                        end

                        if quality == 0 and itemLink and not isLocked then
                            local sellPrice = select(11, SafeGetItemInfo(itemLink)) or 0
                            if sellPrice > 0 then
                                pcall(useItem, bag, slot)
                                soldCount = soldCount + (stackCount or 1)
                                totalCopper = totalCopper + (sellPrice * (stackCount or 1))
                            end
                        end
                    end
                end
            end
        end

        if soldCount > 0 and totalCopper > 0 then
            if NS.AddDossierJunkCopper then NS.AddDossierJunkCopper(totalCopper) end
            NS.Print(string.format(NS.L("JUNK_SOLD_MSG"), soldCount, FormatCopper(totalCopper)))
        end
    end

    -- Auto-Repair
    if NS.DB.autoRepair ~= false and CanMerchantRepair and CanMerchantRepair() then
        local okR, cost, canRepair = pcall(GetRepairAllCost)
        if okR and canRepair and type(cost) == "number" and cost > 0 then
            local myMoney = (GetMoney and GetMoney()) or 0
            if myMoney >= cost then
                pcall(RepairAllItems, false)
                NS.Print(string.format(NS.L("REPAIR_DONE_MSG"), FormatCopper(cost)))
            else
                NS.Print(NS.L("REPAIR_BROKE_MSG"))
            end
        end
    end
end

-- ============================================================
-- 3. FLOOR BOSS PREP CHECKLIST (DUNGEON / RAID READINESS)
-- ============================================================
local prepFrame, prepRows = nil, {}
local lastPrepInstance = nil

local function CountItemInBags(itemIdOrName)
    if C_Item and C_Item.GetItemCount then
        local ok, n = pcall(C_Item.GetItemCount, itemIdOrName)
        if ok and type(n) == "number" then return n end
    elseif GetItemCount then
        local ok, n = pcall(GetItemCount, itemIdOrName)
        if ok and type(n) == "number" then return n end
    end
    return 0
end

local function HasAnyBagItemByPattern(patterns)
    local getNumSlots = (C_Container and C_Container.GetContainerNumSlots) or GetContainerNumSlots
    local getItemInfo = (C_Container and C_Container.GetContainerItemInfo) or nil
    if not getNumSlots then return false end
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
                    local low = link:lower()
                    for _, pat in ipairs(patterns) do
                        if low:find(pat, 1, true) then return true end
                    end
                end
            end
        end
    end
    return false
end

function NS.GetFloorBossPrepItems()
    local classToken = select(1, NS.GetPlayerInfo())
    local items = {}
    local missingBuffs = NS.GetMissingClassReminders and NS.GetMissingClassReminders() or {}

    -- Check missing self-buffs / pet
    if #missingBuffs == 0 then
        table.insert(items, { ok = true, text = NS.L("PREP_BUFFS_OK") })
    else
        local names = {}
        for _, b in ipairs(missingBuffs) do table.insert(names, b.label) end
        table.insert(items, { ok = false, text = NS.L("PREP_BUFFS_MISS") .. ": " .. table.concat(names, ", ") })
    end

    -- Class-specific prep checks
    if classToken == "WARLOCK" then
        local shards = CountItemInBags(6265)
        table.insert(items, { ok = shards >= 5, text = string.format("Soul Shards: %d (rec. 5+)", shards) })
        local hasHS = HasAnyBagItemByPattern({ "healthstone" })
        table.insert(items, { ok = hasHS, text = hasHS and "Healthstone ready" or "Create Healthstone!" })
        local hasSS = HasAnyBagItemByPattern({ "soulstone" })
        table.insert(items, { ok = hasSS, text = hasSS and "Soulstone in bags" or "Create Soulstone for Healer!" })
    elseif classToken == "MAGE" then
        local hasWater = HasAnyBagItemByPattern({ "water", "nectar", "milk", "juice", "tea" })
        table.insert(items, { ok = hasWater, text = hasWater and "Drinking water ready" or "Conjure Water before pull!" })
        local hasGem = HasAnyBagItemByPattern({ "mana agate", "mana jade", "mana citrine", "mana ruby" })
        table.insert(items, { ok = hasGem, text = hasGem and "Mana Gem ready" or "Conjure Mana Gem (if learned)" })
    elseif classToken == "HUNTER" then
        local hasPet = UnitExists and UnitExists("pet") and not UnitIsDead("pet")
        table.insert(items, { ok = hasPet, text = hasPet and "Pet active & ready" or "Call & feed your Pet!" })
    elseif classToken == "ROGUE" then
        local hasPoison = HasAnyBagItemByPattern({ "poison" })
        table.insert(items, { ok = hasPoison, text = hasPoison and "Poisons in bags" or "Stock up on Weapon Poisons!" })
    elseif classToken == "PRIEST" or classToken == "DRUID" or classToken == "SHAMAN" or classToken == "PALADIN" then
        local hasWater = HasAnyBagItemByPattern({ "water", "nectar", "milk", "juice", "tea" })
        table.insert(items, { ok = hasWater, text = hasWater and "Mana drinks ready" or "Bring Water for mana regen!" })
    elseif classToken == "WARRIOR" then
        local hasFood = HasAnyBagItemByPattern({ "bandage", "bread", "meat", "cheese", "steak", "jerky", "fish" })
        table.insert(items, { ok = hasFood, text = hasFood and "Food / Bandages ready" or "Bring Food or Bandages!" })
    end

    -- Check unspent talent points
    local unspent = NS.GetUnspentTalentPoints and NS.GetUnspentTalentPoints() or 0
    table.insert(items, {
        ok = unspent == 0,
        text = (unspent == 0) and NS.L("PREP_TALENTS_OK") or string.format(NS.L("UNSPENT_TALENTS"), unspent),
    })

    return items
end

function NS.ShowFloorBossPrep(force)
    local instName = (GetInstanceInfo and select(1, GetInstanceInfo())) or "Dungeon / Floor Boss"
    if not force and lastPrepInstance == instName then return end
    lastPrepInstance = instName

    if not prepFrame then
        prepFrame = CreateFrame("Frame", "DungeonAnarchistsCookbookPrepFrame", UIParent, "BackdropTemplate")
        prepFrame:SetSize(290, 180)
        prepFrame:SetPoint("TOP", UIParent, "TOP", 0, -140)
        prepFrame:SetFrameStrata("DIALOG")
        prepFrame:SetBackdrop({
            bgFile = "Interface\\Buttons\\WHITE8x8",
            edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Gold-Border",
            tile = false, edgeSize = 16,
            insets = { left = 4, right = 4, top = 4, bottom = 4 },
        })
        prepFrame:SetBackdropColor(0.07, 0.055, 0.045, 0.96)
        prepFrame:SetMovable(true)
        prepFrame:EnableMouse(true)
        prepFrame:RegisterForDrag("LeftButton")
        prepFrame:SetScript("OnDragStart", prepFrame.StartMoving)
        prepFrame:SetScript("OnDragStop", prepFrame.StopMovingOrSizing)

        prepFrame.titleFS = prepFrame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        prepFrame.titleFS:SetPoint("TOPLEFT", 12, -12)

        prepFrame.subFS = prepFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        prepFrame.subFS:SetPoint("TOPLEFT", 12, -28)
        prepFrame.subFS:SetWidth(250)
        prepFrame.subFS:SetJustifyH("LEFT")

        local closeBtn = CreateFrame("Button", nil, prepFrame, "BackdropTemplate")
        closeBtn:SetSize(20, 20)
        closeBtn:SetPoint("TOPRIGHT", -10, -10)
        closeBtn:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8x8", edgeFile = "Interface\\Buttons\\WHITE8x8", edgeSize = 1 })
        closeBtn:SetBackdropColor(0.18, 0.12, 0.08, 1)
        closeBtn:SetBackdropBorderColor(0.90, 0.68, 0.26, 0.9)
        local xfs = closeBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        xfs:SetPoint("CENTER", 0, 0)
        xfs:SetText("|cffffd100x|r")
        closeBtn:SetScript("OnClick", function() prepFrame:Hide() end)

        local refBtn = CreateFrame("Button", nil, prepFrame, "BackdropTemplate")
        refBtn:SetSize(80, 20)
        refBtn:SetPoint("BOTTOMRIGHT", -12, 10)
        refBtn:SetBackdrop({ bgFile = "Interface\\Buttons\\WHITE8x8", edgeFile = "Interface\\Buttons\\WHITE8x8", edgeSize = 1 })
        refBtn:SetBackdropColor(0.16, 0.28, 0.16, 1)
        refBtn:SetBackdropBorderColor(0.25, 0.85, 0.45, 0.95)
        local rfs = refBtn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        rfs:SetPoint("CENTER", 0, 0)
        rfs:SetText("|cff2ee58a" .. NS.L("PREP_RECHECK") .. "|r")
        refBtn:SetScript("OnClick", function() NS.ShowFloorBossPrep(true) end)
    end

    for _, r in ipairs(prepRows) do
        r:Hide()
        r:SetParent(nil)
    end
    wipe(prepRows)

    prepFrame.titleFS:SetText("|cffff8c00" .. NS.L("PREP_TITLE") .. "|r")
    prepFrame.subFS:SetText("|cffffd100" .. instName .. "|r  |cffaaaaaa— " .. NS.L("PREP_SUB") .. "|r")

    local items = NS.GetFloorBossPrepItems()
    local y = -50
    for _, it in ipairs(items) do
        local fs = prepFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        fs:SetPoint("TOPLEFT", 14, y)
        fs:SetWidth(262)
        fs:SetJustifyH("LEFT")
        local mark = it.ok and "|cff2ee58a[OK]|r " or "|cffffb74d[ ! ]|r "
        fs:SetText(mark .. (it.ok and "|cffb8c7b8" or "|cffffffff") .. it.text .. "|r")
        table.insert(prepRows, fs)
        y = y - 18
    end

    prepFrame:SetHeight(math.abs(y) + 38)
    prepFrame:Show()
end

-- ============================================================
-- 4. AUTO-ACCEPT & AUTO-TURN-IN QUESTS (Opt-in, hold Shift to pause!)
-- ============================================================
local function ShouldAutoQuest()
    if not NS.DB or NS.DB.autoQuest ~= true then return false end
    if IsShiftKeyDown and IsShiftKeyDown() then return false end
    return true
end

local function HandleGossipShow()
    if not ShouldAutoQuest() then return end
    if C_GossipInfo and C_GossipInfo.GetActiveQuests then
        local okA, active = pcall(C_GossipInfo.GetActiveQuests)
        if okA and type(active) == "table" then
            for _, q in ipairs(active) do
                if q.isComplete and q.questID then
                    pcall(C_GossipInfo.SelectActiveQuest, q.questID)
                    return
                end
            end
        end
        local okAv, avail = pcall(C_GossipInfo.GetAvailableQuests)
        if okAv and type(avail) == "table" then
            for _, q in ipairs(avail) do
                if q.questID and not q.isTrivial then
                    pcall(C_GossipInfo.SelectAvailableQuest, q.questID)
                    return
                end
            end
        end
    end
end

local function HandleQuestGreeting()
    if not ShouldAutoQuest() then return end
    if GetNumActiveQuests and SelectActiveQuest then
        for i = 1, GetNumActiveQuests() do
            local _, isComplete = GetActiveTitle(i)
            if isComplete then
                pcall(SelectActiveQuest, i)
                return
            end
        end
    end
    if GetNumAvailableQuests and SelectAvailableQuest then
        for i = 1, GetNumAvailableQuests() do
            local isTrivial = IsAvailableQuestTrivial and IsAvailableQuestTrivial(i)
            if not isTrivial then
                pcall(SelectAvailableQuest, i)
                return
            end
        end
    end
end

-- Event driver for Merchant + Dungeon/Raid Entry + Tooltip Hook + Auto-Quest
local featFrame = CreateFrame("Frame")
pcall(featFrame.RegisterEvent, featFrame, "PLAYER_LOGIN")
pcall(featFrame.RegisterEvent, featFrame, "MERCHANT_SHOW")
pcall(featFrame.RegisterEvent, featFrame, "PLAYER_ENTERING_WORLD")
pcall(featFrame.RegisterEvent, featFrame, "ZONE_CHANGED_NEW_AREA")
pcall(featFrame.RegisterEvent, featFrame, "GOSSIP_SHOW")
pcall(featFrame.RegisterEvent, featFrame, "QUEST_GREETING")
pcall(featFrame.RegisterEvent, featFrame, "QUEST_DETAIL")
pcall(featFrame.RegisterEvent, featFrame, "QUEST_ACCEPT_CONFIRM")
pcall(featFrame.RegisterEvent, featFrame, "QUEST_PROGRESS")
pcall(featFrame.RegisterEvent, featFrame, "QUEST_COMPLETE")
pcall(featFrame.RegisterEvent, featFrame, "CHAT_MSG_SKILL")

featFrame:SetScript("OnEvent", function(self, event, ...)
    if event == "PLAYER_LOGIN" then
        InitTooltipHook()
    elseif event == "MERCHANT_SHOW" then
        HandleMerchantShow()
    elseif event == "GOSSIP_SHOW" then
        HandleGossipShow()
    elseif event == "QUEST_GREETING" then
        HandleQuestGreeting()
    elseif event == "QUEST_DETAIL" then
        if ShouldAutoQuest() and AcceptQuest then
            pcall(AcceptQuest)
        end
    elseif event == "QUEST_ACCEPT_CONFIRM" then
        if ShouldAutoQuest() and ConfirmAcceptQuest then
            pcall(ConfirmAcceptQuest)
        end
    elseif event == "QUEST_PROGRESS" then
        if ShouldAutoQuest() and IsQuestCompletable and IsQuestCompletable() and CompleteQuest then
            pcall(CompleteQuest)
        end
    elseif event == "QUEST_COMPLETE" then
        if ShouldAutoQuest() and GetNumQuestChoices and GetQuestReward then
            local numChoices = GetNumQuestChoices() or 0
            if numChoices <= 1 then
                pcall(GetQuestReward, 1)
            end
        end
    elseif event == "CHAT_MSG_SKILL" then
        local msg = select(1, ...)
        if type(msg) == "string" and NS.GetMordecaiTrainerTip then
            local skillName, skillVal = msg:match("skill in (.-) has increased to (%d+)")
            skillVal = tonumber(skillVal)
            if skillName and skillVal then
                local pName, tier, loc = NS.GetMordecaiTrainerTip(skillName, skillVal)
                if pName and loc then
                    NS.Print(string.format(NS.L("MORDECAI_TIP_CHAT"), pName, skillVal, tier, loc))
                end
            end
        end
    elseif event == "PLAYER_ENTERING_WORLD" or event == "ZONE_CHANGED_NEW_AREA" then
        if NS.DB and NS.DB.enablePrepChecklist == false then return end
        if IsInInstance then
            local inInst, instType = IsInInstance()
            if inInst and (instType == "party" or instType == "raid") then
                if C_Timer and C_Timer.After then
                    C_Timer.After(2.5, function() NS.ShowFloorBossPrep(false) end)
                else
                    NS.ShowFloorBossPrep(false)
                end
            else
                lastPrepInstance = nil
            end
        end
    end
end)
