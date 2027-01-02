local _, NS = ...

-- ============================================================
-- PALETTE & BACKDROPS (Dark Leather-Bound Tome + Warm Gold/Ember)
-- ============================================================
local FLAT_BG = {
    bgFile = "Interface\\Buttons\\WHITE8x8",
    edgeFile = "Interface\\Buttons\\WHITE8x8",
    edgeSize = 1,
    insets = { left = 1, right = 1, top = 1, bottom = 1 },
}

local TOME_BG = {
    bgFile = "Interface\\Buttons\\WHITE8x8",
    edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Gold-Border",
    tile = false,
    edgeSize = 20,
    insets = { left = 5, right = 5, top = 5, bottom = 5 },
}

local TOME_HUD_BG = {
    bgFile = "Interface\\Buttons\\WHITE8x8",
    edgeFile = "Interface\\DialogFrame\\UI-DialogBox-Gold-Border",
    tile = false,
    edgeSize = 14,
    insets = { left = 4, right = 4, top = 4, bottom = 4 },
}

local COL = {
    bg        = { 0.075, 0.060, 0.048, 0.97 }, -- Rich warm dark leather
    headerBg  = { 0.135, 0.095, 0.062, 1.00 }, -- Warm antique leather header
    panelBg   = { 0.055, 0.045, 0.038, 0.96 }, -- Recessed dark parchment
    cardBg    = { 0.105, 0.088, 0.072, 0.96 }, -- Warm dark card surface
    cardHover = { 0.155, 0.128, 0.102, 0.98 },
    gold      = { 0.90,  0.68,  0.26,  1.00 }, -- Antique cookbook gold
    ember     = { 0.88,  0.34,  0.14,  1.00 }, -- Anarchist ember orange-red
    crimson   = { 0.58,  0.12,  0.10,  1.00 }, -- Showcase crimson button fill
    border    = { 0.34,  0.27,  0.18,  1.00 }, -- Warm bronze-gold border
    muted     = { 0.72,  0.66,  0.58,  1.00 },
    text      = { 0.95,  0.92,  0.86,  1.00 },
}

local function GetSpellCastTimeText(spellId, spellName)
    local ms = nil
    if C_Spell and C_Spell.GetSpellInfo then
        local ok, info = pcall(C_Spell.GetSpellInfo, spellId and spellId > 0 and spellId or spellName)
        if ok and info and type(info.castTime) == "number" then
            ms = info.castTime
        end
    elseif GetSpellInfo then
        local ok, _, _, _, ct = pcall(GetSpellInfo, spellId and spellId > 0 and spellId or spellName)
        if ok and type(ct) == "number" then
            ms = ct
        end
    end
    if not ms or ms <= 0 then
        return "Instant", 0.28
    end
    local sec = ms / 1000
    return string.format("%.1fs", sec), math.min(1, sec / 3.0)
end

local mainFrame, contentChild, scrollFrame, scrollContainer
local hudFrame
local alertFrame, alertTitle, alertSub, alertText
local minimapBtn
local variantButtons = {}
local tabButtons = {}
local dynamicWidgets = {}
local modeBtnLev, modeBtnEnd, classLabel, hudToggleBtn, alertCheckBtn, footerQuoteFS, headerGlow, langBtn, myClsBtn, crawlerBtn

local function ClearDynamicWidgets()
    for _, w in ipairs(dynamicWidgets) do
        w:Hide()
        w:SetParent(nil)
    end
    wipe(dynamicWidgets)
end

local function SaveFramePos(key, frame)
    if not NS.DB or not frame then return end
    if type(NS.DB.positions) ~= "table" then NS.DB.positions = {} end
    local point, _, relPoint, x, y = frame:GetPoint(1)
    if point and x and y then
        NS.DB.positions[key] = { point = point, relPoint = relPoint or point, x = x, y = y }
    end
end

local function RestoreFramePos(key, frame, defPoint, defRelFrame, defRelPoint, defX, defY)
    frame:ClearAllPoints()
    local saved = NS.DB and NS.DB.positions and NS.DB.positions[key]
    if saved and saved.point and saved.x and saved.y then
        frame:SetPoint(saved.point, UIParent, saved.relPoint or saved.point, saved.x, saved.y)
    else
        frame:SetPoint(defPoint, defRelFrame or UIParent, defRelPoint or defPoint, defX or 0, defY or 0)
    end
end

local function TrackWidget(w)
    table.insert(dynamicWidgets, w)
    return w
end

-- Safe spell tooltip helper
local function AttachSpellTooltip(frame, spellId, spellName, descText)
    frame:EnableMouse(true)
    frame:SetScript("OnEnter", function(self)
        if self.hoverBg then
            self:SetBackdropColor(COL.cardHover[1], COL.cardHover[2], COL.cardHover[3], COL.cardHover[4])
        end
        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
        local shownSpell = false
        if spellId and spellId > 0 then
            local ok = pcall(GameTooltip.SetSpellByID, GameTooltip, spellId)
            if ok and GameTooltip:NumLines() > 0 then
                shownSpell = true
            end
        end
        if not shownSpell then
            GameTooltip:AddLine(spellName or "Ability", 1, 0.82, 0)
        end
        if descText and descText ~= "" then
            GameTooltip:AddLine(" ")
            GameTooltip:AddLine("Cookbook Note:", 1, 0.55, 0.15)
            GameTooltip:AddLine(descText, 0.92, 0.90, 0.86, true)
        end
        GameTooltip:Show()
    end)
    frame:SetScript("OnLeave", function(self)
        if self.hoverBg then
            self:SetBackdropColor(COL.cardBg[1], COL.cardBg[2], COL.cardBg[3], COL.cardBg[4])
        end
        GameTooltip:Hide()
    end)
end

-- Sleek pill/tome button with optional bottom accent indicator
local function CreatePillButton(parent, text, width, height, onClick, iconPath)
    local btn = CreateFrame("Button", nil, parent, "BackdropTemplate")
    btn:SetSize(width, height)
    btn:SetBackdrop(FLAT_BG)
    btn:SetBackdropColor(0.11, 0.095, 0.125, 0.95)
    btn:SetBackdropBorderColor(COL.border[1], COL.border[2], COL.border[3], 1)

    local bar = btn:CreateTexture(nil, "OVERLAY")
    bar:SetHeight(2)
    bar:SetPoint("BOTTOMLEFT", 1, 1)
    bar:SetPoint("BOTTOMRIGHT", -1, 1)
    bar:SetColorTexture(COL.gold[1], COL.gold[2], COL.gold[3], 0)
    btn.accentBar = bar

    if iconPath then
        local ic = btn:CreateTexture(nil, "ARTWORK")
        ic:SetSize(15, 15)
        ic:SetPoint("LEFT", 8, 0)
        ic:SetTexture(iconPath)
        ic:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        btn.icon = ic
    end

    local fs = btn:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    if iconPath then
        fs:SetPoint("LEFT", btn.icon, "RIGHT", 6, 0)
        fs:SetPoint("RIGHT", -6, 0)
        fs:SetJustifyH("CENTER")
    else
        fs:SetPoint("CENTER", 0, 0)
    end
    fs:SetText(text)
    btn.label = fs

    btn:SetScript("OnEnter", function(self)
        if not self.isActive then
            self:SetBackdropColor(0.17, 0.145, 0.195, 1)
            self:SetBackdropBorderColor(COL.gold[1] * 0.7, COL.gold[2] * 0.7, COL.gold[3] * 0.7, 1)
        end
    end)
    btn:SetScript("OnLeave", function(self)
        if not self.isActive then
            self:SetBackdropColor(0.11, 0.095, 0.125, 0.95)
            self:SetBackdropBorderColor(COL.border[1], COL.border[2], COL.border[3], 1)
        end
    end)
    if onClick then
        btn:SetScript("OnClick", onClick)
    end
    return btn
end

local function SetPillActive(btn, active, r, g, b)
    btn.isActive = active
    r = r or COL.gold[1]
    g = g or COL.gold[2]
    b = b or COL.gold[3]
    if active then
        btn:SetBackdropColor(r * 0.22, g * 0.22, b * 0.22, 1)
        btn:SetBackdropBorderColor(r * 0.85, g * 0.85, b * 0.85, 1)
        btn.accentBar:SetColorTexture(r, g, b, 1)
        btn.label:SetTextColor(1, 0.98, 0.92)
    else
        btn:SetBackdropColor(0.11, 0.095, 0.125, 0.95)
        btn:SetBackdropBorderColor(COL.border[1], COL.border[2], COL.border[3], 1)
        btn.accentBar:SetColorTexture(r, g, b, 0)
        btn.label:SetTextColor(0.78, 0.75, 0.80)
    end
end

-- ============================================================
-- TAB 1: ROTATION (Hoverable Spell Cards + Accent Stripes)
-- ============================================================
local function RenderRotationTab(parent, variant, width)
    local y = -8

    if not variant then
        local empty = TrackWidget(parent:CreateFontString(nil, "OVERLAY", "GameFontNormal"))
        empty:SetPoint("TOPLEFT", 12, y)
        empty:SetText("Ingen rotation fundet for denne variant.")
        return 40
    end

    if variant.rotations and #variant.rotations > 0 then
        for _, sec in ipairs(variant.rotations) do
            -- Section header bar
            local secBar = TrackWidget(CreateFrame("Frame", nil, parent, "BackdropTemplate"))
            secBar:SetPoint("TOPLEFT", 8, y)
            secBar:SetSize(width - 18, 24)
            secBar:SetBackdrop(FLAT_BG)
            secBar:SetBackdropColor(0.12, 0.09, 0.10, 0.95)
            secBar:SetBackdropBorderColor(COL.gold[1] * 0.55, COL.gold[2] * 0.55, COL.gold[3] * 0.55, 0.9)

            local hdr = secBar:CreateFontString(nil, "OVERLAY", "GameFontNormal")
            hdr:SetPoint("LEFT", 10, 0)
            hdr:SetText("|cffffc857" .. (sec.title or "Rotation") .. "|r")

            local tipHint = secBar:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
            tipHint:SetPoint("RIGHT", -10, 0)
            tipHint:SetText(NS.L("HOVER_SPELLS"))

            y = y - 30

            local function DrawSteps(label, shortTag, steps, stripeR, stripeG, stripeB, hexCol, boxR, boxG, boxB)
                if not steps or #steps == 0 then return end

                -- Grouped OPENER / LOOP Box (matching showcase_main.jpg 2-column card grid!)
                local cols = 2
                local padX = 8
                local gapX = 8
                local gapY = 8
                local leftRibbonW = 24
                local innerW = (width - 20) - leftRibbonW - (padX * 2)
                local cardW = math.floor((innerW - gapX) / cols)
                local cardH = 58
                local numRows = math.ceil(#steps / cols)
                local groupH = 26 + (numRows * cardH) + ((numRows - 1) * gapY) + 10

                local groupBox = TrackWidget(CreateFrame("Frame", nil, parent, "BackdropTemplate"))
                groupBox:SetPoint("TOPLEFT", 8, y)
                groupBox:SetSize(width - 18, groupH)
                groupBox:SetBackdrop(FLAT_BG)
                groupBox:SetBackdropColor(boxR, boxG, boxB, 0.42)
                groupBox:SetBackdropBorderColor(stripeR * 0.75, stripeG * 0.75, stripeB * 0.75, 0.9)

                -- Left Colored Accent Ribbon
                local ribbon = groupBox:CreateTexture(nil, "OVERLAY")
                ribbon:SetWidth(leftRibbonW)
                ribbon:SetPoint("TOPLEFT", 1, -1)
                ribbon:SetPoint("BOTTOMLEFT", 1, 1)
                ribbon:SetColorTexture(stripeR * 0.35, stripeG * 0.35, stripeB * 0.35, 0.95)

                local ribbonEdge = groupBox:CreateTexture(nil, "OVERLAY")
                ribbonEdge:SetWidth(3)
                ribbonEdge:SetPoint("TOPLEFT", 1, -1)
                ribbonEdge:SetPoint("BOTTOMLEFT", 1, 1)
                ribbonEdge:SetColorTexture(stripeR, stripeG, stripeB, 1)

                -- Vertical stacked label inside ribbon
                local vText = shortTag:gsub(".", "%1\n"):gsub("\n$", "")
                local ribFS = groupBox:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                ribFS:SetPoint("CENTER", ribbon, "CENTER", 1, 0)
                ribFS:SetJustifyH("CENTER")
                ribFS:SetText(hexCol .. vText .. "|r")

                local sub = groupBox:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                sub:SetPoint("TOPLEFT", leftRibbonW + padX, -6)
                sub:SetText(hexCol .. label .. "|r")

                for i, st in ipairs(steps) do
                    local colIdx = (i - 1) % cols
                    local rowIdx = math.floor((i - 1) / cols)
                    local cx = leftRibbonW + padX + (colIdx * (cardW + gapX))
                    local cy = -24 - (rowIdx * (cardH + gapY))

                    local card = CreateFrame("Frame", nil, groupBox, "BackdropTemplate")
                    card:SetPoint("TOPLEFT", cx, cy)
                    card:SetSize(cardW, cardH)
                    card:SetBackdrop(FLAT_BG)
                    card:SetBackdropColor(COL.cardBg[1], COL.cardBg[2], COL.cardBg[3], COL.cardBg[4])
                    card:SetBackdropBorderColor(COL.border[1], COL.border[2], COL.border[3], 0.95)
                    card.hoverBg = true

                    -- Framed 38x38 Spell Icon
                    local iconFrame = CreateFrame("Frame", nil, card, "BackdropTemplate")
                    iconFrame:SetSize(38, 38)
                    iconFrame:SetPoint("LEFT", 8, 0)
                    iconFrame:SetBackdrop(FLAT_BG)
                    iconFrame:SetBackdropColor(0, 0, 0, 1)
                    iconFrame:SetBackdropBorderColor(COL.gold[1] * 0.85, COL.gold[2] * 0.85, COL.gold[3] * 0.85, 1)

                    local icon = iconFrame:CreateTexture(nil, "ARTWORK")
                    icon:SetPoint("TOPLEFT", 1, -1)
                    icon:SetPoint("BOTTOMRIGHT", -1, 1)
                    icon:SetTexture(NS.GetSpellIcon(st.id, st.spell))
                    icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

                    local nameFS = card:CreateFontString(nil, "OVERLAY", "GameFontNormal")
                    nameFS:SetPoint("TOPLEFT", iconFrame, "TOPRIGHT", 8, -1)
                    nameFS:SetWidth(cardW - 60)
                    nameFS:SetJustifyH("LEFT")
                    nameFS:SetWordWrap(false)
                    nameFS:SetText(string.format("%s%d.|r |cffffffff%s|r", hexCol, i, st.spell or "Ability"))

                    local hintText = (st.hint and st.hint ~= "") and ("(" .. st.hint .. ")") or ((st.desc and st.desc ~= "") and st.desc or "")
                    local subFS = card:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                    subFS:SetPoint("TOPLEFT", nameFS, "BOTTOMLEFT", 0, -2)
                    subFS:SetWidth(cardW - 60)
                    subFS:SetJustifyH("LEFT")
                    subFS:SetWordWrap(false)
                    subFS:SetTextColor(0.76, 0.72, 0.66)
                    subFS:SetText(hintText)

                    -- Cast-time bar at bottom of card (matching showcase_main.jpg!)
                    local ctText, ctPct = GetSpellCastTimeText(st.id, st.spell)
                    local barBg = CreateFrame("Frame", nil, card, "BackdropTemplate")
                    barBg:SetSize(cardW - 96, 6)
                    barBg:SetPoint("BOTTOMLEFT", iconFrame, "BOTTOMRIGHT", 8, 2)
                    barBg:SetBackdrop(FLAT_BG)
                    barBg:SetBackdropColor(0.04, 0.035, 0.03, 1)
                    barBg:SetBackdropBorderColor(0.24, 0.20, 0.16, 1)

                    local barFill = barBg:CreateTexture(nil, "ARTWORK")
                    barFill:SetPoint("TOPLEFT", 1, -1)
                    barFill:SetPoint("BOTTOMLEFT", 1, 1)
                    barFill:SetWidth(math.max(6, (cardW - 98) * ctPct))
                    barFill:SetColorTexture(stripeR, stripeG, stripeB, 0.85)

                    local ctFS = card:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
                    ctFS:SetPoint("LEFT", barBg, "RIGHT", 5, 0)
                    ctFS:SetTextColor(0.80, 0.74, 0.64)
                    ctFS:SetText(ctText)

                    AttachSpellTooltip(card, st.id, st.spell, st.desc)
                end

                y = y - (groupH + 8)
            end

            DrawSteps(NS.L("OPENER_HDR"), "OPENER", sec.opener, 0.18, 0.86, 0.46, "|cff2ee58a", 0.06, 0.16, 0.09)
            DrawSteps(NS.L("LOOP_HDR"), "LOOP", sec.loop, 0.94, 0.64, 0.18, "|cffffb74d", 0.16, 0.11, 0.05)
            y = y - 4
        end
    end

    if variant.rotationNotes and #variant.rotationNotes > 0 then
        local noteCard = TrackWidget(CreateFrame("Frame", nil, parent, "BackdropTemplate"))
        noteCard:SetPoint("TOPLEFT", 8, y)
        noteCard:SetWidth(width - 18)
        noteCard:SetBackdrop(FLAT_BG)
        noteCard:SetBackdropColor(0.09, 0.075, 0.09, 0.92)
        noteCard:SetBackdropBorderColor(COL.ember[1] * 0.6, COL.ember[2] * 0.6, COL.ember[3] * 0.6, 0.9)

        local ny = -10
        local noteHdr = noteCard:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        noteHdr:SetPoint("TOPLEFT", 12, ny)
        noteHdr:SetText("|cffff8c00" .. NS.L("TACTIC_NOTES") .. "|r")
        ny = ny - 18

        for _, note in ipairs(variant.rotationNotes) do
            local fs = noteCard:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            fs:SetPoint("TOPLEFT", 14, ny)
            fs:SetWidth(width - 46)
            fs:SetJustifyH("LEFT")
            fs:SetTextColor(0.88, 0.85, 0.82)
            fs:SetText("• " .. note)
            ny = ny - (fs:GetStringHeight() + 5)
        end

        local cardH = math.abs(ny) + 8
        noteCard:SetHeight(cardH)
        y = y - (cardH + 10)
    end

    return math.abs(y) + 16
end

-- ============================================================
-- TAB 2: TALENTS, LEVEL-BY-LEVEL ORDER & EXPORT
-- ============================================================
local function GetTalentIconSafe(iconId, talentName)
    if iconId and iconId > 0 then return iconId end
    local tex = NS.GetSpellIcon(0, talentName)
    if tex and tex ~= "Interface\\Icons\\INV_Misc_QuestionMark" then
        return tex
    end
    return "Interface\\Icons\\INV_Misc_Book_11"
end

local function RenderTalentsTab(parent, variant, width)
    local y = -8
    if not variant then return 40 end

    local _, _, playerLevel = NS.GetPlayerInfo()
    local tPath = NS.GetActiveTalentPath and NS.GetActiveTalentPath()

    -- 1. Tree Split & Current-Level "PUT POINT HERE" Highlight Card
    if tPath and tPath.steps and #tPath.steps > 0 then
        local splitBar = TrackWidget(CreateFrame("Frame", nil, parent, "BackdropTemplate"))
        splitBar:SetPoint("TOPLEFT", 8, y)
        splitBar:SetSize(width - 18, 26)
        splitBar:SetBackdrop(FLAT_BG)
        splitBar:SetBackdropColor(0.11, 0.085, 0.11, 0.96)
        splitBar:SetBackdropBorderColor(COL.gold[1] * 0.7, COL.gold[2] * 0.7, COL.gold[3] * 0.7, 0.95)

        local splitFS = splitBar:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        splitFS:SetPoint("CENTER", 0, 0)
        splitFS:SetText("|cffffc857" .. (tPath.split or "") .. "|r")
        y = y - 32

        -- Find current or next recommended talent for player's level
        local targetLvl = math.max(10, math.min(60, playerLevel))
        local curStep = nil
        for _, st in ipairs(tPath.steps) do
            if targetLvl >= st.from and targetLvl <= st.to then
                curStep = st
                break
            end
        end
        if not curStep then curStep = tPath.steps[1] end

        if curStep then
            local nextCard = TrackWidget(CreateFrame("Frame", nil, parent, "BackdropTemplate"))
            nextCard:SetPoint("TOPLEFT", 8, y)
            nextCard:SetSize(width - 18, 54)
            nextCard:SetBackdrop(FLAT_BG)
            nextCard:SetBackdropColor(0.20, 0.14, 0.04, 0.98)
            nextCard:SetBackdropBorderColor(1.0, 0.80, 0.15, 1)

            local icBg = CreateFrame("Frame", nil, nextCard, "BackdropTemplate")
            icBg:SetSize(36, 36)
            icBg:SetPoint("LEFT", 10, 0)
            icBg:SetBackdrop(FLAT_BG)
            icBg:SetBackdropColor(0, 0, 0, 1)
            icBg:SetBackdropBorderColor(1, 0.82, 0.2, 1)

            local ic = icBg:CreateTexture(nil, "ARTWORK")
            ic:SetPoint("TOPLEFT", 1, -1)
            ic:SetPoint("BOTTOMRIGHT", -1, 1)
            ic:SetTexture(GetTalentIconSafe(curStep.icon, curStep.name))
            ic:SetTexCoord(0.08, 0.92, 0.08, 0.92)

            local lblTop = nextCard:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
            lblTop:SetPoint("TOPLEFT", icBg, "TOPRIGHT", 10, -2)
            lblTop:SetText(playerLevel < 10 and ("|cffffd100" .. NS.L("TALENT_PRE10") .. "|r") or ("|cff2ee58a" .. string.format(NS.L("TALENT_NEXT_HDR"), playerLevel) .. "|r"))

            local lvlRange = (curStep.from == curStep.to) and ("Lvl " .. curStep.from) or ("Lvl " .. curStep.from .. "-" .. curStep.to)
            local lblVal = nextCard:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
            lblVal:SetPoint("TOPLEFT", lblTop, "BOTTOMLEFT", 0, -3)
            lblVal:SetText("|cffffffff" .. curStep.name .. "|r  |cffffc857(" .. curStep.rank .. ")|r  |cffaaaaaa[" .. lvlRange .. "]|r")

            y = y - 62
        end

        -- 2. Full Level-by-Level Talent Order List
        local ordHdr = TrackWidget(parent:CreateFontString(nil, "OVERLAY", "GameFontNormal"))
        ordHdr:SetPoint("TOPLEFT", 10, y)
        ordHdr:SetText("|cffffc857" .. NS.L("TALENT_ORDER_HDR") .. "|r")
        y = y - 20

        for _, st in ipairs(tPath.steps) do
            local isNow = (playerLevel >= st.from and playerLevel <= st.to)
            local isPassed = (playerLevel > st.to)
            local lvlRange = (st.from == st.to) and ("Lvl " .. st.from) or ("Lvl " .. st.from .. "-" .. st.to)

            local row = TrackWidget(CreateFrame("Frame", nil, parent, "BackdropTemplate"))
            row:SetPoint("TOPLEFT", 8, y)
            row:SetSize(width - 18, 26)
            row:SetBackdrop(FLAT_BG)

            local badgeCol
            if isNow then
                row:SetBackdropColor(0.22, 0.16, 0.04, 0.96)
                row:SetBackdropBorderColor(1.0, 0.80, 0.15, 1)
                badgeCol = "|cffffd100" .. NS.L("TAG_NOW") .. "|r "
            elseif isPassed then
                row:SetBackdropColor(0.06, 0.08, 0.065, 0.72)
                row:SetBackdropBorderColor(0.18, 0.30, 0.20, 0.75)
                badgeCol = "|cff66bb6a" .. NS.L("TAG_OK") .. "|r "
            else
                row:SetBackdropColor(COL.cardBg[1], COL.cardBg[2], COL.cardBg[3], 0.92)
                row:SetBackdropBorderColor(0.20, 0.18, 0.24, 0.90)
                badgeCol = ""
            end

            local ic = row:CreateTexture(nil, "ARTWORK")
            ic:SetSize(18, 18)
            ic:SetPoint("LEFT", 6, 0)
            ic:SetTexture(GetTalentIconSafe(st.icon, st.name))
            ic:SetTexCoord(0.08, 0.92, 0.08, 0.92)
            if isPassed then ic:SetAlpha(0.6) end

            local lvlFS = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            lvlFS:SetPoint("LEFT", ic, "RIGHT", 6, 0)
            lvlFS:SetWidth(68)
            lvlFS:SetJustifyH("LEFT")
            lvlFS:SetText((isNow and "|cffffd100" or (isPassed and "|cff66bb6a" or "|cff90caf9")) .. lvlRange .. "|r")

            local nameFS = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
            nameFS:SetPoint("LEFT", lvlFS, "RIGHT", 4, 0)
            nameFS:SetWidth(width - 176)
            nameFS:SetJustifyH("LEFT")
            nameFS:SetText(badgeCol .. (isPassed and "|cff999999" or "|cffffffff") .. st.name .. "|r")

            local rankFS = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            rankFS:SetPoint("RIGHT", -8, 0)
            rankFS:SetText("|cffffc857" .. st.rank .. "|r")

            y = y - 29
        end
        y = y - 8
    end

    -- 3. Export String Card
    local card = TrackWidget(CreateFrame("Frame", nil, parent, "BackdropTemplate"))
    card:SetPoint("TOPLEFT", 8, y)
    card:SetSize(width - 18, 102)
    card:SetBackdrop(FLAT_BG)
    card:SetBackdropColor(0.11, 0.085, 0.10, 0.98)
    card:SetBackdropBorderColor(COL.gold[1], COL.gold[2], COL.gold[3], 0.95)

    local stripe = card:CreateTexture(nil, "OVERLAY")
    stripe:SetHeight(3)
    stripe:SetPoint("TOPLEFT", 1, -1)
    stripe:SetPoint("TOPRIGHT", -1, -1)
    stripe:SetColorTexture(COL.ember[1], COL.ember[2], COL.ember[3], 1)

    local lbl = card:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    lbl:SetPoint("TOPLEFT", 12, -12)
    lbl:SetText("|cffffc857" .. NS.L("EXPORT_HDR") .. "|r  |cffaaaaaa(" .. (variant.name or "") .. ")|r")

    local ebBg = CreateFrame("Frame", nil, card, "BackdropTemplate")
    ebBg:SetSize(width - 144, 28)
    ebBg:SetPoint("TOPLEFT", 12, -36)
    ebBg:SetBackdrop(FLAT_BG)
    ebBg:SetBackdropColor(0.03, 0.025, 0.04, 1)
    ebBg:SetBackdropBorderColor(COL.gold[1] * 0.6, COL.gold[2] * 0.6, COL.gold[3] * 0.6, 1)

    local eb = CreateFrame("EditBox", nil, ebBg)
    eb:SetPoint("TOPLEFT", 8, -2)
    eb:SetPoint("BOTTOMRIGHT", -8, 2)
    eb:SetFontObject("ChatFontNormal")
    eb:SetAutoFocus(false)
    eb:SetText(variant.exportString or "")
    eb:SetCursorPosition(0)
    eb:SetScript("OnEditFocusGained", function(self) self:HighlightText() end)
    eb:SetScript("OnMouseUp", function(self) self:HighlightText() end)
    eb:SetScript("OnTextChanged", function(self, userInput)
        if userInput then
            self:SetText(variant.exportString or "")
            self:HighlightText()
        end
    end)
    eb:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)

    local selBtn = CreatePillButton(card, NS.L("SELECT_ALL"), 100, 28, function()
        eb:SetFocus()
        eb:HighlightText()
    end)
    selBtn:SetPoint("LEFT", ebBg, "RIGHT", 8, 0)
    SetPillActive(selBtn, true, COL.ember[1], COL.ember[2], COL.ember[3])

    local hint = card:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    hint:SetPoint("TOPLEFT", 12, -74)
    hint:SetWidth(width - 42)
    hint:SetJustifyH("LEFT")
    hint:SetTextColor(0.55, 0.88, 0.62)
    hint:SetText(NS.L("EXPORT_HINT"))

    y = y - 114

    -- Talent Highlights Card
    if variant.talentNotes and #variant.talentNotes > 0 then
        local tCard = TrackWidget(CreateFrame("Frame", nil, parent, "BackdropTemplate"))
        tCard:SetPoint("TOPLEFT", 8, y)
        tCard:SetWidth(width - 18)
        tCard:SetBackdrop(FLAT_BG)
        tCard:SetBackdropColor(COL.cardBg[1], COL.cardBg[2], COL.cardBg[3], COL.cardBg[4])
        tCard:SetBackdropBorderColor(COL.border[1], COL.border[2], COL.border[3], 1)

        local ty = -10
        local hdr = tCard:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        hdr:SetPoint("TOPLEFT", 12, ty)
        hdr:SetText("|cffffc857" .. NS.L("TALENT_NOTES_HDR") .. "|r")
        ty = ty - 20

        for _, tn in ipairs(variant.talentNotes) do
            local fs = tCard:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            fs:SetPoint("TOPLEFT", 14, ty)
            fs:SetWidth(width - 46)
            fs:SetJustifyH("LEFT")
            fs:SetTextColor(0.90, 0.88, 0.86)
            fs:SetText("• " .. tn)
            ty = ty - (fs:GetStringHeight() + 6)
        end

        local h = math.abs(ty) + 8
        tCard:SetHeight(h)
        y = y - (h + 10)
    end

    -- Stat Priority Card
    if variant.stats and #variant.stats > 0 then
        local sCard = TrackWidget(CreateFrame("Frame", nil, parent, "BackdropTemplate"))
        sCard:SetPoint("TOPLEFT", 8, y)
        sCard:SetWidth(width - 18)
        sCard:SetBackdrop(FLAT_BG)
        sCard:SetBackdropColor(COL.cardBg[1], COL.cardBg[2], COL.cardBg[3], COL.cardBg[4])
        sCard:SetBackdropBorderColor(COL.border[1], COL.border[2], COL.border[3], 1)

        local sy = -10
        local hdr = sCard:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        hdr:SetPoint("TOPLEFT", 12, sy)
        hdr:SetText("|cff66e0ff" .. NS.L("STAT_PRIO_HDR") .. "|r")
        sy = sy - 20

        for _, sn in ipairs(variant.stats) do
            local fs = sCard:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            fs:SetPoint("TOPLEFT", 14, sy)
            fs:SetWidth(width - 46)
            fs:SetJustifyH("LEFT")
            fs:SetTextColor(0.84, 0.88, 0.94)
            fs:SetText(sn)
            sy = sy - (fs:GetStringHeight() + 6)
        end

        local h = math.abs(sy) + 8
        sCard:SetHeight(h)
        y = y - (h + 10)
    end

    return math.abs(y) + 16
