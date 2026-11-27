-- ============================================================================
-- ForevitaProfit - UI/MainFrame.lua
-- Ventana principal movible y redimensionable con tema Negro Obsidiana y
-- Morado Arcano, cierre por ESC (UISpecialFrames) y soporte bilingue EN / ES.
-- ============================================================================

local _, ns = ...

local FRAME_NAME = "ForevitaProfitMainFrame"
local ROW_HEIGHT = 36
local BRACKET_ROW_HEIGHT = 70
local CUSTOM_QUEUE_ROW_HEIGHT = 30

local uiState = {
    selectedItemID = nil,
    routeStatusMsg = nil,
    searchText = "",
    selectedPresetIdx = 1,
}

-- ----------------------------------------------------------------------------
-- Helpers de estilo Negro + Morado
-- ----------------------------------------------------------------------------

local function ApplyDarkBackdrop(frame, bgColor, borderColor)
    if not frame.SetBackdrop then return end
    frame:SetBackdrop({
        bgFile   = "Interface\\Buttons\\WHITE8X8",
        edgeFile = "Interface\\Buttons\\WHITE8X8",
        edgeSize = 1,
        insets   = { left = 1, right = 1, top = 1, bottom = 1 },
    })
    local bg = bgColor or ns.COLOR.BG_MAIN
    local br = borderColor or ns.COLOR.BORDER
    frame:SetBackdropColor(bg[1], bg[2], bg[3], bg[4] or 1)
    frame:SetBackdropBorderColor(br[1], br[2], br[3], br[4] or 1)
end

local function CreateFlatButton(parent, width, height, text, accent)
    local btn = CreateFrame("Button", nil, parent, "BackdropTemplate")
    btn:SetSize(width, height)
    local bg = accent and ns.COLOR.BTN_ACCENT or ns.COLOR.BTN_BASE
    local br = accent and ns.COLOR.BORDER_ACCENT or ns.COLOR.BORDER
    ApplyDarkBackdrop(btn, bg, br)

    local label = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    label:SetPoint("CENTER")
    label:SetText(text or "")
    btn.label = label

    btn._baseBg = bg
    btn._baseBorder = br
    btn._enabled = true
    function btn:SetEnabledVisual(enabled)
        self._enabled = enabled and true or false
        if self._enabled then
            self:Enable()
            self.label:SetAlpha(1.0)
        else
            self:Disable()
            self.label:SetAlpha(0.42)
        end
    end
    btn:SetScript("OnEnter", function(self)
        if not self._enabled then return end
        self:SetBackdropColor(self._baseBg[1] + 0.08, self._baseBg[2] + 0.04, self._baseBg[3] + 0.12, 1)
        self:SetBackdropBorderColor(0.75, 0.45, 0.99, 1)
    end)
    btn:SetScript("OnLeave", function(self)
        self:SetBackdropColor(self._baseBg[1], self._baseBg[2], self._baseBg[3], self._baseBg[4] or 1)
        self:SetBackdropBorderColor(self._baseBorder[1], self._baseBorder[2], self._baseBorder[3], self._baseBorder[4] or 1)
    end)
    return btn
end

local function GetQualityColorPrefix(quality)
    if ITEM_QUALITY_COLORS and ITEM_QUALITY_COLORS[quality] and ITEM_QUALITY_COLORS[quality].hex then
        return ITEM_QUALITY_COLORS[quality].hex
    end
    return "|cffffffff"
end

-- ----------------------------------------------------------------------------
-- Construccion Principal
-- ----------------------------------------------------------------------------

