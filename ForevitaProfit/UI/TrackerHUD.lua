-- ============================================================================
-- ForevitaProfit - UI/TrackerHUD.lua
-- Mini-ventana flotante (/fp mini) en Negro Obsidiana y Morado Arcano con
-- barras de progreso en vivo y soporte bilingue EN / ES.
-- ============================================================================

local _, ns = ...

local HUD_NAME = "ForevitaProfitHUD"
local HUD_WIDTH = 268
local HUD_ROW_HEIGHT = 24
local MAX_HUD_ROWS = 10

local function ApplyHudBackdrop(frame, bg, border)
    if not frame.SetBackdrop then return end
    frame:SetBackdrop({
        bgFile   = "Interface\\Buttons\\WHITE8X8",
        edgeFile = "Interface\\Buttons\\WHITE8X8",
        edgeSize = 1,
        insets   = { left = 1, right = 1, top = 1, bottom = 1 },
    })
    frame:SetBackdropColor(bg[1], bg[2], bg[3], bg[4])
    frame:SetBackdropBorderColor(border[1], border[2], border[3], border[4])
end

function ns:CreateTrackerHUD()
    if _G[HUD_NAME] then
        ns.TrackerHUD = _G[HUD_NAME]
        return ns.TrackerHUD
    end

    local db = ForevitaProfitDB or {}
    local hud = CreateFrame("Frame", HUD_NAME, UIParent, "BackdropTemplate")
    hud:SetSize(HUD_WIDTH, 72)
    hud:SetFrameStrata("MEDIUM")
    hud:SetClampedToScreen(true)
    hud:SetMovable(true)
    hud:EnableMouse(true)
    hud:RegisterForDrag("LeftButton")

    hud:SetScript("OnDragStart", function(self)
        if ForevitaProfitDB and ForevitaProfitDB.hudLocked then return end
        self:StartMoving()
    end)
    hud:SetScript("OnDragStop", function(self)
        self:StopMovingOrSizing()
        local point, _, relPoint, x, y = self:GetPoint()
        if ForevitaProfitDB then
            ForevitaProfitDB.hudPos = { point = point, relPoint = relPoint, x = x, y = y }
        end
    end)

    if db.hudPos then
        hud:SetPoint(db.hudPos.point or "TOPRIGHT", UIParent, db.hudPos.relPoint or "TOPRIGHT", db.hudPos.x or -40, db.hudPos.y or -220)
    else
        hud:SetPoint("TOPRIGHT", UIParent, "TOPRIGHT", -40, -220)
    end

    ApplyHudBackdrop(hud, { 0.03, 0.03, 0.04, 0.86 }, { 0.42, 0.22, 0.65, 0.90 })
    hud:Hide()

    -- Barra superior
    local header = CreateFrame("Frame", nil, hud, "BackdropTemplate")
    header:SetHeight(22)
    header:SetPoint("TOPLEFT", hud, "TOPLEFT", 1, -1)
    header:SetPoint("TOPRIGHT", hud, "TOPRIGHT", -1, -1)
    ApplyHudBackdrop(header, { 0.02, 0.02, 0.03, 0.95 }, { 0.25, 0.15, 0.36, 0.90 })

    local accentLine = header:CreateTexture(nil, "OVERLAY")
    accentLine:SetHeight(1)
    accentLine:SetPoint("BOTTOMLEFT", header, "BOTTOMLEFT", 0, 0)
    accentLine:SetPoint("BOTTOMRIGHT", header, "BOTTOMRIGHT", 0, 0)
    accentLine:SetColorTexture(0.66, 0.33, 0.97, 0.85)

    local miniIcon = header:CreateTexture(nil, "ARTWORK")
    miniIcon:SetSize(14, 14)
    miniIcon:SetPoint("LEFT", header, "LEFT", 5, 0)
    miniIcon:SetTexture("Interface\\Icons\\INV_Misc_Gem_Amethyst_02")
    miniIcon:SetTexCoord(0.08, 0.92, 0.08, 0.92)

    local title = header:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    title:SetPoint("LEFT", miniIcon, "RIGHT", 5, 0)
    title:SetText("|cffc084fcFP|r Tracker")

    local closeBtn = CreateFrame("Button", nil, header)
    closeBtn:SetSize(16, 16)
    closeBtn:SetPoint("RIGHT", header, "RIGHT", -4, 0)
    local closeTxt = closeBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    closeTxt:SetPoint("CENTER")
    closeTxt:SetText("|cff8e99a4x|r")
    closeBtn:SetScript("OnEnter", function() closeTxt:SetText("|cffe74c3cx|r") end)
    closeBtn:SetScript("OnLeave", function() closeTxt:SetText("|cff8e99a4x|r") end)
    closeBtn:SetScript("OnClick", function() ns:ToggleTrackerHUD() end)

    local openMainBtn = CreateFrame("Button", nil, header)
    openMainBtn:SetSize(28, 16)
    openMainBtn:SetPoint("RIGHT", closeBtn, "LEFT", -4, 0)
    local openTxt = openMainBtn:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
    openTxt:SetPoint("CENTER")
    openTxt:SetText("|cffc084fc/fp|r")
    openMainBtn:SetScript("OnClick", function() ns:ToggleMainFrame() end)

    local lockBtn = CreateFrame("Button", nil, header)
    lockBtn:SetSize(48, 16)
    lockBtn:SetPoint("RIGHT", openMainBtn, "LEFT", -4, 0)
    local lockTxt = lockBtn:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    lockTxt:SetPoint("CENTER")
    hud.lockTxt = lockTxt
    lockBtn:SetScript("OnClick", function()
        if ForevitaProfitDB then
            ForevitaProfitDB.hudLocked = not ForevitaProfitDB.hudLocked
            hud:UpdateLockVisual()
        end
    end)

    local clearBtn = CreateFrame("Button", nil, header)
    clearBtn:SetSize(42, 16)
    clearBtn:SetPoint("RIGHT", lockBtn, "LEFT", -2, 0)
    local clearTxt = clearBtn:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    clearTxt:SetPoint("CENTER")
    hud.clearTxt = clearTxt
    clearBtn:SetScript("OnEnter", function() clearTxt:SetText("|cffe74c3c" .. ns:T("BTN_CLEAR") .. "|r") end)
    clearBtn:SetScript("OnLeave", function() clearTxt:SetText(ns:T("BTN_CLEAR")) end)
    clearBtn:SetScript("OnClick", function() ns:ClearHudItems() end)

    local emptyLabel = hud:CreateFontString(nil, "OVERLAY", "GameFontDisableSmall")
    emptyLabel:SetPoint("TOP", header, "BOTTOM", 0, -12)
    emptyLabel:SetWidth(HUD_WIDTH - 20)
    emptyLabel:SetWordWrap(true)
    hud.emptyLabel = emptyLabel

    hud.rows = {}

    local function AcquireHudRow(index)
        local row = hud.rows[index]
        if row then return row end

        row = CreateFrame("Button", nil, hud, "BackdropTemplate")
        row:SetSize(HUD_WIDTH - 10, HUD_ROW_HEIGHT)
        ApplyHudBackdrop(row, { 0.06, 0.06, 0.09, 0.88 }, { 0.22, 0.15, 0.32, 0.85 })

        local icon = row:CreateTexture(nil, "ARTWORK")
        icon:SetSize(18, 18)
        icon:SetPoint("LEFT", row, "LEFT", 3, 0)
        icon:SetTexCoord(0.08, 0.92, 0.08, 0.92)
        row.icon = icon

        local bar = CreateFrame("StatusBar", nil, row)
        bar:SetPoint("TOPLEFT", icon, "TOPRIGHT", 4, 0)
        bar:SetPoint("BOTTOMRIGHT", row, "BOTTOMRIGHT", -3, 3)
        bar:SetStatusBarTexture("Interface\\TargetingFrame\\UI-StatusBar")
        bar:SetMinMaxValues(0, 1)
        bar:SetValue(0)
        row.bar = bar

        local barBg = bar:CreateTexture(nil, "BACKGROUND")
        barBg:SetAllPoints(bar)
        barBg:SetColorTexture(0.02, 0.02, 0.03, 0.90)

        local nameTxt = bar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        nameTxt:SetPoint("LEFT", bar, "LEFT", 4, 0)
        nameTxt:SetPoint("RIGHT", bar, "RIGHT", -56, 0)
        nameTxt:SetJustifyH("LEFT")
        row.nameTxt = nameTxt

        local countTxt = bar:CreateFontString(nil, "OVERLAY", "GameFontHighlightSmall")
        countTxt:SetPoint("RIGHT", bar, "RIGHT", -4, 0)
        countTxt:SetJustifyH("RIGHT")
        row.countTxt = countTxt

        row:RegisterForClicks("LeftButtonUp", "RightButtonUp")
        row:SetScript("OnClick", function(self, button)
            if not self._entry then return end
            if button == "RightButton" then
                ns:RemoveHudItem(self._entry.itemID)
            else
                ns:ActivateRouteOnMap(self._entry.itemID, 1)
            end
        end)

        row:SetScript("OnEnter", function(self)
            self:SetBackdropBorderColor(0.66, 0.33, 0.97, 1)
            if self._entry then
                GameTooltip:SetOwner(self, "ANCHOR_LEFT")
                GameTooltip:SetText(self._entry.name, 1, 1, 1)
                local rd = ns.FarmRoutesData and ns.FarmRoutesData[self._entry.itemID]
                if rd and rd.routes and rd.routes[1] then
                    GameTooltip:AddLine(ns:T("HUD_TIP_ZONE", ns:Loc(rd.routes[1].zoneName)), 0.75, 0.52, 0.99, true)
                    GameTooltip:AddLine(ns:Loc(rd.routes[1].method), 0.85, 0.85, 0.85, true)
                end
                GameTooltip:AddLine(" ")
                GameTooltip:AddLine(ns:T("HUD_TIP_LCLICK"), 0.75, 0.65, 0.92)
                GameTooltip:AddLine(ns:T("HUD_TIP_RCLICK"), 0.85, 0.45, 0.45)
                GameTooltip:Show()
            end
        end)
        row:SetScript("OnLeave", function(self)
            self:SetBackdropBorderColor(0.22, 0.15, 0.32, 0.85)
            GameTooltip:Hide()
        end)

        hud.rows[index] = row
        return row
    end

    function hud:UpdateLockVisual()
        local locked = ForevitaProfitDB and ForevitaProfitDB.hudLocked
        hud.lockTxt:SetText(locked and ns:T("HUD_LOCKED") or ns:T("HUD_UNLOCKED"))
    end

    function hud:Refresh()
        hud:UpdateLockVisual()
        hud.clearTxt:SetText(ns:T("BTN_CLEAR"))
        hud.emptyLabel:SetText(ns:T("HUD_EMPTY"))

        local list = ns:GetHudTrackedList()

        for _, r in ipairs(hud.rows) do
            r:Hide()
        end

        if #list == 0 then
            hud.emptyLabel:Show()
            hud:SetHeight(68)
            return
        end

        hud.emptyLabel:Hide()
        local shown = math.min(#list, MAX_HUD_ROWS)
        local y = -26

        for i = 1, shown do
            local entry = list[i]
            local row = AcquireHudRow(i)
            row._entry = entry
            row:ClearAllPoints()
            row:SetPoint("TOPLEFT", hud, "TOPLEFT", 5, y)

            row.icon:SetTexture(entry.icon)
            row.bar:SetMinMaxValues(0, entry.target)
            row.bar:SetValue(math.min(entry.have, entry.target))

            local ratio = entry.have / entry.target
            if entry.complete then
                row.bar:SetStatusBarColor(0.14, 0.72, 0.42, 0.92)
                row.countTxt:SetText(string.format("|cff2ecc71%d/%d|r", entry.have, entry.target))
            elseif ratio >= 0.5 then
                row.bar:SetStatusBarColor(0.85, 0.58, 0.12, 0.90)
                row.countTxt:SetText(string.format("%d/%d", entry.have, entry.target))
            else
                row.bar:SetStatusBarColor(0.55, 0.22, 0.85, 0.90)
                row.countTxt:SetText(string.format("%d/%d", entry.have, entry.target))
            end

            row.nameTxt:SetText(entry.name)
            row:Show()
            y = y - (HUD_ROW_HEIGHT + 3)
        end

        hud:SetHeight(math.abs(y) + 5)
    end

    ns.TrackerHUD = hud
    return hud
end
