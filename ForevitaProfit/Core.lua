-- ============================================================================
-- ForevitaProfit - Core.lua
-- Inicializacion, eventos, escaneo de profesiones/bolsas, pre-carga asincrona
-- de items, soporte bilingue EN/ES, integracion con addons externos y /fp.
-- Compatible con WoW Forever (16001) y WoW Classic Era (11503 - 11508).
-- ============================================================================

local addonName, ns = ...
_G.ForevitaProfit = ns

ns.ADDON_NAME = addonName
ns.VERSION = "1.0.0"

-- Paleta Negro Obsidiana + Morado Arcano
ns.COLOR = {
    BG_MAIN       = { 0.03, 0.03, 0.04, 0.96 },
    BG_HEADER     = { 0.02, 0.02, 0.03, 1.00 },
    BG_PANEL      = { 0.05, 0.05, 0.07, 0.96 },
    BG_ROW        = { 0.08, 0.08, 0.11, 0.90 },
    BG_ROW_ALT    = { 0.06, 0.06, 0.09, 0.90 },
    BG_SELECTED   = { 0.16, 0.08, 0.25, 0.95 },
    BTN_BASE      = { 0.09, 0.09, 0.12, 0.95 },
    BTN_ACCENT    = { 0.21, 0.09, 0.34, 0.96 },
    BORDER        = { 0.20, 0.14, 0.28, 1.00 },
    BORDER_ACCENT = { 0.66, 0.33, 0.97, 0.95 },
    ACCENT_HEX    = "c084fc",
    PURPLE_HEX    = "a855f7",
    GOLD_HEX      = "f0b90b",
    GREEN_HEX     = "2ecc71",
    AMBER_HEX     = "f39c12",
    RED_HEX       = "e74c3c",
    MUTED_HEX     = "8e99a4",
    TEXT_HEX      = "eaeef2",
}

local DEFAULT_DB = {
    language = "auto", -- "auto" | "en" | "es"
    selectedProfession = "ALCHEMY",
    useCurrentSkill = true,
    viewMode = "MATERIALS", -- "MATERIALS" | "BRACKETS" | "CUSTOM"
    onlyMissing = false,
    expandIntermediates = true,
    hudVisible = false,
    hudLocked = false,
    mainFramePos = nil,
    mainFrameSize = { width = 900, height = 568 },
    hudPos = nil,
    customQueue = {},
    hudTracked = {},
}

ns.ItemCache = {}
ns.PlayerProfessions = {}
ns.hudWasComplete = {}

local pendingPreloads = {}
local refreshDebounceTimer = nil
local localizedNameLookup = nil
local hudSoundArmed = false

-- ----------------------------------------------------------------------------
-- Utilidades basicas y wrappers compatibles con WoW Forever (16001) & Classic
-- ----------------------------------------------------------------------------

function ns:Print(msg)
    DEFAULT_CHAT_FRAME:AddMessage("|cff" .. ns.COLOR.ACCENT_HEX .. "[ForevitaProfit]|r " .. tostring(msg))
end

function ns:GetProfessionDisplayName(prof)
    if not prof then return "" end
    if ns:GetActiveLocale() == "es" then
        return prof.nameES or prof.nameEN or ""
    end
    return prof.nameEN or prof.nameES or ""
end

function ns:ToggleLanguage(targetLang)
    if not ForevitaProfitDB then return end
    if targetLang == "en" or targetLang == "es" or targetLang == "auto" then
        ForevitaProfitDB.language = targetLang
    else
        local current = ns:GetActiveLocale()
        ForevitaProfitDB.language = (current == "es") and "en" or "es"
    end
    ns:Print(ns:T("MSG_LANG_SET"))
    ns:RefreshAllUI()
end

function ns:IsAddonLoaded(targetAddon)
    if C_AddOns and C_AddOns.IsAddOnLoaded then
        return C_AddOns.IsAddOnLoaded(targetAddon)
    elseif IsAddOnLoaded then
        return IsAddOnLoaded(targetAddon)
    end
    return false
end

function ns:GetItemCount(itemID, includeBank)
    if not itemID then return 0 end
    if includeBank == nil then includeBank = true end
    if C_Item and C_Item.GetItemCount then
        return C_Item.GetItemCount(itemID, includeBank) or 0
    elseif GetItemCount then
        return GetItemCount(itemID, includeBank) or 0
    end
    return 0
end

local function GetItemInfoInstantCompat(itemID)
    if C_Item and C_Item.GetItemInfoInstant then
        return C_Item.GetItemInfoInstant(itemID)
    elseif GetItemInfoInstant then
        return GetItemInfoInstant(itemID)
    end
    return nil
end

local function GetItemInfoCompat(itemID)
    if C_Item and C_Item.GetItemInfo then
        return C_Item.GetItemInfo(itemID)
    elseif GetItemInfo then
        return GetItemInfo(itemID)
    end
    return nil
end

local function GetSpellNameCompat(spellID)
    if not spellID then return nil end
    if C_Spell and C_Spell.GetSpellInfo then
        local info = C_Spell.GetSpellInfo(spellID)
        if type(info) == "table" and info.name then
            return info.name
        end
    end
    if GetSpellInfo then
        return GetSpellInfo(spellID)
    end
    return nil
end

