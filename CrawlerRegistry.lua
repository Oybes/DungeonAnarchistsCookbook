local _, NS = ...

-- ============================================================
-- DUNGEON ANARCHIST'S COOKBOOK — CRAWLER REGISTRY & ADDON SYNC
-- Account-wide unique Crawler numbering + Guild/Party/Raid sync
-- Pet classes (Warlock / Hunter) automatically include their companion!
-- ============================================================

local PREFIX = "DAC_REG"

-- Reserved Founder Crawler Numbers (NOBODY else can ever claim #1 or #2!)
local RESERVED_BY_NAME = {
    ["krymmel"] = {
        num = 1,
        defaultName = "Krymmel",
        defaultClass = "WARLOCK",
        title = "25th Edition Founder",
    },
    ["nyssia"] = {
        num = 2,
        defaultName = "Nyssia",
        defaultClass = "MAGE",
        title = "Co-Founder",
    },
}

local RESERVED_NUMS = {
    [1] = "krymmel",
    [2] = "nyssia",
}

local PET_CLASSES = {
    WARLOCK = true,
    HUNTER = true,
}

local sessionGreeted = {}
local lastHelloTime = 0
local lastSyncReqTime = 0

local function IsSecret(v)
    return issecretvalue and issecretvalue(v)
end

local function SanitizeField(str)
    if not str or IsSecret(str) or type(str) ~= "string" then return "" end
    str = str:gsub("|", ""):gsub("[\r\n]", ""):match("^%s*(.-)%s*$") or ""
    if #str > 40 then str = str:sub(1, 40) end
    return str
end

local function GetCharKey(name, realm)
    local n = SanitizeField(name)
    if n == "" then return nil end
    local r = SanitizeField(realm)
    if r == "" then
        r = SanitizeField(GetRealmName and GetRealmName() or "Forever")
    end
    r = r:gsub("%s+", "")
    return n .. "-" .. r, n, r
end

local function GetBaseNameLower(nameOrKey)
    if not nameOrKey or type(nameOrKey) ~= "string" then return "" end
    local base = nameOrKey:match("^([^%-]+)") or nameOrKey
    return base:lower()
end

local function GetReservedForName(nameOrKey)
    local low = GetBaseNameLower(nameOrKey)
    return RESERVED_BY_NAME[low]
end

local function GetPlayerPetName(classToken)
    if not PET_CLASSES[classToken] then return "" end
    if not UnitExists or not UnitExists("pet") then return "" end
    local ok, pName = pcall(UnitName, "pet")
    if not ok or not pName or IsSecret(pName) or type(pName) ~= "string" then return "" end
    pName = SanitizeField(pName)
    if pName == "" or pName == "Unknown" or pName == "Unknown Entity" then return "" end
    return pName
end

local function GetNextAvailableNum()
    local db = DungeonAnarchistsCookbookGlobalDB
    local used = { [1] = true, [2] = true }
    if db and db.crawlers then
        for _, entry in pairs(db.crawlers) do
            if type(entry.num) == "number" and entry.num >= 1 then
                used[entry.num] = true
            end
        end
    end
    local n = math.max(3, (db and db.nextNum) or 3)
    while used[n] do
        n = n + 1
    end
    if db then db.nextNum = n + 1 end
    return n
end

local function FindExistingKeyByBaseName(baseLow)
    local db = DungeonAnarchistsCookbookGlobalDB
    if not db or not db.crawlers then return nil end
    for k, _ in pairs(db.crawlers) do
        if GetBaseNameLower(k) == baseLow then
            return k
        end
    end
    return nil
end

local function EnsureReservedSeeded()
    local db = DungeonAnarchistsCookbookGlobalDB
    if not db then return end
    for baseLow, info in pairs(RESERVED_BY_NAME) do
        local existingKey = FindExistingKeyByBaseName(baseLow)
        if existingKey then
            local e = db.crawlers[existingKey]
            e.num = info.num
            e.founder = true
            e.title = info.title
        else
            local seedKey = info.defaultName .. "-Forever"
            db.crawlers[seedKey] = {
                num = info.num,
                name = info.defaultName,
                realm = "Forever",
                class = info.defaultClass,
                level = 0,
                pet = "",
                version = NS.Version or "1.5.0",
                founder = true,
                title = info.title,
                lastSeen = "",
            }
        end
    end
end

local function GetMyAchievementCount()
    if NS.GetAchievementCounts then
        local u = NS.GetAchievementCounts()
        return tonumber(u) or 0
    end
    return 0
end

local function GetMyPKSkulls()
    if NS.DB and NS.DB.dossier and type(NS.DB.dossier.pkSkulls) == "number" then
        return NS.DB.dossier.pkSkulls
    end
    return 0
end

local function UpsertCrawler(charKey, name, realm, classToken, level, petName, version, claimedNum, achCount, pkSkulls)
    local db = DungeonAnarchistsCookbookGlobalDB
    if not db or not db.crawlers or not charKey then return nil end

    local baseLow = GetBaseNameLower(charKey)
    local reserved = RESERVED_BY_NAME[baseLow]

    -- If this is a reserved Founder on a real realm, replace any placeholder "-Forever" seed entry
    if reserved then
        local placeholderKey = reserved.defaultName .. "-Forever"
        if charKey ~= placeholderKey and db.crawlers[placeholderKey] then
            local oldPet = db.crawlers[placeholderKey].pet
            db.crawlers[placeholderKey] = nil
            if (not petName or petName == "") and oldPet and oldPet ~= "" then
                petName = oldPet
            end
        end
    end

    local existing = db.crawlers[charKey]
    local finalNum

    if reserved then
        -- Founders ALWAYS hold their locked number (#1 Krymmel, #2 Nyssia)
        finalNum = reserved.num
    else
        -- Nobody else can EVER claim a reserved number (#1 or #2)!
        local cand = tonumber(claimedNum)
        if cand and (cand < 3 or RESERVED_NUMS[cand]) then
            cand = nil
        end

        if existing and type(existing.num) == "number" and existing.num >= 3 and not RESERVED_NUMS[existing.num] then
            finalNum = existing.num
            -- If peer brought a lower valid non-conflicting number, adopt it
            if cand and cand >= 3 and cand < finalNum then
                local takenBy = nil
                for k, e in pairs(db.crawlers) do
                    if k ~= charKey and e.num == cand then takenBy = k break end
                end
                if not takenBy then
                    finalNum = cand
                end
            end
        elseif cand and cand >= 3 then
            -- Check for collision with another non-founder
            local conflictKey = nil
            for k, e in pairs(db.crawlers) do
                if k ~= charKey and e.num == cand then
                    conflictKey = k
                    break
                end
            end
            if not conflictKey then
                finalNum = cand
            elseif charKey < conflictKey then
                -- Deterministic tie-break: lower alphabetical charKey keeps cand, other gets nextNum
                finalNum = cand
                db.crawlers[conflictKey].num = GetNextAvailableNum()
            else
                finalNum = GetNextAvailableNum()
            end
        else
            finalNum = GetNextAvailableNum()
        end
    end

    -- Enforce that NO non-founder ever holds #1 or #2
    for k, e in pairs(db.crawlers) do
        if k ~= charKey and e.num == finalNum and not RESERVED_BY_NAME[GetBaseNameLower(k)] then
            e.num = GetNextAvailableNum()
        end
    end

    local prevPet = existing and existing.pet or ""
    local finalPet = (petName and petName ~= "") and petName or prevPet
    if not PET_CLASSES[classToken] then
        finalPet = ""
    end

    local prevAch = (existing and tonumber(existing.ach)) or 0
    local newAch = tonumber(achCount)
    local finalAch = (newAch and newAch >= 0) and math.max(prevAch, newAch) or prevAch

    local prevPK = (existing and tonumber(existing.pk)) or 0
    local newPK = tonumber(pkSkulls)
    local finalPK = (newPK and newPK >= 0) and math.max(prevPK, newPK) or prevPK

    db.crawlers[charKey] = {
        num = finalNum,
        name = name or (existing and existing.name) or charKey:match("^([^%-]+)") or charKey,
        realm = realm or (existing and existing.realm) or "",
        class = (classToken and classToken ~= "") and classToken or (existing and existing.class) or "WARRIOR",
        level = (level and level > 0) and level or (existing and existing.level) or 0,
        pet = finalPet,
        version = (version and version ~= "") and version or (existing and existing.version) or (NS.Version or "1.9.0"),
        ach = finalAch,
        pk = finalPK,
        founder = reserved ~= nil,
        title = reserved and reserved.title or nil,
        lastSeen = date("%Y-%m-%d"),
    }

    if finalNum >= (db.nextNum or 3) then
        db.nextNum = finalNum + 1
    end

    return db.crawlers[charKey]
end

function NS.InitCrawlerRegistry()
    if type(DungeonAnarchistsCookbookGlobalDB) ~= "table" then
        DungeonAnarchistsCookbookGlobalDB = {}
    end
    local db = DungeonAnarchistsCookbookGlobalDB
    if type(db.crawlers) ~= "table" then
        db.crawlers = {}
    end
    if type(db.nextNum) ~= "number" or db.nextNum < 3 then
        db.nextNum = 3
    end

    EnsureReservedSeeded()

    -- Register current player
    local classToken, _, level, playerName = NS.GetPlayerInfo()
    local charKey, cleanName, cleanRealm = GetCharKey(playerName, GetRealmName and GetRealmName())
    if charKey then
        local petName = GetPlayerPetName(classToken)
        UpsertCrawler(charKey, cleanName, cleanRealm, classToken, level, petName, NS.Version, nil, GetMyAchievementCount(), GetMyPKSkulls())
    end
end

function NS.GetMyCrawlerEntry()
    if not DungeonAnarchistsCookbookGlobalDB or not DungeonAnarchistsCookbookGlobalDB.crawlers then
        NS.InitCrawlerRegistry()
    end
    local _, _, _, playerName = NS.GetPlayerInfo()
    local charKey = GetCharKey(playerName, GetRealmName and GetRealmName())
    if charKey and DungeonAnarchistsCookbookGlobalDB.crawlers[charKey] then
        return DungeonAnarchistsCookbookGlobalDB.crawlers[charKey], charKey
    end
    return nil, charKey
end

function NS.FormatCrawlerName(entry)
    if not entry then return "Crawler" end
    if entry.pet and entry.pet ~= "" then
        return string.format("%s & %s", entry.name or "?", entry.pet)
    end
    return entry.name or "?"
end

function NS.GetMyCrawlerBadge()
    local entry = NS.GetMyCrawlerEntry()
    if not entry then return "Crawler" end
    return string.format("Crawler #%d", entry.num or 3)
end

function NS.GetCrawlerCount()
    if not DungeonAnarchistsCookbookGlobalDB or not DungeonAnarchistsCookbookGlobalDB.crawlers then
        return 0
    end
    local count = 0
    for _ in pairs(DungeonAnarchistsCookbookGlobalDB.crawlers) do
        count = count + 1
    end
    return count
end

function NS.GetAllCrawlersSorted(sortBy)
    if not DungeonAnarchistsCookbookGlobalDB or not DungeonAnarchistsCookbookGlobalDB.crawlers then
        NS.InitCrawlerRegistry()
    end
    local list = {}
    for k, e in pairs(DungeonAnarchistsCookbookGlobalDB.crawlers) do
        table.insert(list, { key = k, entry = e })
    end
    table.sort(list, function(a, b)
        if sortBy == "ach" then
            local aa, ab = tonumber(a.entry.ach) or 0, tonumber(b.entry.ach) or 0
            if aa ~= ab then return aa > ab end
        end
        local na, nb = a.entry.num or 99999, b.entry.num or 99999
        if na ~= nb then return na < nb end
        return (a.key or "") < (b.key or "")
    end)
    return list
end

-- ============================================================
-- LIVE ADDON-TO-ADDON SYNC (GUILD / PARTY / RAID)
-- ============================================================
local function SafeSendAddonMsg(msg, channel)
    if not msg or not channel then return end
    if C_ChatInfo and C_ChatInfo.SendAddonMessage then
        pcall(C_ChatInfo.SendAddonMessage, PREFIX, msg, channel)
    elseif SendAddonMessage then
        pcall(SendAddonMessage, PREFIX, msg, channel)
    end
end

local function GetActiveChannels()
    local ch = {}
    if IsInGuild and IsInGuild() then
        table.insert(ch, "GUILD")
    end
    if IsInRaid and IsInRaid() then
        table.insert(ch, "RAID")
    elseif IsInGroup and IsInGroup() then
        table.insert(ch, "PARTY")
    end
    return ch
end

local function BuildPayload(tag, entry, charKey)
    return string.format("%s|%d|%s|%s|%d|%s|%s|%d|%d",
        tag,
        entry.num or 3,
        SanitizeField(charKey),
        SanitizeField(entry.class or "WARRIOR"),
        tonumber(entry.level) or 0,
        SanitizeField(entry.pet or ""),
        SanitizeField(entry.version or NS.Version or "1.9.0"),
        tonumber(entry.ach) or 0,
        tonumber(entry.pk) or 0
    )
end

function NS.BroadcastCrawlerHello(force)
    local now = GetTime and GetTime() or 0
    if not force and (now - lastHelloTime) < 12 then return end
    lastHelloTime = now

    local classToken, _, level, playerName = NS.GetPlayerInfo()
    local charKey, cleanName, cleanRealm = GetCharKey(playerName, GetRealmName and GetRealmName())
    if not charKey then return end
    local petName = GetPlayerPetName(classToken)
    local entry = UpsertCrawler(charKey, cleanName, cleanRealm, classToken, level, petName, NS.Version, nil, GetMyAchievementCount(), GetMyPKSkulls())
    if not entry then return end

    local channels = GetActiveChannels()
    if #channels == 0 then return end

    local payload = BuildPayload("HELLO", entry, charKey)
    for _, ch in ipairs(channels) do
        SafeSendAddonMsg(payload, ch)
    end
end

function NS.RequestCrawlerSync()
    local now = GetTime and GetTime() or 0
    if (now - lastSyncReqTime) < 15 then return end
    lastSyncReqTime = now

    NS.BroadcastCrawlerHello(true)
    local channels = GetActiveChannels()
    for _, ch in ipairs(channels) do
        SafeSendAddonMsg("SYNC_REQ", ch)
    end
end

local function SendKnownEntries(channel)
    local sorted = NS.GetAllCrawlersSorted()
    local sent = 0
    for _, item in ipairs(sorted) do
        if sent >= 25 then break end
        -- Only share real synced entries (skip unvisited placeholder seeds with level == 0)
        if item.entry and (item.entry.level or 0) > 0 then
            SafeSendAddonMsg(BuildPayload("ENTRY", item.entry, item.key), channel)
            sent = sent + 1
        end
    end
end

local function HandleIncomingMessage(msg, channel, sender)
    if not msg or IsSecret(msg) or type(msg) ~= "string" then return end
    local _, _, _, myName = NS.GetPlayerInfo()
    local myKey = GetCharKey(myName, GetRealmName and GetRealmName())

    if msg == "SYNC_REQ" then
        if sender and myName and GetBaseNameLower(sender) == GetBaseNameLower(myName) then return end
        SendKnownEntries(channel)
        return
    end

    local tag, numStr, charKey, cls, lvlStr, pet, ver, achStr, pkStr = strsplit("|", msg)
    if (tag ~= "HELLO" and tag ~= "ENTRY") or not charKey or charKey == "" then return end
    if myKey and charKey == myKey then return end

    local namePart, realmPart = charKey:match("^([^%-]+)%-(.+)$")
    namePart = namePart or charKey
    realmPart = realmPart or ""

    local entry = UpsertCrawler(charKey, namePart, realmPart, cls, tonumber(lvlStr) or 0, pet, ver, tonumber(numStr), tonumber(achStr), tonumber(pkStr))
    if not entry then return end

    -- Fun System AI greeting when detecting Founder #1 (Krymmel) or Co-Founder #2 (Nyssia)!
    if tag == "HELLO" and entry.founder and not sessionGreeted[charKey] then
        sessionGreeted[charKey] = true
        local displayName = NS.FormatCrawlerName(entry)
        NS.Print(string.format("|cffffd100System AI:|r |cffff8c00Crawler #%d (%s)|r detected on your %s! Show some respect, Crawler.",
            entry.num, displayName, (channel or "channel"):lower()))
    end

    if NS.RefreshUI and NS.DB and NS.DB.activeTab == "crawlers" then
        NS.RefreshUI()
    end
end

local regFrame = CreateFrame("Frame")
if C_ChatInfo and C_ChatInfo.RegisterAddonMessagePrefix then
    pcall(C_ChatInfo.RegisterAddonMessagePrefix, PREFIX)
end
pcall(regFrame.RegisterEvent, regFrame, "CHAT_MSG_ADDON")
pcall(regFrame.RegisterEvent, regFrame, "PLAYER_ENTERING_WORLD")
pcall(regFrame.RegisterEvent, regFrame, "GROUP_ROSTER_UPDATE")
pcall(regFrame.RegisterEvent, regFrame, "UNIT_PET")
pcall(regFrame.RegisterEvent, regFrame, "PLAYER_LEVEL_UP")

regFrame:SetScript("OnEvent", function(self, event, ...)
    if event == "CHAT_MSG_ADDON" then
        local pfx, msg, channel, sender = ...
        if pfx == PREFIX then
            HandleIncomingMessage(msg, channel, sender)
        end
    elseif event == "PLAYER_ENTERING_WORLD" then
        NS.InitCrawlerRegistry()
        if C_Timer and C_Timer.After then
            C_Timer.After(4, function() NS.RequestCrawlerSync() end)
        else
            NS.RequestCrawlerSync()
        end
    elseif event == "GROUP_ROSTER_UPDATE" then
        if C_Timer and C_Timer.After then
            C_Timer.After(2, function() NS.BroadcastCrawlerHello(false) end)
        else
            NS.BroadcastCrawlerHello(false)
        end
    elseif event == "UNIT_PET" then
        local unit = ...
        if unit == "player" then
            local classToken, _, level, playerName = NS.GetPlayerInfo()
            local charKey, cleanName, cleanRealm = GetCharKey(playerName, GetRealmName and GetRealmName())
            local petName = GetPlayerPetName(classToken)
            if charKey and petName ~= "" then
                local prev = DungeonAnarchistsCookbookGlobalDB and DungeonAnarchistsCookbookGlobalDB.crawlers and DungeonAnarchistsCookbookGlobalDB.crawlers[charKey]
                local changed = (not prev) or (prev.pet ~= petName)
                UpsertCrawler(charKey, cleanName, cleanRealm, classToken, level, petName, NS.Version, nil)
                if changed then
                    NS.BroadcastCrawlerHello(true)
                    if NS.RefreshUI then NS.RefreshUI() end
                end
            end
        end
    elseif event == "PLAYER_LEVEL_UP" then
        local lvlArg = select(1, ...)
        local newLvl = tonumber(lvlArg) or (UnitLevel and UnitLevel("player")) or 1
        if newLvl >= 1 and newLvl <= 60 then
            local classToken, _, _, playerName = NS.GetPlayerInfo()
            local charKey, cleanName, cleanRealm = GetCharKey(playerName, GetRealmName and GetRealmName())
            if charKey then
                local petName = GetPlayerPetName(classToken)
                UpsertCrawler(charKey, cleanName, cleanRealm, classToken, newLvl, petName, NS.Version, nil)
                NS.BroadcastCrawlerHello(false)
            end
        end
    end
end)