function ns:CreateMainFrame()
    if _G[FRAME_NAME] then
        ns.MainFrame = _G[FRAME_NAME]
        return ns.MainFrame
    end

    local db = ForevitaProfitDB or {}
    local f = CreateFrame("Frame", FRAME_NAME, UIParent, "BackdropTemplate")
    f:SetSize((db.mainFrameSize and db.mainFrameSize.width) or 900, (db.mainFrameSize and db.mainFrameSize.height) or 568)
    f:SetFrameStrata("MEDIUM")
    f:SetClampedToScreen(true)
    f:SetMovable(true)
    f:SetResizable(true)
    if f.SetResizeBounds then
        f:SetResizeBounds(760, 490, 1260, 840)
    elseif f.SetMinResize then
        f:SetMinResize(760, 490)
        f:SetMaxResize(1260, 840)
    end
    f:EnableMouse(true)
    f:RegisterForDrag("LeftButton")
    f:SetScript("OnDragStart", f.StartMoving)
    f:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        local point, _, relPoint, x, y = self:GetPoint()
        if ForevitaProfitDB then
            ForevitaProfitDB.mainFramePos = { point = point, relPoint = relPoint, x = x, y = y }
        end
    end)

    if db.mainFramePos then
        f:SetPoint(db.mainFramePos.point or "CENTER", UIParent, db.mainFramePos.relPoint or "CENTER", db.mainFramePos.x or 0, db.mainFramePos.y or 0)
    else
        f:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
    end

    ApplyDarkBackdrop(f, ns.COLOR.BG_MAIN, ns.COLOR.BORDER)
    tinsert(UISpecialFrames, FRAME_NAME)
    f:Hide()

    -- ========================================================================
    -- HEADER BAR (Negro Carbon + Acento Morado)
    -- ========================================================================
    local header = CreateFrame("Frame", nil, f, "BackdropTemplate")
    header:SetHeight(40)
    header:SetPoint("TOPLEFT", f, "TOPLEFT", 1, -1)
    header:SetPoint("TOPRIGHT", f, "TOPRIGHT", -1, -1)
    ApplyDarkBackdrop(header, ns.COLOR.BG_HEADER, ns.COLOR.BORDER)

    local accentLine = header:CreateTexture(nil, "OVERLAY")
    accentLine:SetHeight(2)
    accentLine:SetPoint("BOTTOMLEFT", header, "BOTTOMLEFT", 0, 0)
    accentLine:SetPoint("BOTTOMRIGHT", header, "BOTTOMRIGHT", 0, 0)
    accentLine:SetColorTexture(0.66, 0.33, 0.97, 0.90)

    local logoIcon = header:CreateTexture(nil, "ARTWORK")
    logoIcon:SetSize(22, 22)
    logoIcon:SetPoint("LEFT", header, "LEFT", 12, 0)
    logoIcon:SetTexture("Interface\\Icons\\INV_Misc_Gem_Amethyst_02")
    logoIcon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

    local title = header:CreateFontString(nil, "OVERLAY", "GameFontNormalLarge")
    title:SetPoint("LEFT", logoIcon, "RIGHT", 8, 0)
    title:SetText("|cffc084fcForevita|r|cffeaeef2Profit|r")

    local subtitle = header:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    subtitle:SetPoint("LEFT", title, "RIGHT", 10, -1)
    f.subtitleText = subtitle

    local closeBtn = CreateFlatButton(header, 24, 24, "|cffe74c3cX|r", false)
    closeBtn:SetPoint("RIGHT", header, "RIGHT", -8, 0)
    closeBtn:SetScript("OnClick", function() f:Hide() end)

    local hudBtn = CreateFlatButton(header, 102, 24, "", true)
    hudBtn:SetPoint("RIGHT", closeBtn, "LEFT", -6, 0)
    hudBtn:SetScript("OnClick", function() ns:ToggleTrackerHUD() end)
    f.hudBtn = hudBtn

    local scanBtn = CreateFlatButton(header, 88, 24, "", false)
    scanBtn:SetPoint("RIGHT", hudBtn, "LEFT", -6, 0)
    scanBtn:SetScript("OnClick", function()
        ns:ScanPlayerProfessions()
        ns:PreloadAllDatabaseItems()
        f:Refresh()
    end)
    f.scanBtn = scanBtn

    local langBtn = CreateFlatButton(header, 56, 24, "EN/ES", false)
    langBtn:SetPoint("RIGHT", scanBtn, "LEFT", -6, 0)
    langBtn:SetScript("OnClick", function()
        ns:ToggleLanguage()
    end)
    f.langBtn = langBtn

    -- ========================================================================
    -- SIDEBAR IZQUIERDA (8 PROFESIONES + LISTA DE COMPRAS)
    -- ========================================================================
    local sidebar = CreateFrame("Frame", nil, f, "BackdropTemplate")
    sidebar:SetWidth(182)
    sidebar:SetPoint("TOPLEFT", header, "BOTTOMLEFT", 6, -6)
    sidebar:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 6, 30)
    ApplyDarkBackdrop(sidebar, ns.COLOR.BG_PANEL, ns.COLOR.BORDER)

    local sideHeader = sidebar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    sideHeader:SetPoint("TOPLEFT", sidebar, "TOPLEFT", 10, -10)
    f.sideHeader = sideHeader

    f.profButtons = {}
    local yOffset = -30
    for _, profKey in ipairs(ns.ProfessionOrder) do
        local prof = ns.ProfessionsData[profKey]
        local btn = CreateFrame("Button", nil, sidebar, "BackdropTemplate")
        btn:SetSize(166, 34)
        btn:SetPoint("TOPLEFT", sidebar, "TOPLEFT", 8, yOffset)
        ApplyDarkBackdrop(btn, ns.COLOR.BG_ROW, ns.COLOR.BORDER)

        local activeBar = btn:CreateTexture(nil, "OVERLAY")
        activeBar:SetWidth(3)
        activeBar:SetPoint("TOPLEFT", btn, "TOPLEFT", 1, -1)
        activeBar:SetPoint("BOTTOMLEFT", btn, "BOTTOMLEFT", 1, 1)
        activeBar:SetColorTexture(0.66, 0.33, 0.97, 1)
        activeBar:Hide()
        btn.activeBar = activeBar

        local icon = btn:CreateTexture(nil, "ARTWORK")
        icon:SetSize(22, 22)
        icon:SetPoint("LEFT", btn, "LEFT", 8, 0)
        icon:SetTexture(prof.icon)
        icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

        local nameTxt = btn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        nameTxt:SetPoint("TOPLEFT", icon, "TOPRIGHT", 7, -1)
        nameTxt:SetJustifyH("LEFT")
        btn.nameTxt = nameTxt

        local rankTxt = btn:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
        rankTxt:SetPoint("TOPLEFT", nameTxt, "BOTTOMLEFT", 0, -1)
        rankTxt:SetJustifyH("LEFT")
        btn.rankTxt = rankTxt

        btn.profKey = profKey
        btn:SetScript("OnClick", function()
            ForevitaProfitDB.selectedProfession = profKey
            if ForevitaProfitDB.viewMode == "CUSTOM" then
                ForevitaProfitDB.viewMode = "MATERIALS"
            end
            uiState.selectedItemID = nil
            f:Refresh()
        end)

        f.profButtons[profKey] = btn
        yOffset = yOffset - 38
    end

    local customHeader = sidebar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    customHeader:SetPoint("TOPLEFT", sidebar, "TOPLEFT", 10, yOffset - 8)
    f.customHeader = customHeader

    local customModeBtn = CreateFrame("Button", nil, sidebar, "BackdropTemplate")
    customModeBtn:SetSize(166, 38)
    customModeBtn:SetPoint("TOPLEFT", sidebar, "TOPLEFT", 8, yOffset - 26)
    ApplyDarkBackdrop(customModeBtn, ns.COLOR.BG_ROW, ns.COLOR.BORDER)

    local cActiveBar = customModeBtn:CreateTexture(nil, "OVERLAY")
    cActiveBar:SetWidth(3)
    cActiveBar:SetPoint("TOPLEFT", customModeBtn, "TOPLEFT", 1, -1)
    cActiveBar:SetPoint("BOTTOMLEFT", customModeBtn, "BOTTOMLEFT", 1, 1)
    cActiveBar:SetColorTexture(0.94, 0.73, 0.04, 1)
    cActiveBar:Hide()
    customModeBtn.activeBar = cActiveBar

    local cIcon = customModeBtn:CreateTexture(nil, "ARTWORK")
    cIcon:SetSize(22, 22)
    cIcon:SetPoint("LEFT", customModeBtn, "LEFT", 8, 0)
    cIcon:SetTexture("Interface\\Icons\\INV_Scroll_03")
    cIcon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

    local cLabel = customModeBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    cLabel:SetPoint("TOPLEFT", cIcon, "TOPRIGHT", 7, -1)
    customModeBtn.labelTxt = cLabel

    local cSub = customModeBtn:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    cSub:SetPoint("TOPLEFT", cLabel, "BOTTOMLEFT", 0, -1)
    customModeBtn.subTxt = cSub

    customModeBtn:SetScript("OnClick", function()
        ForevitaProfitDB.viewMode = "CUSTOM"
        uiState.selectedItemID = nil
        f:Refresh()
    end)
    f.customModeBtn = customModeBtn

    -- ========================================================================
    -- PANEL DERECHO: RUTAS DE FARMEO, VENDEDOR Y ADDONS EXTERNOS
    -- ========================================================================
    local detailPanel = CreateFrame("Frame", nil, f, "BackdropTemplate")
    detailPanel:SetWidth(280)
    detailPanel:SetPoint("TOPRIGHT", header, "BOTTOMRIGHT", -6, -6)
    detailPanel:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -6, 30)
    ApplyDarkBackdrop(detailPanel, ns.COLOR.BG_PANEL, ns.COLOR.BORDER)
    f.detailPanel = detailPanel

    local detailTitle = detailPanel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    detailTitle:SetPoint("TOPLEFT", detailPanel, "TOPLEFT", 10, -10)
    f.detailTitle = detailTitle

    local dIcon = detailPanel:CreateTexture(nil, "ARTWORK")
    dIcon:SetSize(32, 32)
    dIcon:SetPoint("TOPLEFT", detailPanel, "TOPLEFT", 10, -30)
    dIcon:SetTexture("Interface\\Icons\\INV_Misc_QuestionMark")
    dIcon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
    detailPanel.icon = dIcon

    local dName = detailPanel:CreateFontString(nil, "OVERLAY", "GameFontNormal")
    dName:SetPoint("TOPLEFT", dIcon, "TOPRIGHT", 8, 0)
    dName:SetPoint("RIGHT", detailPanel, "RIGHT", -10, 0)
    dName:SetJustifyH("LEFT")
    detailPanel.itemName = dName

    local dCounts = detailPanel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    dCounts:SetPoint("TOPLEFT", dName, "BOTTOMLEFT", 0, -3)
    dCounts:SetJustifyH("LEFT")
    detailPanel.counts = dCounts

    local dAHInfo = detailPanel:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    dAHInfo:SetPoint("TOPLEFT", dIcon, "BOTTOMLEFT", 0, -10)
    dAHInfo:SetPoint("RIGHT", detailPanel, "RIGHT", -10, 0)
    dAHInfo:SetJustifyH("LEFT")
    detailPanel.ahInfo = dAHInfo

    local dBody = CreateFrame("Frame", nil, detailPanel, "BackdropTemplate")
    dBody:SetPoint("TOPLEFT", dAHInfo, "BOTTOMLEFT", 0, -8)
    dBody:SetPoint("BOTTOMRIGHT", detailPanel, "BOTTOMRIGHT", -10, 74)
    ApplyDarkBackdrop(dBody, { 0.02, 0.02, 0.03, 0.95 }, ns.COLOR.BORDER)

    local dText = dBody:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    dText:SetPoint("TOPLEFT", dBody, "TOPLEFT", 8, -8)
    dText:SetPoint("BOTTOMRIGHT", dBody, "BOTTOMRIGHT", -8, 8)
    dText:SetJustifyH("LEFT")
    dText:SetJustifyV("TOP")
    dText:SetWordWrap(true)
    detailPanel.bodyText = dText

    local mapRouteBtn = CreateFlatButton(detailPanel, 260, 28, "", true)
    mapRouteBtn:SetPoint("BOTTOMLEFT", detailPanel, "BOTTOMLEFT", 10, 38)
    mapRouteBtn:SetScript("OnClick", function()
        if not uiState.selectedItemID then return end
        local _, statusMsg = ns:ActivateRouteOnMap(uiState.selectedItemID, 1)
        uiState.routeStatusMsg = statusMsg
        f:RefreshDetailPanel()
    end)
    detailPanel.mapRouteBtn = mapRouteBtn

    local pinHudBtn = CreateFlatButton(detailPanel, 260, 24, "", false)
    pinHudBtn:SetPoint("BOTTOMLEFT", detailPanel, "BOTTOMLEFT", 10, 10)
    pinHudBtn:SetScript("OnClick", function()
        if not uiState.selectedItemID then return end
        local need = detailPanel._selectedNeed or 1
        local src = detailPanel._selectedSource or ns:T("SRC_MANUAL")
        ns:ToggleHudItem(uiState.selectedItemID, need, src)
        f:RefreshDetailPanel()
    end)
    detailPanel.pinHudBtn = pinHudBtn

    -- ========================================================================
    -- PANEL CENTRAL: TOOLBAR + LISTA PRINCIPAL
    -- ========================================================================
    local centerPanel = CreateFrame("Frame", nil, f, "BackdropTemplate")
    centerPanel:SetPoint("TOPLEFT", sidebar, "TOPRIGHT", 6, 0)
    centerPanel:SetPoint("BOTTOMRIGHT", detailPanel, "BOTTOMLEFT", -6, 0)
    ApplyDarkBackdrop(centerPanel, ns.COLOR.BG_PANEL, ns.COLOR.BORDER)
    f.centerPanel = centerPanel

    local toolbar = CreateFrame("Frame", nil, centerPanel, "BackdropTemplate")
    toolbar:SetHeight(64)
    toolbar:SetPoint("TOPLEFT", centerPanel, "TOPLEFT", 6, -6)
    toolbar:SetPoint("TOPRIGHT", centerPanel, "TOPRIGHT", -6, -6)
    ApplyDarkBackdrop(toolbar, { 0.03, 0.03, 0.05, 0.96 }, ns.COLOR.BORDER)
    f.toolbar = toolbar

    local skillModeBtn = CreateFlatButton(toolbar, 185, 24, "", true)
    skillModeBtn:SetPoint("TOPLEFT", toolbar, "TOPLEFT", 8, -6)
    skillModeBtn:SetScript("OnClick", function()
        ForevitaProfitDB.useCurrentSkill = not ForevitaProfitDB.useCurrentSkill
        f:Refresh()
    end)
    f.skillModeBtn = skillModeBtn

    local tabMatsBtn = CreateFlatButton(toolbar, 96, 24, "", false)
    tabMatsBtn:SetPoint("LEFT", skillModeBtn, "RIGHT", 6, 0)
    tabMatsBtn:SetScript("OnClick", function()
        ForevitaProfitDB.viewMode = "MATERIALS"
        f:Refresh()
    end)
    f.tabMatsBtn = tabMatsBtn

    local tabBracketsBtn = CreateFlatButton(toolbar, 96, 24, "", false)
    tabBracketsBtn:SetPoint("LEFT", tabMatsBtn, "RIGHT", 4, 0)
    tabBracketsBtn:SetScript("OnClick", function()
        ForevitaProfitDB.viewMode = "BRACKETS"
        f:Refresh()
    end)
    f.tabBracketsBtn = tabBracketsBtn

    local onlyMissingBtn = CreateFlatButton(toolbar, 118, 22, "", false)
    onlyMissingBtn:SetPoint("BOTTOMLEFT", toolbar, "BOTTOMLEFT", 8, 6)
    onlyMissingBtn:SetScript("OnClick", function()
        ForevitaProfitDB.onlyMissing = not ForevitaProfitDB.onlyMissing
        f:Refresh()
    end)
    f.onlyMissingBtn = onlyMissingBtn

    local syncHudBtn = CreateFlatButton(toolbar, 150, 22, "", true)
    syncHudBtn:SetPoint("LEFT", onlyMissingBtn, "RIGHT", 6, 0)
    syncHudBtn:SetScript("OnClick", function()
        if f._lastMaterials then
            local srcLabel = (ForevitaProfitDB.viewMode == "CUSTOM") and ns:T("SRC_SHOPPING")
                or ns:GetProfessionDisplayName(ns.ProfessionsData[ForevitaProfitDB.selectedProfession])
            local n = ns:SyncMissingToHud(f._lastMaterials, srcLabel)
            ns:Print(ns:T("MSG_SYNCED_HUD", n))
        end
    end)
    f.syncHudBtn = syncHudBtn

    local searchBox = CreateFrame("EditBox", nil, toolbar, "BackdropTemplate")
    searchBox:SetSize(112, 22)
    searchBox:SetPoint("RIGHT", toolbar, "RIGHT", -8, -14)
    searchBox:SetAutoFocus(false)
    searchBox:SetFontObject("GameFontHighlightSmall")
    searchBox:SetTextInsets(6, 6, 2, 2)
    ApplyDarkBackdrop(searchBox, { 0.02, 0.02, 0.03, 1 }, ns.COLOR.BORDER)
    searchBox:SetScript("OnTextChanged", function(self)
        uiState.searchText = string.lower(self:GetText() or "")
        f:RefreshListOnly()
    end)
    searchBox:SetScript("OnEscapePressed", function(self) self:ClearFocus() end)
    f.searchBox = searchBox

    local searchHint = searchBox:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    searchHint:SetPoint("LEFT", searchBox, "LEFT", 6, 0)
    f.searchHint = searchHint
    searchBox:SetScript("OnEditFocusGained", function() searchHint:Hide() end)
    searchBox:SetScript("OnEditFocusLost", function(self)
        if (self:GetText() or "") == "" then searchHint:Show() end
    end)

    -- ========================================================================
    -- CONTROLES DE LISTA DE COMPRAS / CRAFTEO PERSONALIZADO
    -- ========================================================================
    local customControls = CreateFrame("Frame", nil, centerPanel, "BackdropTemplate")
    customControls:SetHeight(168)
    customControls:SetPoint("TOPLEFT", toolbar, "BOTTOMLEFT", 0, -6)
    customControls:SetPoint("TOPRIGHT", toolbar, "BOTTOMRIGHT", 0, -6)
    ApplyDarkBackdrop(customControls, { 0.04, 0.04, 0.06, 0.96 }, ns.COLOR.BORDER)
    customControls:Hide()
    f.customControls = customControls

    local ccTitle = customControls:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    ccTitle:SetPoint("TOPLEFT", customControls, "TOPLEFT", 8, -7)
    f.ccTitle = ccTitle

    local presetBtn = CreateFlatButton(customControls, 220, 24, ns.CustomCraftables[1].name, false)
    presetBtn:SetPoint("TOPLEFT", customControls, "TOPLEFT", 8, -24)

    local presetMenu = CreateFrame("Frame", nil, customControls, "BackdropTemplate")
    presetMenu:SetSize(250, #ns.CustomCraftables * 20 + 10)
    presetMenu:SetPoint("TOPLEFT", presetBtn, "BOTTOMLEFT", 0, -2)
    presetMenu:SetFrameStrata("DIALOG")
    ApplyDarkBackdrop(presetMenu, { 0.03, 0.03, 0.05, 0.98 }, ns.COLOR.BORDER_ACCENT)
    presetMenu:Hide()
    f.presetOptionTexts = {}

    for idx, craft in ipairs(ns.CustomCraftables) do
        local opt = CreateFrame("Button", nil, presetMenu)
        opt:SetSize(238, 20)
        opt:SetPoint("TOPLEFT", presetMenu, "TOPLEFT", 6, -5 - (idx - 1) * 20)
        local txt = opt:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        txt:SetPoint("LEFT", opt, "LEFT", 4, 0)
        f.presetOptionTexts[idx] = { fs = txt, craft = craft }
        opt:SetScript("OnEnter", function() txt:SetTextColor(0.75, 0.52, 0.99) end)
        opt:SetScript("OnLeave", function() txt:SetTextColor(1, 1, 1) end)
        opt:SetScript("OnClick", function()
            uiState.selectedPresetIdx = idx
            presetBtn.label:SetText(craft.name)
            presetMenu:Hide()
        end)
    end

    presetBtn:SetScript("OnClick", function()
        if presetMenu:IsShown() then presetMenu:Hide() else presetMenu:Show() end
    end)
    f:HookScript("OnHide", function() presetMenu:Hide() end)
    f.presetMenu = presetMenu

    local qtyBox = CreateFrame("EditBox", nil, customControls, "BackdropTemplate")
    qtyBox:SetSize(46, 24)
    qtyBox:SetPoint("LEFT", presetBtn, "RIGHT", 6, 0)
    qtyBox:SetNumeric(true)
    qtyBox:SetAutoFocus(false)
    qtyBox:SetJustifyH("CENTER")
    qtyBox:SetFontObject("GameFontHighlightSmall")
    qtyBox:SetText("20")
    ApplyDarkBackdrop(qtyBox, { 0.02, 0.02, 0.03, 1 }, ns.COLOR.BORDER)

    local addPresetBtn = CreateFlatButton(customControls, 86, 24, "", true)
    addPresetBtn:SetPoint("LEFT", qtyBox, "RIGHT", 6, 0)
    addPresetBtn:SetScript("OnClick", function()
        local craft = ns.CustomCraftables[uiState.selectedPresetIdx or 1]
        if craft then
            local q = tonumber(qtyBox:GetText()) or 1
            ns:AddCustomCraft(craft.itemID, craft.name, q, craft.reagents)
        end
    end)
    f.addPresetBtn = addPresetBtn

    local rawIdBox = CreateFrame("EditBox", nil, customControls, "BackdropTemplate")
    rawIdBox:SetSize(74, 22)
    rawIdBox:SetPoint("TOPLEFT", presetBtn, "BOTTOMLEFT", 0, -6)
    rawIdBox:SetNumeric(true)
    rawIdBox:SetAutoFocus(false)
    rawIdBox:SetFontObject("GameFontHighlightSmall")
    rawIdBox:SetTextInsets(6, 4, 2, 2)
    ApplyDarkBackdrop(rawIdBox, { 0.02, 0.02, 0.03, 1 }, ns.COLOR.BORDER)

    local rawHint = rawIdBox:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    rawHint:SetPoint("LEFT", rawIdBox, "LEFT", 6, 0)
    f.rawHint = rawHint
    rawIdBox:SetScript("OnEditFocusGained", function() rawHint:Hide() end)
    rawIdBox:SetScript("OnEditFocusLost", function(self) if (self:GetText() or "") == "" then rawHint:Show() end end)

    local rawQtyBox = CreateFrame("EditBox", nil, customControls, "BackdropTemplate")
    rawQtyBox:SetSize(42, 22)
    rawQtyBox:SetPoint("LEFT", rawIdBox, "RIGHT", 4, 0)
    rawQtyBox:SetNumeric(true)
    rawQtyBox:SetAutoFocus(false)
    rawQtyBox:SetJustifyH("CENTER")
    rawQtyBox:SetFontObject("GameFontHighlightSmall")
    rawQtyBox:SetText("10")
    ApplyDarkBackdrop(rawQtyBox, { 0.02, 0.02, 0.03, 1 }, ns.COLOR.BORDER)

    local addRawBtn = CreateFlatButton(customControls, 94, 22, "", false)
    addRawBtn:SetPoint("LEFT", rawQtyBox, "RIGHT", 4, 0)
    addRawBtn:SetScript("OnClick", function()
        local id = tonumber(rawIdBox:GetText())
        local q = tonumber(rawQtyBox:GetText()) or 1
        if id and id > 0 then
            local meta = ns:GetItemMeta(id)
            ns:AddCustomCraft(id, meta.name, q, nil)
            rawIdBox:SetText("")
            rawHint:Show()
        end
    end)
    f.addRawBtn = addRawBtn

    local expandBtn = CreateFlatButton(customControls, 144, 22, "", false)
    expandBtn:SetPoint("LEFT", addRawBtn, "RIGHT", 8, 0)
    expandBtn:SetScript("OnClick", function()
        ForevitaProfitDB.expandIntermediates = not ForevitaProfitDB.expandIntermediates
        f:Refresh()
    end)
    f.expandBtn = expandBtn

    local queueScroll = CreateFrame("ScrollFrame", "FPCustomQueueScroll", customControls, "UIPanelScrollFrameTemplate")
    queueScroll:SetPoint("TOPLEFT", rawIdBox, "BOTTOMLEFT", 0, -6)
    queueScroll:SetPoint("BOTTOMRIGHT", customControls, "BOTTOMRIGHT", -24, 6)
    local queueContent = CreateFrame("Frame", nil, queueScroll)
    queueContent:SetSize(380, 80)
    queueScroll:SetScrollChild(queueContent)
    f.queueContent = queueContent
    f.queueRows = {}

    local clearQueueBtn = CreateFlatButton(customControls, 66, 20, "", false)
    clearQueueBtn:SetPoint("TOPRIGHT", customControls, "TOPRIGHT", -8, -5)
    clearQueueBtn:SetScript("OnClick", function() ns:ClearCustomQueue() end)
    f.clearQueueBtn = clearQueueBtn

    -- ========================================================================
    -- SCROLLFRAME PRINCIPAL
    -- ========================================================================
    local listContainer = CreateFrame("Frame", nil, centerPanel, "BackdropTemplate")
    listContainer:SetPoint("TOPLEFT", toolbar, "BOTTOMLEFT", 0, -6)
    listContainer:SetPoint("BOTTOMRIGHT", centerPanel, "BOTTOMRIGHT", -6, 6)
    ApplyDarkBackdrop(listContainer, { 0.02, 0.02, 0.03, 0.94 }, ns.COLOR.BORDER)
    f.listContainer = listContainer

    local scrollFrame = CreateFrame("ScrollFrame", "FPMainListScroll", listContainer, "UIPanelScrollFrameTemplate")
    scrollFrame:SetPoint("TOPLEFT", listContainer, "TOPLEFT", 4, -4)
    scrollFrame:SetPoint("BOTTOMRIGHT", listContainer, "BOTTOMRIGHT", -24, 4)
    f.scrollFrame = scrollFrame

    local scrollContent = CreateFrame("Frame", nil, scrollFrame)
    scrollContent:SetSize(400, 300)
    scrollFrame:SetScrollChild(scrollContent)
    f.scrollContent = scrollContent

    f.materialRows = {}
    f.bracketRows = {}

    local emptyText = listContainer:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
    emptyText:SetPoint("CENTER", listContainer, "CENTER", 0, 0)
    emptyText:SetWordWrap(true)
    emptyText:SetWidth(330)
    emptyText:Hide()
    f.emptyText = emptyText

    -- ========================================================================
    -- FOOTER + GRIP DE REDIMENSIONADO
    -- ========================================================================
    local footer = CreateFrame("Frame", nil, f, "BackdropTemplate")
    footer:SetHeight(24)
    footer:SetPoint("BOTTOMLEFT", f, "BOTTOMLEFT", 6, 4)
    footer:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -6, 4)
    ApplyDarkBackdrop(footer, ns.COLOR.BG_HEADER, ns.COLOR.BORDER)

    local footerLeft = footer:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    footerLeft:SetPoint("LEFT", footer, "LEFT", 8, 0)
    f.footerLeft = footerLeft

    local footerRight = footer:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    footerRight:SetPoint("RIGHT", footer, "RIGHT", -24, 0)
    f.footerRight = footerRight

    local resizeGrip = CreateFrame("Button", nil, f)
    resizeGrip:SetSize(16, 16)
    resizeGrip:SetPoint("BOTTOMRIGHT", f, "BOTTOMRIGHT", -2, 2)
    resizeGrip:SetNormalTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Up")
    resizeGrip:SetHighlightTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Highlight")
    resizeGrip:SetPushedTexture("Interface\\ChatFrame\\UI-ChatIM-SizeGrabber-Down")
    resizeGrip:SetScript("OnMouseDown", function() f:StartSizing("BOTTOMRIGHT") end)
    resizeGrip:SetScript("OnMouseUp", function()
        f:StopMovingOrSizing()
        if ForevitaProfitDB then
            ForevitaProfitDB.mainFrameSize = {
                width = math.floor(f:GetWidth()),
                height = math.floor(f:GetHeight()),
            }
        end
        f:RefreshLayoutWidths()
    end)

    -- ------------------------------------------------------------------------
    -- Pools de filas reutilizables
    -- ------------------------------------------------------------------------

    local function AcquireMaterialRow(index)
        local row = f.materialRows[index]
        if row then return row end

        row = CreateFrame("Button", nil, scrollContent, "BackdropTemplate")
        row:SetHeight(ROW_HEIGHT)
        ApplyDarkBackdrop(row, ns.COLOR.BG_ROW, ns.COLOR.BORDER)

        local icon = row:CreateTexture(nil, "ARTWORK")
        icon:SetSize(24, 24)
        icon:SetPoint("LEFT", row, "LEFT", 6, 0)
        icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        row.icon = icon

        local nameTxt = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        nameTxt:SetPoint("TOPLEFT", icon, "TOPRIGHT", 8, -1)
        nameTxt:SetJustifyH("LEFT")
        row.nameTxt = nameTxt

        local subTxt = row:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
        subTxt:SetPoint("TOPLEFT", nameTxt, "BOTTOMLEFT", 0, -1)
        subTxt:SetJustifyH("LEFT")
        row.subTxt = subTxt

        local hudToggle = CreateFlatButton(row, 44, 22, "+HUD", false)
        hudToggle:SetPoint("RIGHT", row, "RIGHT", -6, 0)
        row.hudToggle = hudToggle

        local countTxt = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        countTxt:SetPoint("RIGHT", hudToggle, "LEFT", -8, 0)
        countTxt:SetJustifyH("RIGHT")
        row.countTxt = countTxt

        row:SetScript("OnEnter", function(self)
            self:SetBackdropBorderColor(0.66, 0.33, 0.97, 0.95)
            if self._mat then
                GameTooltip:SetOwner(self, "ANCHOR_RIGHT")
                if self._mat.itemID then
                    if GameTooltip.SetItemByID then
                        GameTooltip:SetItemByID(self._mat.itemID)
                    elseif self._mat.link then
                        GameTooltip:SetHyperlink(self._mat.link)
                    else
                        GameTooltip:SetHyperlink("item:" .. tostring(self._mat.itemID))
                    end
                end
                GameTooltip:AddLine(" ")
                GameTooltip:AddLine(ns:T("TOOLTIP_CLICK_DETAILS"), 0.75, 0.52, 0.99)
                GameTooltip:Show()
            end
        end)
        row:SetScript("OnLeave", function(self)
            if uiState.selectedItemID == (self._mat and self._mat.itemID) then
                self:SetBackdropBorderColor(0.66, 0.33, 0.97, 1)
            else
                self:SetBackdropBorderColor(ns.COLOR.BORDER[1], ns.COLOR.BORDER[2], ns.COLOR.BORDER[3], 1)
            end
            GameTooltip:Hide()
        end)
        row:SetScript("OnClick", function(self)
            if self._mat then
                uiState.selectedItemID = self._mat.itemID
                uiState.routeStatusMsg = nil
                f:RefreshListVisualSelection()
                f:RefreshDetailPanel()
            end
        end)

        f.materialRows[index] = row
        return row
    end

    local function AcquireBracketRow(index)
        local row = f.bracketRows[index]
        if row then return row end

        row = CreateFrame("Frame", nil, scrollContent, "BackdropTemplate")
        row:SetHeight(BRACKET_ROW_HEIGHT)
        ApplyDarkBackdrop(row, ns.COLOR.BG_ROW, ns.COLOR.BORDER)

        local badge = row:CreateFontString(nil, "OVERLAY", "GameFontNormalSmall")
        badge:SetPoint("TOPLEFT", row, "TOPLEFT", 8, -7)
        row.badge = badge

        local titleTxt = row:CreateFontString(nil, "OVERLAY", "GameFontHighlight")
        titleTxt:SetPoint("LEFT", badge, "RIGHT", 8, 0)
        titleTxt:SetJustifyH("LEFT")
        row.titleTxt = titleTxt

        local sourceTxt = row:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
        sourceTxt:SetPoint("TOPRIGHT", row, "TOPRIGHT", -8, -8)
        row.sourceTxt = sourceTxt

        local matsTxt = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        matsTxt:SetPoint("TOPLEFT", badge, "BOTTOMLEFT", 0, -5)
        matsTxt:SetPoint("RIGHT", row, "RIGHT", -8, 0)
        matsTxt:SetJustifyH("LEFT")
        row.matsTxt = matsTxt

        local noteTxt = row:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
        noteTxt:SetPoint("TOPLEFT", matsTxt, "BOTTOMLEFT", 0, -4)
        noteTxt:SetPoint("RIGHT", row, "RIGHT", -8, 0)
        noteTxt:SetJustifyH("LEFT")
        row.noteTxt = noteTxt

        f.bracketRows[index] = row
        return row
    end

    local function AcquireQueueRow(index)
        local row = f.queueRows[index]
        if row then return row end

        row = CreateFrame("Frame", nil, queueContent, "BackdropTemplate")
        row:SetHeight(CUSTOM_QUEUE_ROW_HEIGHT)
        ApplyDarkBackdrop(row, ns.COLOR.BG_ROW_ALT, ns.COLOR.BORDER)

        local txt = row:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        txt:SetPoint("LEFT", row, "LEFT", 6, 0)
        txt:SetJustifyH("LEFT")
        row.txt = txt

        local delBtn = CreateFlatButton(row, 20, 20, "x", false)
        delBtn:SetPoint("RIGHT", row, "RIGHT", -4, 0)
        row.delBtn = delBtn

        local plusBtn = CreateFlatButton(row, 20, 20, "+", false)
        plusBtn:SetPoint("RIGHT", delBtn, "LEFT", -3, 0)
        row.plusBtn = plusBtn

        local minusBtn = CreateFlatButton(row, 20, 20, "-", false)
        minusBtn:SetPoint("RIGHT", plusBtn, "LEFT", -3, 0)
        row.minusBtn = minusBtn

        f.queueRows[index] = row
        return row
    end

    -- ------------------------------------------------------------------------
    -- Metodos de refresco
    -- ------------------------------------------------------------------------

    function f:ApplyLocaleTexts()
        local lang = ns:GetActiveLocale()
        f.langBtn.label:SetText(lang == "es" and "|cffc084fcES|r / EN" or "|cffc084fcEN|r / ES")
        f.hudBtn.label:SetText(ns:T("BTN_TRACKER_HUD"))
        f.scanBtn.label:SetText(ns:T("BTN_RESCAN"))
        f.sideHeader:SetText("|cff8e99a4" .. ns:T("SIDEBAR_PROFESSIONS") .. "|r")
        f.customHeader:SetText("|cff8e99a4" .. ns:T("SIDEBAR_CUSTOM") .. "|r")
        f.customModeBtn.labelTxt:SetText("|cfff0b90b" .. ns:T("CUSTOM_LIST_TITLE") .. "|r")
        f.detailTitle:SetText("|cff8e99a4" .. ns:T("DETAIL_HEADER") .. "|r")
        f.detailPanel.mapRouteBtn.label:SetText(ns:T("BTN_ACTIVATE_ROUTE"))
        f.syncHudBtn.label:SetText(ns:T("BTN_SYNC_HUD"))
        f.searchHint:SetText(ns:T("SEARCH_HINT"))
        f.ccTitle:SetText("|cffc084fc" .. ns:T("CUSTOM_ADD_HEADER") .. "|r")
        f.addPresetBtn.label:SetText(ns:T("BTN_ADD"))
        f.rawHint:SetText(ns:T("ITEM_ID_HINT"))
        f.addRawBtn.label:SetText(ns:T("BTN_ADD_ITEM"))
        f.clearQueueBtn.label:SetText(ns:T("BTN_CLEAR"))

        for _, opt in ipairs(f.presetOptionTexts or {}) do
            opt.fs:SetText(opt.craft.name .. " |cff8e99a4(" .. ns:Loc(opt.craft.category) .. ")|r")
        end
    end

    function f:RefreshLayoutWidths()
        local w = math.max(300, scrollFrame:GetWidth() - 6)
        scrollContent:SetWidth(w)
        for _, r in ipairs(f.materialRows) do r:SetWidth(w) end
        for _, r in ipairs(f.bracketRows) do r:SetWidth(w) end

        local qw = math.max(260, queueScroll:GetWidth() - 6)
        queueContent:SetWidth(qw)
        for _, r in ipairs(f.queueRows) do r:SetWidth(qw) end
    end

    function f:RefreshListVisualSelection()
        for _, r in ipairs(f.materialRows) do
            if r:IsShown() and r._mat then
                if r._mat.itemID == uiState.selectedItemID then
                    r:SetBackdropColor(ns.COLOR.BG_SELECTED[1], ns.COLOR.BG_SELECTED[2], ns.COLOR.BG_SELECTED[3], 0.95)
                    r:SetBackdropBorderColor(0.66, 0.33, 0.97, 1)
                else
                    local bg = (r._index % 2 == 0) and ns.COLOR.BG_ROW_ALT or ns.COLOR.BG_ROW
                    r:SetBackdropColor(bg[1], bg[2], bg[3], bg[4])
                    r:SetBackdropBorderColor(ns.COLOR.BORDER[1], ns.COLOR.BORDER[2], ns.COLOR.BORDER[3], 1)
                end
            end
        end
    end

    function f:RefreshDetailPanel()
        local id = uiState.selectedItemID
        local mat = nil
        for _, m in ipairs(f._lastMaterials or {}) do
            if m.itemID == id then
                mat = m
                break
            end
        end

        if not mat then
            detailPanel.icon:SetTexture("Interface\\Icons\\INV_Misc_QuestionMark")
            detailPanel.itemName:SetText("|cff8e99a4" .. ns:T("DETAIL_SELECT_PROMPT") .. "|r")
            detailPanel.counts:SetText("")
            detailPanel.ahInfo:SetText("")
            detailPanel.bodyText:SetText(ns:T("DETAIL_EMPTY_BODY"))
            detailPanel.mapRouteBtn:SetEnabledVisual(false)
            detailPanel.pinHudBtn:SetEnabledVisual(false)
            detailPanel.pinHudBtn.label:SetText(ns:T("BTN_TRACK_HUD"))
            return
        end

        detailPanel.mapRouteBtn:SetEnabledVisual(true)
        detailPanel.pinHudBtn:SetEnabledVisual(true)
        detailPanel._selectedNeed = mat.need
        detailPanel._selectedSource = (ForevitaProfitDB.viewMode == "CUSTOM") and ns:T("SRC_SHOPPING")
            or ns:GetProfessionDisplayName(ns.ProfessionsData[ForevitaProfitDB.selectedProfession])

        detailPanel.icon:SetTexture(mat.icon)
        local qPrefix = GetQualityColorPrefix(mat.quality)
        detailPanel.itemName:SetText(qPrefix .. mat.name .. "|r")

        if mat.missing > 0 then
            detailPanel.counts:SetText(ns:T("HAVE_NEED_MISSING", mat.have, mat.need, mat.missing))
        else
            detailPanel.counts:SetText(ns:T("HAVE_NEED_COMPLETE", mat.have, mat.need))
        end

        if mat.ahUnitPrice then
            local estText = mat.missing > 0
                and ns:T("AH_MISSING_TOTAL", ns:FormatMoney(mat.ahTotalCost))
                or ns:T("AH_ALREADY_DONE")
            detailPanel.ahInfo:SetText(ns:T("AH_UNIT_LINE", ns:FormatMoney(mat.ahUnitPrice), estText))
        elseif ns:IsAddonLoaded("Auctionator") then
            detailPanel.ahInfo:SetText(ns:T("AH_NO_SCAN"))
        else
            detailPanel.ahInfo:SetText(ns:T("AH_NOT_LOADED"))
        end

        local lines = {}
        local rd = mat.routeData
        if rd and rd.vendor then
            local v = rd.vendor
            table.insert(lines, ns:T("VENDOR_HEADER"))
            if v.npcAlliance then
                table.insert(lines, ns:T("FACTION_ALLIANCE") .. ns:Loc(v.npcAlliance) .. (v.zoneAlliance and (" (" .. v.zoneAlliance .. ")") or ""))
            end
            if v.npcHorde then
                table.insert(lines, ns:T("FACTION_HORDE") .. ns:Loc(v.npcHorde) .. (v.zoneHorde and (" (" .. v.zoneHorde .. ")") or ""))
            end
            if v.npcNeutral then
                table.insert(lines, ns:T("FACTION_NEUTRAL") .. ns:Loc(v.npcNeutral))
            end
            if v.unitCostCopper then
                table.insert(lines, ns:T("VENDOR_PRICE") .. ns:FormatMoney(v.unitCostCopper))
            end
            if v.note then
                table.insert(lines, "|cff8e99a4" .. ns:Loc(v.note) .. "|r")
            end
            table.insert(lines, "")
        end

        if rd and rd.routes and #rd.routes > 0 then
            table.insert(lines, ns:T("ROUTES_HEADER"))
            for idx, r in ipairs(rd.routes) do
                table.insert(lines, string.format("|cfff0b90b%d. %s|r", idx, ns:Loc(r.zoneName)))
                table.insert(lines, ns:T("ROUTE_METHOD_LABEL") .. "|cffffffff" .. (ns:Loc(r.method) ~= "" and ns:Loc(r.method) or ns:T("GENERAL_METHOD")) .. "|r")
                if r.note then
                    table.insert(lines, "   |cffbfc7d0" .. ns:Loc(r.note) .. "|r")
                end
            end
        else
            table.insert(lines, ns:T("NO_ROUTE_REGISTERED", tostring(mat.itemID)))
        end

        if uiState.routeStatusMsg then
            table.insert(lines, "")
            table.insert(lines, ns:T("MAP_STATUS_LABEL") .. uiState.routeStatusMsg)
        end

        detailPanel.bodyText:SetText(table.concat(lines, "\n"))

        if ns:IsItemTrackedInHud(mat.itemID) then
            detailPanel.pinHudBtn.label:SetText("|cffe74c3c" .. ns:T("BTN_UNTRACK_HUD") .. "|r")
        else
            detailPanel.pinHudBtn.label:SetText("|cffc084fc" .. ns:T("BTN_TRACK_HUD") .. "|r")
        end
    end

    function f:RefreshListOnly()
        local db = ForevitaProfitDB
        local viewMode = db.viewMode
        local search = uiState.searchText or ""

        f:RefreshLayoutWidths()

        for _, r in ipairs(f.materialRows) do r:Hide() end
        for _, r in ipairs(f.bracketRows) do r:Hide() end
        f.emptyText:Hide()

        if viewMode == "BRACKETS" then
            local brackets = f._lastBrackets or {}
            local y = 0
            local shown = 0
            for _, b in ipairs(brackets) do
                local match = (search == "") or string.find(string.lower(b.recipeName or ""), search, 1, true)
                if match then
                    shown = shown + 1
                    local row = AcquireBracketRow(shown)
                    row:ClearAllPoints()
                    row:SetPoint("TOPLEFT", scrollContent, "TOPLEFT", 0, -y)
                    row:SetWidth(scrollContent:GetWidth())

                    local bg = (shown % 2 == 0) and ns.COLOR.BG_ROW_ALT or ns.COLOR.BG_ROW
                    row:SetBackdropColor(bg[1], bg[2], bg[3], bg[4])

                    row.badge:SetText(string.format("|cffc084fc[%d - %d]|r", b.minSkill, b.maxSkill))
                    row.titleTxt:SetText(string.format("%s  |cfff0b90bx%d|r", b.recipeName, b.craftCount))
                    row.sourceTxt:SetText("|cff8e99a4" .. (b.source or "") .. "|r")

                    local parts = {}
                    for _, rg in ipairs(b.reagents or {}) do
                        local color = (rg.have >= rg.totalNeed) and ns.COLOR.GREEN_HEX or ns.COLOR.TEXT_HEX
                        table.insert(parts, string.format("|cff%s%dx %s (%d/%d)|r", color, rg.totalNeed, rg.name, rg.have, rg.totalNeed))
                    end
                    row.matsTxt:SetText(table.concat(parts, "  •  "))
                    row.noteTxt:SetText(b.notes or "")
                    row:Show()
                    y = y + BRACKET_ROW_HEIGHT + 4
                end
            end
            scrollContent:SetHeight(math.max(10, y))
            if shown == 0 then
                f.emptyText:SetText(ns:T("EMPTY_BRACKETS"))
                f.emptyText:Show()
            end
            return
        end

        local mats = f._lastMaterials or {}
        local y = 0
        local shown = 0
        for _, mat in ipairs(mats) do
            local passMissing = (not db.onlyMissing) or (mat.missing > 0)
            local passSearch = (search == "") or string.find(string.lower(mat.name or ""), search, 1, true)
            if passMissing and passSearch then
                shown = shown + 1
                local row = AcquireMaterialRow(shown)
                row._index = shown
                row._mat = mat
                row:ClearAllPoints()
                row:SetPoint("TOPLEFT", scrollContent, "TOPLEFT", 0, -y)
                row:SetWidth(scrollContent:GetWidth())

                row.icon:SetTexture(mat.icon)
                local qPrefix = GetQualityColorPrefix(mat.quality)
                local vendorTag = mat.isVendor and (" |cff2ecc71" .. ns:T("VENDOR_BADGE") .. "|r") or ""
                row.nameTxt:SetText(qPrefix .. mat.name .. "|r" .. vendorTag)

                local subParts = {}
                if mat.ahUnitPrice then
                    if mat.missing > 0 then
                        table.insert(subParts, ns:T("AH_SUB_MISSING", ns:FormatMoney(mat.ahTotalCost)))
                    else
                        table.insert(subParts, ns:T("AH_SUB_EACH", ns:FormatMoney(mat.ahUnitPrice)))
                    end
                elseif mat.routeData and mat.routeData.routes and mat.routeData.routes[1] then
                    table.insert(subParts, ns:Loc(mat.routeData.routes[1].zoneName))
                end
                row.subTxt:SetText(table.concat(subParts, "  |  "))

                if mat.missing == 0 then
                    row.countTxt:SetText("|cff2ecc71" .. ns:T("ROW_COMPLETE", mat.have, mat.need) .. "|r")
                else
                    local col = (mat.have > 0) and ns.COLOR.AMBER_HEX or ns.COLOR.RED_HEX
                    row.countTxt:SetText(string.format("|cff%s%d / %d|r  |cffe74c3c(" .. ns:T("ROW_MISSING", mat.missing) .. ")|r", col, mat.have, mat.need))
                end

                local tracked = ns:IsItemTrackedInHud(mat.itemID)
                row.hudToggle.label:SetText(tracked and "|cff2ecc71HUD|r" or "+HUD")
                row.hudToggle:SetScript("OnClick", function()
                    local srcLabel = (db.viewMode == "CUSTOM") and ns:T("SRC_SHOPPING")
                        or ns:GetProfessionDisplayName(ns.ProfessionsData[db.selectedProfession])
                    ns:ToggleHudItem(mat.itemID, mat.need, srcLabel)
                    f:RefreshListOnly()
                    f:RefreshDetailPanel()
                end)

                row:Show()
                y = y + ROW_HEIGHT + 3
            end
        end

        scrollContent:SetHeight(math.max(10, y))
        f:RefreshListVisualSelection()

        if shown == 0 then
            if viewMode == "CUSTOM" and #(db.customQueue or {}) == 0 then
                f.emptyText:SetText(ns:T("EMPTY_CUSTOM"))
            elseif f._isMaxed then
                f.emptyText:SetText(ns:T("EMPTY_MAXED"))
            else
                f.emptyText:SetText(ns:T("EMPTY_COMPLETE"))
            end
            f.emptyText:Show()
        end
    end

    function f:Refresh()
        local db = ForevitaProfitDB
        local profKey = db.selectedProfession or "ALCHEMY"
        local viewMode = db.viewMode or "MATERIALS"

        f:ApplyLocaleTexts()

        for key, btn in pairs(f.profButtons) do
            local rank, maxRank = ns:GetProfessionSkill(key)
            local prof = ns.ProfessionsData[key]
            local isSelected = (viewMode ~= "CUSTOM") and (key == profKey)

            btn.nameTxt:SetText(ns:GetProfessionDisplayName(prof))
            if rank > 0 then
                btn.rankTxt:SetText(string.format("|cff%s%d / %d|r", (rank >= 300 and ns.COLOR.GREEN_HEX or ns.COLOR.ACCENT_HEX), rank, maxRank))
            else
                local tag = prof.isTemplate and ("|cff8e99a4" .. ns:T("TEMPLATE_TAG") .. "|r") or ("|cff8e99a4" .. ns:T("NOT_LEARNED") .. "|r")
                btn.rankTxt:SetText(tag)
            end

            if isSelected then
                btn.activeBar:Show()
                btn:SetBackdropColor(ns.COLOR.BG_SELECTED[1], ns.COLOR.BG_SELECTED[2], ns.COLOR.BG_SELECTED[3], 0.95)
                btn:SetBackdropBorderColor(0.66, 0.33, 0.97, 1)
            else
                btn.activeBar:Hide()
                btn:SetBackdropColor(ns.COLOR.BG_ROW[1], ns.COLOR.BG_ROW[2], ns.COLOR.BG_ROW[3], 0.9)
                btn:SetBackdropBorderColor(ns.COLOR.BORDER[1], ns.COLOR.BORDER[2], ns.COLOR.BORDER[3], 1)
            end
        end

        local customCount = #(db.customQueue or {})
        f.customModeBtn.subTxt:SetText(customCount > 0 and ns:T("CUSTOM_ACTIVE_METAS", customCount) or ns:T("CUSTOM_LIST_SUB"))
        if viewMode == "CUSTOM" then
            f.customModeBtn.activeBar:Show()
            f.customModeBtn:SetBackdropColor(ns.COLOR.BG_SELECTED[1], ns.COLOR.BG_SELECTED[2], ns.COLOR.BG_SELECTED[3], 0.95)
            f.customModeBtn:SetBackdropBorderColor(0.94, 0.73, 0.04, 1)
        else
            f.customModeBtn.activeBar:Hide()
            f.customModeBtn:SetBackdropColor(ns.COLOR.BG_ROW[1], ns.COLOR.BG_ROW[2], ns.COLOR.BG_ROW[3], 0.9)
            f.customModeBtn:SetBackdropBorderColor(ns.COLOR.BORDER[1], ns.COLOR.BORDER[2], ns.COLOR.BORDER[3], 1)
        end

        listContainer:ClearAllPoints()
        if viewMode == "CUSTOM" then
            customControls:Show()
            listContainer:SetPoint("TOPLEFT", customControls, "BOTTOMLEFT", 0, -6)
            listContainer:SetPoint("BOTTOMRIGHT", centerPanel, "BOTTOMRIGHT", -6, 6)
            f.skillModeBtn:Hide()
            f.tabMatsBtn:Hide()
            f.tabBracketsBtn:Hide()
            f.expandBtn.label:SetText((db.expandIntermediates and "|cff2ecc71[x]|r " or "[ ] ") .. ns:T("CHK_EXPAND_BASE"))

            for _, qr in ipairs(f.queueRows) do qr:Hide() end
            local qy = 0
            for idx, entry in ipairs(db.customQueue or {}) do
                local qr = AcquireQueueRow(idx)
                qr:ClearAllPoints()
                qr:SetPoint("TOPLEFT", queueContent, "TOPLEFT", 0, -qy)
                qr:SetWidth(math.max(260, queueScroll:GetWidth() - 6))
                local meta = ns:GetItemMeta(entry.itemID, entry.name)
                qr.txt:SetText(string.format("|cfff0b90b%dx|r %s", entry.qty, meta.name))
                qr.minusBtn:SetScript("OnClick", function() ns:UpdateCustomCraftQty(idx, -1, false) end)
                qr.plusBtn:SetScript("OnClick", function() ns:UpdateCustomCraftQty(idx, 1, false) end)
                qr.delBtn:SetScript("OnClick", function() ns:RemoveCustomCraft(idx) end)
                qr:Show()
                qy = qy + CUSTOM_QUEUE_ROW_HEIGHT + 2
            end
            queueContent:SetHeight(math.max(10, qy))

            local calc = ns:CalculateCustomListNeeds()
            f._lastMaterials = calc.materials
            f._lastBrackets = {}
            f._isMaxed = false
            f.subtitleText:SetText(ns:T("MODE_CUSTOM_SUB"))
            f.footerLeft:SetText(calc.hasAnyAHPrice
                and ns:T("FOOTER_AH_TOTAL", ns:FormatMoney(calc.totalCopper))
                or ns:T("MODE_CUSTOM_FOOTER"))
        else
            customControls:Hide()
            if f.presetMenu then f.presetMenu:Hide() end
            listContainer:SetPoint("TOPLEFT", toolbar, "BOTTOMLEFT", 0, -6)
            listContainer:SetPoint("BOTTOMRIGHT", centerPanel, "BOTTOMRIGHT", -6, 6)
            f.skillModeBtn:Show()
            f.tabMatsBtn:Show()
            f.tabBracketsBtn:Show()

            local prof = ns.ProfessionsData[profKey]
            local calc = ns:CalculateProfessionNeeds(profKey, db.useCurrentSkill)
            f._lastMaterials = calc.materials
            f._lastBrackets = calc.activeBrackets
            f._isMaxed = calc.isMaxed

            local skillLabel = (calc.playerRank and calc.playerRank > 0)
                and string.format("(%d -> 300)", calc.playerRank)
                or "(1 -> 300)"

            if db.useCurrentSkill then
                f.skillModeBtn.label:SetText("|cffc084fc" .. ns:T("BTN_FROM_SKILL") .. "|r " .. skillLabel)
            else
                f.skillModeBtn.label:SetText(ns:T("BTN_FULL_ROUTE"))
            end

            f.tabMatsBtn.label:SetText(viewMode == "MATERIALS" and ("|cffc084fc" .. ns:T("TAB_MATERIALS") .. "|r") or ns:T("TAB_MATERIALS"))
            f.tabBracketsBtn.label:SetText(viewMode == "BRACKETS" and ("|cffc084fc" .. ns:T("TAB_BRACKETS") .. "|r") or ns:T("TAB_BRACKETS"))

            local statusTag = prof.isTemplate and (" |cfff39c12" .. ns:T("TEMPLATE_BADGE") .. "|r") or ""
            f.subtitleText:SetText(string.format("|cffffffff%s|r %s%s", ns:GetProfessionDisplayName(prof), skillLabel, statusTag))

            f.footerLeft:SetText(calc.hasAnyAHPrice
                and ns:T("FOOTER_AH_TOTAL", ns:FormatMoney(calc.totalCopper))
                or ("|cff8e99a4" .. ns:Loc(prof.notes) .. "|r"))
        end

        f.onlyMissingBtn.label:SetText((db.onlyMissing and "|cffc084fc[x]|r " or "[ ] ") .. ns:T("CHK_ONLY_MISSING"))

        local ext = {}
        table.insert(ext, ns:IsAddonLoaded("Auctionator") and "|cff2ecc71Auctionator|r" or "|cff555d68Auctionator|r")
        table.insert(ext, ns:IsAddonLoaded("GatherMate2") and "|cff2ecc71GatherMate2|r" or "|cff555d68GatherMate2|r")
        table.insert(ext, ns:IsAddonLoaded("Routes") and "|cff2ecc71Routes|r" or "|cff555d68Routes|r")
        f.footerRight:SetText(table.concat(ext, "  "))

        f:RefreshListOnly()
        f:RefreshDetailPanel()
    end

    ns.MainFrame = f
    return f
end