function ns:FormatMoney(copper)
    copper = math.floor(tonumber(copper) or 0)
    if copper <= 0 then
        return "|cff8e99a40c|r"
    end
    if C_CurrencyInfo and C_CurrencyInfo.GetCoinTextureString then
        return C_CurrencyInfo.GetCoinTextureString(copper, 12)
    elseif GetCoinTextureString then
        return GetCoinTextureString(copper, 12)
    end
    local g = math.floor(copper / 10000)
    local s = math.floor((copper % 10000) / 100)
    local c = copper % 100
    local parts = {}
    if g > 0 then table.insert(parts, g .. "|cffffd700g|r") end
    if s > 0 or g > 0 then table.insert(parts, s .. "|cffc7c7cfs|r") end
    table.insert(parts, c .. "|cffeda55fc|r")
    return table.concat(parts, " ")
end

local function DeepCopyDefaults(dst, src)
    if type(dst) ~= "table" then dst = {} end
    for k, v in pairs(src) do
        if type(v) == "table" then
            dst[k] = DeepCopyDefaults(dst[k], v)
        elseif dst[k] == nil then
            dst[k] = v
        end
    end
    return dst
end

-- ----------------------------------------------------------------------------
-- Precarga asincrona de items con Item:CreateFromItemID(...):ContinueOnItemLoad
-- ----------------------------------------------------------------------------

local function ScheduleUIRefresh(delay)
    if refreshDebounceTimer then
        return
    end
    if C_Timer and C_Timer.After then
        refreshDebounceTimer = true
        C_Timer.After(delay or 0.08, function()
            refreshDebounceTimer = nil
            ns:RefreshAllUI()
        end)
    else
        ns:RefreshAllUI()
    end
end

function ns:PreloadItem(itemID, onReady)
    itemID = tonumber(itemID)
    if not itemID or itemID <= 0 then return end

    local cached = ns.ItemCache[itemID]
    if cached and cached.loaded then
        if onReady then onReady(cached) end
        return
    end

    if not cached then
        local _, _, _, _, instantIcon = GetItemInfoInstantCompat(itemID)
        local itemName, itemLink, itemQuality, _, _, _, _, _, _, itemTexture = GetItemInfoCompat(itemID)
        cached = {
            name = itemName,
            icon = itemTexture or instantIcon or "Interface\\Icons\\INV_Misc_QuestionMark",
            link = itemLink,
            quality = itemQuality or 1,
            loaded = (itemName ~= nil),
        }
        ns.ItemCache[itemID] = cached
        if cached.loaded then
            if onReady then onReady(cached) end
            return
        end
    end

    if pendingPreloads[itemID] then return end
    pendingPreloads[itemID] = true

    if Item and Item.CreateFromItemID then
        local itemObj = Item:CreateFromItemID(itemID)
        if itemObj and itemObj.ContinueOnItemLoad then
            itemObj:ContinueOnItemLoad(function()
                pendingPreloads[itemID] = nil
                local loadedName = itemObj:GetItemName()
                local loadedIcon = itemObj:GetItemIcon()
                local loadedLink = itemObj:GetItemLink()
                local loadedQuality = itemObj:GetItemQuality()
                local _, _, _, _, instantIcon = GetItemInfoInstantCompat(itemID)

                ns.ItemCache[itemID] = {
                    name = loadedName or GetItemInfoCompat(itemID),
                    icon = loadedIcon or instantIcon or "Interface\\Icons\\INV_Misc_QuestionMark",
                    link = loadedLink,
                    quality = loadedQuality or 1,
                    loaded = true,
                }

                if onReady then
                    onReady(ns.ItemCache[itemID])
                end
                ScheduleUIRefresh(0.12)
            end)
            return
        end
    end

    pendingPreloads[itemID] = nil
end

function ns:GetItemMeta(itemID, fallbackName)
    itemID = tonumber(itemID)
    if not itemID then
        return {
            name = fallbackName or ns:T("UNKNOWN_ITEM"),
            icon = "Interface\\Icons\\INV_Misc_QuestionMark",
            quality = 1,
            loaded = false,
        }
    end

    local cached = ns.ItemCache[itemID]
    if not cached then
        ns:PreloadItem(itemID)
        cached = ns.ItemCache[itemID]
    elseif not cached.loaded then
        local liveName, liveLink, liveQuality, _, _, _, _, _, _, liveIcon = GetItemInfoCompat(itemID)
        if liveName then
            cached.name = liveName
            cached.link = liveLink
            cached.quality = liveQuality or cached.quality
            cached.icon = liveIcon or cached.icon
            cached.loaded = true
        else
            ns:PreloadItem(itemID)
        end
    end

    local routeEntry = ns.FarmRoutesData and ns.FarmRoutesData[itemID]
    local safeName = (cached and cached.name)
        or fallbackName
        or (routeEntry and routeEntry.name)
        or ("Item #" .. tostring(itemID))

    local safeIcon = (cached and cached.icon) or "Interface\\Icons\\INV_Misc_QuestionMark"
    local safeQuality = (cached and cached.quality) or 1

    return {
        name = safeName,
        icon = safeIcon,
        link = cached and cached.link,
        quality = safeQuality,
        loaded = cached and cached.loaded or false,
    }
end