end

-- ============================================================
-- TAB 3: HUSK / MILESTONES (Visual Timeline)
-- ============================================================
local function RenderMilestonesTab(parent, classData, width)
    local y = -8
    local _, _, playerLevel = NS.GetPlayerInfo()

    local hidePassed = NS.DB and NS.DB.hidePassedMilestones
    local filterBtn = TrackWidget(CreatePillButton(
        parent,
        hidePassed and NS.L("FILTER_UPCOMING") or NS.L("FILTER_ALL"),
        210, 24,
        function()
            NS.DB.hidePassedMilestones = not NS.DB.hidePassedMilestones
            NS.RefreshUI()
        end
    ))
    filterBtn:SetPoint("TOPLEFT", 8, y)

    local testBtn = TrackWidget(CreatePillButton(
        parent,
        NS.L("TEST_ALERT"),
        130, 24,
        function()
            local sample = (classData and classData.milestones and classData.milestones[1]) or {
                level = playerLevel, category = "System AI", title = "Class Quest Reminder", detail = "Test af System AI level-up banner."
            }
            NS.ShowAlertBanner(sample.level > 0 and sample.level or playerLevel, { sample })
        end
    ))
    testBtn:SetPoint("LEFT", filterBtn, "RIGHT", 8, 0)

    y = y - 34

    if not classData or not classData.milestones or #classData.milestones == 0 then
        local empty = TrackWidget(parent:CreateFontString(nil, "OVERLAY", "GameFontNormal"))
        empty:SetPoint("TOPLEFT", 12, y)
        empty:SetText("Ingen specifikke milestones registreret for denne class.")
        return 60
    end

    local shown = 0
    local msList = NS.DedupeMilestones and NS.DedupeMilestones(classData.milestones) or classData.milestones
    for _, m in ipairs(msList) do
        local isPassed = (m.level > 0 and m.level < playerLevel)
        local isNow = (m.level > 0 and m.level == playerLevel)
        local isSoon = (m.level > playerLevel and m.level <= playerLevel + 2)

        if not (hidePassed and isPassed) then
            shown = shown + 1
            local card = TrackWidget(CreateFrame("Frame", nil, parent, "BackdropTemplate"))
            card:SetPoint("TOPLEFT", 8, y)
            card:SetWidth(width - 18)
            card:SetBackdrop(FLAT_BG)

            -- Left Level Badge Pill
            local badge = CreateFrame("Frame", nil, card, "BackdropTemplate")
            badge:SetSize(64, 24)
            badge:SetPoint("TOPLEFT", 10, -9)
            badge:SetBackdrop(FLAT_BG)

            local badgeFS = badge:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
            badgeFS:SetPoint("CENTER", 0, 0)

            local statusTag = ""
            if isNow then
                card:SetBackdropColor(0.20, 0.14, 0.04, 0.96)
                card:SetBackdropBorderColor(1.0, 0.78, 0.15, 1)
                badge:SetBackdropColor(0.88, 0.55, 0.08, 1)
                badge:SetBackdropBorderColor(1.0, 0.85, 0.25, 1)
                badgeFS:SetText("|cff000000" .. m.label .. "|r")
                statusTag = "|cffffd100" .. NS.L("TAG_NOW") .. "|r "
            elseif isSoon then
                card:SetBackdropColor(0.14, 0.12, 0.06, 0.95)
                card:SetBackdropBorderColor(0.82, 0.68, 0.22, 0.95)
                badge:SetBackdropColor(0.32, 0.26, 0.08, 1)
                badge:SetBackdropBorderColor(0.85, 0.72, 0.25, 1)
                badgeFS:SetText("|cffffeb3b" .. m.label .. "|r")
                statusTag = "|cffffeb3b" .. NS.L("TAG_SOON") .. "|r "
            elseif isPassed then
                card:SetBackdropColor(0.06, 0.08, 0.065, 0.70)
                card:SetBackdropBorderColor(0.18, 0.30, 0.20, 0.75)
                badge:SetBackdropColor(0.10, 0.20, 0.12, 0.9)
                badge:SetBackdropBorderColor(0.25, 0.48, 0.28, 0.9)
                badgeFS:SetText("|cff66bb6a" .. m.label .. "|r")
                statusTag = "|cff66bb6a" .. NS.L("TAG_OK") .. "|r "
            else
                card:SetBackdropColor(COL.cardBg[1], COL.cardBg[2], COL.cardBg[3], 0.94)
                card:SetBackdropBorderColor(COL.border[1], COL.border[2], COL.border[3], 0.95)
                badge:SetBackdropColor(0.12, 0.14, 0.20, 1)
                badge:SetBackdropBorderColor(0.35, 0.45, 0.65, 0.9)
                badgeFS:SetText("|cff90caf9" .. m.label .. "|r")
            end

            local catStr = (m.category and m.category ~= "") and (" |cff9e95a8(" .. m.category .. ")|r") or ""
            local titleFS = card:CreateFontString(nil, "OVERLAY", "GameFontNormal")
            titleFS:SetPoint("TOPLEFT", badge, "TOPRIGHT", 10, -2)
            titleFS:SetWidth(width - 110)
            titleFS:SetJustifyH("LEFT")
            titleFS:SetText(statusTag .. (m.title or "") .. catStr)

            local h = 22 + titleFS:GetStringHeight()
            if m.detail and m.detail ~= "" then
                local detFS = card:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                detFS:SetPoint("TOPLEFT", titleFS, "BOTTOMLEFT", 0, -4)
                detFS:SetWidth(width - 110)
                detFS:SetJustifyH("LEFT")
                detFS:SetTextColor(isPassed and 0.58 or 0.84, isPassed and 0.62 or 0.82, isPassed and 0.58 or 0.80)
                detFS:SetText(m.detail)
                h = h + detFS:GetStringHeight() + 6
            end

            card:SetHeight(math.max(44, h))
            y = y - (card:GetHeight() + 5)
        end
    end

    if shown == 0 then
        local doneFS = TrackWidget(parent:CreateFontString(nil, "OVERLAY", "GameFontNormal"))
        doneFS:SetPoint("TOPLEFT", 12, y)
        doneFS:SetText("|cff66bb6a" .. NS.L("ALL_DONE_MS") .. "|r")
        y = y - 24
    end

    return math.abs(y) + 16
end