function ns:PreloadAllDatabaseItems()
    local seen = {}
    local function queueID(id)
        if id and not seen[id] then
            seen[id] = true
            ns:PreloadItem(id)
        end
    end

    for _, prof in pairs(ns.ProfessionsData or {}) do
        for _, bracket in ipairs(prof.brackets or {}) do
            queueID(bracket.recipeID)
            for _, r in ipairs(bracket.reagents or {}) do
                queueID(r.itemID)
            end
        end
    end

    for _, craft in ipairs(ns.CustomCraftables or {}) do
        queueID(craft.itemID)
        for _, r in ipairs(craft.reagents or {}) do
            queueID(r.itemID)
        end
    end

    for itemID, _ in pairs(ns.FarmRoutesData or {}) do
        queueID(itemID)
    end
end

-- ----------------------------------------------------------------------------
-- Deteccion automatica de profesiones (Forever 16001 + Classic Era 1.15.x)
-- ----------------------------------------------------------------------------

local function BuildLocalizedProfessionLookup()
    if localizedNameLookup then return localizedNameLookup end
    localizedNameLookup = {}

    for rawName, key in pairs(ns.ProfessionNameMap or {}) do
        localizedNameLookup[string.lower(rawName)] = key
    end

    for key, prof in pairs(ns.ProfessionsData or {}) do
        if prof.spellID then
            local localizedSpellName = GetSpellNameCompat(prof.spellID)
            if localizedSpellName and localizedSpellName ~= "" then
                localizedNameLookup[string.lower(localizedSpellName)] = key
            end
        end
        if prof.nameES then
            localizedNameLookup[string.lower(prof.nameES)] = key
        end
        if prof.nameEN then
            localizedNameLookup[string.lower(prof.nameEN)] = key
        end
    end

    return localizedNameLookup
end

function ns:ScanPlayerProfessions()
    local lookup = BuildLocalizedProfessionLookup()
    local found = {}

    local function RecordProfession(rawName, rank, maxRank)
        if not rawName or rawName == "" then return end
        local profKey = lookup[string.lower(rawName)]
        if not profKey then return end
        rank = tonumber(rank) or 0
        maxRank = tonumber(maxRank) or 300
        local existing = found[profKey]
        if not existing or rank > existing.rank then
            found[profKey] = {
                rank = rank,
                maxRank = maxRank,
                rawName = rawName,
            }
        end
    end

    -- 1. API moderna (WoW Forever 16001 / Retail): GetProfessions + GetProfessionInfo
    if GetProfessions and GetProfessionInfo then
        local p1, p2, p3, p4, p5, p6 = GetProfessions()
        for _, idx in ipairs({ p1, p2, p3, p4, p5, p6 }) do
            if idx then
                local ok, name, _, skillLevel, maxSkillLevel = pcall(GetProfessionInfo, idx)
                if ok and name then
                    RecordProfession(name, skillLevel, maxSkillLevel)
                end
            end
        end
    end

    -- 2. API moderna C_TradeSkillUI.GetAllProfessionTradeSkillLines
    if C_TradeSkillUI and C_TradeSkillUI.GetAllProfessionTradeSkillLines and C_TradeSkillUI.GetProfessionInfoBySkillLineID then
        local okLines, lines = pcall(C_TradeSkillUI.GetAllProfessionTradeSkillLines)
        if okLines and type(lines) == "table" then
            for _, lineID in ipairs(lines) do
                local okInfo, info = pcall(C_TradeSkillUI.GetProfessionInfoBySkillLineID, lineID)
                if okInfo and type(info) == "table" and (info.skillLevel or 0) > 0 then
                    local targetName = info.professionName or info.parentProfessionName
                    RecordProfession(targetName, info.skillLevel, info.maxSkillLevel)
                end
            end
        end
    end

    -- 3. API clasica: GetNumSkillLines / GetSkillLineInfo
    if GetNumSkillLines and GetSkillLineInfo then
        local numSkills = GetNumSkillLines() or 0
        for i = 1, numSkills do
            local skillName, isHeader, _, skillRank, _, _, skillMaxRank = GetSkillLineInfo(i)
            if skillName and not isHeader then
                RecordProfession(skillName, skillRank, skillMaxRank)
            end
        end
    end

    -- 4. Ventana de TradeSkill abierta
    if C_TradeSkillUI and C_TradeSkillUI.GetBaseProfessionInfo then
        local ok, info = pcall(C_TradeSkillUI.GetBaseProfessionInfo)
        if ok and type(info) == "table" and info.professionName and (info.skillLevel or 0) > 0 then
            RecordProfession(info.professionName, info.skillLevel, info.maxSkillLevel)
        end
    end

    if GetTradeSkillLine then
        local ok, tradeName, currentLevel, maxLevel = pcall(GetTradeSkillLine)
        if ok and tradeName and tradeName ~= "UNKNOWN" and (currentLevel or 0) > 0 then
            RecordProfession(tradeName, currentLevel, maxLevel)
        end
    end

    ns.PlayerProfessions = found
    return found
end

function ns:GetProfessionSkill(profKey)
    local entry = ns.PlayerProfessions and ns.PlayerProfessions[profKey]
    if entry then
        return entry.rank or 0, entry.maxRank or 300, entry.rawName
    end
    return 0, 0, nil
end

-- ----------------------------------------------------------------------------
-- Integracion con Auctionator (Auctionator.API.v1)
-- ----------------------------------------------------------------------------

function ns:GetAuctionatorPrice(itemID)
    itemID = tonumber(itemID)
    if not itemID then return nil end

    if Auctionator and Auctionator.API and Auctionator.API.v1 and Auctionator.API.v1.GetAuctionPriceByItemID then
        local ok, price = pcall(Auctionator.API.v1.GetAuctionPriceByItemID, ns.ADDON_NAME, itemID)
        if ok and type(price) == "number" and price > 0 then
            return price
        end
    end
    return nil
end

-- ----------------------------------------------------------------------------
-- Motor de calculo de deficit en vivo
-- ----------------------------------------------------------------------------

local function FinalizeMaterialRows(rawNeeds)
    local rows = {}
    local totalCopper = 0
    local hasAnyAHPrice = false

    for itemID, entry in pairs(rawNeeds) do
        if entry.need > 0 then
            local meta = ns:GetItemMeta(itemID, entry.fallbackName)
            local have = ns:GetItemCount(itemID, true)
            local missing = math.max(0, entry.need - have)

            local routeData = ns.FarmRoutesData and ns.FarmRoutesData[itemID]
            local isVendor = routeData and routeData.isVendorItem or false
            local ahUnitPrice = ns:GetAuctionatorPrice(itemID)

            local ahTotalCost = nil
            if ahUnitPrice and missing > 0 then
                ahTotalCost = ahUnitPrice * missing
                totalCopper = totalCopper + ahTotalCost
                hasAnyAHPrice = true
            end

            table.insert(rows, {
                itemID = itemID,
                name = meta.name,
                icon = meta.icon,
                quality = meta.quality,
                link = meta.link,
                have = have,
                need = entry.need,
                missing = missing,
                isVendor = isVendor,
                vendor = routeData and routeData.vendor or nil,
                routeData = routeData,
                ahUnitPrice = ahUnitPrice,
                ahTotalCost = ahTotalCost,
            })
        end
    end

    table.sort(rows, function(a, b)
        local aMissing = a.missing > 0
        local bMissing = b.missing > 0
        if aMissing ~= bMissing then
            return aMissing
        end
        if a.isVendor ~= b.isVendor then
            return not a.isVendor
        end
        if a.missing ~= b.missing then
            return a.missing > b.missing
        end
        return (a.name or "") < (b.name or "")
    end)

    return rows, totalCopper, hasAnyAHPrice
end

function ns:CalculateProfessionNeeds(profKey, useCurrentSkill)
    local prof = ns.ProfessionsData and ns.ProfessionsData[profKey]
    if not prof then
        return { materials = {}, activeBrackets = {}, totalCopper = 0, hasAnyAHPrice = false, startSkill = 0, isMaxed = false }
    end

    local currentRank, maxRank = ns:GetProfessionSkill(profKey)
    local startSkill = (useCurrentSkill and currentRank > 0) and currentRank or 0

    if useCurrentSkill and currentRank >= 300 then
        return {
            materials = {},
            activeBrackets = {},
            totalCopper = 0,
            hasAnyAHPrice = false,
            startSkill = currentRank,
            playerRank = currentRank,
            playerMaxRank = maxRank,
            isMaxed = true,
        }
    end

    local rawNeeds = {}
    local virtualProduced = {}
    local activeBrackets = {}

    for _, bracket in ipairs(prof.brackets or {}) do
        if bracket.maxSkill > startSkill then
            local scaledCrafts = bracket.craftCount or 1
            if startSkill > bracket.minSkill and startSkill < bracket.maxSkill then
                local span = math.max(1, bracket.maxSkill - bracket.minSkill)
                local remainingSpan = bracket.maxSkill - startSkill
                scaledCrafts = math.max(1, math.ceil(scaledCrafts * (remainingSpan / span)))
            end

            local bracketReagents = {}
            for _, reagent in ipairs(bracket.reagents or {}) do
                local totalForBracket = reagent.count * scaledCrafts
                local credit = virtualProduced[reagent.itemID] or 0
                local netDemand = totalForBracket

                if credit > 0 then
                    if credit >= netDemand then
                        virtualProduced[reagent.itemID] = credit - netDemand
                        netDemand = 0
                    else
                        netDemand = netDemand - credit
                        virtualProduced[reagent.itemID] = 0
                    end
                end

                if netDemand > 0 then
                    if not rawNeeds[reagent.itemID] then
                        rawNeeds[reagent.itemID] = {
                            need = 0,
                            fallbackName = reagent.fallbackName,
                        }
                    end
                    rawNeeds[reagent.itemID].need = rawNeeds[reagent.itemID].need + netDemand
                end

                local meta = ns:GetItemMeta(reagent.itemID, reagent.fallbackName)
                table.insert(bracketReagents, {
                    itemID = reagent.itemID,
                    name = meta.name,
                    icon = meta.icon,
                    perCraft = reagent.count,
                    totalNeed = totalForBracket,
                    have = ns:GetItemCount(reagent.itemID, true),
                })
            end

            if bracket.produces and bracket.produces.itemID then
                local prodID = bracket.produces.itemID
                local prodQty = scaledCrafts * (bracket.produces.count or 1)
                virtualProduced[prodID] = (virtualProduced[prodID] or 0) + prodQty
            end

            table.insert(activeBrackets, {
                minSkill = bracket.minSkill,
                maxSkill = bracket.maxSkill,
                recipeName = bracket.recipeName,
                recipeID = bracket.recipeID,
                craftCount = scaledCrafts,
                baseCraftCount = bracket.craftCount,
                source = ns:Loc(bracket.source),
                notes = ns:Loc(bracket.notes),
                reagents = bracketReagents,
            })
        end
    end

    local materials, totalCopper, hasAnyAHPrice = FinalizeMaterialRows(rawNeeds)

    return {
        materials = materials,
        activeBrackets = activeBrackets,
        totalCopper = totalCopper,
        hasAnyAHPrice = hasAnyAHPrice,
        startSkill = startSkill,
        playerRank = currentRank,
        playerMaxRank = maxRank,
        isMaxed = false,
    }