-- ============================================================
-- TAB 4: SYSTEM AI ACHIEVEMENTS (With Opt-Out Toggle)
-- ============================================================
local function RenderAchievementsTab(parent, width)
    local y = -8
    local enabled = NS.IsAchievementsEnabled and NS.IsAchievementsEnabled()
    local unlockedCnt, totalCnt = 0, 0
    if NS.GetAchievementCounts then
        unlockedCnt, totalCnt = NS.GetAchievementCounts()
    end

    -- Top Opt-Out & Stats Bar
    local topCard = TrackWidget(CreateFrame("Frame", nil, parent, "BackdropTemplate"))
    topCard:SetPoint("TOPLEFT", 8, y)
    topCard:SetSize(width - 18, 56)
    topCard:SetBackdrop(FLAT_BG)
    topCard:SetBackdropColor(0.10, 0.08, 0.11, 0.96)
    topCard:SetBackdropBorderColor(COL.gold[1] * 0.65, COL.gold[2] * 0.65, COL.gold[3] * 0.65, 0.95)

    local statFS = topCard:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    statFS:SetPoint("TOPLEFT", 12, -10)
    statFS:SetText(string.format(NS.L("ACH_HEADER"), unlockedCnt, totalCnt))

    local subFS = topCard:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    subFS:SetPoint("TOPLEFT", statFS, "BOTTOMLEFT", 0, -4)
    subFS:SetTextColor(0.75, 0.72, 0.70)
    subFS:SetText(enabled and NS.L("ACH_ACTIVE_SUB") or NS.L("ACH_DISABLED_SUB"))

    local optBtn = CreatePillButton(
        topCard,
        enabled and NS.L("ACH_ON") or NS.L("ACH_OFF"),
        132, 24,
        function()
            if NS.SetAchievementsEnabled then
                NS.SetAchievementsEnabled(not NS.IsAchievementsEnabled())
            end
        end
    )
    optBtn:SetPoint("TOPRIGHT", -10, -8)
    if enabled then
        SetPillActive(optBtn, true, 0.18, 0.78, 0.42)
    else
        SetPillActive(optBtn, true, 0.80, 0.25, 0.25)
    end

    local testAchBtn = CreatePillButton(topCard, NS.L("TEST_POPUP"), 82, 20, function()
        if NS.ShowAchievementPopup and NS.AchievementById and NS.AchievementById["barefoot_kill"] then
            NS.ShowAchievementPopup(NS.AchievementById["barefoot_kill"])
        end
    end)
    testAchBtn:SetPoint("BOTTOMRIGHT", -10, 6)

    local aMode = (NS.DB and NS.DB.announceMode) or "off"
    if aMode == "say" then
        aMode = "off"
        if NS.DB then NS.DB.announceMode = "off" end
    end
    local aLabel = (aMode == "party" and NS.L("ANNOUNCE_PARTY"))
        or (aMode == "guild" and NS.L("ANNOUNCE_GUILD"))
        or NS.L("ANNOUNCE_OFF")
    local annBtn = CreatePillButton(topCard, aLabel, 130, 20, function()
        if NS.CycleAnnounceMode then NS.CycleAnnounceMode() end
    end)
    annBtn:SetPoint("RIGHT", testAchBtn, "LEFT", -5, 0)
    if aMode ~= "off" then
        SetPillActive(annBtn, true, 0.15, 0.68, 0.98)
    end

    local resetArmed = false
    local resetAchBtn = CreatePillButton(topCard, NS.L("RESET_ACH"), 82, 20, function(self)
        if not resetArmed then
            resetArmed = true
            self.label:SetText("|cffff5252" .. NS.L("RESET_ACH_CONFIRM") .. "|r")
            SetPillActive(self, true, 0.85, 0.20, 0.20)
            C_Timer.After(4.0, function()
                if resetArmed then
                    resetArmed = false
                    if self and self.label then
                        self.label:SetText(NS.L("RESET_ACH"))
                        SetPillActive(self, false)
                    end
                end
            end)
        else
            resetArmed = false
            if NS.ResetAchievements then NS.ResetAchievements() end
        end
    end)
    resetAchBtn:SetPoint("RIGHT", annBtn, "LEFT", -5, 0)

    local sndOn = (NS.DB == nil) or (NS.DB.achSound ~= false)
    local sndBtn = CreatePillButton(topCard, sndOn and NS.L("SOUND_ON") or NS.L("SOUND_OFF"), 78, 20, function()
        if NS.DB then
            NS.DB.achSound = not (NS.DB.achSound ~= false)
            NS.RefreshUI()
        end
    end)
    sndBtn:SetPoint("RIGHT", resetAchBtn, "LEFT", -5, 0)
    SetPillActive(sndBtn, sndOn, 0.18, 0.78, 0.42)

    y = y - 64

    -- Category Filter Pills
    local activeCat = (NS.DB and NS.DB.achCategory) or "Alle"
    if NS.AchievementCategories then
        local cx = 8
        local cy = y
        for _, cat in ipairs(NS.AchievementCategories) do
            local dispCat = (cat == "Alle") and NS.L("CAT_ALL") or cat
            local cw = math.max(58, (#dispCat * 6.5) + 18)
            if cx + cw > (width - 12) and cx > 8 then
                cx = 8
                cy = cy - 24
            end
            local cName = cat
            local cBtn = TrackWidget(CreatePillButton(parent, dispCat, cw, 20, function()
                NS.DB.achCategory = cName
                NS.RefreshUI()
            end))
            cBtn:SetPoint("TOPLEFT", cx, cy)
            SetPillActive(cBtn, activeCat == cName, COL.ember[1], COL.ember[2], COL.ember[3])
            cx = cx + cw + 4
        end
        y = cy - 28
    end

    if not NS.Achievements then return 90 end

    for _, ach in ipairs(NS.Achievements) do
        if activeCat == "Alle" or ach.category == activeCat then
        local isUnlocked = NS.IsAchievementUnlocked(ach.id)
        local prog = NS.GetAchievementProgress(ach.id)
        local goal = ach.goal or 1
        local pct = math.min(1, prog / math.max(1, goal))

        local card = TrackWidget(CreateFrame("Frame", nil, parent, "BackdropTemplate"))
        card:SetPoint("TOPLEFT", 8, y)
        card:SetWidth(width - 18)
        card:SetBackdrop(FLAT_BG)

        if isUnlocked then
            card:SetBackdropColor(0.14, 0.10, 0.05, 0.96)
            card:SetBackdropBorderColor(COL.gold[1], COL.gold[2], COL.gold[3], 1)
        else
            card:SetBackdropColor(0.075, 0.068, 0.085, 0.90)
            card:SetBackdropBorderColor(0.22, 0.20, 0.25, 0.90)
        end

        -- Icon
        local icBg = CreateFrame("Frame", nil, card, "BackdropTemplate")
        icBg:SetSize(34, 34)
        icBg:SetPoint("TOPLEFT", 10, -10)
        icBg:SetBackdrop(FLAT_BG)
        icBg:SetBackdropColor(0, 0, 0, 1)
        icBg:SetBackdropBorderColor(isUnlocked and COL.gold[1] or 0.3, isUnlocked and COL.gold[2] or 0.3, isUnlocked and COL.gold[3] or 0.3, 1)

        local ic = icBg:CreateTexture(nil, "ARTWORK")
        ic:SetPoint("TOPLEFT", 1, -1)
        ic:SetPoint("BOTTOMRIGHT", -1, 1)
        ic:SetTexture(ach.icon or "Interface\\Icons\\INV_Misc_Book_09")
        ic:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        if not isUnlocked then
            ic:SetDesaturated(true)
            ic:SetAlpha(0.55)
        end

        local statusStr = isUnlocked and ("|cff2ee58a" .. NS.L("ACH_UNLOCKED") .. "|r ") or ("|cff888888" .. NS.L("ACH_LOCKED") .. "|r ")
        local titleFS = card:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        titleFS:SetPoint("TOPLEFT", icBg, "TOPRIGHT", 10, -1)
        titleFS:SetWidth(width - 96)
        titleFS:SetJustifyH("LEFT")
        titleFS:SetText(statusStr .. (isUnlocked and "|cffffd100" or "|cffcccccc") .. ach.name .. "|r  |cff9a90a6(" .. ach.category .. ")|r")

        local descFS = card:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        descFS:SetPoint("TOPLEFT", titleFS, "BOTTOMLEFT", 0, -3)
        descFS:SetWidth(width - 96)
        descFS:SetJustifyH("LEFT")
        if isUnlocked then
            descFS:SetTextColor(0.95, 0.88, 0.72)
            descFS:SetText("\"" .. ach.aiText .. "\"\n|cffff8c00Reward:|r " .. ach.reward)
        else
            descFS:SetTextColor(0.70, 0.68, 0.74)
            descFS:SetText(NS.GetAchDesc and NS.GetAchDesc(ach) or ach.desc)
        end

        local cardH = 26 + titleFS:GetStringHeight() + descFS:GetStringHeight()

        -- Progress bar for multi-step achievements that aren't unlocked yet
        if not isUnlocked and goal > 1 then
            local barBg = CreateFrame("Frame", nil, card, "BackdropTemplate")
            barBg:SetSize(width - 102, 12)
            barBg:SetPoint("TOPLEFT", descFS, "BOTTOMLEFT", 0, -5)
            barBg:SetBackdrop(FLAT_BG)
            barBg:SetBackdropColor(0.03, 0.03, 0.04, 1)
            barBg:SetBackdropBorderColor(0.28, 0.25, 0.32, 1)

            local fill = barBg:CreateTexture(nil, "ARTWORK")
            fill:SetPoint("TOPLEFT", 1, -1)
            fill:SetPoint("BOTTOMLEFT", 1, 1)
            fill:SetWidth(math.max(1, (width - 104) * pct))
            fill:SetColorTexture(COL.ember[1], COL.ember[2], COL.ember[3], 0.85)

            local pFS = barBg:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            pFS:SetPoint("CENTER", 0, 0)
            pFS:SetText(string.format("%d / %d", math.min(prog, goal), goal))

            cardH = cardH + 18
        end

        card:SetHeight(math.max(54, cardH))
        y = y - (card:GetHeight() + 5)
        end
    end

    return math.abs(y) + 16
end

-- ============================================================
-- TAB 5: DUNGEON CHASE GEAR & WOW: FOREVER CAMPFIRE
-- ============================================================
local function RenderGearTab(parent, classToken, variant, width)
    local y = -8
    local _, _, playerLevel = NS.GetPlayerInfo()
    local cGear = NS.GearData and NS.GearData[classToken]
    local vGear = nil
    if cGear then
        if variant and cGear[variant.name] then
            vGear = cGear[variant.name]
        else
            for _, v in pairs(cGear) do vGear = v break end
        end
    end

    -- 1. Recommended Campfire Professions
    if vGear and vGear.campfire and #vGear.campfire > 0 then
        local cCard = TrackWidget(CreateFrame("Frame", nil, parent, "BackdropTemplate"))
        cCard:SetPoint("TOPLEFT", 8, y)
        cCard:SetWidth(width - 18)
        cCard:SetBackdrop(FLAT_BG)
        cCard:SetBackdropColor(0.14, 0.09, 0.05, 0.96)
        cCard:SetBackdropBorderColor(COL.ember[1] * 0.85, COL.ember[2] * 0.85, COL.ember[3] * 0.85, 1)

        local cy = -10
        local hdr = cCard:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        hdr:SetPoint("TOPLEFT", 12, cy)
        hdr:SetText("|cffff8c00" .. NS.L("GEAR_CAMP_REC_HDR") .. "|r")
        cy = cy - 20

        for _, line in ipairs(vGear.campfire) do
            local fs = cCard:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            fs:SetPoint("TOPLEFT", 14, cy)
            fs:SetWidth(width - 46)
            fs:SetJustifyH("LEFT")
            if #line < 24 then
                fs:SetText("|cffffd100• " .. line .. "|r")
            else
                fs:SetTextColor(0.88, 0.85, 0.80)
                fs:SetText("   " .. line)
            end
            cy = cy - (fs:GetStringHeight() + 5)
        end

        local ch = math.abs(cy) + 8
        cCard:SetHeight(ch)
        y = y - (ch + 10)
    end

    -- 2. Toggle between Solo / Open-World Quest Gear, Dungeon Chase Gear & Mordecai's Profession Trainers!
    local gearMode = (NS.DB and NS.DB.gearMode) or "solo"
    local btnSolo = TrackWidget(CreatePillButton(parent, NS.L("GEAR_MODE_SOLO"), 148, 24, function()
        NS.DB.gearMode = "solo"
        NS.RefreshUI()
    end))
    btnSolo:SetPoint("TOPLEFT", 8, y)
    SetPillActive(btnSolo, gearMode == "solo", COL.ember[1], COL.ember[2], COL.ember[3])

    local btnDung = TrackWidget(CreatePillButton(parent, NS.L("GEAR_MODE_DUNGEON"), 112, 24, function()
        NS.DB.gearMode = "dungeons"
        NS.RefreshUI()
    end))
    btnDung:SetPoint("LEFT", btnSolo, "RIGHT", 6, 0)
    SetPillActive(btnDung, gearMode == "dungeons", COL.gold[1], COL.gold[2], COL.gold[3])

    local btnTrain = TrackWidget(CreatePillButton(parent, NS.L("GEAR_MODE_TRAINERS"), 136, 24, function()
        NS.DB.gearMode = "trainers"
        NS.RefreshUI()
    end))
    btnTrain:SetPoint("LEFT", btnDung, "RIGHT", 6, 0)
    SetPillActive(btnTrain, gearMode == "trainers", 0.18, 0.78, 0.42)
    y = y - 32

    if gearMode == "trainers" then
        local playerFaction = (UnitFactionGroup and UnitFactionGroup("player")) or "Alliance"
        if playerFaction ~= "Horde" then playerFaction = "Alliance" end

        local tHdr = TrackWidget(parent:CreateFontString(nil, "OVERLAY", "GameFontNormal"))
        tHdr:SetPoint("TOPLEFT", 10, y)
        tHdr:SetText("|cffffc857" .. NS.L("TRAINERS_HDR") .. "|r |cffaaaaaa(" .. playerFaction .. ")|r")
        y = y - 18

        local tSub = TrackWidget(parent:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"))
        tSub:SetPoint("TOPLEFT", 10, y)
        tSub:SetWidth(width - 24)
        tSub:SetJustifyH("LEFT")
        tSub:SetTextColor(0.95, 0.72, 0.35)
        tSub:SetText(NS.L("TRAINERS_SUB"))
        y = y - (tSub:GetStringHeight() + 10)

        if NS.ProfessionTrainers then
            for _, p in ipairs(NS.ProfessionTrainers) do
                local card = TrackWidget(CreateFrame("Frame", nil, parent, "BackdropTemplate"))
                card:SetPoint("TOPLEFT", 8, y)
                card:SetWidth(width - 18)
                card:SetBackdrop(FLAT_BG)
                card:SetBackdropColor(COL.cardBg[1], COL.cardBg[2], COL.cardBg[3], 0.95)
                card:SetBackdropBorderColor(COL.border[1], COL.border[2], COL.border[3], 0.95)

                local pTitle = card:CreateFontString(nil, "OVERLAY", "GameFontNormal")
                pTitle:SetPoint("TOPLEFT", 10, -8)
                pTitle:SetText("|cffffc857" .. p.name .. "|r")

                local expWP = p.expertWP and p.expertWP[playerFaction]
                local expBtn = CreateFrame("Button", nil, card)
                expBtn:SetPoint("TOPLEFT", pTitle, "BOTTOMLEFT", 0, -4)
                expBtn:SetWidth(width - 38)
                local expFS = expBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                expFS:SetPoint("TOPLEFT", 0, 0)
                expFS:SetWidth(width - 38)
                expFS:SetJustifyH("LEFT")
                expFS:SetText("|cff66e0ff[Pin] Expert (150-225):|r |cffffffff" .. (p.expert[playerFaction] or "") .. "|r")
                expBtn:SetHeight(math.max(14, expFS:GetStringHeight() + 2))
                expBtn:SetScript("OnClick", function()
                    if expWP and NS.SetMordecaiWaypoint then NS.SetMordecaiWaypoint(expWP) end
                end)
                expBtn:SetScript("OnEnter", function(self)
                    if expWP then
                        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
                        GameTooltip:AddLine("Click to set Map Waypoint", 0.2, 0.95, 0.5)
                        GameTooltip:AddLine(string.format("%s — %s (%d, %d)", expWP.npc, expWP.zone, expWP.x, expWP.y), 1, 0.85, 0.35)
                        GameTooltip:Show()
                    end
                end)
                expBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)

                local artWP = p.artisanWP and p.artisanWP[playerFaction]
                local artBtn = CreateFrame("Button", nil, card)
                artBtn:SetPoint("TOPLEFT", expBtn, "BOTTOMLEFT", 0, -3)
                artBtn:SetWidth(width - 38)
                local artFS = artBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                artFS:SetPoint("TOPLEFT", 0, 0)
                artFS:SetWidth(width - 38)
                artFS:SetJustifyH("LEFT")
                artFS:SetText("|cff2ee58a[Pin] Artisan (225-300):|r |cffffffff" .. (p.artisan[playerFaction] or "") .. "|r")
                artBtn:SetHeight(math.max(14, artFS:GetStringHeight() + 2))
                artBtn:SetScript("OnClick", function()
                    if artWP and NS.SetMordecaiWaypoint then NS.SetMordecaiWaypoint(artWP) end
                end)
                artBtn:SetScript("OnEnter", function(self)
                    if artWP then
                        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
                        GameTooltip:AddLine("Click to set Map Waypoint", 0.2, 0.95, 0.5)
                        GameTooltip:AddLine(string.format("%s — %s (%d, %d)", artWP.npc, artWP.zone, artWP.x, artWP.y), 1, 0.85, 0.35)
                        GameTooltip:Show()
                    end
                end)
                artBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)

                local ch = 28 + pTitle:GetStringHeight() + expBtn:GetHeight() + artBtn:GetHeight()
                card:SetHeight(math.max(60, ch))
                y = y - (card:GetHeight() + 5)
            end
        end

        -- Weapon Skill Trainers (Weapon Masters — clickable for Map Waypoint!)
        if NS.WeaponMasters and NS.WeaponMasters[playerFaction] then
            y = y - 10
            local wmHdr = TrackWidget(parent:CreateFontString(nil, "OVERLAY", "GameFontNormal"))
            wmHdr:SetPoint("TOPLEFT", 10, y)
            wmHdr:SetText("|cffff8c00MORDECAI'S WEAPON MASTERS|r |cffaaaaaa(" .. playerFaction .. " — Click to Pin Waypoint)|r")
            y = y - 20

            for _, wm in ipairs(NS.WeaponMasters[playerFaction]) do
                local wmWP = wm.wp
                local card = TrackWidget(CreateFrame("Button", nil, parent, "BackdropTemplate"))
                card:SetPoint("TOPLEFT", 8, y)
                card:SetWidth(width - 18)
                card:SetBackdrop(FLAT_BG)
                card:SetBackdropColor(0.11, 0.08, 0.06, 0.95)
                card:SetBackdropBorderColor(COL.ember[1] * 0.75, COL.ember[2] * 0.75, COL.ember[3] * 0.75, 0.9)

                local tFS = card:CreateFontString(nil, "OVERLAY", "GameFontNormal")
                tFS:SetPoint("TOPLEFT", 10, -8)
                tFS:SetText("|cff2ee58a[Pin]|r |cffffd100" .. wm.npc .. "|r  |cffaaaaaa— " .. wm.city .. "|r")

                local wFS = card:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                wFS:SetPoint("TOPLEFT", tFS, "BOTTOMLEFT", 0, -4)
                wFS:SetWidth(width - 38)
                wFS:SetJustifyH("LEFT")
                wFS:SetText("|cff66e0ffTeaches:|r |cffffffff" .. wm.weapons .. "|r")

                card:SetScript("OnClick", function()
                    if wmWP and NS.SetMordecaiWaypoint then NS.SetMordecaiWaypoint(wmWP) end
                end)
                card:SetScript("OnEnter", function(self)
                    self:SetBackdropColor(0.18, 0.13, 0.08, 0.98)
                    if wmWP then
                        GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
                        GameTooltip:AddLine("Click to set Map Waypoint", 0.2, 0.95, 0.5)
                        GameTooltip:AddLine(string.format("%s — %s (%d, %d)", wmWP.npc, wmWP.zone, wmWP.x, wmWP.y), 1, 0.85, 0.35)
                        GameTooltip:Show()
                    end
                end)
                card:SetScript("OnLeave", function(self)
                    self:SetBackdropColor(0.11, 0.08, 0.06, 0.95)
                    GameTooltip:Hide()
                end)

                local ch = 22 + tFS:GetStringHeight() + wFS:GetStringHeight()
                card:SetHeight(math.max(44, ch))
                y = y - (card:GetHeight() + 5)
            end
        end
        return math.abs(y) + 16
    elseif gearMode == "solo" then
        local playerFaction = (UnitFactionGroup and UnitFactionGroup("player")) or "Both"

        local sHdr = TrackWidget(parent:CreateFontString(nil, "OVERLAY", "GameFontNormal"))
        sHdr:SetPoint("TOPLEFT", 10, y)
        sHdr:SetText("|cffffc857" .. NS.L("GEAR_SOLO_HDR") .. "|r |cffaaaaaa(" .. playerFaction .. ")|r")
        y = y - 18

        local tipFS = TrackWidget(parent:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall"))
        tipFS:SetPoint("TOPLEFT", 10, y)
        tipFS:SetWidth(width - 24)
        tipFS:SetJustifyH("LEFT")
        tipFS:SetTextColor(0.95, 0.72, 0.35)
        tipFS:SetText(NS.L("GEAR_SOLO_TIP"))
        y = y - (tipFS:GetStringHeight() + 10)

        -- Merge class-specific + universal open-world items, filtered by faction, sorted by level
        local merged = {}
        local function CollectOW(list, isClassItem)
            if not list then return end
            for _, it in ipairs(list) do
                if it.faction == "Both" or it.faction == playerFaction then
                    table.insert(merged, {
                        min = it.min, max = it.max, range = it.range,
                        zone = it.zone, quest = it.quest, item = it.item,
                        isClass = isClassItem,
                    })
                end
            end
        end
        if NS.OpenWorldGear then
            CollectOW(NS.OpenWorldGear[classToken], true)
            CollectOW(NS.OpenWorldGear.ALL, false)
        end
        table.sort(merged, function(a, b) return (a.min or 0) < (b.min or 0) end)

        for _, it in ipairs(merged) do
            local isNow = (playerLevel >= it.min and playerLevel <= it.max)
            local isPassed = (playerLevel > it.max)

            local row = TrackWidget(CreateFrame("Frame", nil, parent, "BackdropTemplate"))
            row:SetPoint("TOPLEFT", 8, y)
            row:SetWidth(width - 18)
            row:SetBackdrop(FLAT_BG)

            local tag = ""
            if isNow then
                row:SetBackdropColor(0.20, 0.14, 0.04, 0.96)
                row:SetBackdropBorderColor(1.0, 0.80, 0.15, 1)
                tag = "|cffffd100" .. NS.L("TAG_NOW") .. "|r "
            elseif isPassed then
                row:SetBackdropColor(0.06, 0.08, 0.065, 0.72)
                row:SetBackdropBorderColor(0.18, 0.30, 0.20, 0.75)
                tag = "|cff66bb6a" .. NS.L("TAG_OK") .. "|r "
            else
                row:SetBackdropColor(COL.cardBg[1], COL.cardBg[2], COL.cardBg[3], 0.94)
                row:SetBackdropBorderColor(COL.border[1], COL.border[2], COL.border[3], 0.95)
            end

            local clsTag = it.isClass and "|cff66e0ff[CLASS]|r " or ""
            local titleFS = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
            titleFS:SetPoint("TOPLEFT", 10, -8)
            titleFS:SetWidth(width - 38)
            titleFS:SetJustifyH("LEFT")
            titleFS:SetText(string.format("%s%s|cff90caf9[Lvl %s]|r  |cffffffff%s|r", tag, clsTag, it.range, it.item))

            local detFS = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            detFS:SetPoint("TOPLEFT", titleFS, "BOTTOMLEFT", 0, -4)
            detFS:SetWidth(width - 38)
            detFS:SetJustifyH("LEFT")
            detFS:SetTextColor(isPassed and 0.58 or 0.82, isPassed and 0.62 or 0.78, isPassed and 0.58 or 0.72)
            detFS:SetText(it.zone .. " — " .. it.quest)

            local rh = 20 + titleFS:GetStringHeight() + detFS:GetStringHeight()
            row:SetHeight(math.max(42, rh))
            y = y - (row:GetHeight() + 5)
        end
        y = y - 8
    elseif vGear and vGear.dungeons and #vGear.dungeons > 0 then
        local dHdr = TrackWidget(parent:CreateFontString(nil, "OVERLAY", "GameFontNormal"))
        dHdr:SetPoint("TOPLEFT", 10, y)
        dHdr:SetText("|cffffc857" .. NS.L("GEAR_DUNGEONS_HDR") .. "|r")
        y = y - 20

        for _, dg in ipairs(vGear.dungeons) do
            local isNow = (playerLevel >= dg.min and playerLevel <= dg.max)
            local isPassed = (playerLevel > dg.max)

            local row = TrackWidget(CreateFrame("Frame", nil, parent, "BackdropTemplate"))
            row:SetPoint("TOPLEFT", 8, y)
            row:SetWidth(width - 18)
            row:SetBackdrop(FLAT_BG)

            local tag = ""
            if isNow then
                row:SetBackdropColor(0.20, 0.14, 0.04, 0.96)
                row:SetBackdropBorderColor(1.0, 0.80, 0.15, 1)
                tag = "|cffffd100" .. NS.L("TAG_NOW") .. "|r "
            elseif isPassed then
                row:SetBackdropColor(0.06, 0.08, 0.065, 0.72)
                row:SetBackdropBorderColor(0.18, 0.30, 0.20, 0.75)
                tag = "|cff66bb6a" .. NS.L("TAG_OK") .. "|r "
            else
                row:SetBackdropColor(COL.cardBg[1], COL.cardBg[2], COL.cardBg[3], 0.94)
                row:SetBackdropBorderColor(COL.border[1], COL.border[2], COL.border[3], 0.95)
            end

            local titleFS = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
            titleFS:SetPoint("TOPLEFT", 10, -8)
            titleFS:SetWidth(width - 38)
            titleFS:SetJustifyH("LEFT")
            titleFS:SetText(string.format("%s|cff90caf9[Lvl %s]|r  |cffffffff%s|r", tag, dg.range, dg.name))

            local itemsFS = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            itemsFS:SetPoint("TOPLEFT", titleFS, "BOTTOMLEFT", 0, -4)
            itemsFS:SetWidth(width - 38)
            itemsFS:SetJustifyH("LEFT")
            itemsFS:SetTextColor(isPassed and 0.60 or 0.88, isPassed and 0.64 or 0.84, isPassed and 0.60 or 0.74)
            itemsFS:SetText(dg.items)

            local rh = 20 + titleFS:GetStringHeight() + itemsFS:GetStringHeight()
            row:SetHeight(math.max(40, rh))
            y = y - (row:GetHeight() + 5)
        end
        y = y - 8
    end

    -- 3. Full Campfire Reference Table
    if NS.CampfireReference then
        local rHdr = TrackWidget(parent:CreateFontString(nil, "OVERLAY", "GameFontNormal"))
        rHdr:SetPoint("TOPLEFT", 10, y)
        rHdr:SetText("|cff66e0ff" .. NS.L("GEAR_CAMP_REF_HDR") .. "|r")
        y = y - 20

        for _, cr in ipairs(NS.CampfireReference) do
            local row = TrackWidget(CreateFrame("Frame", nil, parent, "BackdropTemplate"))
            row:SetPoint("TOPLEFT", 8, y)
            row:SetSize(width - 18, 22)
            row:SetBackdrop(FLAT_BG)
            row:SetBackdropColor(0.08, 0.07, 0.06, 0.88)
            row:SetBackdropBorderColor(0.22, 0.18, 0.14, 0.85)

            local fs = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            fs:SetPoint("LEFT", 8, 0)
            fs:SetWidth(width - 34)
            fs:SetJustifyH("LEFT")
            fs:SetText(string.format("|cffffc857%s|r (%s) — |cffd0ccc4%s|r", cr.prof, cr.feature, cr.buff))
            y = y - 25
        end
    end

    return math.abs(y) + 16
end

local function RenderCrawlersTab(parent, width)
    local y = -8
    local sortMode = (NS.DB and NS.DB.crawlerSort) or "num"
    local crawlers = NS.GetAllCrawlersSorted and NS.GetAllCrawlersSorted(sortMode) or {}
    local _, myKey = nil, nil
    if NS.GetMyCrawlerEntry then
        _, myKey = NS.GetMyCrawlerEntry()
    end
    local totalAchCount = (NS.Achievements and #NS.Achievements) or 74

    local function CreateCard(p, w, h, x, yPos)
        local f = TrackWidget(CreateFrame("Frame", nil, p, "BackdropTemplate"))
        f:SetPoint("TOPLEFT", x, yPos)
        f:SetSize(w, h)
        f:SetBackdrop(FLAT_BG)
        f:SetBackdropColor(COL.cardBg[1], COL.cardBg[2], COL.cardBg[3], COL.cardBg[4])
        f:SetBackdropBorderColor(COL.border[1], COL.border[2], COL.border[3], 0.9)
        return f
    end

    -- Header Card
    local hdr = CreateCard(parent, width - 12, 66, 6, y)
    hdr:SetBackdropColor(0.14, 0.10, 0.06, 0.98)
    hdr:SetBackdropBorderColor(COL.gold[1], COL.gold[2], COL.gold[3], 0.95)

    local hTitle = hdr:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    hTitle:SetPoint("TOPLEFT", 10, -8)
    hTitle:SetText("|cffffc857" .. NS.L("CRAWLER_REG_HDR") .. "|r  |cffaaaaaa(" .. #crawlers .. ")|r")

    local hSub = hdr:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    hSub:SetPoint("TOPLEFT", 10, -25)
    hSub:SetWidth(width - 246)
    hSub:SetJustifyH("LEFT")
    hSub:SetText("|cffc9bfae" .. NS.L("CRAWLER_REG_SUB") .. "|r")

    local syncBtn = CreatePillButton(hdr, NS.L("CRAWLER_SYNC_BTN"), 116, 22, function()
        if NS.RequestCrawlerSync then NS.RequestCrawlerSync() end
        NS.Print(NS.L("CRAWLER_SYNC_MSG"))
        NS.RefreshUI()
    end)
    syncBtn:SetPoint("TOPRIGHT", -10, -10)
    SetPillActive(syncBtn, true, COL.gold[1], COL.gold[2], COL.gold[3])

    local sortBtn = CreatePillButton(hdr, sortMode == "ach" and NS.L("SORT_LEADERBOARD") or NS.L("SORT_NUM"), 116, 22, function()
        if NS.DB then
            NS.DB.crawlerSort = (NS.DB.crawlerSort == "ach") and "num" or "ach"
            NS.RefreshUI()
        end
    end)
    sortBtn:SetPoint("TOP", syncBtn, "BOTTOM", 0, -4)
    SetPillActive(sortBtn, sortMode == "ach", 0.18, 0.78, 0.42)
    y = y - 72

    -- Quick System AI QoL Bar (Loot Appraisal, Auto-Quest, Mordecai's Scrap & Repair, Warnings, Donut AI, Auto-Shot, Floor Prep)
    local qolCard = CreateCard(parent, width - 12, 86, 6, y)
    qolCard:SetBackdropColor(0.09, 0.08, 0.07, 0.95)
    local appOn = (NS.DB == nil) or (NS.DB.enableLootAppraisal ~= false)
    local appBtn = CreatePillButton(qolCard, appOn and NS.L("APPRAISAL_ON") or NS.L("APPRAISAL_OFF"), 126, 22, function()
        if NS.DB then NS.DB.enableLootAppraisal = not (NS.DB.enableLootAppraisal ~= false); NS.RefreshUI() end
    end)
    appBtn:SetPoint("TOPLEFT", 8, -7)
    SetPillActive(appBtn, appOn, 0.18, 0.78, 0.42)

    local junkOn = (NS.DB == nil) or (NS.DB.autoSellJunk ~= false)
    local junkBtn = CreatePillButton(qolCard, junkOn and NS.L("JUNK_ON") or NS.L("JUNK_OFF"), 126, 22, function()
        if NS.DB then NS.DB.autoSellJunk = not (NS.DB.autoSellJunk ~= false); NS.RefreshUI() end
    end)
    junkBtn:SetPoint("LEFT", appBtn, "RIGHT", 6, 0)
    SetPillActive(junkBtn, junkOn, 0.18, 0.78, 0.42)

    local repOn = (NS.DB == nil) or (NS.DB.autoRepair ~= false)
    local repBtn = CreatePillButton(qolCard, repOn and NS.L("REPAIR_ON") or NS.L("REPAIR_OFF"), 116, 22, function()
        if NS.DB then NS.DB.autoRepair = not (NS.DB.autoRepair ~= false); NS.RefreshUI() end
    end)
    repBtn:SetPoint("LEFT", junkBtn, "RIGHT", 6, 0)
    SetPillActive(repBtn, repOn, 0.18, 0.78, 0.42)

    local prepBtn = CreatePillButton(qolCard, "Floor Prep", 82, 22, function()
        if NS.ShowFloorBossPrep then NS.ShowFloorBossPrep(true) end
    end)
    prepBtn:SetPoint("TOPRIGHT", -8, -7)
    SetPillActive(prepBtn, true, COL.ember[1], COL.ember[2], COL.ember[3])

    local aqOn = (NS.DB ~= nil) and (NS.DB.autoQuest == true)
    local aqBtn = CreatePillButton(qolCard, aqOn and NS.L("AUTOQUEST_ON") or NS.L("AUTOQUEST_OFF"), 126, 22, function()
        if NS.DB then
            NS.DB.autoQuest = not (NS.DB.autoQuest == true)
            NS.Print(NS.DB.autoQuest and NS.L("AUTOQUEST_MSG_ON") or NS.L("AUTOQUEST_MSG_OFF"))
            NS.RefreshUI()
        end
    end)
    aqBtn:SetPoint("TOPLEFT", appBtn, "BOTTOMLEFT", 0, -5)
    SetPillActive(aqBtn, aqOn, 0.18, 0.78, 0.42)

    local warnOn = (NS.DB == nil) or (NS.DB.survivalWarnings ~= false)
    local warnBtn = CreatePillButton(qolCard, warnOn and NS.L("WARNINGS_ON") or NS.L("WARNINGS_OFF"), 112, 22, function()
        if NS.DB then NS.DB.survivalWarnings = not (NS.DB.survivalWarnings ~= false); NS.RefreshUI() end
    end)
    warnBtn:SetPoint("LEFT", aqBtn, "RIGHT", 6, 0)
    SetPillActive(warnBtn, warnOn, 0.18, 0.78, 0.42)

    local donutOn = (NS.DB == nil) or (NS.DB.donutFlavor ~= false)
    local donutBtn = CreatePillButton(qolCard, donutOn and NS.L("DONUT_ON") or NS.L("DONUT_OFF"), 104, 22, function()
        if NS.DB then NS.DB.donutFlavor = not (NS.DB.donutFlavor ~= false); NS.RefreshUI() end
    end)
    donutBtn:SetPoint("LEFT", warnBtn, "RIGHT", 6, 0)
    SetPillActive(donutBtn, donutOn, 0.18, 0.78, 0.42)

    local shotOn = (NS.DB ~= nil) and (NS.DB.autoScreenshot == true)
    local shotBtn = CreatePillButton(qolCard, shotOn and NS.L("AUTOSHOT_ON") or NS.L("AUTOSHOT_OFF"), 102, 22, function()
        if NS.DB then NS.DB.autoScreenshot = not (NS.DB.autoScreenshot == true); NS.RefreshUI() end
    end)
    shotBtn:SetPoint("LEFT", donutBtn, "RIGHT", 6, 0)
    SetPillActive(shotBtn, shotOn, 0.18, 0.78, 0.42)

    local aqHint = qolCard:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    aqHint:SetPoint("TOPLEFT", aqBtn, "BOTTOMLEFT", 2, -5)
    aqHint:SetText("|cff9e9588Auto-Quest: Hold Shift at NPC to pause • Stops when 2+ reward choices|r")
    y = y - 92

    -- Personal Crawler Dossier Card + Share + Field Notes Toggle
    if NS.GetCrawlerDossier then
        local d = NS.GetCrawlerDossier()
        local boxes = (NS.DB and NS.DB.boxesOpened) or 0
        local jg = math.floor((d.junkCopper or 0) / 10000)
        local js = math.floor(((d.junkCopper or 0) % 10000) / 100)
        local junkStr = (jg > 0) and (jg .. "g " .. js .. "s") or (js .. "s")

        local dosCard = CreateCard(parent, width - 12, 56, 6, y)
        dosCard:SetBackdropColor(0.12, 0.09, 0.06, 0.97)
        dosCard:SetBackdropBorderColor(COL.gold[1] * 0.85, COL.gold[2] * 0.85, COL.gold[3] * 0.85, 0.9)

        local dTitle = dosCard:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        dTitle:SetPoint("TOPLEFT", 10, -8)
        dTitle:SetText("|cffffc857" .. NS.L("DOSSIER_HDR") .. "|r")

        local dStats = dosCard:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        dStats:SetPoint("TOPLEFT", 10, -24)
        dStats:SetWidth(width - 246)
        dStats:SetJustifyH("LEFT")
        dStats:SetText(string.format(
            "Kills: |cff2ee58a%d|r  •  Deaths: |cffff5252%d|r  •  Streak: |cffffd100%d|r (Best: %d)  •  PK Skulls: |cffff3333%d|r\nQuests: |cff66e0ff%d|r  •  Boxes: |cffff66ff%d|r  •  Junk Gold: |cffffd700%s|r",
            d.kills or 0, d.deaths or 0, d.streak or 0, d.bestStreak or 0, d.pkSkulls or 0, d.quests or 0, boxes, junkStr
        ))

        local shareBtn = CreatePillButton(dosCard, NS.L("SHARE_DOSSIER"), 102, 22, function()
            if NS.ShareDossierToChat then NS.ShareDossierToChat() end
        end)
        shareBtn:SetPoint("TOPRIGHT", -10, -8)
        SetPillActive(shareBtn, true, COL.gold[1], COL.gold[2], COL.gold[3])

        local fnOpen = NS.DB and NS.DB.showFieldNotes == true
        local fnBtn = CreatePillButton(dosCard, NS.L("FIELD_NOTES_BTN"), 102, 22, function()
            if NS.DB then
                NS.DB.showFieldNotes = not (NS.DB.showFieldNotes == true)
                NS.RefreshUI()
            end
        end)
        fnBtn:SetPoint("RIGHT", shareBtn, "LEFT", -6, 0)
        SetPillActive(fnBtn, fnOpen, 0.25, 0.72, 0.96)

        y = y - 62

        -- Collapsible New-Player "Field Notes" Panel
        if fnOpen and NS.GetFieldNotesForClass then
            local pClass = select(1, NS.GetPlayerInfo())
            local notes = NS.GetFieldNotesForClass(pClass)
            local fnHdr = TrackWidget(parent:CreateFontString(nil, "OVERLAY", "GameFontNormal"))
            fnHdr:SetPoint("TOPLEFT", 10, y)
            fnHdr:SetText("|cff66e0ff" .. NS.L("FIELD_NOTES_HDR") .. "|r")
            y = y - 20

            for _, n in ipairs(notes) do
                local nCard = CreateCard(parent, width - 12, 56, 6, y)
                nCard:SetBackdropColor(0.07, 0.10, 0.13, 0.95)
                nCard:SetBackdropBorderColor(0.25, 0.58, 0.80, 0.85)

                local nt = nCard:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
                nt:SetPoint("TOPLEFT", 10, -8)
                nt:SetText("|cffffd100" .. n.title .. "|r")

                local nb = nCard:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                nb:SetPoint("TOPLEFT", nt, "BOTTOMLEFT", 0, -4)
                nb:SetWidth(width - 34)
                nb:SetJustifyH("LEFT")
                nb:SetTextColor(0.88, 0.90, 0.92)
                nb:SetText(n.body)

                local nh = 24 + nt:GetStringHeight() + nb:GetStringHeight()
                nCard:SetHeight(math.max(46, nh))
                y = y - (nCard:GetHeight() + 5)
            end
            y = y - 6
        end
    end

    -- Crawler List Cards
    for rankIdx, item in ipairs(crawlers) do
        local e = item.entry
        local isMe = (myKey and item.key == myKey)
        local isFounder = (e.founder == true)
        local hasPet = (e.pet and e.pet ~= "")
        local cardH = hasPet and 52 or 40

        local card = CreateCard(parent, width - 12, cardH, 6, y)
        if isFounder then
            card:SetBackdropColor(0.16, 0.11, 0.05, 0.97)
            card:SetBackdropBorderColor(COL.gold[1], COL.gold[2], COL.gold[3], 0.95)
        elseif isMe then
            card:SetBackdropColor(0.10, 0.14, 0.09, 0.96)
            card:SetBackdropBorderColor(0.22, 0.85, 0.48, 0.9)
        end

        -- Crawler # Pill
        local numBadge = CreateFrame("Frame", nil, card, "BackdropTemplate")
        numBadge:SetSize(52, 24)
        numBadge:SetPoint("LEFT", 8, 0)
        numBadge:SetBackdrop(FLAT_BG)
        if isFounder then
            numBadge:SetBackdropColor(0.32, 0.19, 0.04, 1)
            numBadge:SetBackdropBorderColor(COL.gold[1], COL.gold[2], COL.gold[3], 1)
        else
            numBadge:SetBackdropColor(0.12, 0.10, 0.09, 1)
            numBadge:SetBackdropBorderColor(COL.border[1], COL.border[2], COL.border[3], 0.9)
        end
        local numFS = numBadge:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        numFS:SetPoint("CENTER", 0, 0)
        numFS:SetText(string.format("%s#%d|r", isFounder and "|cffffd100" or "|cffd8cfc2", e.num or 3))

        -- Name + Companion Pet + Class Color
        local _, _, _, colorHex = NS.GetClassColor(e.class or "WARRIOR")
        local displayName = NS.FormatCrawlerName and NS.FormatCrawlerName(e) or (e.name or "?")
        local tags = {}
        if e.title and e.title ~= "" then
            table.insert(tags, "|cffffc857[" .. e.title .. "]|r")
        end
        if isMe then
            table.insert(tags, "|cff2ee58a" .. NS.L("CRAWLER_YOU") .. "|r")
        end
        if e.pk and e.pk > 0 then
            table.insert(tags, string.format("|cffff3333[PK x%d]|r", e.pk))
        end
        local tagStr = (#tags > 0) and ("  " .. table.concat(tags, " ")) or ""

        local nameFS = card:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        nameFS:SetPoint("TOPLEFT", numBadge, "TOPRIGHT", 10, hasPet and 7 or 2)
        nameFS:SetText(string.format("|c%s%s|r%s", colorHex, displayName, tagStr))

        -- Details line (Class, Level, Realm, Companion Pet)
        local cData = NS.Data and NS.Data[e.class or ""]
        local clsLabel = (cData and cData.name) or (e.class or "")
        local lvlPart = (e.level and e.level > 0) and ("Lvl " .. e.level .. " ") or ""
        local realmPart = (e.realm and e.realm ~= "" and e.realm ~= "Forever") and (" • " .. e.realm) or ""
        local subFS = card:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        subFS:SetPoint("TOPLEFT", nameFS, "BOTTOMLEFT", 0, -2)
        subFS:SetText(string.format("|cffc4b9a6%s%s%s|r", lvlPart, clsLabel, realmPart))

        if hasPet then
            local petFS = card:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            petFS:SetPoint("TOPLEFT", subFS, "BOTTOMLEFT", 0, -1)
            petFS:SetText("|cff66e0ff" .. string.format(NS.L("CRAWLER_COMPANION"), e.pet) .. "|r")
        end

        -- Achievement Score + Version on right
        local achScore = tonumber(e.ach) or 0
        local achFS = card:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        achFS:SetPoint("TOPRIGHT", -10, -8)
        achFS:SetText(string.format("|cffffd100Ach: %d/%d|r", achScore, totalAchCount))

        local verFS = card:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        verFS:SetPoint("TOPRIGHT", achFS, "BOTTOMRIGHT", 0, -2)
        verFS:SetText("|cff888076v" .. (e.version or NS.Version or "1.6.0") .. "|r")

        y = y - (cardH + 6)
    end

    return math.abs(y) + 16
end

-- ============================================================
-- DYNAMIC ROTATION FLOW HUD (Live Cooldowns, Known Spells & Missing Alerts!)
-- ============================================================
local hudWidgets = {}
local hudSlots = {}
local hudMissingBar, hudMissingFS, hudBuffBtn, hudBuffFS, hudModeBtn, hudSecBtn
local hudMainNameFS, hudMainHintFS, hudPhaseFS
local keybindPopup, kbEditBox, kbTitleFS, kbTargetSpell
local hudScaleLabel, kbToggleBtn, combatToggleBtn

function NS.SetHUDScale(newScale)
    if not NS.DB then return end
    newScale = math.max(0.6, math.min(1.8, tonumber(newScale) or 1.0))
    newScale = math.floor(newScale * 10 + 0.5) / 10
    NS.DB.hudScale = newScale
    if hudFrame then
        hudFrame:SetScale(newScale)
    end
    if hudScaleLabel then
        hudScaleLabel:SetText(string.format("%d%%", math.floor(newScale * 100 + 0.5)))
    end
end

local function OpenKeybindEditor(spellName)
    if not spellName or spellName == "" then return end
    if not keybindPopup then
        keybindPopup = CreateFrame("Frame", "DungeonAnarchistsCookbookKBPopup", UIParent, "BackdropTemplate")
        keybindPopup:SetSize(280, 114)
        keybindPopup:SetPoint("CENTER")
        keybindPopup:SetFrameStrata("DIALOG")
        keybindPopup:SetBackdrop(TOME_BG)
        keybindPopup:SetBackdropColor(0.07, 0.06, 0.08, 0.98)
        keybindPopup:SetMovable(true)
        keybindPopup:EnableMouse(true)
        keybindPopup:RegisterForDrag("LeftButton")
        keybindPopup:SetScript("OnDragStart", keybindPopup.StartMoving)
        keybindPopup:SetScript("OnDragStop", keybindPopup.StopMovingOrSizing)
        tinsert(UISpecialFrames, "DungeonAnarchistsCookbookKBPopup")

        kbTitleFS = keybindPopup:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        kbTitleFS:SetPoint("TOPLEFT", 14, -14)
        kbTitleFS:SetWidth(252)
        kbTitleFS:SetJustifyH("LEFT")

        local ebBg = CreateFrame("Frame", nil, keybindPopup, "BackdropTemplate")
        ebBg:SetSize(250, 26)
        ebBg:SetPoint("TOPLEFT", 14, -38)
        ebBg:SetBackdrop(FLAT_BG)
        ebBg:SetBackdropColor(0.03, 0.025, 0.04, 1)
        ebBg:SetBackdropBorderColor(COL.gold[1] * 0.7, COL.gold[2] * 0.7, COL.gold[3] * 0.7, 1)

        kbEditBox = CreateFrame("EditBox", nil, ebBg)
        kbEditBox:SetPoint("TOPLEFT", 8, -2)
        kbEditBox:SetPoint("BOTTOMRIGHT", -8, 2)
        kbEditBox:SetFontObject("ChatFontNormal")
        kbEditBox:SetMaxLetters(8)
        kbEditBox:SetAutoFocus(true)
        kbEditBox:SetScript("OnEnterPressed", function(self)
            if NS.SetCustomKeybind and kbTargetSpell then
                NS.SetCustomKeybind(kbTargetSpell, self:GetText())
            end
            keybindPopup:Hide()
        end)
        kbEditBox:SetScript("OnEscapePressed", function() keybindPopup:Hide() end)

        local saveBtn = CreatePillButton(keybindPopup, NS.L("SAVE"), 72, 22, function()
            if NS.SetCustomKeybind and kbTargetSpell then
                NS.SetCustomKeybind(kbTargetSpell, kbEditBox:GetText())
            end
            keybindPopup:Hide()
        end)
        saveBtn:SetPoint("BOTTOMRIGHT", -14, 12)
        SetPillActive(saveBtn, true, 0.18, 0.78, 0.42)
        keybindPopup.saveBtn = saveBtn

        local clearBtn = CreatePillButton(keybindPopup, NS.L("AUTO"), 68, 22, function()
            if NS.SetCustomKeybind and kbTargetSpell then
                NS.SetCustomKeybind(kbTargetSpell, "")
            end
            keybindPopup:Hide()
        end)
        clearBtn:SetPoint("RIGHT", saveBtn, "LEFT", -6, 0)
        keybindPopup.clearBtn = clearBtn

        local cancelBtn = CreatePillButton(keybindPopup, NS.L("CANCEL"), 72, 22, function()
            keybindPopup:Hide()
        end)
        cancelBtn:SetPoint("BOTTOMLEFT", 14, 12)
        keybindPopup.cancelBtn = cancelBtn
    end

    kbTargetSpell = spellName
    kbTitleFS:SetText(string.format(NS.L("KB_TITLE"), spellName))
    if keybindPopup.saveBtn then keybindPopup.saveBtn.label:SetText(NS.L("SAVE")) end
    if keybindPopup.clearBtn then keybindPopup.clearBtn.label:SetText(NS.L("AUTO")) end
    if keybindPopup.cancelBtn then keybindPopup.cancelBtn.label:SetText(NS.L("CANCEL")) end
    local cur = NS.GetSpellKeybind and NS.GetSpellKeybind(spellName) or ""
    kbEditBox:SetText(cur)
    kbEditBox:HighlightText()
    keybindPopup:Show()
    kbEditBox:SetFocus()
end

local function ClearHudListWidgets()
    for _, w in ipairs(hudWidgets) do
        w:Hide()
        w:SetParent(nil)
    end
    wipe(hudWidgets)
end

local function SetFlowElementsVisible(show)
    for _, s in ipairs(hudSlots) do
        if show then s.frame:Show() else s.frame:Hide() end
    end
    if hudMainNameFS then if show then hudMainNameFS:Show() else hudMainNameFS:Hide() end end
    if hudMainHintFS then if show then hudMainHintFS:Show() else hudMainHintFS:Hide() end end
    if hudPhaseFS then if show then hudPhaseFS:Show() else hudPhaseFS:Hide() end end
    if hudFrame and hudFrame.arrowFS then
        if show then hudFrame.arrowFS:Show() else hudFrame.arrowFS:Hide() end
    end
end

local function ShouldShowHUDNow()
    if not NS.DB or not NS.DB.showHUD then return false end
    if not NS.DB.hudCombatOnly then return true end
    if UnitAffectingCombat and UnitAffectingCombat("player") then return true end
    if UnitExists("target") and not UnitIsDead("target") and UnitCanAttack("player", "target") then
        return true
    end
    return false
end

local function PositionBuffBtnUnderHUD()
    if not hudBuffBtn or not hudFrame then return end
    if InCombatLockdown and InCombatLockdown() then return end
    local scale = hudFrame:GetScale() or 1
    local left = hudFrame:GetLeft()
    local bottom = hudFrame:GetBottom()
    local width = hudFrame:GetWidth()
    if left and bottom and width then
        hudBuffBtn:SetScale(scale)
        hudBuffBtn:SetWidth(math.max(120, width - 16))
        hudBuffBtn:SetFrameStrata(hudFrame:GetFrameStrata() or "MEDIUM")
        hudBuffBtn:SetFrameLevel((hudFrame:GetFrameLevel() or 1) + 10)
        hudBuffBtn:ClearAllPoints()
        hudBuffBtn:SetPoint("BOTTOMLEFT", UIParent, "BOTTOMLEFT", left + 8, bottom + 8)
    end
end

local function RefreshHUD()
    if not hudFrame then return end
    local inLockdown = InCombatLockdown and InCombatLockdown()
    if not ShouldShowHUDNow() then
        hudFrame:Hide()
        if hudBuffBtn then
            if inLockdown then hudBuffBtn:SetAlpha(0) else hudBuffBtn:Hide() end
        end
        return
    end
    hudFrame:Show()

    local variant = NS.GetActiveVariant()
    local _, classToken = NS.GetActiveClassData()
    local r, g, b = NS.GetClassColor(classToken)
    hudFrame.topBar:SetColorTexture(r, g, b, 1)

    local hudMode = (NS.DB and NS.DB.hudMode) or "flow"
    if hudModeBtn then
        hudModeBtn.label:SetText(hudMode == "flow" and NS.L("FLOW") or NS.L("LIST"))
        SetPillActive(hudModeBtn, hudMode == "flow", 0.15, 0.78, 0.45)
    end

    if not variant or not variant.rotations or #variant.rotations == 0 then
        ClearHudListWidgets()
        SetFlowElementsVisible(false)
        if hudMissingBar then hudMissingBar:Hide() end
        hudFrame.titleFS:SetText("|cffffc857Cookbook HUD|r — Ingen data")
        hudFrame:SetSize(236, 56)
        return
    end

    local secIdx = NS.DB.hudSectionIndex or 1
    if secIdx < 1 or secIdx > #variant.rotations then
        secIdx = 1
        NS.DB.hudSectionIndex = 1
    end
    local sec = variant.rotations[secIdx]
    hudFrame.titleFS:SetText(string.format("|cffffc857%s|r", sec.title or variant.name))
    if hudSecBtn then
        local shortLbl = NS.GetShortSectionLabel and NS.GetShortSectionLabel(sec.title, secIdx, #variant.rotations) or ">"
        hudSecBtn.label:SetText(shortLbl)
        SetPillActive(hudSecBtn, shortLbl == "AoE", 0.88, 0.34, 0.14)
    end

    -- Evaluate live rotation flow + reminders
    local flow = NS.EvaluateRotationFlow and NS.EvaluateRotationFlow(variant, secIdx) or { queue = {}, missingUnlocked = {} }
    local activeTitle = (flow and flow.sectionTitle) or sec.title or variant.name
    hudFrame.titleFS:SetText(string.format("|cffffc857%s|r", activeTitle))
    if hudSecBtn then
        local shortLbl = NS.GetShortSectionLabel and NS.GetShortSectionLabel(activeTitle, secIdx, #variant.rotations) or ">"
        hudSecBtn.label:SetText(shortLbl)
        SetPillActive(hudSecBtn, shortLbl == "AoE", 0.88, 0.34, 0.14)
    end
    local missing = flow.missingUnlocked or {}
    local unspentPts = NS.GetUnspentTalentPoints and NS.GetUnspentTalentPoints() or 0
    local buffReminders = NS.GetMissingClassReminders and NS.GetMissingClassReminders() or {}

    if hudMode == "flow" then
        ClearHudListWidgets()
        SetFlowElementsVisible(true)
        hudFrame:SetWidth(232)
        hudFrame:SetScale((NS.DB and NS.DB.hudScale) or 1.0)
        local showKB = (NS.DB and NS.DB.showKeybinds ~= false)

        -- Populate 4 live slots: Slot 1 = BIG (48x48), Slots 2-4 = Upcoming (34x34)
        for i = 1, 4 do
            local slot = hudSlots[i]
            local entry = flow.queue[i]
            if entry then
                slot.frame:Show()
                slot.spellName = entry.spell
                slot.icon:SetTexture(entry.icon or NS.GetSpellIcon(entry.id, entry.spell))

                -- Keybind badge in top-right corner of icon
                local kbText = (showKB and NS.GetSpellKeybind) and NS.GetSpellKeybind(entry.spell) or ""
                slot.kbFS:SetText(kbText)

                if entry.state == "ready" then
                    slot.icon:SetDesaturated(false)
                    slot.icon:SetAlpha(1)
                    if i == 1 then
                        slot.frame:SetBackdropBorderColor(0.20, 0.95, 0.48, 1)
                        if slot.glow then slot.glow:Show() end
                    else
                        slot.frame:SetBackdropBorderColor(COL.gold[1] * 0.85, COL.gold[2] * 0.85, COL.gold[3] * 0.85, 1)
                        if slot.glow then slot.glow:Hide() end
                    end
                    slot.cdFS:SetText("")
                elseif entry.state == "cooldown" then
                    slot.icon:SetDesaturated(true)
                    slot.icon:SetAlpha(0.75)
                    slot.frame:SetBackdropBorderColor(0.45, 0.45, 0.55, 1)
                    if slot.glow then slot.glow:Hide() end
                    slot.cdFS:SetText(string.format("|cffffd100%.1f|r", entry.cdLeft))
                elseif entry.state == "deferred" then
                    slot.icon:SetDesaturated(false)
                    slot.icon:SetAlpha(0.8)
                    slot.frame:SetBackdropBorderColor(0.35, 0.65, 0.85, 0.9)
                    if slot.glow then slot.glow:Hide() end
                    slot.cdFS:SetText("")
                else
                    slot.icon:SetDesaturated(true)
                    slot.icon:SetAlpha(0.5)
                    slot.frame:SetBackdropBorderColor(0.75, 0.25, 0.25, 0.9)
                    if slot.glow then slot.glow:Hide() end
                    slot.cdFS:SetText(entry.noMana and "|cff4da6ffOOM|r" or "")
                end

                local extraNote = entry.desc or ""
                if entry.cdLeft and entry.cdLeft > 0 then
                    extraNote = string.format("Cooldown: %.1fs%s", entry.cdLeft, extraNote ~= "" and ("\n" .. extraNote) or "")
                end
                extraNote = (extraNote ~= "" and (extraNote .. "\n") or "") .. "|cffaaaaaa" .. NS.L("HUD_TOOLTIP_HINT") .. "|r"
                AttachSpellTooltip(slot.frame, entry.id, entry.spell, extraNote)
            else
                slot.frame:Hide()
            end
        end

        local top = flow.queue[1]
        if top then
            local statusStr
            if top.state == "ready" then
                statusStr = "|cff2ee58a" .. NS.L("PRESS_NOW") .. "|r"
            elseif top.state == "cooldown" then
                statusStr = "|cffffd100" .. string.format(NS.L("WAIT_CD"), top.cdLeft or 0) .. "|r"
            elseif top.noMana then
                statusStr = "|cff4da6ffOOM|r"
            else
                statusStr = "|cffffb74d" .. NS.L("NEXT_UP") .. "|r"
            end
            hudPhaseFS:SetText(statusStr)
            hudMainNameFS:SetText("|cffffffff" .. top.spell .. "|r")
            hudMainHintFS:SetText(top.hint ~= "" and ("|cff66e0ff" .. top.hint .. "|r") or "|cff9a90a6" .. (variant.name or "") .. "|r")
        else
            hudPhaseFS:SetText("|cff888888" .. NS.L("READY") .. "|r")
            hudMainNameFS:SetText("|cffcccccc" .. NS.L("NO_ACTIVE_SPELLS") .. "|r")
            hudMainHintFS:SetText("|cffaaaaaa" .. NS.L("CHECK_TRAINER") .. "|r")
        end

        local baseH = 118
        if hudBuffBtn and inLockdown then
            hudBuffBtn:SetAlpha(0)
        end

        if #missing > 0 then
            local mNames = {}
            for idx, m in ipairs(missing) do
                if idx <= 1 then table.insert(mNames, m.spell .. " (Lvl " .. m.reqLevel .. ")") end
            end
            local more = (#missing > 1) and (" +" .. (#missing - 1)) or ""
            hudMissingBar:SetBackdropColor(0.28, 0.07, 0.07, 0.95)
            hudMissingBar:SetBackdropBorderColor(0.90, 0.30, 0.25, 1)
            hudMissingFS:SetText("|cffff6b6b" .. NS.L("MISSING_SHORT") .. "|r |cffffd100" .. table.concat(mNames, ", ") .. more .. "|r")
            hudMissingBar:ClearAllPoints()
            hudMissingBar:SetPoint("BOTTOMLEFT", 8, 8)
            hudMissingBar:SetPoint("BOTTOMRIGHT", -8, 8)
            hudMissingBar:Show()
            hudMissingBar.missingList = missing
            if hudBuffBtn and not inLockdown then hudBuffBtn:Hide() end
            baseH = baseH + 26
        elseif unspentPts > 0 then
            hudMissingBar:SetBackdropColor(0.22, 0.16, 0.04, 0.95)
            hudMissingBar:SetBackdropBorderColor(1.0, 0.80, 0.15, 1)
            hudMissingFS:SetText("|cffffd100* " .. string.format(NS.L("UNSPENT_TALENTS"), unspentPts) .. "|r")
            hudMissingBar:ClearAllPoints()
            hudMissingBar:SetPoint("BOTTOMLEFT", 8, 8)
            hudMissingBar:SetPoint("BOTTOMRIGHT", -8, 8)
            hudMissingBar:Show()
            hudMissingBar.missingList = nil
            if hudBuffBtn and not inLockdown then hudBuffBtn:Hide() end
            baseH = baseH + 26
        elseif #buffReminders > 0 and not inLockdown then
            hudMissingBar:Hide()
            local first = buffReminders[1]
            local labels = {}
            for _, br in ipairs(buffReminders) do table.insert(labels, br.label) end
            if hudBuffBtn then
                if first.spell then
                    if hudBuffBtn.castActionType ~= "spell" or hudBuffBtn.castSpellName ~= first.spell or hudBuffBtn.castSelfTarget ~= (first.selfTarget == true) then
                        hudBuffBtn:SetAttribute("type1", "spell")
                        hudBuffBtn:SetAttribute("spell1", first.spell)
                        hudBuffBtn:SetAttribute("item1", nil)
                        hudBuffBtn:SetAttribute("unit", first.selfTarget and "player" or nil)
                        hudBuffBtn.castActionType = "spell"
                        hudBuffBtn.castSpellName = first.spell
                        hudBuffBtn.castSelfTarget = (first.selfTarget == true)
                    end
                    hudBuffBtn:SetBackdropColor(0.20, 0.13, 0.04, 0.96)
                    hudBuffBtn:SetBackdropBorderColor(0.95, 0.64, 0.16, 1)
                    hudBuffFS:SetText("|cffffb74d! " .. NS.L("MISSING_BUFF") .. "|r |cff2ee58a" .. table.concat(labels, ", ") .. "|r")
                else
                    if hudBuffBtn.castSpellName ~= nil then
                        hudBuffBtn:SetAttribute("type1", nil)
                        hudBuffBtn:SetAttribute("spell1", nil)
                        hudBuffBtn:SetAttribute("item1", nil)
                        hudBuffBtn:SetAttribute("unit", nil)
                        hudBuffBtn.castActionType = nil
                        hudBuffBtn.castSpellName = nil
                        hudBuffBtn.castSelfTarget = false
                    end
                    hudBuffBtn:SetBackdropColor(0.20, 0.13, 0.04, 0.96)
                    hudBuffBtn:SetBackdropBorderColor(0.95, 0.64, 0.16, 1)
                    hudBuffFS:SetText("|cffffb74d! " .. NS.L("MISSING_BUFF") .. "|r |cffffffff" .. table.concat(labels, ", ") .. "|r")
                end
                hudBuffBtn:SetAlpha(1)
                hudBuffBtn:Show()
            end
            baseH = baseH + 26
        else
            local rec = (not inLockdown and NS.GetOutOfCombatRecovery) and NS.GetOutOfCombatRecovery() or nil
            if rec and hudBuffBtn then
                hudMissingBar:Hide()
                if hudBuffBtn.castActionType ~= rec.actionType or hudBuffBtn.castSpellName ~= rec.target then
                    if rec.actionType == "item" then
                        hudBuffBtn:SetAttribute("type1", "item")
                        hudBuffBtn:SetAttribute("item1", rec.target)
                        hudBuffBtn:SetAttribute("spell1", nil)
                        hudBuffBtn:SetAttribute("unit", nil)
                    else
                        hudBuffBtn:SetAttribute("type1", "spell")
                        hudBuffBtn:SetAttribute("spell1", rec.target)
                        hudBuffBtn:SetAttribute("item1", nil)
                        hudBuffBtn:SetAttribute("unit", nil)
                    end
                    hudBuffBtn.castActionType = rec.actionType
                    hudBuffBtn.castSpellName = rec.target
                    hudBuffBtn.castSelfTarget = false
                end
                hudBuffBtn:SetBackdropColor(0.05, 0.16, 0.22, 0.96)
                hudBuffBtn:SetBackdropBorderColor(0.25, 0.78, 0.95, 1)
                hudBuffFS:SetText("|cff66e0ff+ " .. rec.label .. "|r")
                hudBuffBtn:SetAlpha(1)
                hudBuffBtn:Show()
                baseH = baseH + 26
            else
                hudMissingBar:Hide()
                if hudBuffBtn and not inLockdown then hudBuffBtn:Hide() end
            end
        end
        hudFrame:SetHeight(baseH)
        if hudBuffBtn and hudBuffBtn:IsShown() and not inLockdown then
            PositionBuffBtnUnderHUD()
        end
    else
        -- Classic List View (with live known/missing & cooldown indicators!)
        SetFlowElementsVisible(false)
        if hudBuffBtn and not (InCombatLockdown and InCombatLockdown()) then hudBuffBtn:Hide() end
        ClearHudListWidgets()
        hudFrame:SetWidth(296)
        hudFrame:SetScale((NS.DB and NS.DB.hudScale) or 1.0)

        local y = -30
        local function AddHudList(prefix, steps, colorHex)
            if not steps or #steps == 0 then return end
            local lbl = hudFrame:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
            lbl:SetPoint("TOPLEFT", 10, y)
            lbl:SetText(colorHex .. prefix .. "|r")
            table.insert(hudWidgets, lbl)
            y = y - 15

            local _, _, playerLevel = NS.GetPlayerInfo()
            for i, st in ipairs(steps) do
                if i > 6 then break end
                local row = CreateFrame("Frame", nil, hudFrame)
                row:SetSize(274, 20)
                row:SetPoint("TOPLEFT", 10, y)
                table.insert(hudWidgets, row)

                local known = NS.IsAbilityKnown and NS.IsAbilityKnown(st.id, st.spell)
                local cdLeft = known and NS.GetSpellCooldownRemaining and NS.GetSpellCooldownRemaining(st.id, st.spell) or 0

                local icon = row:CreateTexture(nil, "ARTWORK")
                icon:SetSize(18, 18)
                icon:SetPoint("LEFT", 0, 0)
                icon:SetTexture(NS.GetSpellIcon(st.id))
                icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
                if not known or cdLeft > 0 then
                    icon:SetDesaturated(true)
                    icon:SetAlpha(0.55)
                end

                local fs = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
                fs:SetPoint("LEFT", icon, "RIGHT", 6, 0)
                fs:SetWidth(246)
                fs:SetJustifyH("LEFT")

                local txt = string.format("%s%d.|r %s", colorHex, i, st.spell or "")
                if not known then
                    local reqLvl = NS.GetSpellMinLevel and NS.GetSpellMinLevel(st.id, st.spell)
                    if reqLvl and reqLvl <= playerLevel then
                        txt = txt .. " |cffff5252" .. string.format(NS.L("MISSING_TAG"), reqLvl) .. "|r"
                    elseif reqLvl then
                        txt = "|cff777777" .. i .. ". " .. (st.spell or "") .. " (Lvl " .. reqLvl .. ")|r"
                    else
                        txt = "|cff777777" .. i .. ". " .. (st.spell or "") .. " (" .. NS.L("NOT_LEARNED") .. ")|r"
                    end
                elseif cdLeft > 0 then
                    txt = txt .. string.format(" |cffffd100(%.1fs)|r", cdLeft)
                elseif st.hint and st.hint ~= "" then
                    txt = txt .. " |cff66e0ff(" .. st.hint .. ")|r"
                end
                fs:SetText(txt)

                AttachSpellTooltip(row, st.id, st.spell, st.desc)
                y = y - 21
            end
            y = y - 4
        end

        AddHudList("OPENER", sec.opener, "|cff2ee58a")
        AddHudList("LOOP", sec.loop, "|cffffb74d")

        local totalH = math.max(70, math.abs(y) + 8)
        if #missing > 0 then
            hudMissingFS:SetText("|cffff6b6b! Mangler " .. #missing .. " spell(s) — Besoeg Trainer!|r")
            hudMissingBar:ClearAllPoints()
            hudMissingBar:SetPoint("BOTTOMLEFT", 8, 7)
            hudMissingBar:SetPoint("BOTTOMRIGHT", -8, 7)
            hudMissingBar:Show()
            hudMissingBar.missingList = missing
            totalH = totalH + 26
        else
            hudMissingBar:Hide()
        end
        hudFrame:SetHeight(totalH)
    end
end
NS.RefreshHUD = RefreshHUD

local function CreateHUD()
    hudFrame = CreateFrame("Frame", "DungeonAnarchistsCookbookHUD", UIParent, "BackdropTemplate")
    hudFrame:SetSize(236, 118)
    RestoreFramePos("hud", hudFrame, "RIGHT", UIParent, "RIGHT", -30, 60)
    hudFrame:SetBackdrop(TOME_HUD_BG)
    hudFrame:SetBackdropColor(0.065, 0.052, 0.042, 0.94)
    hudFrame:SetMovable(true)
    hudFrame:EnableMouse(true)
    hudFrame:EnableMouseWheel(true)
    hudFrame:RegisterForDrag("LeftButton")
    hudFrame:SetClampedToScreen(true)
    hudFrame:SetScript("OnDragStart", hudFrame.StartMoving)
    hudFrame:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        SaveFramePos("hud", self)
    end)
    hudFrame:SetScript("OnMouseWheel", function(self, delta)
        if IsControlKeyDown and IsControlKeyDown() then
            local cur = (NS.DB and NS.DB.hudScale) or 1.0
            NS.SetHUDScale(cur + (delta > 0 and 0.1 or -0.1))
        end
    end)

    hudFrame.topBar = hudFrame:CreateTexture(nil, "OVERLAY")
    hudFrame.topBar:SetHeight(2)
    hudFrame.topBar:SetPoint("TOPLEFT", 5, -24)
    hudFrame.topBar:SetPoint("TOPRIGHT", -5, -24)
    hudFrame.topBar:SetColorTexture(COL.gold[1], COL.gold[2], COL.gold[3], 0.85)

    hudFrame.titleFS = hudFrame:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    hudFrame.titleFS:SetPoint("TOPLEFT", 10, -9)
    hudFrame.titleFS:SetWidth(124)
    hudFrame.titleFS:SetJustifyH("LEFT")

    local closeBtn = CreatePillButton(hudFrame, "x", 18, 18, function()
        NS.DB.showHUD = false
        hudFrame:Hide()
        if NS.RefreshUI then NS.RefreshUI() end
    end)
    closeBtn:SetPoint("TOPRIGHT", -6, -6)

    hudSecBtn = CreatePillButton(hudFrame, "ST", 30, 18, function()
        if NS.CycleRotationSection then NS.CycleRotationSection() end
    end)
    hudSecBtn:SetPoint("RIGHT", closeBtn, "LEFT", -3, 0)

    hudModeBtn = CreatePillButton(hudFrame, "Flow", 38, 18, function()
        NS.DB.hudMode = (NS.DB.hudMode == "flow") and "list" or "flow"
        RefreshHUD()
    end)
    hudModeBtn:SetPoint("RIGHT", hudSecBtn, "LEFT", -3, 0)

    -- Create Flow Slots: Slot 1 (BIG 48x48) + Arrow + Slots 2..4 (36x36)
    local function MakeSlot(size, x, y)
        local f = CreateFrame("Button", nil, hudFrame, "BackdropTemplate")
        f:SetSize(size, size)
        f:SetPoint("TOPLEFT", x, y)
        f:SetBackdrop(FLAT_BG)
        f:SetBackdropColor(0, 0, 0, 1)
        f:SetBackdropBorderColor(COL.gold[1], COL.gold[2], COL.gold[3], 1)
        f:RegisterForClicks("RightButtonUp")

        local ic = f:CreateTexture(nil, "ARTWORK")
        ic:SetPoint("TOPLEFT", 2, -2)
        ic:SetPoint("BOTTOMRIGHT", -2, 2)
        ic:SetTexCoord(0.08, 0.92, 0.08, 0.92)

        local cdFS = f:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        cdFS:SetPoint("CENTER", 0, 0)

        -- Emerald outer glow for the big active Slot 1 (matching showcase_main.jpg!)
        local glow = nil
        if size >= 44 then
            glow = f:CreateTexture(nil, "OVERLAY")
            glow:SetTexture("Interface\\Buttons\\UI-ActionButton-Border")
            glow:SetBlendMode("ADD")
            glow:SetVertexColor(0.18, 1.0, 0.45, 0.95)
            glow:SetPoint("CENTER", f, "CENTER", 0, 0)
            glow:SetSize(size * 1.65, size * 1.65)
            glow:Hide()
        end

        -- Crisp outlined keybind text in top-left corner (matching showcase_main.jpg!)
        local kbFS = f:CreateFontString(nil, "OVERLAY")
        kbFS:SetFont(STANDARD_TEXT_FONT, size >= 44 and 12 or 10, "OUTLINE")
        kbFS:SetPoint("TOPLEFT", 3, -2)
        kbFS:SetJustifyH("LEFT")
        kbFS:SetTextColor(1, 0.96, 0.80)

        local slotObj = { frame = f, icon = ic, cdFS = cdFS, kbFS = kbFS, glow = glow, spellName = nil }
        f:SetScript("OnClick", function(_, button)
            if button == "RightButton" and slotObj.spellName then
                OpenKeybindEditor(slotObj.spellName)
            end
        end)

        return slotObj
    end

    hudSlots[1] = MakeSlot(48, 12, -31)

    hudFrame.arrowFS = hudFrame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    hudFrame.arrowFS:SetPoint("LEFT", hudSlots[1].frame, "RIGHT", 7, 0)
    hudFrame.arrowFS:SetText("|cffffc857»|r")

    hudSlots[2] = MakeSlot(36, 80, -37)
    hudSlots[3] = MakeSlot(36, 122, -37)
    hudSlots[4] = MakeSlot(36, 164, -37)

    -- PRESS NOW centered directly under the big Slot 1 icon; Spell Name + Hint aligned under upcoming icons
    hudPhaseFS = hudFrame:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    hudPhaseFS:SetPoint("TOP", hudSlots[1].frame, "BOTTOM", 0, -4)
    hudPhaseFS:SetWidth(66)
    hudPhaseFS:SetJustifyH("CENTER")

    hudMainNameFS = hudFrame:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    hudMainNameFS:SetPoint("TOPLEFT", 80, -80)
    hudMainNameFS:SetWidth(144)
    hudMainNameFS:SetJustifyH("LEFT")

    hudMainHintFS = hudFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    hudMainHintFS:SetPoint("TOPLEFT", 80, -95)
    hudMainHintFS:SetWidth(144)
    hudMainHintFS:SetJustifyH("LEFT")

    -- Missing Unlocked Spells Warning Strip
    hudMissingBar = CreateFrame("Frame", nil, hudFrame, "BackdropTemplate")
    hudMissingBar:SetHeight(20)
    hudMissingBar:SetBackdrop(FLAT_BG)
    hudMissingBar:SetBackdropColor(0.28, 0.07, 0.07, 0.95)
    hudMissingBar:SetBackdropBorderColor(0.90, 0.30, 0.25, 1)
    hudMissingBar:EnableMouse(true)

    hudMissingFS = hudMissingBar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    hudMissingFS:SetPoint("LEFT", 6, 0)
    hudMissingFS:SetPoint("RIGHT", -6, 0)
    hudMissingFS:SetJustifyH("LEFT")

    hudMissingBar:SetScript("OnEnter", function(self)
        if not self.missingList or #self.missingList == 0 then return end
        GameTooltip:SetOwner(self, "ANCHOR_TOP")
        GameTooltip:AddLine(NS.L("MISSING_TRAINER"), 1, 0.35, 0.35)
        for _, m in ipairs(self.missingList) do
            GameTooltip:AddLine(string.format(NS.L("MISSING_UNLOCK_AT"), m.spell, m.reqLevel), 1, 0.85, 0.35)
        end
        GameTooltip:Show()
    end)
    hudMissingBar:SetScript("OnLeave", function() GameTooltip:Hide() end)
    hudMissingBar:Hide()

    -- Clickable Out-of-Combat Self-Buff / Pet Summon SecureActionButton (All 9 Classes!)
    -- Parented & anchored ONLY to UIParent so hudFrame NEVER becomes protected during combat lockdown!
    hudBuffBtn = CreateFrame("Button", "DungeonAnarchistsCookbookBuffBtn", UIParent, "SecureActionButtonTemplate, BackdropTemplate")
    hudBuffBtn:SetHeight(22)
    hudBuffBtn:SetBackdrop(FLAT_BG)
    hudBuffBtn:SetBackdropColor(0.20, 0.13, 0.04, 0.96)
    hudBuffBtn:SetBackdropBorderColor(0.95, 0.64, 0.16, 1)
    hudBuffBtn:RegisterForClicks("AnyDown", "AnyUp")

    hudBuffFS = hudBuffBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    hudBuffFS:SetPoint("LEFT", 6, 0)
    hudBuffFS:SetPoint("RIGHT", -6, 0)
    hudBuffFS:SetJustifyH("LEFT")

    hudBuffBtn:SetScript("OnEnter", function(self)
        if self.castSpellName then
            GameTooltip:SetOwner(self, "ANCHOR_TOP")
            local fmt = (self.castActionType == "item") and NS.L("CLICK_TO_USE") or NS.L("CLICK_TO_CAST")
            GameTooltip:AddLine(string.format(fmt, self.castSpellName), 0.2, 0.95, 0.5)
            GameTooltip:Show()
        end
    end)
    hudBuffBtn:SetScript("OnLeave", function(self)
        GameTooltip:Hide()
    end)
    hudBuffBtn:Hide()

    -- Live update loop (0.15s throttle, only runs while HUD is visible!)
    local elapsedAcc = 0
    hudFrame:SetScript("OnUpdate", function(self, elapsed)
        elapsedAcc = elapsedAcc + elapsed
        if elapsedAcc >= 0.15 then
            elapsedAcc = 0
            RefreshHUD()
        end
    end)

    -- Instant event triggers + separate combat/target visibility watcher (wakes HUD when hidden!)
    local hudVisWatcher = CreateFrame("Frame")
    pcall(hudVisWatcher.RegisterEvent, hudVisWatcher, "PLAYER_REGEN_DISABLED")
    pcall(hudVisWatcher.RegisterEvent, hudVisWatcher, "PLAYER_REGEN_ENABLED")
    pcall(hudVisWatcher.RegisterEvent, hudVisWatcher, "PLAYER_TARGET_CHANGED")
    pcall(hudVisWatcher.RegisterEvent, hudVisWatcher, "SPELL_UPDATE_COOLDOWN")
    pcall(hudVisWatcher.RegisterEvent, hudVisWatcher, "UNIT_AURA")
    pcall(hudVisWatcher.RegisterEvent, hudVisWatcher, "CHARACTER_POINTS_CHANGED")
    pcall(hudVisWatcher.RegisterEvent, hudVisWatcher, "TRAIT_CONFIG_UPDATED")
    pcall(hudVisWatcher.RegisterEvent, hudVisWatcher, "ACTIVE_TALENT_GROUP_CHANGED")
    hudVisWatcher:SetScript("OnEvent", function(self, event, unit)
        if event == "UNIT_AURA" and unit ~= "player" and unit ~= "target" then return end
        RefreshHUD()
        if (event == "CHARACTER_POINTS_CHANGED" or event == "TRAIT_CONFIG_UPDATED" or event == "ACTIVE_TALENT_GROUP_CHANGED") and mainFrame and mainFrame:IsShown() and NS.RefreshUI then
            NS.RefreshUI()
        end
    end)

    hudFrame:Hide()
end

-- ============================================================
-- SYSTEM AI "NEW ACHIEVEMENT!" LEVEL-UP ALERT BANNER
-- ============================================================
local function CreateAlertBanner()
    alertFrame = CreateFrame("Frame", "DungeonAnarchistsCookbookAlert", UIParent, "BackdropTemplate")
    alertFrame:SetSize(480, 130)
    RestoreFramePos("alert", alertFrame, "TOP", UIParent, "TOP", 0, -90)
    alertFrame:SetFrameStrata("DIALOG")
    alertFrame:SetBackdrop(TOME_BG)
    alertFrame:SetBackdropColor(0.08, 0.055, 0.04, 0.97)
    alertFrame:SetMovable(true)
    alertFrame:EnableMouse(true)
    alertFrame:RegisterForDrag("LeftButton")
    alertFrame:SetScript("OnDragStart", alertFrame.StartMoving)
    alertFrame:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        SaveFramePos("alert", self)
    end)

    -- Crimson/Gold glow top strip
    local glow = alertFrame:CreateTexture(nil, "BACKGROUND")
    glow:SetHeight(42)
    glow:SetPoint("TOPLEFT", 6, -6)
    glow:SetPoint("TOPRIGHT", -6, -6)
    glow:SetColorTexture(0.32, 0.12, 0.04, 0.55)

    -- Cookbook icon badge
    local iconBg = CreateFrame("Frame", nil, alertFrame, "BackdropTemplate")
    iconBg:SetSize(44, 44)
    iconBg:SetPoint("TOPLEFT", 16, -16)
    iconBg:SetBackdrop(FLAT_BG)
    iconBg:SetBackdropColor(0, 0, 0, 1)
    iconBg:SetBackdropBorderColor(1, 0.80, 0.2, 1)

    local ic = iconBg:CreateTexture(nil, "ARTWORK")
    ic:SetPoint("TOPLEFT", 2, -2)
    ic:SetPoint("BOTTOMRIGHT", -2, 2)
    ic:SetTexture("Interface\\Icons\\INV_Misc_Book_09")
    ic:SetTexCoord(0.08, 0.92, 0.08, 0.92)

    alertFrame.iconTex = ic

    alertTitle = alertFrame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    alertTitle:SetPoint("TOPLEFT", iconBg, "TOPRIGHT", 12, -2)
    alertTitle:SetWidth(385)
    alertTitle:SetJustifyH("LEFT")

    alertSub = alertFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    alertSub:SetPoint("TOPLEFT", alertTitle, "BOTTOMLEFT", 0, -3)
    alertSub:SetWidth(385)
    alertSub:SetJustifyH("LEFT")
    alertSub:SetTextColor(1.0, 0.65, 0.25)

    alertText = alertFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    alertText:SetPoint("TOPLEFT", iconBg, "BOTTOMLEFT", 0, -10)
    alertText:SetWidth(442)
    alertText:SetJustifyH("LEFT")
    alertText:SetTextColor(0.95, 0.93, 0.88)

    -- Crimson bevel buttons matching showcase_achievements.jpg!
    local okBtn = CreatePillButton(alertFrame, NS.L("UNDERSTOOD"), 96, 24, function()
        alertFrame:Hide()
    end)
    okBtn:SetPoint("BOTTOMRIGHT", -16, 14)
    SetPillActive(okBtn, true, COL.crimson[1] * 1.6, COL.crimson[2] * 1.6, COL.crimson[3] * 1.6)
    alertFrame.okBtn = okBtn

    local openBtn = CreatePillButton(alertFrame, NS.L("OPEN_COOKBOOK"), 118, 24, function()
        alertFrame:Hide()
        NS.DB.activeTab = "milestones"
        if mainFrame then mainFrame:Show() end
        NS.RefreshUI()
    end)
    openBtn:SetPoint("RIGHT", okBtn, "LEFT", -8, 0)
    SetPillActive(openBtn, true, COL.ember[1], COL.ember[2], COL.ember[3])
    alertFrame.openBtn = openBtn

    local claimBtn = CreatePillButton(alertFrame, NS.L("CLAIM_BOX"), 102, 24, function()
        if not alertFrame.boxClaimed and NS.OpenDCCLootBox then
            alertFrame.boxClaimed = true
            local tier, color, rewardStr = NS.OpenDCCLootBox(alertFrame.currentAch)
            alertText:SetText(string.format("%s[%s OPENED!]|r\n|cffffffff%s|r", color, tier, rewardStr))
            if alertFrame.claimBtn then alertFrame.claimBtn:Hide() end
        end
    end)
    claimBtn:SetPoint("RIGHT", openBtn, "LEFT", -8, 0)
    SetPillActive(claimBtn, true, COL.gold[1], COL.gold[2], COL.gold[3])
    claimBtn:Hide()
    alertFrame.claimBtn = claimBtn

    alertFrame:Hide()
end

function NS.ShowAlertBanner(level, hits)
    if not alertFrame then CreateAlertBanner() end
    alertFrame.currentAch = nil
    alertFrame.boxClaimed = false
    if alertFrame.claimBtn then alertFrame.claimBtn:Hide() end
    if alertFrame.okBtn then alertFrame.okBtn.label:SetText(NS.L("UNDERSTOOD")) end
    if alertFrame.openBtn then alertFrame.openBtn.label:SetText(NS.L("OPEN_COOKBOOK")) end
    local _, localizedClass = NS.GetPlayerInfo()
    if alertFrame.iconTex then
        alertFrame.iconTex:SetTexture("Interface\\Icons\\INV_Misc_Book_09")
    end
    alertTitle:SetText(string.format("|cffffd100NEW ACHIEVEMENT!|r  |cffffffff%s Level %d|r", localizedClass, level))
    alertSub:SetText(NS.GetRandomAlertSubtitle())

    local lines = {}
    for i, m in ipairs(hits) do
        if i <= 3 then
            local s = string.format("• |cffffc857[%s]|r %s", m.category or "Unlock", m.title or "")
            if m.detail and m.detail ~= "" then
                s = s .. " — " .. m.detail
            end
            table.insert(lines, s)
        end
    end
    alertText:SetText(table.concat(lines, "\n"))
    local h = 118 + alertText:GetStringHeight()
    alertFrame:SetHeight(math.max(140, h))
    alertFrame:Show()
    NS.PlayAlertSound()
end

function NS.ShowAchievementPopup(ach)
    if not ach then return end
    if not alertFrame then CreateAlertBanner() end
    alertFrame.currentAch = ach
    alertFrame.boxClaimed = false
    if alertFrame.claimBtn then
        alertFrame.claimBtn.label:SetText(NS.L("CLAIM_BOX"))
        alertFrame.claimBtn:Show()
    end
    if alertFrame.okBtn then alertFrame.okBtn.label:SetText(NS.L("UNDERSTOOD")) end
    if alertFrame.openBtn then alertFrame.openBtn.label:SetText(NS.L("OPEN_COOKBOOK")) end
    if alertFrame.iconTex then
        alertFrame.iconTex:SetTexture(ach.icon or "Interface\\Icons\\INV_Misc_Book_09")
    end
    alertTitle:SetText("|cffffd100NEW ACHIEVEMENT!|r  |cffff8c00" .. (ach.name or "") .. "|r")
    alertSub:SetText("System AI (" .. (ach.category or "Crawl") .. "):")
    alertText:SetText(string.format("\"%s\"\n\n|cffffd100REWARD:|r |cffffffff%s|r", ach.aiText or "", ach.reward or "Nothing."))
    local h = 122 + alertText:GetStringHeight()
    alertFrame:SetHeight(math.max(144, h))
    alertFrame:Show()
    NS.PlayAlertSound()
end

-- ============================================================
-- CIRCULAR WOW MINIMAP-STYLE COOKBOOK BUTTON
-- ============================================================
local function CreateMinimapButton()
    minimapBtn = CreateFrame("Button", "DungeonAnarchistsCookbookMinimapBtn", UIParent)
    minimapBtn:SetSize(34, 34)
    RestoreFramePos("minimap", minimapBtn, "TOPRIGHT", Minimap or UIParent, "BOTTOMLEFT", -8, 10)
    minimapBtn:SetFrameStrata("MEDIUM")
    minimapBtn:SetMovable(true)
    minimapBtn:EnableMouse(true)
    minimapBtn:RegisterForClicks("LeftButtonUp", "RightButtonUp")
    minimapBtn:RegisterForDrag("LeftButton")
    minimapBtn:SetClampedToScreen(true)
    minimapBtn:SetScript("OnDragStart", minimapBtn.StartMoving)
    minimapBtn:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        SaveFramePos("minimap", self)
    end)

    local bg = minimapBtn:CreateTexture(nil, "BACKGROUND")
    bg:SetSize(22, 22)
    bg:SetPoint("CENTER", 0, 0)
    bg:SetColorTexture(0.05, 0.03, 0.05, 1)

    local icon = minimapBtn:CreateTexture(nil, "ARTWORK")
    icon:SetSize(21, 21)
    icon:SetPoint("CENTER", 0, 0)
    icon:SetTexture("Interface\\Icons\\INV_Misc_Book_09")
    icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

    local border = minimapBtn:CreateTexture(nil, "OVERLAY")
    border:SetSize(54, 54)
    border:SetPoint("TOPLEFT", -1, 1)
    border:SetTexture("Interface\\Minimap\\MiniMap-TrackingBorder")

    local hl = minimapBtn:CreateTexture(nil, "HIGHLIGHT")
    hl:SetAllPoints(minimapBtn)
    hl:SetTexture("Interface\\Minimap\\UI-Minimap-ZoomButton-Highlight")
    hl:SetBlendMode("ADD")

    minimapBtn:SetScript("OnClick", function(_, button)
        if button == "RightButton" then
            NS.ToggleHUD()
        else
            NS.ToggleMainFrame()
        end
    end)

    minimapBtn:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_LEFT")
        GameTooltip:AddLine("Dungeon Anarchist's Cookbook", 1, 0.55, 0.12)
        GameTooltip:AddLine("25th Edition — WoW: Forever", 0.85, 0.72, 0.45)
        GameTooltip:AddLine(" ")
        GameTooltip:AddLine(NS.L("MM_LEFT"), 1, 1, 1)
        GameTooltip:AddLine(NS.L("MM_RIGHT"), 0.8, 0.8, 0.8)
        GameTooltip:AddLine(NS.L("MM_DRAG"), 0.6, 0.6, 0.6)
        GameTooltip:Show()
    end)
    minimapBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)
end

-- ============================================================
-- MAIN WINDOW REFRESH & BUILD
-- ============================================================
function NS.RefreshUI()
    if not mainFrame then return end

    local classData, classToken = NS.GetActiveClassData()
    local modeData, mode = NS.GetActiveModeData()
    local variant, vIdx = NS.GetActiveVariant()
    local playerClass, _, playerLevel, playerName = NS.GetPlayerInfo()
    local r, g, b, colorHex = NS.GetClassColor(classToken)

    -- Header banner text & class-tinted glow
    local subText
    if classToken == playerClass then
        subText = string.format(NS.L("CRAWLER_SUB"), colorHex, playerName, colorHex, classData and classData.name or classToken, playerLevel, NS.Edition)
    else
        subText = string.format(NS.L("PREVIEW_SUB"), colorHex, classData and classData.name or classToken, playerClass, playerLevel)
    end
    mainFrame.subFS:SetText(subText)
    headerGlow:SetColorTexture(r * 0.25, g * 0.25, b * 0.25, 0.35)
    classLabel:SetText("|c" .. colorHex .. (classData and classData.name or classToken) .. "|r")

    if langBtn then
        langBtn.label:SetText(NS.GetLang() == "en" and "EN" or "DA")
    end
    if myClsBtn then
        myClsBtn.label:SetText(NS.L("MY_CLASS"))
    end
    if alertCheckBtn then
        alertCheckBtn.label:SetText(NS.DB.showAlerts and NS.L("AI_ALERTS_ON") or NS.L("AI_ALERTS_OFF"))
    end
    if kbToggleBtn then
        kbToggleBtn.label:SetText((NS.DB.showKeybinds ~= false) and NS.L("KEYBINDS_ON") or NS.L("KEYBINDS_OFF"))
    end

    -- Mode buttons
    SetPillActive(modeBtnLev, mode == "leveling", 0.15, 0.68, 0.98)
    SetPillActive(modeBtnEnd, mode == "endgame", 0.88, 0.36, 0.16)
    SetPillActive(hudToggleBtn, NS.DB.showHUD == true, 0.20, 0.80, 0.45)
    if combatToggleBtn then
        combatToggleBtn.label:SetText(NS.DB.hudCombatOnly and NS.L("COMBAT_HUD_ON") or NS.L("COMBAT_HUD_OFF"))
        SetPillActive(combatToggleBtn, NS.DB.hudCombatOnly == true, 0.88, 0.36, 0.16)
    end

    -- Rebuild variant buttons dynamically (auto-wraps cleanly, shifts tabs below!)
    for _, vb in ipairs(variantButtons) do
        vb:Hide()
        vb:SetParent(nil)
    end
    wipe(variantButtons)

    local vx = 18
    local vy = -96
    local maxW = mainFrame:GetWidth() - 36
    if modeData and modeData.variants then
        for i, v in ipairs(modeData.variants) do
            local w = math.max(86, math.min(200, (#v.name * 6.8) + 26))
            if vx + w > maxW and vx > 18 then
                vx = 18
                vy = vy - 28
            end
            local idx = i
            local vb = CreatePillButton(mainFrame, v.name, w, 23, function()
                NS.DB.variantIndex = idx
                NS.DB.hudSectionIndex = 1
                NS.RefreshUI()
            end)
            vb:SetPoint("TOPLEFT", vx, vy)
            SetPillActive(vb, i == vIdx, r, g, b)
            table.insert(variantButtons, vb)
            vx = vx + w + 6
        end
    end

    -- Position 5 tabs & scroll container dynamically below variant rows so nothing ever overlaps!
    local tabY = vy - 34
    tabButtons.rotation:ClearAllPoints()
    tabButtons.rotation:SetPoint("TOPLEFT", 18, tabY)
    tabButtons.talents:ClearAllPoints()
    tabButtons.talents:SetPoint("LEFT", tabButtons.rotation, "RIGHT", 4, 0)
    tabButtons.gear:ClearAllPoints()
    tabButtons.gear:SetPoint("LEFT", tabButtons.talents, "RIGHT", 4, 0)
    tabButtons.milestones:ClearAllPoints()
    tabButtons.milestones:SetPoint("LEFT", tabButtons.gear, "RIGHT", 4, 0)
    tabButtons.achievements:ClearAllPoints()
    tabButtons.achievements:SetPoint("LEFT", tabButtons.milestones, "RIGHT", 4, 0)

    scrollContainer:ClearAllPoints()
    scrollContainer:SetPoint("TOPLEFT", 18, tabY - 32)
    scrollContainer:SetPoint("BOTTOMRIGHT", -18, 34)

    -- Update Tabs (including Unspent Talent Points badge!)
    local unspentPts = NS.GetUnspentTalentPoints and NS.GetUnspentTalentPoints() or 0
    tabButtons.talents.label:SetText((unspentPts > 0 and classToken == playerClass) and (NS.L("TAB_TALENTS") .. " |cffffd100(" .. unspentPts .. "!)|r") or NS.L("TAB_TALENTS"))
    tabButtons.gear.label:SetText(NS.L("TAB_GEAR"))

    local activeMilestones = NS.GetMilestonesForLevel(classToken, playerLevel)
    local msTitle = (#activeMilestones > 0 and classToken == playerClass)
        and (NS.L("TAB_MILESTONES") .. " |cffffd100(" .. #activeMilestones .. ")|r")
        or NS.L("TAB_MILESTONES")
    tabButtons.milestones.label:SetText(msTitle)

    if NS.GetAchievementCounts then
        local uCnt, tCnt = NS.GetAchievementCounts()
        tabButtons.achievements.label:SetText(string.format("%s (%d/%d)", NS.L("TAB_ACHIEVEMENTS"), uCnt, tCnt))
    end

    for key, tb in pairs(tabButtons) do
        SetPillActive(tb, NS.DB.activeTab == key, COL.gold[1], COL.gold[2], COL.gold[3])
    end
    if crawlerBtn and NS.GetMyCrawlerBadge then
        crawlerBtn.label:SetText(NS.GetMyCrawlerBadge())
        SetPillActive(crawlerBtn, NS.DB.activeTab == "crawlers", COL.gold[1], COL.gold[2], COL.gold[3])
    end

    -- Refresh random DCC quote in footer
    if footerQuoteFS then
        footerQuoteFS:SetText(NS.GetRandomQuote())
    end

    -- Render Scroll Content
    ClearDynamicWidgets()
    local contentW = scrollFrame:GetWidth() - 8
    contentChild:SetWidth(contentW)
    local totalH = 100

    if NS.DB.activeTab == "rotation" then
        totalH = RenderRotationTab(contentChild, variant, contentW)
    elseif NS.DB.activeTab == "talents" then
        totalH = RenderTalentsTab(contentChild, variant, contentW)
    elseif NS.DB.activeTab == "gear" then
        totalH = RenderGearTab(contentChild, classToken, variant, contentW)
    elseif NS.DB.activeTab == "achievements" then
        totalH = RenderAchievementsTab(contentChild, contentW)
    elseif NS.DB.activeTab == "crawlers" then
        totalH = RenderCrawlersTab(contentChild, contentW)
    else
        totalH = RenderMilestonesTab(contentChild, classData, contentW)
    end

    contentChild:SetHeight(math.max(scrollFrame:GetHeight(), totalH))
    scrollFrame:SetVerticalScroll(0)

    RefreshHUD()
end

function NS.BuildUI()
    if mainFrame then return end

    mainFrame = CreateFrame("Frame", "DungeonAnarchistsCookbookFrame", UIParent, "BackdropTemplate")
    mainFrame:SetSize(610, 560)
    RestoreFramePos("main", mainFrame, "CENTER", UIParent, "CENTER", 0, 0)
    mainFrame:SetFrameStrata("HIGH")
    mainFrame:SetBackdrop(TOME_BG)
    mainFrame:SetBackdropColor(COL.bg[1], COL.bg[2], COL.bg[3], COL.bg[4])
    mainFrame:SetMovable(true)
    mainFrame:EnableMouse(true)
    mainFrame:RegisterForDrag("LeftButton")
    mainFrame:SetClampedToScreen(true)
    mainFrame:SetScript("OnDragStart", mainFrame.StartMoving)
    mainFrame:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        SaveFramePos("main", self)
    end)
    tinsert(UISpecialFrames, "DungeonAnarchistsCookbookFrame")

    -- Header Banner Background
    local headerBg = mainFrame:CreateTexture(nil, "BACKGROUND")
    headerBg:SetHeight(56)
    headerBg:SetPoint("TOPLEFT", 6, -6)
    headerBg:SetPoint("TOPRIGHT", -6, -6)
    headerBg:SetColorTexture(COL.headerBg[1], COL.headerBg[2], COL.headerBg[3], 1)

    headerGlow = mainFrame:CreateTexture(nil, "BORDER")
    headerGlow:SetHeight(56)
    headerGlow:SetPoint("TOPLEFT", 6, -6)
    headerGlow:SetPoint("TOPRIGHT", -6, -6)
    headerGlow:SetColorTexture(0.3, 0.15, 0.05, 0.35)

    local headerLine = mainFrame:CreateTexture(nil, "OVERLAY")
    headerLine:SetHeight(1)
    headerLine:SetPoint("TOPLEFT", 6, -62)
    headerLine:SetPoint("TOPRIGHT", -6, -62)
    headerLine:SetColorTexture(COL.gold[1] * 0.7, COL.gold[2] * 0.7, COL.gold[3] * 0.7, 0.9)

    -- Tome Emblem Icon
    local emblemBg = CreateFrame("Frame", nil, mainFrame, "BackdropTemplate")
    emblemBg:SetSize(38, 38)
    emblemBg:SetPoint("TOPLEFT", 16, -15)
    emblemBg:SetBackdrop(FLAT_BG)
    emblemBg:SetBackdropColor(0, 0, 0, 1)
    emblemBg:SetBackdropBorderColor(COL.gold[1], COL.gold[2], COL.gold[3], 1)

    local emblem = emblemBg:CreateTexture(nil, "ARTWORK")
    emblem:SetPoint("TOPLEFT", 1, -1)
    emblem:SetPoint("BOTTOMRIGHT", -1, 1)
    emblem:SetTexture("Interface\\Icons\\INV_Misc_Book_09")
    emblem:SetTexCoord(0.08, 0.92, 0.08, 0.92)

    -- Title & Subtitle
    local titleFS = mainFrame:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    titleFS:SetPoint("TOPLEFT", emblemBg, "TOPRIGHT", 10, -1)
    titleFS:SetText("|cffff8c00DUNGEON ANARCHIST'S COOKBOOK|r")

    mainFrame.subFS = mainFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    mainFrame.subFS:SetPoint("TOPLEFT", titleFS, "BOTTOMLEFT", 0, -3)

    -- Close button & Language toggle (EN / DA)
    local closeBtn = CreatePillButton(mainFrame, "X", 26, 24, function() mainFrame:Hide() end)
    closeBtn:SetPoint("TOPRIGHT", -14, -18)

    langBtn = CreatePillButton(mainFrame, NS.GetLang() == "en" and "EN" or "DA", 34, 24, function()
        local nextLang = (NS.GetLang() == "en") and "da" or "en"
        NS.SetLang(nextLang)
    end)
    langBtn:SetPoint("RIGHT", closeBtn, "LEFT", -6, 0)
    langBtn:SetScript("OnEnter", function(self)
        GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
        GameTooltip:AddLine("Language / Sprog", 1, 0.82, 0)
        GameTooltip:AddLine("Click to switch between English (EN) and Dansk (DA)", 1, 1, 1)
        GameTooltip:Show()
    end)
    langBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)

    -- Crawler # Badge Button (opens System AI Crawler Registry!)
    crawlerBtn = CreatePillButton(mainFrame, NS.GetMyCrawlerBadge and NS.GetMyCrawlerBadge() or "Crawler", 86, 24, function()
        NS.DB.activeTab = (NS.DB.activeTab == "crawlers") and "rotation" or "crawlers"
        NS.RefreshUI()
    end)
    crawlerBtn:SetPoint("RIGHT", langBtn, "LEFT", -6, 0)
    crawlerBtn:SetScript("OnEnter", function(self)
        local myEntry = NS.GetMyCrawlerEntry and NS.GetMyCrawlerEntry()
        GameTooltip:SetOwner(self, "ANCHOR_BOTTOM")
        if myEntry then
            local titleStr = myEntry.title and (" — " .. myEntry.title) or ""
            GameTooltip:AddLine(string.format("Crawler #%d: %s%s", myEntry.num or 3, NS.FormatCrawlerName(myEntry), titleStr), 1, 0.82, 0)
            if myEntry.pet and myEntry.pet ~= "" then
                GameTooltip:AddLine(string.format(NS.L("CRAWLER_COMPANION"), myEntry.pet), 0.4, 0.88, 1)
            end
        end
        GameTooltip:AddLine(string.format(NS.L("CRAWLER_TOTAL"), NS.GetCrawlerCount and NS.GetCrawlerCount() or 0), 0.9, 0.86, 0.78)
        GameTooltip:AddLine(NS.L("CRAWLER_CLICK_TIP"), 0.2, 0.95, 0.5)
        GameTooltip:Show()
    end)
    crawlerBtn:SetScript("OnLeave", function() GameTooltip:Hide() end)

    -- Top Control Row (y = -68)
    modeBtnLev = CreatePillButton(mainFrame, "Leveling", 70, 22, function()
        NS.DB.mode = "leveling"
        NS.DB.variantIndex = 1
        NS.DB.hudSectionIndex = 1
        NS.RefreshUI()
    end)
    modeBtnLev:SetPoint("TOPLEFT", 18, -68)

    modeBtnEnd = CreatePillButton(mainFrame, "Endgame", 70, 22, function()
        NS.DB.mode = "endgame"
        NS.DB.variantIndex = 1
        NS.DB.hudSectionIndex = 1
        NS.RefreshUI()
    end)
    modeBtnEnd:SetPoint("LEFT", modeBtnLev, "RIGHT", 5, 0)

    local prevCls = CreatePillButton(mainFrame, "<", 20, 22, function()
        local cur = NS.DB.viewClass
        local idx = 1
        for i, c in ipairs(NS.ClassOrder) do if c == cur then idx = i break end end
        idx = idx - 1
        if idx < 1 then idx = #NS.ClassOrder end
        NS.DB.viewClass = NS.ClassOrder[idx]
        NS.DB.variantIndex = 1
        NS.DB.hudSectionIndex = 1
        NS.RefreshUI()
    end)
    prevCls:SetPoint("LEFT", modeBtnEnd, "RIGHT", 10, 0)

    classLabel = mainFrame:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
    classLabel:SetPoint("LEFT", prevCls, "RIGHT", 4, 0)
    classLabel:SetWidth(64)
    classLabel:SetJustifyH("CENTER")

    local nextCls = CreatePillButton(mainFrame, ">", 20, 22, function()
        local cur = NS.DB.viewClass
        local idx = 1
        for i, c in ipairs(NS.ClassOrder) do if c == cur then idx = i break end end
        idx = (idx % #NS.ClassOrder) + 1
        NS.DB.viewClass = NS.ClassOrder[idx]
        NS.DB.variantIndex = 1
        NS.DB.hudSectionIndex = 1
        NS.RefreshUI()
    end)
    nextCls:SetPoint("LEFT", classLabel, "RIGHT", 4, 0)

    myClsBtn = CreatePillButton(mainFrame, NS.L("MY_CLASS"), 68, 22, function()
        NS.DB.viewClass = select(1, NS.GetPlayerInfo())
        NS.DB.variantIndex = 1
        NS.DB.hudSectionIndex = 1
        NS.RefreshUI()
    end)
    myClsBtn:SetPoint("LEFT", nextCls, "RIGHT", 6, 0)

    hudToggleBtn = CreatePillButton(mainFrame, "Mini HUD", 72, 22, function()
        NS.ToggleHUD()
    end)
    hudToggleBtn:SetPoint("TOPRIGHT", -18, -68)

    combatToggleBtn = CreatePillButton(mainFrame, NS.L("COMBAT_HUD_OFF"), 104, 22, function()
        NS.DB.hudCombatOnly = not NS.DB.hudCombatOnly
        NS.RefreshUI()
    end)
    combatToggleBtn:SetPoint("RIGHT", hudToggleBtn, "LEFT", -5, 0)

    -- Main Content Tabs (5 sleek tabs with WoW icons!)
    local tabRot = CreatePillButton(mainFrame, "Rotation", 108, 26, function()
        NS.DB.activeTab = "rotation"
        NS.RefreshUI()
    end, "Interface\\Icons\\Ability_DualWield")

    local tabTal = CreatePillButton(mainFrame, "Talents", 116, 26, function()
        NS.DB.activeTab = "talents"
        NS.RefreshUI()
    end, "Interface\\Icons\\INV_Misc_Book_11")

    local tabGear = CreatePillButton(mainFrame, "Gear", 86, 26, function()
        NS.DB.activeTab = "gear"
        NS.RefreshUI()
    end, "Interface\\Icons\\Spell_Fire_Fire")

    local tabMil = CreatePillButton(mainFrame, "Milestones", 122, 26, function()
        NS.DB.activeTab = "milestones"
        NS.RefreshUI()
    end, "Interface\\Icons\\INV_Misc_Map_01")

    local tabAch = CreatePillButton(mainFrame, "AI Ach", 126, 26, function()
        NS.DB.activeTab = "achievements"
        NS.RefreshUI()
    end, "Interface\\Icons\\INV_Crown_01")

    tabButtons = {
        rotation = tabRot,
        talents = tabTal,
        gear = tabGear,
        milestones = tabMil,
        achievements = tabAch,
    }

    -- Recessed Scroll Container
    scrollContainer = CreateFrame("Frame", nil, mainFrame, "BackdropTemplate")
    scrollContainer:SetBackdrop(FLAT_BG)
    scrollContainer:SetBackdropColor(COL.panelBg[1], COL.panelBg[2], COL.panelBg[3], COL.panelBg[4])
    scrollContainer:SetBackdropBorderColor(COL.gold[1] * 0.4, COL.gold[2] * 0.4, COL.gold[3] * 0.4, 0.9)

    scrollFrame = CreateFrame("ScrollFrame", "DungeonAnarchistsCookbookScroll", scrollContainer, "UIPanelScrollFrameTemplate")
    scrollFrame:SetPoint("TOPLEFT", 6, -6)
    scrollFrame:SetPoint("BOTTOMRIGHT", -26, 6)

    contentChild = CreateFrame("Frame", nil, scrollFrame)
    contentChild:SetSize(530, 400)
    scrollFrame:SetScrollChild(contentChild)

    -- Footer with DCC quote, HUD Scale (- / 100% / +), Keybinds toggle & Alert toggle
    footerQuoteFS = mainFrame:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    footerQuoteFS:SetPoint("BOTTOMLEFT", 18, 13)
    footerQuoteFS:SetWidth(235)
    footerQuoteFS:SetJustifyH("LEFT")
    footerQuoteFS:SetTextColor(0.72, 0.65, 0.52)

    alertCheckBtn = CreatePillButton(mainFrame, "AI Alerts: TIL", 96, 19, function(self)
        NS.DB.showAlerts = not NS.DB.showAlerts
        self.label:SetText(NS.DB.showAlerts and "AI Alerts: TIL" or "AI Alerts: FRA")
    end)
    alertCheckBtn:SetPoint("BOTTOMRIGHT", -18, 9)
    alertCheckBtn.label:SetText(NS.DB.showAlerts and "AI Alerts: TIL" or "AI Alerts: FRA")

    kbToggleBtn = CreatePillButton(mainFrame, "Keybinds: TIL", 92, 19, function(self)
        NS.DB.showKeybinds = not NS.DB.showKeybinds
        self.label:SetText(NS.DB.showKeybinds and "Keybinds: TIL" or "Keybinds: FRA")
        if NS.RefreshKeybinds then NS.RefreshKeybinds() end
        RefreshHUD()
    end)
    kbToggleBtn:SetPoint("RIGHT", alertCheckBtn, "LEFT", -6, 0)
    kbToggleBtn.label:SetText((NS.DB and NS.DB.showKeybinds ~= false) and "Keybinds: TIL" or "Keybinds: FRA")

    local scalePlusBtn = CreatePillButton(mainFrame, "+", 20, 19, function()
        NS.SetHUDScale(((NS.DB and NS.DB.hudScale) or 1.0) + 0.1)
    end)
    scalePlusBtn:SetPoint("RIGHT", kbToggleBtn, "LEFT", -6, 0)

    hudScaleLabel = mainFrame:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    hudScaleLabel:SetPoint("RIGHT", scalePlusBtn, "LEFT", -4, 0)
    hudScaleLabel:SetWidth(34)
    hudScaleLabel:SetJustifyH("CENTER")
    hudScaleLabel:SetText(string.format("%d%%", math.floor(((NS.DB and NS.DB.hudScale) or 1.0) * 100 + 0.5)))

    local scaleMinusBtn = CreatePillButton(mainFrame, "-", 20, 19, function()
        NS.SetHUDScale(((NS.DB and NS.DB.hudScale) or 1.0) - 0.1)
    end)
    scaleMinusBtn:SetPoint("RIGHT", hudScaleLabel, "LEFT", -4, 0)

    local scaleHdr = mainFrame:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    scaleHdr:SetPoint("RIGHT", scaleMinusBtn, "LEFT", -4, 0)
    scaleHdr:SetText("HUD:")

    mainFrame:Hide()

    CreateHUD()
    CreateAlertBanner()
    CreateMinimapButton()
    if NS.InitTalentWindowDock then NS.InitTalentWindowDock() end
    NS.RefreshUI()
end

-- ============================================================
-- IN-GAME TALENT WINDOW DOCKED ADVISOR (Hooks Blizzard Talent Frame!)
-- ============================================================
local talentDock, talentDockRows = nil, {}
local talentHighlightGlow = nil

local function HideTalentButtonGlow()
    if talentHighlightGlow then
        talentHighlightGlow:Hide()
    end
end

local function HighlightRecommendedTalentButton(targetName, shouldShow)
    if not shouldShow or not targetName or targetName == "" then
        HideTalentButtonGlow()
        return
    end
    local targetLow = targetName:lower()
    local matchedBtn = nil

    -- 1. Try modern Blizzard Traits Talent UI (ClassTalentFrame / PlayerSpellsFrame / PlayerTalentFrame)
    local containers = {}
    if PlayerSpellsFrame and PlayerSpellsFrame.TalentsFrame and PlayerSpellsFrame.TalentsFrame:IsShown() then
        table.insert(containers, PlayerSpellsFrame.TalentsFrame)
    end
    if ClassTalentFrame and ClassTalentFrame.TalentsTab and ClassTalentFrame.TalentsTab:IsShown() then
        table.insert(containers, ClassTalentFrame.TalentsTab)
    end
    if PlayerTalentFrame and PlayerTalentFrame:IsShown() then
        table.insert(containers, PlayerTalentFrame)
    end

    for _, cont in ipairs(containers) do
        if cont.EnumerateAllTalentButtons then
            pcall(function()
                for btn in cont:EnumerateAllTalentButtons() do
                    if btn and btn:IsShown() then
                        local bName = nil
                        if btn.GetName then
                            -- check nodeInfo / entryID / spellID
                            local nInfo = btn.nodeInfo or (btn.GetNodeInfo and btn:GetNodeInfo())
                            local spellId = btn.GetSpellID and btn:GetSpellID()
                            if not spellId and nInfo and nInfo.activeEntry and C_Traits and C_Traits.GetEntryInfo then
                                local cid = C_ClassTalents and C_ClassTalents.GetActiveConfigID and C_ClassTalents.GetActiveConfigID()
                                if cid then
                                    local eInfo = C_Traits.GetEntryInfo(cid, nInfo.activeEntry.entryID)
                                    if eInfo and eInfo.definitionID then
                                        local dInfo = C_Traits.GetDefinitionInfo(eInfo.definitionID)
                                        bName = dInfo and dInfo.overrideName
                                        spellId = dInfo and dInfo.spellID
                                    end
                                end
                            end
                            if (not bName or bName == "") and spellId then
                                if C_Spell and C_Spell.GetSpellName then
                                    bName = C_Spell.GetSpellName(spellId)
                                elseif GetSpellInfo then
                                    bName = GetSpellInfo(spellId)
                                end
                            end
                            if bName and bName:lower() == targetLow then
                                matchedBtn = btn
                                break
                            end
                        end
                    end
                end
            end)
        end
        if matchedBtn then break end
    end

    -- 2. Classic PlayerTalentFrameTalent1..40 fallback
    if not matchedBtn and PlayerTalentFrame and PlayerTalentFrame:IsShown() and GetTalentInfo then
        pcall(function()
            local tab = PanelTemplates_GetSelectedTab and PanelTemplates_GetSelectedTab(PlayerTalentFrame) or 1
            for i = 1, 40 do
                local btn = _G["PlayerTalentFrameTalent" .. i]
                if btn and btn:IsShown() then
                    local tName = GetTalentInfo(tab, i)
                    if tName and tName:lower() == targetLow then
                        matchedBtn = btn
                        break
                    end
                end
            end
        end)
    end

    if not matchedBtn then
        HideTalentButtonGlow()
        return
    end

    if not talentHighlightGlow then
        talentHighlightGlow = CreateFrame("Frame", "DungeonAnarchistsCookbookTalentGlow", UIParent, "BackdropTemplate")
        talentHighlightGlow:SetFrameStrata("TOOLTIP")
        talentHighlightGlow:SetBackdrop({
            bgFile = "Interface\\Buttons\\WHITE8x8",
            edgeFile = "Interface\\Buttons\\WHITE8x8",
            edgeSize = 2,
        })
        talentHighlightGlow:SetBackdropColor(0.15, 0.95, 0.45, 0.14)
        talentHighlightGlow:SetBackdropBorderColor(0.20, 1.0, 0.48, 1)

        local tag = talentHighlightGlow:CreateFontString(nil, "OVERLAY")
        tag:SetFont(STANDARD_TEXT_FONT, 10, "OUTLINE")
        tag:SetPoint("BOTTOM", talentHighlightGlow, "TOP", 0, 2)
        tag:SetText("|cff2ee58aNEXT|r")
    end

    talentHighlightGlow:SetParent(matchedBtn)
    talentHighlightGlow:ClearAllPoints()
    talentHighlightGlow:SetPoint("TOPLEFT", matchedBtn, "TOPLEFT", -3, 3)
    talentHighlightGlow:SetPoint("BOTTOMRIGHT", matchedBtn, "BOTTOMRIGHT", 3, -3)
    talentHighlightGlow:Show()
end

local function RefreshTalentDock()
    if not talentDock or not talentDock:IsShown() then return end

    for _, r in ipairs(talentDockRows) do
        r:Hide()
        r:SetParent(nil)
    end
    wipe(talentDockRows)

    local variant = NS.GetActiveVariant()
    local tPath = NS.GetActiveTalentPath and NS.GetActiveTalentPath()
    local _, _, playerLevel = NS.GetPlayerInfo()

    talentDock.titleFS:SetText("|cffff8c00" .. NS.L("TALENT_DOCK_TITLE") .. "|r")
    if not tPath or not tPath.steps or #tPath.steps == 0 then
        talentDock.subFS:SetText("|cffaaaaaa" .. (variant and variant.name or "") .. "|r")
        talentDock:SetHeight(64)
        return
    end

    talentDock.subFS:SetText("|cffffc857" .. (variant and variant.name or "") .. "|r\n|cffaaaaaa" .. (tPath.split or "") .. "|r")

    local unspentPts = NS.GetUnspentTalentPoints and NS.GetUnspentTalentPoints() or 0
    local learnedRanks = NS.GetLearnedTalentRanks and NS.GetLearnedTalentRanks() or {}

    local function GetStepTargetRank(rankStr)
        if not rankStr then return nil end
        local hi = rankStr:match("%-(%d+)/") or rankStr:match("^(%d+)/")
        return tonumber(hi)
    end

    local function IsStepComplete(st)
        local info = learnedRanks[(st.name or ""):lower()]
        if not info then return false end
        local targetRank = GetStepTargetRank(st.rank) or info.max or 1
        return info.cur >= targetRank
    end

    -- Build filtered list of remaining (uncompleted) steps, or fall back to level-based
    local effectiveLvl = (unspentPts > 0) and math.max(10, playerLevel - unspentPts + 1) or math.min(60, playerLevel + 1)
    local hasLearnedData = next(learnedRanks) ~= nil
    local upcomingSteps = {}

    if hasLearnedData then
        for _, st in ipairs(tPath.steps) do
            if not IsStepComplete(st) then
                table.insert(upcomingSteps, st)
            end
        end
    end

    if #upcomingSteps == 0 then
        local startIdx = 1
        for i, st in ipairs(tPath.steps) do
            if effectiveLvl <= st.to then
                startIdx = i
                break
            end
        end
        for i = startIdx, #tPath.steps do
            table.insert(upcomingSteps, tPath.steps[i])
        end
    end

    local y = -56
    local maxShow = math.min(#upcomingSteps, 8)
    for i = 1, maxShow do
        local st = upcomingSteps[i]
        local isNow = (i == 1)
        local lvlRange = (st.from == st.to) and ("Lvl " .. st.from) or ("Lvl " .. st.from .. "-" .. st.to)
        local curInfo = learnedRanks[(st.name or ""):lower()]
        local rankDisplay = curInfo and string.format("%d/%d", curInfo.cur, curInfo.max) or st.rank

        local row = CreateFrame("Frame", nil, talentDock, "BackdropTemplate")
        row:SetPoint("TOPLEFT", 10, y)
        row:SetSize(228, isNow and 42 or 26)
        row:SetBackdrop(FLAT_BG)
        table.insert(talentDockRows, row)

        if isNow then
            if unspentPts > 0 then
                row:SetBackdropColor(0.22, 0.15, 0.04, 0.98)
                row:SetBackdropBorderColor(1.0, 0.80, 0.15, 1)
            else
                row:SetBackdropColor(0.06, 0.16, 0.10, 0.98)
                row:SetBackdropBorderColor(0.20, 0.82, 0.45, 0.95)
            end
        else
            row:SetBackdropColor(0.08, 0.07, 0.095, 0.92)
            row:SetBackdropBorderColor(0.24, 0.21, 0.28, 0.9)
        end

        local ic = row:CreateTexture(nil, "ARTWORK")
        ic:SetSize(isNow and 28 or 18, isNow and 28 or 18)
        ic:SetPoint("LEFT", 6, 0)
        ic:SetTexture(GetTalentIconSafe(st.icon, st.name))
        ic:SetTexCoord(0.08, 0.92, 0.08, 0.92)

        if isNow then
            local hdr = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
            hdr:SetPoint("TOPLEFT", ic, "TOPRIGHT", 7, -2)
            if unspentPts > 0 then
                hdr:SetText("|cffffd100" .. string.format(NS.L("TALENT_DOCK_PUT"), unspentPts) .. "|r")
            else
                hdr:SetText("|cff2ee58a" .. string.format(NS.L("TALENT_DOCK_SPENT"), math.min(60, playerLevel + 1)) .. "|r")
            end

            local nm = row:CreateFontString(nil, "OVERLAY", "GameFontNormal")
            nm:SetPoint("TOPLEFT", hdr, "BOTTOMLEFT", 0, -2)
            nm:SetWidth(182)
            nm:SetJustifyH("LEFT")
            nm:SetText("|cffffffff" .. st.name .. "|r |cffffc857(" .. rankDisplay .. ")|r")
        else
            local nm = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            nm:SetPoint("LEFT", ic, "RIGHT", 6, 0)
            nm:SetWidth(148)
            nm:SetJustifyH("LEFT")
            nm:SetText("|cff90caf9" .. lvlRange .. "|r " .. st.name)

            local rk = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
            rk:SetPoint("RIGHT", -6, 0)
            rk:SetText("|cffffc857" .. rankDisplay .. "|r")
        end

        y = y - (isNow and 48 or 29)
    end

    talentDock:SetHeight(math.abs(y) + 10)
    if upcomingSteps[1] then
        HighlightRecommendedTalentButton(upcomingSteps[1].name, unspentPts > 0)
    else
        HideTalentButtonGlow()
    end
end

local function AttachToTalentFrame(blizzFrame)
    if not blizzFrame or blizzFrame._dacHooked then return end
    blizzFrame._dacHooked = true

    if not talentDock then
        talentDock = CreateFrame("Frame", "DungeonAnarchistsCookbookTalentDock", blizzFrame, "BackdropTemplate")
        talentDock:SetSize(248, 280)
        talentDock:SetBackdrop(TOME_BG)
        talentDock:SetBackdropColor(0.06, 0.05, 0.07, 0.96)
        talentDock:SetFrameStrata("HIGH")

        talentDock.titleFS = talentDock:CreateFontString(nil, "OVERLAY", "GameFontNormal")
        talentDock.titleFS:SetPoint("TOPLEFT", 12, -12)

        talentDock.subFS = talentDock:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        talentDock.subFS:SetPoint("TOPLEFT", 12, -28)
        talentDock.subFS:SetWidth(220)
        talentDock.subFS:SetJustifyH("LEFT")

        local closeD = CreatePillButton(talentDock, "x", 18, 18, function() talentDock:Hide() end)
        closeD:SetPoint("TOPRIGHT", -10, -10)
    end

    talentDock:SetParent(blizzFrame)
    talentDock:ClearAllPoints()
    talentDock:SetPoint("TOPLEFT", blizzFrame, "TOPRIGHT", 4, -12)

    blizzFrame:HookScript("OnShow", function()
        talentDock:Show()
        RefreshTalentDock()
    end)
    blizzFrame:HookScript("OnHide", function()
        talentDock:Hide()
        HideTalentButtonGlow()
    end)

    if blizzFrame:IsShown() then
        talentDock:Show()
        RefreshTalentDock()
    end
end

function NS.InitTalentWindowDock()
    local function TryAttach()
        if PlayerTalentFrame then AttachToTalentFrame(PlayerTalentFrame) end
        if ClassTalentFrame then AttachToTalentFrame(ClassTalentFrame) end
        if PlayerSpellsFrame then AttachToTalentFrame(PlayerSpellsFrame) end
    end

    TryAttach()

    local dockWatcher = CreateFrame("Frame")
    pcall(dockWatcher.RegisterEvent, dockWatcher, "ADDON_LOADED")
    pcall(dockWatcher.RegisterEvent, dockWatcher, "PLAYER_LEVEL_UP")
    pcall(dockWatcher.RegisterEvent, dockWatcher, "CHARACTER_POINTS_CHANGED")
    pcall(dockWatcher.RegisterEvent, dockWatcher, "PLAYER_TALENT_UPDATE")
    pcall(dockWatcher.RegisterEvent, dockWatcher, "TRAIT_CONFIG_UPDATED")
    pcall(dockWatcher.RegisterEvent, dockWatcher, "ACTIVE_TALENT_GROUP_CHANGED")
    dockWatcher:SetScript("OnEvent", function(self, event, arg1)
        if event == "ADDON_LOADED" then
            if arg1 == "Blizzard_TalentUI" or arg1 == "Blizzard_ClassTalentUI" or arg1 == "Blizzard_PlayerSpells" then
                C_Timer.After(0.1, TryAttach)
            end
        else
            RefreshTalentDock()
        end
    end)
end

function NS.ToggleMainFrame()
    if not mainFrame then NS.BuildUI() end
    if mainFrame:IsShown() then
        mainFrame:Hide()
    else
        if NS.UnlockAchievement then
            NS.UnlockAchievement("open_cookbook")
        end
        NS.RefreshUI()
        mainFrame:Show()
    end
end

function NS.ToggleHUD()
    if not hudFrame then NS.BuildUI() end
    NS.DB.showHUD = not NS.DB.showHUD
    RefreshHUD()
    if mainFrame and mainFrame:IsShown() then
        NS.RefreshUI()
    end
end

function NS.ResetPositions()
    if NS.DB then NS.DB.positions = {} end
    if mainFrame then
        mainFrame:ClearAllPoints()
        mainFrame:SetPoint("CENTER")
    end
    if hudFrame then
        hudFrame:ClearAllPoints()
        hudFrame:SetPoint("RIGHT", UIParent, "RIGHT", -30, 60)
    end
    if alertFrame then
        alertFrame:ClearAllPoints()
        alertFrame:SetPoint("TOP", UIParent, "TOP", 0, -90)
    end
    if minimapBtn then
        minimapBtn:ClearAllPoints()
        minimapBtn:SetPoint("TOPRIGHT", Minimap or UIParent, "BOTTOMLEFT", -8, 10)
    end
end