end

local function AccumulateReagentRecursive(rawNeeds, itemID, qty, fallbackName, expandIntermediates, depth)
    if qty <= 0 or (depth or 0) > 4 then return end

    local intermediate = expandIntermediates and ns.IntermediateBreakdowns and ns.IntermediateBreakdowns[itemID]
    if intermediate and intermediate.reagents then
        local craftsNeeded = math.ceil(qty / (intermediate.yield or 1))
        for _, sub in ipairs(intermediate.reagents) do
            AccumulateReagentRecursive(rawNeeds, sub.itemID, sub.count * craftsNeeded, sub.fallbackName, expandIntermediates, (depth or 0) + 1)
        end
        return
    end

    if not rawNeeds[itemID] then
        rawNeeds[itemID] = { need = 0, fallbackName = fallbackName }
    end
    rawNeeds[itemID].need = rawNeeds[itemID].need + qty
end

function ns:CalculateCustomListNeeds()
    local db = ForevitaProfitDB
    local rawNeeds = {}
    local expand = db and db.expandIntermediates

    for _, entry in ipairs((db and db.customQueue) or {}) do
        local qty = math.max(1, tonumber(entry.qty) or 1)
        if entry.reagents and #entry.reagents > 0 then
            for _, r in ipairs(entry.reagents) do
                AccumulateReagentRecursive(rawNeeds, r.itemID, r.count * qty, r.fallbackName, expand, 0)
            end
        elseif entry.itemID then
            AccumulateReagentRecursive(rawNeeds, entry.itemID, qty, entry.name, false, 0)
        end
    end

    local materials, totalCopper, hasAnyAHPrice = FinalizeMaterialRows(rawNeeds)
    return {
        materials = materials,
        totalCopper = totalCopper,
        hasAnyAHPrice = hasAnyAHPrice,
    }
end

function ns:AddCustomCraft(itemID, name, qty, reagents)
    if not ForevitaProfitDB then return end
    qty = math.max(1, math.floor(tonumber(qty) or 1))
    itemID = tonumber(itemID)

    ns:PreloadItem(itemID)
    for _, r in ipairs(reagents or {}) do
        ns:PreloadItem(r.itemID)
    end

    for _, existing in ipairs(ForevitaProfitDB.customQueue) do
        if existing.itemID == itemID and ((not existing.reagents and not reagents) or (existing.reagents and reagents and #existing.reagents == #reagents)) then
            existing.qty = (existing.qty or 0) + qty
            ns:RefreshAllUI()
            return
        end
    end

    table.insert(ForevitaProfitDB.customQueue, {
        itemID = itemID,
        name = name,
        qty = qty,
        reagents = reagents,
    })
    ns:RefreshAllUI()
end

function ns:UpdateCustomCraftQty(index, deltaOrValue, isExact)
    local queue = ForevitaProfitDB and ForevitaProfitDB.customQueue
    if not queue or not queue[index] then return end

    if isExact then
        queue[index].qty = math.max(1, math.floor(tonumber(deltaOrValue) or 1))
    else
        local nextQty = (queue[index].qty or 1) + (tonumber(deltaOrValue) or 0)
        if nextQty <= 0 then
            table.remove(queue, index)
        else
            queue[index].qty = nextQty
        end
    end
    ns:RefreshAllUI()
end

function ns:RemoveCustomCraft(index)
    local queue = ForevitaProfitDB and ForevitaProfitDB.customQueue
    if queue and queue[index] then
        table.remove(queue, index)
        ns:RefreshAllUI()
    end
end

function ns:ClearCustomQueue()
    if ForevitaProfitDB then
        ForevitaProfitDB.customQueue = {}
        ns:RefreshAllUI()
    end
end

-- ----------------------------------------------------------------------------
-- Gestion del Tracker HUD (/fp mini) y sonido al completar cuota
-- ----------------------------------------------------------------------------

function ns:IsItemTrackedInHud(itemID)
    for _, entry in ipairs((ForevitaProfitDB and ForevitaProfitDB.hudTracked) or {}) do
        if entry.itemID == itemID then
            return true
        end
    end
    return false
end

function ns:ToggleHudItem(itemID, targetQty, sourceLabel)
    if not ForevitaProfitDB then return end
    local list = ForevitaProfitDB.hudTracked
    for idx, entry in ipairs(list) do
        if entry.itemID == itemID then
            table.remove(list, idx)
            ns.hudWasComplete[itemID] = nil
            ns:RefreshAllUI()
            return false
        end
    end

    targetQty = math.max(1, tonumber(targetQty) or 1)
    table.insert(list, {
        itemID = itemID,
        target = targetQty,
        sourceLabel = sourceLabel or ns:T("SRC_MANUAL"),
    })
    ns.hudWasComplete[itemID] = (ns:GetItemCount(itemID, true) >= targetQty)
    ns:PreloadItem(itemID)

    if not ForevitaProfitDB.hudVisible then
        ForevitaProfitDB.hudVisible = true
        if ns.TrackerHUD then ns.TrackerHUD:Show() end
    end
    ns:RefreshAllUI()
    return true
end

function ns:SyncMissingToHud(materialsList, sourceLabel)
    if not ForevitaProfitDB then return 0 end
    local newList = {}
    local added = 0
    for _, mat in ipairs(materialsList or {}) do
        if mat.missing > 0 and added < 10 then
            table.insert(newList, {
                itemID = mat.itemID,
                target = mat.need,
                sourceLabel = sourceLabel or ns:T("SRC_ROUTE"),
            })
            ns.hudWasComplete[mat.itemID] = false
            ns:PreloadItem(mat.itemID)
            added = added + 1
        end
    end

    ForevitaProfitDB.hudTracked = newList
    ForevitaProfitDB.hudVisible = true
    if ns.TrackerHUD then ns.TrackerHUD:Show() end
    ns:RefreshAllUI()
    return added
end

function ns:RemoveHudItem(itemID)
    local list = ForevitaProfitDB and ForevitaProfitDB.hudTracked
    if not list then return end
    for idx, entry in ipairs(list) do
        if entry.itemID == itemID then
            table.remove(list, idx)
            ns.hudWasComplete[itemID] = nil
            break
        end
    end
    ns:RefreshAllUI()
end

function ns:ClearHudItems()
    if ForevitaProfitDB then
        ForevitaProfitDB.hudTracked = {}
        ns.hudWasComplete = {}
        ns:RefreshAllUI()
    end
end

function ns:GetHudTrackedList()
    local result = {}
    for _, entry in ipairs((ForevitaProfitDB and ForevitaProfitDB.hudTracked) or {}) do
        local meta = ns:GetItemMeta(entry.itemID)
        local have = ns:GetItemCount(entry.itemID, true)
        local target = math.max(1, tonumber(entry.target) or 1)
        table.insert(result, {
            itemID = entry.itemID,
            name = meta.name,
            icon = meta.icon,
            quality = meta.quality,
            have = have,
            target = target,
            missing = math.max(0, target - have),
            complete = (have >= target),
            sourceLabel = entry.sourceLabel,
        })
    end
    return result
end

local function SyncHudBaselineSilently()
    if not ForevitaProfitDB or not ForevitaProfitDB.hudTracked then return end
    for _, entry in ipairs(ForevitaProfitDB.hudTracked) do
        local target = math.max(1, tonumber(entry.target) or 1)
        ns.hudWasComplete[entry.itemID] = (ns:GetItemCount(entry.itemID, true) >= target)
    end
end

local function CheckHudCompletionSounds()
    if not hudSoundArmed then return end
    if not ForevitaProfitDB or not ForevitaProfitDB.hudTracked then return end

    for _, entry in ipairs(ForevitaProfitDB.hudTracked) do
        local itemID = entry.itemID
        local target = math.max(1, tonumber(entry.target) or 1)
        local have = ns:GetItemCount(itemID, true)
        local isComplete = (have >= target)

        if ns.hudWasComplete[itemID] == false and isComplete then
            local soundID = (SOUNDKIT and SOUNDKIT.IG_QUEST_LIST_COMPLETE) or 878
            PlaySound(soundID, "SFX")
            local meta = ns:GetItemMeta(itemID)
            ns:Print(ns:T("MSG_QUOTA_COMPLETE", ns.COLOR.GREEN_HEX, meta.name, have, target))
        end

        ns.hudWasComplete[itemID] = isComplete
    end
end

-- ----------------------------------------------------------------------------
-- Integracion con Mapa (C_Map.SetUserWaypoint), GatherMate2, Routes y TomTom
-- ----------------------------------------------------------------------------

local function FindRoutesForZone(mapID)
    if not ns:IsAddonLoaded("Routes") then return nil end
    local foundNames = {}

    if RoutesDB and RoutesDB.global and RoutesDB.global.routes then
        local mapInfo = C_Map and C_Map.GetMapInfo and C_Map.GetMapInfo(mapID)
        local candidates = { mapID, tostring(mapID) }
        if mapInfo and mapInfo.name then
            table.insert(candidates, mapInfo.name)
        end

        for _, key in ipairs(candidates) do
            local zoneRoutes = RoutesDB.global.routes[key]
            if type(zoneRoutes) == "table" then
                for routeName, _ in pairs(zoneRoutes) do
                    table.insert(foundNames, routeName)
                end
            end
        end
    end

    local routesAddon = LibStub and LibStub("AceAddon-3.0", true) and LibStub("AceAddon-3.0"):GetAddon("Routes", true)
    if routesAddon then
        if type(routesAddon.DrawWorldmapLines) == "function" then
            pcall(routesAddon.DrawWorldmapLines, routesAddon)
        end
        if type(routesAddon.DrawMinimapLines) == "function" then
            pcall(routesAddon.DrawMinimapLines, routesAddon)
        end
    end

    return foundNames
end

local function CountGatherMateNodes(mapID, gmType)
    if not ns:IsAddonLoaded("GatherMate2") then return nil end
    local dbMap = {
        ["Herb Gathering"] = GatherMate2HerbDB,
        ["Mining"]         = GatherMate2MineDB,
        ["Fishing"]        = GatherMate2FishDB,
    }
    local db = dbMap[gmType or "Herb Gathering"]
    if type(db) == "table" and type(db[mapID]) == "table" then
        local count = 0
        for _ in pairs(db[mapID]) do
            count = count + 1
        end
        return count
    end
    return 0
end

function ns:ActivateRouteOnMap(itemID, routeIndex)
    local data = ns.FarmRoutesData and ns.FarmRoutesData[itemID]
    if not data or not data.routes or #data.routes == 0 then
        return false, ns:T("MSG_NO_MAP_COORDS")
    end

    local route = data.routes[routeIndex or 1] or data.routes[1]
    local zoneText = ns:Loc(route.zoneName)
    local messages = {}
    local waypointSet = false

    -- 1. Waypoint nativo de Blizzard (C_Map.SetUserWaypoint)
    if route.mapID and route.x and route.y and C_Map and C_Map.SetUserWaypoint and UiMapPoint and UiMapPoint.CreateFromCoordinates then
        local canSet = true
        if C_Map.CanSetUserWaypointOnMap then
            local ok, res = pcall(C_Map.CanSetUserWaypointOnMap, route.mapID)
            canSet = ok and res
        end
        if canSet then
            local point = UiMapPoint.CreateFromCoordinates(route.mapID, route.x, route.y)
            local ok = pcall(C_Map.SetUserWaypoint, point)
            if ok then
                waypointSet = true
                if C_SuperTrack and C_SuperTrack.SetSuperTrackedUserWaypoint then
                    pcall(C_SuperTrack.SetSuperTrackedUserWaypoint, true)
                end
                table.insert(messages, ns:T("MSG_WAYPOINT_SET", zoneText, route.x * 100, route.y * 100))
            end
        end
    end

    -- 2. TomTom opcional si esta cargado
    if TomTom and type(TomTom.AddWaypoint) == "function" and route.mapID and route.x and route.y then
        pcall(TomTom.AddWaypoint, TomTom, route.mapID, route.x, route.y, {
            title = (data.name or "Material") .. " - " .. zoneText,
            from = ns.ADDON_NAME,
        })
        table.insert(messages, ns:T("MSG_TOMTOM_SET"))
    end

    -- 3. GatherMate2
    if ns:IsAddonLoaded("GatherMate2") and route.mapID then
        local nodeCount = CountGatherMateNodes(route.mapID, route.gathermateType)
        if nodeCount and nodeCount > 0 then
            table.insert(messages, ns:T("MSG_GM2_NODES", nodeCount))
        else
            table.insert(messages, ns:T("MSG_GM2_ACTIVE"))
        end
    end

    -- 4. Routes
    if ns:IsAddonLoaded("Routes") and route.mapID then
        local routeNames = FindRoutesForZone(route.mapID)
        if routeNames and #routeNames > 0 then
            table.insert(messages, ns:T("MSG_ROUTES_FOUND", table.concat(routeNames, ", ")))
        else
            table.insert(messages, ns:T("MSG_ROUTES_NONE"))
        end
    end

    -- 5. Abrir Mapa del Mundo en la zona objetivo
    if route.mapID and WorldMapFrame and not InCombatLockdown() then
        if OpenWorldMap then
            pcall(OpenWorldMap, route.mapID)
        elseif ShowUIPanel then
            pcall(ShowUIPanel, WorldMapFrame)
            if WorldMapFrame.SetMapID then
                pcall(WorldMapFrame.SetMapID, WorldMapFrame, route.mapID)
            end
        end
    elseif not waypointSet then
        table.insert(messages, ns:T("MSG_ZONE_SUGGESTED", zoneText))
    end

    local summary = table.concat(messages, " | ")
    if summary == "" then
        summary = ns:T("MSG_ROUTE_SHOWN", zoneText)
    end
    ns:Print(summary)
    return true, summary
end

-- ----------------------------------------------------------------------------
-- Controladores de UI y Comandos Slash (/fp, /forevitaprofit, /fct)
-- ----------------------------------------------------------------------------

function ns:RefreshAllUI()
    if ns.MainFrame and ns.MainFrame:IsShown() and ns.MainFrame.Refresh then
        ns.MainFrame:Refresh()
    end
    if ns.TrackerHUD and ns.TrackerHUD:IsShown() and ns.TrackerHUD.Refresh then
        ns.TrackerHUD:Refresh()
    end
end

function ns:ToggleMainFrame()
    if not ns.MainFrame then return end
    if ns.MainFrame:IsShown() then
        ns.MainFrame:Hide()
    else
        ns:ScanPlayerProfessions()
        ns.MainFrame:Show()
        ns.MainFrame:Refresh()
    end
end

function ns:ToggleTrackerHUD()
    if not ns.TrackerHUD then return end
    local show = not ns.TrackerHUD:IsShown()
    if ForevitaProfitDB then
        ForevitaProfitDB.hudVisible = show
    end
    if show then
        ns.TrackerHUD:Show()
        ns.TrackerHUD:Refresh()
    else
        ns.TrackerHUD:Hide()
    end
end

local function RegisterSlashCommands()
    SLASH_FOREVITAPROFIT1 = "/fp"
    SLASH_FOREVITAPROFIT2 = "/forevitaprofit"
    SLASH_FOREVITAPROFIT3 = "/fct"
    SlashCmdList["FOREVITAPROFIT"] = function(msg)
        local cmd = string.lower(string.trim(msg or ""))
        local arg1, arg2 = string.match(cmd, "^(%S+)%s*(.*)$")
        arg1 = arg1 or ""
        arg2 = arg2 or ""

        if arg1 == "" or arg1 == "show" or arg1 == "toggle" then
            ns:ToggleMainFrame()
        elseif arg1 == "mini" or arg1 == "hud" then
            ns:ToggleTrackerHUD()
        elseif arg1 == "scan" then
            ns:ScanPlayerProfessions()
            ns:PreloadAllDatabaseItems()
            ns:RefreshAllUI()
            ns:Print(ns:T("MSG_RESCANNED"))
        elseif arg1 == "lock" then
            if ForevitaProfitDB then
                ForevitaProfitDB.hudLocked = not ForevitaProfitDB.hudLocked
                ns:Print(ForevitaProfitDB.hudLocked and ns:T("MSG_HUD_LOCKED") or ns:T("MSG_HUD_UNLOCKED"))
                if ns.TrackerHUD and ns.TrackerHUD.UpdateLockVisual then
                    ns.TrackerHUD:UpdateLockVisual()
                end
            end
        elseif arg1 == "lang" then
            ns:ToggleLanguage(arg2 ~= "" and arg2 or nil)
        elseif arg1 == "reset" then
            if ForevitaProfitDB then
                ForevitaProfitDB.mainFramePos = nil
                ForevitaProfitDB.hudPos = nil
            end
            if ns.MainFrame then
                ns.MainFrame:ClearAllPoints()
                ns.MainFrame:SetPoint("CENTER", UIParent, "CENTER", 0, 0)
            end
            if ns.TrackerHUD then
                ns.TrackerHUD:ClearAllPoints()
                ns.TrackerHUD:SetPoint("TOPRIGHT", UIParent, "TOPRIGHT", -40, -220)
            end
            ns:Print(ns:T("MSG_POS_RESET"))
        else
            ns:Print(ns:T("HELP_TITLE"))
            DEFAULT_CHAT_FRAME:AddMessage(ns:T("HELP_FP"))
            DEFAULT_CHAT_FRAME:AddMessage(ns:T("HELP_MINI"))
            DEFAULT_CHAT_FRAME:AddMessage(ns:T("HELP_LOCK"))
            DEFAULT_CHAT_FRAME:AddMessage(ns:T("HELP_SCAN"))
            DEFAULT_CHAT_FRAME:AddMessage(ns:T("HELP_LANG"))
            DEFAULT_CHAT_FRAME:AddMessage(ns:T("HELP_RESET"))
        end
    end
end

-- ----------------------------------------------------------------------------
-- Frame de Eventos Principales
-- ----------------------------------------------------------------------------

local eventFrame = CreateFrame("Frame")
local function SafeRegisterEvent(evName)
    if C_EventUtils and C_EventUtils.IsEventValid and not C_EventUtils.IsEventValid(evName) then
        return
    end
    pcall(eventFrame.RegisterEvent, eventFrame, evName)
end

SafeRegisterEvent("ADDON_LOADED")
SafeRegisterEvent("PLAYER_LOGIN")
SafeRegisterEvent("BAG_UPDATE")
SafeRegisterEvent("BAG_UPDATE_DELAYED")
SafeRegisterEvent("SKILL_LINES_CHANGED")
SafeRegisterEvent("BANKFRAME_OPENED")
SafeRegisterEvent("PLAYERBANKSLOTS_CHANGED")
SafeRegisterEvent("TRADE_SKILL_SHOW")
SafeRegisterEvent("TRADE_SKILL_UPDATE")
SafeRegisterEvent("TRADE_SKILL_LIST_UPDATE")

eventFrame:SetScript("OnEvent", function(_, event, arg1)
    if event == "ADDON_LOADED" and arg1 == addonName then
        ForevitaProfitDB = DeepCopyDefaults(ForevitaProfitDB, DEFAULT_DB)
        RegisterSlashCommands()

        for _, entry in ipairs(ForevitaProfitDB.hudTracked or {}) do
            ns.hudWasComplete[entry.itemID] = (ns:GetItemCount(entry.itemID, true) >= (entry.target or 1))
        end

        if ns.CreateMainFrame then
            ns:CreateMainFrame()
        end
        if ns.CreateTrackerHUD then
            ns:CreateTrackerHUD()
        end
    elseif event == "PLAYER_LOGIN" then
        ns:ScanPlayerProfessions()
        ns:PreloadAllDatabaseItems()

        if ForevitaProfitDB then
            local currentRank = ns:GetProfessionSkill(ForevitaProfitDB.selectedProfession)
            if currentRank == 0 then
                for _, key in ipairs(ns.ProfessionOrder) do
                    if ns:GetProfessionSkill(key) > 0 then
                        ForevitaProfitDB.selectedProfession = key
                        break
                    end
                end
            end

            if ForevitaProfitDB.hudVisible and ns.TrackerHUD then
                ns.TrackerHUD:Show()
                ns.TrackerHUD:Refresh()
            end
        end

        if C_Timer and C_Timer.After then
            C_Timer.After(1.5, function()
                SyncHudBaselineSilently()
                hudSoundArmed = true
            end)
        else
            SyncHudBaselineSilently()
            hudSoundArmed = true
        end

        ns:Print(ns:T("MSG_LOADED", ns.VERSION))
    elseif event == "BAG_UPDATE" or event == "BAG_UPDATE_DELAYED" or event == "PLAYERBANKSLOTS_CHANGED" or event == "BANKFRAME_OPENED" then
        CheckHudCompletionSounds()
        ScheduleUIRefresh(0.08)
    elseif event == "SKILL_LINES_CHANGED" or event == "TRADE_SKILL_SHOW" or event == "TRADE_SKILL_UPDATE" or event == "TRADE_SKILL_LIST_UPDATE" then
        ns:ScanPlayerProfessions()
        ScheduleUIRefresh(0.10)
    end
end)
