-- ============================================================================
-- ForevitaProfit - Data/ProfessionsData.lua
-- Tablas estructuradas 1-300 y recetas de crafteo bilingues (EN / ES)
-- Compatible con WoW Forever (16001) y WoW Classic Era (11503 - 11508).
-- ============================================================================

local _, ns = ...

ns.ProfessionOrder = {
    "ALCHEMY",
    "TAILORING",
    "BLACKSMITHING",
    "ENGINEERING",
    "ENCHANTING",
    "LEATHERWORKING",
    "COOKING",
    "FIRST_AID",
}

-- Mapeo multi-idioma de nombres de profesion (enUS / esES / esMX) -> clave canonica
ns.ProfessionNameMap = {
    ["Alchemy"]           = "ALCHEMY",
    ["Alquimia"]          = "ALCHEMY",
    ["Tailoring"]         = "TAILORING",
    ["Sastrería"]         = "TAILORING",
    ["Sastreria"]         = "TAILORING",
    ["Blacksmithing"]     = "BLACKSMITHING",
    ["Herrería"]          = "BLACKSMITHING",
    ["Herreria"]          = "BLACKSMITHING",
    ["Engineering"]       = "ENGINEERING",
    ["Ingeniería"]        = "ENGINEERING",
    ["Ingenieria"]        = "ENGINEERING",
    ["Enchanting"]        = "ENCHANTING",
    ["Encantamiento"]     = "ENCHANTING",
    ["Leatherworking"]    = "LEATHERWORKING",
    ["Peletería"]         = "LEATHERWORKING",
    ["Peleteria"]         = "LEATHERWORKING",
    ["Cooking"]           = "COOKING",
    ["Cocina"]            = "COOKING",
    ["First Aid"]         = "FIRST_AID",
    ["Primeros auxilios"] = "FIRST_AID",
    ["Primeros Auxilios"] = "FIRST_AID",
}

ns.ProfessionsData = {
    -- ========================================================================
    -- ALCHEMY / ALQUIMIA (1 - 300) COMPLETE
    -- ========================================================================
    ALCHEMY = {
        key = "ALCHEMY",
        nameES = "Alquimia",
        nameEN = "Alchemy",
        spellID = 2259,
        icon = "Interface\\Icons\\Trade_Alchemy",
        isComplete = true,
        isTemplate = false,
        notes = {
            es = "Ruta optima 1-300 priorizando hierbas farmables en instancias (Maraudon / Dire Maul) y recetas rentables en WoW Forever.",
            en = "Optimal 1-300 path prioritizing uncontested instance herbs (Maraudon / Dire Maul) and high-demand WoW Forever recipes.",
        },
        brackets = {
            {
                minSkill = 1, maxSkill = 60,
                recipeName = "Minor Healing Potion",
                recipeID = 118, craftCount = 60,
                source = { es = "Entrenador", en = "Trainer" },
                notes = {
                    es = "Guarda las pociones creadas: se reutilizan directamente en el tramo 60-110.",
                    en = "Keep the crafted potions: they are reused directly in the 60-110 bracket.",
                },
                produces = { itemID = 118, count = 1 },
                reagents = {
                    { itemID = 2447, count = 1, fallbackName = "Peacebloom" },
                    { itemID = 765,  count = 1, fallbackName = "Silverleaf" },
                    { itemID = 3371, count = 1, fallbackName = "Empty Vial" },
                },
            },
            {
                minSkill = 60, maxSkill = 110,
                recipeName = "Lesser Healing Potion",
                recipeID = 858, craftCount = 55,
                source = { es = "Entrenador", en = "Trainer" },
                notes = {
                    es = "Aprovecha las Minor Healing Potion del tramo 1-60; solo requiere añadir Briarthorn.",
                    en = "Upgrades the Minor Healing Potions from 1-60; only needs Briarthorn.",
                },
                produces = { itemID = 858, count = 1 },
                reagents = {
                    { itemID = 118,  count = 1, fallbackName = "Minor Healing Potion" },
                    { itemID = 2450, count = 1, fallbackName = "Briarthorn" },
                },
            },
            {
                minSkill = 110, maxSkill = 140,
                recipeName = "Healing Potion",
                recipeID = 929, craftCount = 35,
                source = { es = "Entrenador", en = "Trainer" },
                notes = {
                    es = "Ruta directa con Bruiseweed + Briarthorn sin depender de pesca.",
                    en = "Direct route using Bruiseweed + Briarthorn without requiring fishing.",
                },
                produces = { itemID = 929, count = 1 },
                reagents = {
                    { itemID = 2453, count = 1, fallbackName = "Bruiseweed" },
                    { itemID = 2450, count = 1, fallbackName = "Briarthorn" },
                    { itemID = 3372, count = 1, fallbackName = "Leaded Vial" },
                },
            },
            {
                minSkill = 140, maxSkill = 155,
                recipeName = "Lesser Mana Potion",
                recipeID = 3385, craftCount = 20,
                source = { es = "Entrenador", en = "Trainer" },
                notes = {
                    es = "Alternativa economica con Mageroyal + Stranglekelp costera antes de pasar a Kingsblood.",
                    en = "Budget bridge using Mageroyal + coastal Stranglekelp before moving to Kingsblood.",
                },
                produces = { itemID = 3385, count = 1 },
                reagents = {
                    { itemID = 785,  count = 1, fallbackName = "Mageroyal" },
                    { itemID = 3820, count = 1, fallbackName = "Stranglekelp" },
                    { itemID = 3371, count = 1, fallbackName = "Empty Vial" },
                },
            },
            {
                minSkill = 155, maxSkill = 185,
                recipeName = "Greater Healing Potion",
                recipeID = 1710, craftCount = 35,
                source = { es = "Entrenador", en = "Trainer" },
                notes = {
                    es = "Liferoot + Kingsblood abundan en riberas de Wetlands, Hillsbrad y Stranglethorn.",
                    en = "Liferoot + Kingsblood are abundant along Wetlands, Hillsbrad, and STV rivers.",
                },
                produces = { itemID = 1710, count = 1 },
                reagents = {
                    { itemID = 3357, count = 1, fallbackName = "Liferoot" },
                    { itemID = 3356, count = 1, fallbackName = "Kingsblood" },
                    { itemID = 3372, count = 1, fallbackName = "Leaded Vial" },
                },
            },
            {
                minSkill = 185, maxSkill = 215,
                recipeName = "Elixir of Agility",
                recipeID = 8949, craftCount = 35,
                source = { es = "Entrenador", en = "Trainer" },
                notes = {
                    es = "Buena demanda en subasta para rogues y hunters en leveo.",
                    en = "Strong AH demand from leveling rogues and hunters.",
                },
                produces = { itemID = 8949, count = 1 },
                reagents = {
                    { itemID = 3820, count = 1, fallbackName = "Stranglekelp" },
                    { itemID = 3821, count = 1, fallbackName = "Goldthorn" },
                    { itemID = 3372, count = 1, fallbackName = "Leaded Vial" },
                },
            },
            {
                minSkill = 215, maxSkill = 230,
                recipeName = "Elixir of Greater Defense",
                recipeID = 8951, craftCount = 20,
                source = { es = "Entrenador", en = "Trainer" },
                notes = {
                    es = "Puente limpio hasta 230 usando Wild Steelbloom y Goldthorn.",
                    en = "Clean bridge to 230 using Wild Steelbloom and Goldthorn.",
                },
                produces = { itemID = 8951, count = 1 },
                reagents = {
                    { itemID = 3355, count = 1, fallbackName = "Wild Steelbloom" },
                    { itemID = 3821, count = 1, fallbackName = "Goldthorn" },
                    { itemID = 3372, count = 1, fallbackName = "Leaded Vial" },
                },
            },
            {
                minSkill = 230, maxSkill = 250,
                recipeName = "Superior Healing Potion",
                recipeID = 3928, craftCount = 25,
                source = { es = "Entrenador", en = "Trainer" },
                notes = {
                    es = "Sungrass + Khadgar's Whisker: facil de reunir en Hinterlands y Feralas.",
                    en = "Sungrass + Khadgar's Whisker: fast loop in Hinterlands and Feralas.",
                },
                produces = { itemID = 3928, count = 1 },
                reagents = {
                    { itemID = 8838, count = 1, fallbackName = "Sungrass" },
                    { itemID = 3358, count = 1, fallbackName = "Khadgar's Whisker" },
                    { itemID = 8925, count = 1, fallbackName = "Crystal Vial" },
                },
            },
            {
                minSkill = 250, maxSkill = 265,
                recipeName = "Elixir of Greater Agility",
                recipeID = 9187, craftCount = 20,
                source = { es = "Entrenador", en = "Trainer" },
                notes = {
                    es = "Consumible util en raid y PvP; aprovecha Sungrass y Goldthorn sobrantes.",
                    en = "Useful raid/PvP consumable; burns leftover Sungrass and Goldthorn profitably.",
                },
                produces = { itemID = 9187, count = 1 },
                reagents = {
                    { itemID = 8838, count = 1, fallbackName = "Sungrass" },
                    { itemID = 3821, count = 1, fallbackName = "Goldthorn" },
                    { itemID = 8925, count = 1, fallbackName = "Crystal Vial" },
                },
            },
            {
                minSkill = 265, maxSkill = 285,
                recipeName = "Superior Mana Potion",
                recipeID = 13443, craftCount = 25,
                source = { es = "Entrenador / Vendedor", en = "Trainer / Vendor" },
                notes = {
                    es = "Blindweed se farmea sin competencia en Maraudon (sigilo) y Swamp of Sorrows.",
                    en = "Blindweed is uncontested in Maraudon (stealth) and Swamp of Sorrows.",
                },
                produces = { itemID = 13443, count = 1 },
                reagents = {
                    { itemID = 8838, count = 2, fallbackName = "Sungrass" },
                    { itemID = 8839, count = 2, fallbackName = "Blindweed" },
                    { itemID = 8925, count = 1, fallbackName = "Crystal Vial" },
                },
            },
            {
                minSkill = 285, maxSkill = 300,
                recipeName = "Major Healing Potion",
                recipeID = 13446, craftCount = 20,
                source = { es = "Vendedor: Evie Whirlbrew (Winterspring)", en = "Vendor: Evie Whirlbrew (Winterspring)" },
                notes = {
                    es = "Receta limitada en Everlook. Alternativa: Greater Arcane Elixir (285+) con Dreamfoil.",
                    en = "Limited-stock vendor recipe in Everlook. Alternative: Greater Arcane Elixir (285+).",
                },
                produces = { itemID = 13446, count = 1 },
                reagents = {
                    { itemID = 13464, count = 2, fallbackName = "Golden Sansam" },
                    { itemID = 13465, count = 1, fallbackName = "Mountain Silversage" },
                    { itemID = 8925,  count = 1, fallbackName = "Crystal Vial" },
                },
            },
        },
    },

    -- ========================================================================
    -- TAILORING / SASTRERIA (1 - 300) COMPLETE
    -- ========================================================================
    TAILORING = {
        key = "TAILORING",
        nameES = "Sastrería",
        nameEN = "Tailoring",
        spellID = 3908,
        icon = "Interface\\Icons\\Trade_Tailoring",
        isComplete = true,
        isTemplate = false,
        notes = {
            es = "Ruta optima 1-300 con consolidacion automatica de madejas (Bolts). Si empiezas desde 1, los Bolts creados se descuentan de los tramos siguientes.",
            en = "Optimal 1-300 path with automatic Bolt netting. Bolts crafted in earlier steps are credited toward later recipes.",
        },
        brackets = {
            {
                minSkill = 1, maxSkill = 45,
                recipeName = "Bolt of Linen Cloth",
                recipeID = 2996, craftCount = 80,
                source = { es = "Entrenador", en = "Trainer" },
                notes = {
                    es = "Convierte toda tu Linen Cloth en madejas para usar en los guantes y capas.",
                    en = "Convert your Linen Cloth into bolts for gloves and capes.",
                },
                produces = { itemID = 2996, count = 1 },
                reagents = {
                    { itemID = 2589, count = 2, fallbackName = "Linen Cloth" },
                },
            },
            {
                minSkill = 45, maxSkill = 70,
                recipeName = "Heavy Linen Gloves",
                recipeID = 2950, craftCount = 30,
                source = { es = "Entrenador", en = "Trainer" },
                notes = {
                    es = "Compra Coarse Thread al vendedor de sastreria; nunca en subasta.",
                    en = "Buy Coarse Thread from tailoring vendors; never overpay on the AH.",
                },
                produces = { itemID = 2950, count = 1 },
                reagents = {
                    { itemID = 2996, count = 2, fallbackName = "Bolt of Linen Cloth" },
                    { itemID = 2320, count = 1, fallbackName = "Coarse Thread" },
                },
            },
            {
                minSkill = 70, maxSkill = 75,
                recipeName = "Reinforced Linen Cape",
                recipeID = 2580, craftCount = 7,
                source = { es = "Entrenador", en = "Trainer" },
                notes = {
                    es = "Empujon final hasta 75 antes de pasar a Wool Cloth.",
                    en = "Final push to 75 before switching to Wool Cloth.",
                },
                produces = { itemID = 2580, count = 1 },
                reagents = {
                    { itemID = 2996, count = 2, fallbackName = "Bolt of Linen Cloth" },
                    { itemID = 2320, count = 3, fallbackName = "Coarse Thread" },
                },
            },
            {
                minSkill = 75, maxSkill = 105,
                recipeName = "Bolt of Woolen Cloth",
                recipeID = 2997, craftCount = 65,
                source = { es = "Entrenador", en = "Trainer" },
                notes = {
                    es = "Cada madeja usa 3x Wool Cloth. Farmeable rapido en Stockades / SFK / Hillsbrad.",
                    en = "3x Wool Cloth per bolt. Fast farming in Stockades / SFK / Hillsbrad.",
                },
                produces = { itemID = 2997, count = 1 },
                reagents = {
                    { itemID = 2592, count = 3, fallbackName = "Wool Cloth" },
                },
            },
            {
                minSkill = 105, maxSkill = 110,
                recipeName = "Gray Woolen Shirt",
                recipeID = 2587, craftCount = 7,
                source = { es = "Entrenador", en = "Trainer" },
                notes = {
                    es = "Requiere Gray Dye y Fine Thread del vendedor de suministros de sastreria.",
                    en = "Requires Gray Dye and Fine Thread from tailoring supplies vendors.",
                },
                produces = { itemID = 2587, count = 1 },
                reagents = {
                    { itemID = 2997, count = 2, fallbackName = "Bolt of Woolen Cloth" },
                    { itemID = 2321, count = 1, fallbackName = "Fine Thread" },
                    { itemID = 4340, count = 1, fallbackName = "Gray Dye" },
                },
            },
            {
                minSkill = 110, maxSkill = 125,
                recipeName = "Double-stitched Woolen Shoulders",
                recipeID = 4314, craftCount = 17,
                source = { es = "Entrenador", en = "Trainer" },
                notes = {
                    es = "Receta fiable para cerrar el tramo de lana; puedes desencantar o vender las piezas.",
                    en = "Reliable wrap-up for Wool tier; vendor or disenchant the crafted shoulders.",
                },
                produces = { itemID = 4314, count = 1 },
                reagents = {
                    { itemID = 2997, count = 3, fallbackName = "Bolt of Woolen Cloth" },
                    { itemID = 2321, count = 2, fallbackName = "Fine Thread" },
                },
            },
            {
                minSkill = 125, maxSkill = 145,
                recipeName = "Bolt of Silk Cloth",
                recipeID = 4305, craftCount = 140,
                source = { es = "Entrenador", en = "Trainer" },
                notes = {
                    es = "Silk Cloth cae masivamente en Scarlet Monastery (Armory/Cathedral AoE).",
                    en = "Silk Cloth drops in huge stacks in Scarlet Monastery (Armory/Cathedral AoE).",
                },
                produces = { itemID = 4305, count = 1 },
                reagents = {
                    { itemID = 4306, count = 4, fallbackName = "Silk Cloth" },
                },
            },
            {
                minSkill = 145, maxSkill = 160,
                recipeName = "Azure Silk Hood",
                recipeID = 7048, craftCount = 18,
                source = { es = "Entrenador", en = "Trainer" },
                notes = {
                    es = "Usa Blue Dye de vendedor (muy barato).",
                    en = "Uses cheap vendor Blue Dye.",
                },
                produces = { itemID = 7048, count = 1 },
                reagents = {
                    { itemID = 4305, count = 2, fallbackName = "Bolt of Silk Cloth" },
                    { itemID = 6260, count = 2, fallbackName = "Blue Dye" },
                    { itemID = 2321, count = 1, fallbackName = "Fine Thread" },
                },
            },
            {
                minSkill = 160, maxSkill = 185,
                recipeName = "Silk Headband",
                recipeID = 7050, craftCount = 26,
                source = { es = "Entrenador", en = "Trainer" },
                notes = {
                    es = "Alternativa directa sin tintes hasta desbloquear Crimson Silk Vest.",
                    en = "Direct dye-free bridge until Crimson Silk Vest unlocks.",
                },
                produces = { itemID = 7050, count = 1 },
                reagents = {
                    { itemID = 4305, count = 3, fallbackName = "Bolt of Silk Cloth" },
                    { itemID = 2321, count = 2, fallbackName = "Fine Thread" },
                },
            },
            {
                minSkill = 185, maxSkill = 205,
                recipeName = "Crimson Silk Vest",
                recipeID = 7058, craftCount = 22,
                source = { es = "Entrenador", en = "Trainer" },
                notes = {
                    es = "Sube facil a 205 (y hasta 215 en amarillo si te sobra Silk Cloth).",
                    en = "Easy path to 205 (and up to 215 if you have extra Silk Cloth).",
                },
                produces = { itemID = 7058, count = 1 },
                reagents = {
                    { itemID = 4305, count = 4, fallbackName = "Bolt of Silk Cloth" },
                    { itemID = 2604, count = 2, fallbackName = "Red Dye" },
                    { itemID = 2321, count = 2, fallbackName = "Fine Thread" },
                },
            },
            {
                minSkill = 205, maxSkill = 220,
                recipeName = "Bolt of Mageweave",
                recipeID = 4339, craftCount = 120,
                source = { es = "Entrenador", en = "Trainer" },
                notes = {
                    es = "5x Mageweave Cloth por madeja. Farmeable rapido en Zul'Farrak o Tanaris.",
                    en = "5x Mageweave Cloth per bolt. Fast farming in Zul'Farrak or Tanaris.",
                },
                produces = { itemID = 4339, count = 1 },
                reagents = {
                    { itemID = 4338, count = 5, fallbackName = "Mageweave Cloth" },
                },
            },
            {
                minSkill = 220, maxSkill = 250,
                recipeName = "Black Mageweave Gloves",
                recipeID = 10003, craftCount = 35,
                source = { es = "Entrenador", en = "Trainer" },
                notes = {
                    es = "Compra Heavy Silken Thread al vendedor. Alternativa 230+: Black Mageweave Headband.",
                    en = "Buy Heavy Silken Thread from vendors. 230+ alt: Black Mageweave Headband.",
                },
                produces = { itemID = 10003, count = 1 },
                reagents = {
                    { itemID = 4339, count = 2, fallbackName = "Bolt of Mageweave" },
                    { itemID = 8343, count = 2, fallbackName = "Heavy Silken Thread" },
                },
            },
            {
                minSkill = 250, maxSkill = 260,
                recipeName = "Bolt of Runecloth",
                recipeID = 14048, craftCount = 175,
                source = { es = "Entrenador", en = "Trainer" },
                notes = {
                    es = "5x Runecloth por madeja. Dire Maul Este (satyrs) o Tyr's Hand son excelentes.",
                    en = "5x Runecloth per bolt. Dire Maul East (satyrs) or Tyr's Hand are ideal.",
                },
                produces = { itemID = 14048, count = 1 },
                reagents = {
                    { itemID = 14047, count = 5, fallbackName = "Runecloth" },
                },
            },
            {
                minSkill = 260, maxSkill = 280,
                recipeName = "Runecloth Belt",
                recipeID = 13856, craftCount = 25,
                source = { es = "Entrenador", en = "Trainer" },
                notes = {
                    es = "La opcion mas eficiente hasta 280: no gasta Rugged Leather.",
                    en = "Most efficient option to 280: requires no Rugged Leather.",
                },
                produces = { itemID = 13856, count = 1 },
                reagents = {
                    { itemID = 14048, count = 3, fallbackName = "Bolt of Runecloth" },
                    { itemID = 14341, count = 1, fallbackName = "Rune Thread" },
                },
            },
            {
                minSkill = 280, maxSkill = 300,
                recipeName = "Runecloth Gloves",
                recipeID = 13863, craftCount = 25,
                source = { es = "Vendedor: Qia (Everlook, Winterspring)", en = "Vendor: Qia (Everlook, Winterspring)" },
                notes = {
                    es = "Patron limitado de Qia. Alternativa sin cuero: Brightcloth Cloak (275+) o Runecloth Bag (260+).",
                    en = "Limited pattern sold by Qia. Leather-free alt: Brightcloth Cloak (275+) or Runecloth Bag (260+).",
                },
                produces = { itemID = 13863, count = 1 },
                reagents = {
                    { itemID = 14048, count = 4, fallbackName = "Bolt of Runecloth" },
                    { itemID = 8170,  count = 4, fallbackName = "Rugged Leather" },
                    { itemID = 14341, count = 1, fallbackName = "Rune Thread" },
                },
            },
        },
    },

    -- ========================================================================
    -- STRUCTURED TEMPLATES FOR REMAINING PROFESSIONS (WoW Forever Ready)
    -- ========================================================================
    BLACKSMITHING = {
        key = "BLACKSMITHING",
        nameES = "Herrería",
        nameEN = "Blacksmithing",
        spellID = 2018,
        icon = "Interface\\Icons\\Trade_BlackSmithing",
        isComplete = false,
        isTemplate = true,
        notes = {
            es = "Plantilla base lista para completar con los tramos especificos de Herreria en WoW Forever.",
            en = "Starter template ready to expand with WoW Forever Blacksmithing brackets.",
        },
        brackets = {
            {
                minSkill = 1, maxSkill = 75,
                recipeName = "Rough Sharpening Stone / Copper Bracers",
                recipeID = 2862, craftCount = 40,
                source = { es = "Entrenador", en = "Trainer" },
                notes = {
                    es = "Plantilla 1-75 con Rough Stone y Copper Bar.",
                    en = "1-75 template using Rough Stone and Copper Bar.",
                },
                reagents = {
                    { itemID = 2835, count = 1, fallbackName = "Rough Stone" },
                    { itemID = 2840, count = 2, fallbackName = "Copper Bar" },
                },
            },
            {
                minSkill = 75, maxSkill = 150,
                recipeName = "Bronze / Silver Tiers (75-150)",
                recipeID = nil, craftCount = 50,
                source = { es = "Entrenador", en = "Trainer" },
                notes = {
                    es = "Añade aqui tus recetas de Bronce/Plata (Rough Bronze Leggings, Silvered Bronze Boots).",
                    en = "Expand with Bronze/Silver recipes (Rough Bronze Leggings, Silvered Bronze Boots).",
                },
                reagents = {
                    { itemID = 2840, count = 2, fallbackName = "Copper Bar" },
                },
            },
            {
                minSkill = 150, maxSkill = 225,
                recipeName = "Iron / Mithril Tiers (150-225)",
                recipeID = nil, craftCount = 50,
                source = { es = "Entrenador", en = "Trainer" },
                notes = {
                    es = "Añade aqui Golden Scale Bracers / Mithril Scale Bracers / Heavy Grinding Stone.",
                    en = "Expand with Golden Scale Bracers / Mithril Scale Bracers / Heavy Grinding Stone.",
                },
                reagents = {
                    { itemID = 2840, count = 2, fallbackName = "Copper Bar" },
                },
            },
            {
                minSkill = 225, maxSkill = 300,
                recipeName = "Thorium / Imperial Tiers (225-300)",
                recipeID = nil, craftCount = 45,
                source = { es = "Entrenador / Misiones", en = "Trainer / Quests" },
                notes = {
                    es = "Añade aqui Thorium Bracers / Imperial Plate Belt / Enchanted Thorium.",
                    en = "Expand with Thorium Bracers / Imperial Plate Belt / Enchanted Thorium.",
                },
                reagents = {
                    { itemID = 12359, count = 8, fallbackName = "Thorium Bar" },
                },
            },
        },
    },

    ENGINEERING = {
        key = "ENGINEERING",
        nameES = "Ingeniería",
        nameEN = "Engineering",
        spellID = 4036,
        icon = "Interface\\Icons\\Trade_Engineering",
        isComplete = false,
        isTemplate = true,
        notes = {
            es = "Plantilla base lista para completar con los tramos 1-300 de Ingenieria.",
            en = "Starter template ready to expand with Engineering 1-300 brackets.",
        },
        brackets = {
            {
                minSkill = 1, maxSkill = 75,
                recipeName = "Rough Blasting Powder -> Copper Tube",
                recipeID = nil, craftCount = 50,
                source = { es = "Entrenador", en = "Trainer" },
                notes = { es = "Base inicial con Rough Stone y Copper Bar.", en = "Starter tier with Rough Stone and Copper Bar." },
                reagents = {
                    { itemID = 2835, count = 1, fallbackName = "Rough Stone" },
                    { itemID = 2840, count = 1, fallbackName = "Copper Bar" },
                },
            },
            {
                minSkill = 75, maxSkill = 150,
                recipeName = "Heavy Blasting Powder -> Bronze Framework",
                recipeID = nil, craftCount = 45,
                source = { es = "Entrenador", en = "Trainer" },
                notes = { es = "Completa con Coarse/Heavy Stone, Bronze Bar y Wool.", en = "Expand with Coarse/Heavy Stone, Bronze Bar and Wool." },
                reagents = {
                    { itemID = 2592, count = 1, fallbackName = "Wool Cloth" },
                },
            },
            {
                minSkill = 150, maxSkill = 225,
                recipeName = "Solid Blasting Powder -> Mithril Tube",
                recipeID = nil, craftCount = 40,
                source = { es = "Entrenador", en = "Trainer" },
                notes = { es = "Completa con Solid Stone, Iron/Mithril Bar y Mageweave.", en = "Expand with Solid Stone, Iron/Mithril Bar and Mageweave." },
                reagents = {
                    { itemID = 4338, count = 2, fallbackName = "Mageweave Cloth" },
                },
            },
            {
                minSkill = 225, maxSkill = 300,
                recipeName = "Dense Blasting Powder -> Thorium Widget / Rifle",
                recipeID = nil, craftCount = 45,
                source = { es = "Entrenador / Esquemas", en = "Trainer / Schematics" },
                notes = { es = "Completa con Dense Stone, Thorium Bar y Runecloth.", en = "Expand with Dense Stone, Thorium Bar and Runecloth." },
                reagents = {
                    { itemID = 12359, count = 3, fallbackName = "Thorium Bar" },
                    { itemID = 14047, count = 1, fallbackName = "Runecloth" },
                },
            },
        },
    },

    ENCHANTING = {
        key = "ENCHANTING",
        nameES = "Encantamiento",
        nameEN = "Enchanting",
        spellID = 7411,
        icon = "Interface\\Icons\\Trade_Engraving",
        isComplete = false,
        isTemplate = true,
        notes = {
            es = "Plantilla base lista para completar con los tramos 1-300 de Encantamiento y polvos de desencantado.",
            en = "Starter template ready to expand with Enchanting 1-300 brackets.",
        },
        brackets = {
            {
                minSkill = 1, maxSkill = 75,
                recipeName = "Runed Copper Rod + Enchant Bracer: Minor Health",
                recipeID = nil, craftCount = 60,
                source = { es = "Entrenador", en = "Trainer" },
                notes = { es = "Base inicial con Strange Dust.", en = "Starter tier with Strange Dust." },
                reagents = {
                    { itemID = 10940, count = 1, fallbackName = "Strange Dust" },
                },
            },
            {
                minSkill = 75, maxSkill = 150,
                recipeName = "Greater Magic / Soul Dust Tiers",
                recipeID = nil, craftCount = 50,
                source = { es = "Entrenador", en = "Trainer" },
                notes = { es = "Añade Lesser/Greater Astral Essence y Soul Dust.", en = "Expand with Lesser/Greater Astral Essence and Soul Dust." },
                reagents = {
                    { itemID = 10940, count = 2, fallbackName = "Strange Dust" },
                },
            },
            {
                minSkill = 150, maxSkill = 225,
                recipeName = "Vision Dust / Mystic Essence Tiers",
                recipeID = nil, craftCount = 50,
                source = { es = "Entrenador", en = "Trainer" },
                notes = { es = "Desencanta piezas de Sastreria (Black Mageweave) para abaratar este tramo.", en = "Disenchant Tailoring greens (Black Mageweave) to save gold." },
                reagents = {
                    { itemID = 16204, count = 1, fallbackName = "Illusion Dust" },
                },
            },
            {
                minSkill = 225, maxSkill = 300,
                recipeName = "Dream Dust -> Illusion Dust + Greater Eternal",
                recipeID = nil, craftCount = 50,
                source = { es = "Entrenador / Formulas", en = "Trainer / Formulas" },
                notes = { es = "Tramo final 265-300 ideal con Illusion Dust (Cloak: Superior Defense).", en = "265-300 ideal with Illusion Dust (Cloak: Superior Defense)." },
                reagents = {
                    { itemID = 16204, count = 4, fallbackName = "Illusion Dust" },
                },
            },
        },
    },

    LEATHERWORKING = {
        key = "LEATHERWORKING",
        nameES = "Peletería",
        nameEN = "Leatherworking",
        spellID = 2108,
        icon = "Interface\\Icons\\Trade_LeatherWorking",
        isComplete = false,
        isTemplate = true,
        notes = {
            es = "Plantilla base lista para completar con los tramos 1-300 de Peleteria (incluye sets custom de WoW Forever).",
            en = "Starter template ready to expand with WoW Forever Leatherworking brackets.",
        },
        brackets = {
            {
                minSkill = 1, maxSkill = 75,
                recipeName = "Light Leather -> Embossed Leather Boots",
                recipeID = nil, craftCount = 55,
                source = { es = "Entrenador", en = "Trainer" },
                notes = { es = "Usa Light Leather y Coarse Thread.", en = "Uses Light Leather and Coarse Thread." },
                reagents = {
                    { itemID = 2318, count = 4, fallbackName = "Light Leather" },
                    { itemID = 2320, count = 1, fallbackName = "Coarse Thread" },
                },
            },
            {
                minSkill = 75, maxSkill = 150,
                recipeName = "Medium Leather -> Dark Leather / Hillman",
                recipeID = nil, craftCount = 50,
                source = { es = "Entrenador", en = "Trainer" },
                notes = { es = "Añade Medium Leather, Salt y Fine Thread.", en = "Expand with Medium Leather, Salt, and Fine Thread." },
                reagents = {
                    { itemID = 2318, count = 4, fallbackName = "Light Leather" },
                    { itemID = 2321, count = 1, fallbackName = "Fine Thread" },
                },
            },
            {
                minSkill = 150, maxSkill = 225,
                recipeName = "Heavy Leather -> Thick Leather Tiers",
                recipeID = nil, craftCount = 50,
                source = { es = "Entrenador", en = "Trainer" },
                notes = { es = "Aprovecha Heavy Leather y Silken Thread.", en = "Uses Heavy Leather and Silken Thread." },
                reagents = {
                    { itemID = 4234, count = 5, fallbackName = "Heavy Leather" },
                    { itemID = 4291, count = 1, fallbackName = "Silken Thread" },
                },
            },
            {
                minSkill = 225, maxSkill = 300,
                recipeName = "Nightscape / Wicked Leather (Rugged Leather)",
                recipeID = nil, craftCount = 55,
                source = { es = "Entrenador / Patrones", en = "Trainer / Patterns" },
                notes = { es = "Rugged Leather se farmea sin parar con desuello en Un'Goro y Winterspring.", en = "Skin Rugged Leather nonstop in Un'Goro Crater and Winterspring." },
                reagents = {
                    { itemID = 8170,  count = 8, fallbackName = "Rugged Leather" },
                    { itemID = 14341, count = 1, fallbackName = "Rune Thread" },
                },
            },
        },
    },

    COOKING = {
        key = "COOKING",
        nameES = "Cocina",
        nameEN = "Cooking",
        spellID = 2550,
        icon = "Interface\\Icons\\INV_Misc_Food_15",
        isComplete = false,
        isTemplate = true,
        notes = {
            es = "Plantilla base lista para completar con los tramos 1-300 de Cocina (recomendado combinar con Pesca).",
            en = "Starter template ready for Cooking 1-300 (pairs great with Fishing).",
        },
        brackets = {
            {
                minSkill = 1, maxSkill = 75,
                recipeName = "Charred Wolf Meat / Starter Tier",
                recipeID = nil, craftCount = 60,
                source = { es = "Entrenador", en = "Trainer" },
                notes = { es = "Charred Wolf Meat (1-45) con Stringy Wolf Meat o recetas iniciales.", en = "Charred Wolf Meat (1-45) with Stringy Wolf Meat." },
                reagents = {
                    { itemID = 2672, count = 1, fallbackName = "Stringy Wolf Meat" },
                },
            },
            {
                minSkill = 75, maxSkill = 150,
                recipeName = "Boiled Clams / Crab Cake / Lean Wolf Steak",
                recipeID = nil, craftCount = 50,
                source = { es = "Vendedor / Entrenador", en = "Vendor / Trainer" },
                notes = { es = "Recetas de pesca y carne en Westfall, Barrens y Hillsbrad.", en = "Fishing and meat recipes across Westfall, Barrens, and Hillsbrad." },
                reagents = {
                    { itemID = 6358, count = 1, fallbackName = "Oily Blackmouth" },
                },
            },
            {
                minSkill = 150, maxSkill = 225,
                recipeName = "Soothing Turtle Bisque / Roast Raptor",
                recipeID = nil, craftCount = 55,
                source = { es = "Vendedor", en = "Vendor" },
                notes = { es = "Mision de Cocina en Gadgetzan a 225 para Artisan Cooking.", en = "Complete the Gadgetzan Cooking quest at 225 for Artisan Cooking." },
                reagents = {
                    { itemID = 6359, count = 1, fallbackName = "Firefin Snapper" },
                },
            },
            {
                minSkill = 225, maxSkill = 300,
                recipeName = "Monster Omelet / Smoked Desert Dumplings",
                recipeID = nil, craftCount = 50,
                source = { es = "Misiones / Vendedores", en = "Quests / Vendors" },
                notes = { es = "Smoked Desert Dumplings (Silithus) y Nightfin Soup para endgame.", en = "Smoked Desert Dumplings (Silithus) and Nightfin Soup for endgame." },
                reagents = {
                    { itemID = 13422, count = 1, fallbackName = "Stonescale Eel" },
                },
            },
        },
    },

    FIRST_AID = {
        key = "FIRST_AID",
        nameES = "Primeros Auxilios",
        nameEN = "First Aid",
        spellID = 3273,
        icon = "Interface\\Icons\\Spell_Holy_SealOfSacrifice",
        isComplete = false,
        isTemplate = true,
        notes = {
            es = "Plantilla base lista para completar con los tramos 1-300 de Primeros Auxilios (usa las mismas telas que Sastreria).",
            en = "Starter template for First Aid 1-300 (shares cloth routes with Tailoring).",
        },
        brackets = {
            {
                minSkill = 1, maxSkill = 80,
                recipeName = "Linen Bandage -> Heavy Linen Bandage",
                recipeID = 1251, craftCount = 65,
                source = { es = "Entrenador", en = "Trainer" },
                notes = { es = "1-40 Linen Bandage, 40-80 Heavy Linen Bandage.", en = "1-40 Linen Bandage, 40-80 Heavy Linen Bandage." },
                reagents = {
                    { itemID = 2589, count = 2, fallbackName = "Linen Cloth" },
                },
            },
            {
                minSkill = 80, maxSkill = 150,
                recipeName = "Wool Bandage -> Heavy Wool Bandage",
                recipeID = nil, craftCount = 55,
                source = { es = "Entrenador", en = "Trainer" },
                notes = { es = "80-115 Wool Bandage, 115-150 Heavy Wool Bandage.", en = "80-115 Wool Bandage, 115-150 Heavy Wool Bandage." },
                reagents = {
                    { itemID = 2592, count = 2, fallbackName = "Wool Cloth" },
                },
            },
            {
                minSkill = 150, maxSkill = 225,
                recipeName = "Silk Bandage -> Heavy Silk Bandage",
                recipeID = nil, craftCount = 60,
                source = { es = "Libro: Expert First Aid (Arathi / Dustwallow)", en = "Book: Expert First Aid (Arathi / Dustwallow)" },
                notes = { es = "Requiere el manual en Stromgarde/Brackenwall. 180-210 Heavy Silk, 210-225 Mageweave.", en = "Requires manual from Stromgarde/Brackenwall. 180-210 Heavy Silk, 210-225 Mageweave." },
                reagents = {
                    { itemID = 4306, count = 2, fallbackName = "Silk Cloth" },
                },
            },
            {
                minSkill = 225, maxSkill = 300,
                recipeName = "Runecloth Bandage -> Heavy Runecloth Bandage",
                recipeID = 14530, craftCount = 65,
                source = { es = "Mision Triage (Hammerfall / Theramore)", en = "Triage Quest (Hammerfall / Theramore)" },
                notes = { es = "260-290 Runecloth Bandage, 290-300 Heavy Runecloth Bandage.", en = "260-290 Runecloth Bandage, 290-300 Heavy Runecloth Bandage." },
                reagents = {
                    { itemID = 14047, count = 2, fallbackName = "Runecloth" },
                },
            },
        },
    },
}

-- ============================================================================
-- CUSTOM SHOPPING / CRAFTING PRESETS
-- ============================================================================
ns.CustomCraftables = {
    {
        itemID = 13452,
        name = "Elixir of the Mongoose",
        category = { es = "Consumible Raid", en = "Raid Consumable" },
        notes = { es = "Elixir fisico estrella (+25 Agilidad, +2% Critico).", en = "BiS physical DPS elixir (+25 Agility, +2% Crit)." },
        reagents = {
            { itemID = 13465, count = 2, fallbackName = "Mountain Silversage" },
            { itemID = 13466, count = 2, fallbackName = "Plaguebloom" },
            { itemID = 8925,  count = 1, fallbackName = "Crystal Vial" },
        },
    },
    {
        itemID = 13512,
        name = "Flask of Supreme Power",
        category = { es = "Frasco Raid", en = "Raid Flask" },
        notes = { es = "+150 Spell Damage por 2h (requiere Laboratorio en Scholomance o BWL).", en = "+150 Spell Damage for 2h (requires Alchemy Lab in Scholomance/BWL)." },
        reagents = {
            { itemID = 13463, count = 30, fallbackName = "Dreamfoil" },
            { itemID = 13465, count = 10, fallbackName = "Mountain Silversage" },
            { itemID = 13468, count = 1,  fallbackName = "Black Lotus" },
            { itemID = 8925,  count = 1,  fallbackName = "Crystal Vial" },
        },
    },
    {
        itemID = 13510,
        name = "Flask of the Titans",
        category = { es = "Frasco Raid", en = "Raid Flask" },
        notes = { es = "+1200 Vida maxima por 2h (Tanques / Progresion).", en = "+1200 Max Health for 2h (Tanks / Progression)." },
        reagents = {
            { itemID = 8846,  count = 30, fallbackName = "Gromsblood" },
            { itemID = 13423, count = 10, fallbackName = "Stonescale Oil" },
            { itemID = 13468, count = 1,  fallbackName = "Black Lotus" },
            { itemID = 8925,  count = 1,  fallbackName = "Crystal Vial" },
        },
    },
    {
        itemID = 13511,
        name = "Flask of Distilled Wisdom",
        category = { es = "Frasco Raid", en = "Raid Flask" },
        notes = { es = "+2000 Mana maximo por 2h (Healers).", en = "+2000 Max Mana for 2h (Healers)." },
        reagents = {
            { itemID = 13463, count = 30, fallbackName = "Dreamfoil" },
            { itemID = 13467, count = 10, fallbackName = "Icecap" },
            { itemID = 13468, count = 1,  fallbackName = "Black Lotus" },
            { itemID = 8925,  count = 1,  fallbackName = "Crystal Vial" },
        },
    },
    {
        itemID = 13446,
        name = "Major Healing Potion",
        category = { es = "Pocion Raid", en = "Raid Potion" },
        notes = { es = "Pocion de curacion principal en nivel 60.", en = "Primary level-60 healing potion." },
        reagents = {
            { itemID = 13464, count = 2, fallbackName = "Golden Sansam" },
            { itemID = 13465, count = 1, fallbackName = "Mountain Silversage" },
            { itemID = 8925,  count = 1, fallbackName = "Crystal Vial" },
        },
    },
    {
        itemID = 13444,
        name = "Major Mana Potion",
        category = { es = "Pocion Raid", en = "Raid Potion" },
        notes = { es = "Pocion de mana principal para healers y casters en raid.", en = "Primary mana potion for raid healers and casters." },
        reagents = {
            { itemID = 13463, count = 3, fallbackName = "Dreamfoil" },
            { itemID = 13467, count = 2, fallbackName = "Icecap" },
            { itemID = 8925,  count = 1, fallbackName = "Crystal Vial" },
        },
    },
    {
        itemID = 13454,
        name = "Greater Arcane Elixir",
        category = { es = "Consumible Raid", en = "Raid Consumable" },
        notes = { es = "+35 Spell Damage por 1h.", en = "+35 Spell Damage for 1h." },
        reagents = {
            { itemID = 13463, count = 3, fallbackName = "Dreamfoil" },
            { itemID = 13465, count = 1, fallbackName = "Mountain Silversage" },
            { itemID = 8925,  count = 1, fallbackName = "Crystal Vial" },
        },
    },
    {
        itemID = 13457,
        name = "Greater Fire Protection Potion",
        category = { es = "Proteccion Raid", en = "Raid Protection" },
        notes = { es = "Esencial en Molten Core / BWL.", en = "Essential in Molten Core / BWL." },
        reagents = {
            { itemID = 7068,  count = 1, fallbackName = "Elemental Fire" },
            { itemID = 13463, count = 1, fallbackName = "Dreamfoil" },
            { itemID = 8925,  count = 1, fallbackName = "Crystal Vial" },
        },
    },
    {
        itemID = 13458,
        name = "Greater Nature Protection Potion",
        category = { es = "Proteccion Raid", en = "Raid Protection" },
        notes = { es = "Esencial en AQ40 (Princess Huhuran / Viscidus).", en = "Essential in AQ40 (Princess Huhuran / Viscidus)." },
        reagents = {
            { itemID = 7067,  count = 1, fallbackName = "Elemental Earth" },
            { itemID = 13463, count = 1, fallbackName = "Dreamfoil" },
            { itemID = 8925,  count = 1, fallbackName = "Crystal Vial" },
        },
    },
    {
        itemID = 3387,
        name = "Limited Invulnerability Potion",
        category = { es = "Pocion Utilidad", en = "Utility Potion" },
        notes = { es = "Inmunidad fisica por 6s; clave en AQ40 y pulls complicados.", en = "6s physical immunity; vital for threat drops and AQ40." },
        reagents = {
            { itemID = 8839, count = 2, fallbackName = "Blindweed" },
            { itemID = 8845, count = 1, fallbackName = "Ghost Mushroom" },
            { itemID = 8925, count = 1, fallbackName = "Crystal Vial" },
        },
    },
    {
        itemID = 5634,
        name = "Free Action Potion",
        category = { es = "Pocion PvP/PvE", en = "PvP/PvE Potion" },
        notes = { es = "Inmunidad a stuns y ralentizaciones por 30s.", en = "30s stun & movement-impairing immunity." },
        reagents = {
            { itemID = 6370, count = 2, fallbackName = "Blackmouth Oil" },
            { itemID = 3820, count = 1, fallbackName = "Stranglekelp" },
            { itemID = 3372, count = 1, fallbackName = "Leaded Vial" },
        },
    },
    {
        itemID = 9206,
        name = "Elixir of Giants",
        category = { es = "Consumible Raid", en = "Raid Consumable" },
        notes = { es = "+25 Fuerza por 1h (Warriors / Retribution).", en = "+25 Strength for 1h (Warriors / Retribution)." },
        reagents = {
            { itemID = 8838, count = 1, fallbackName = "Sungrass" },
            { itemID = 8846, count = 1, fallbackName = "Gromsblood" },
            { itemID = 8925, count = 1, fallbackName = "Crystal Vial" },
        },
    },
    {
        itemID = 14046,
        name = "Runecloth Bag",
        category = { es = "Sastrería", en = "Tailoring" },
        notes = { es = "Bolsa de 14 casillas muy demandada para alts y venta.", en = "14-slot bag, always steady profit for alts and AH." },
        reagents = {
            { itemID = 14048, count = 5, fallbackName = "Bolt of Runecloth" },
            { itemID = 8170,  count = 2, fallbackName = "Rugged Leather" },
            { itemID = 14341, count = 1, fallbackName = "Rune Thread" },
        },
    },
    {
        itemID = 14342,
        name = "Mooncloth",
        category = { es = "Sastrería", en = "Tailoring" },
        notes = { es = "Tela epica de cooldown para conjuntos endgame y bolsas.", en = "Cooldown epic cloth for endgame sets and 16/18-slot bags." },
        reagents = {
            { itemID = 14256, count = 2, fallbackName = "Felcloth" },
        },
    },
}

-- Sub-recetas para desglose opcional a materiales base en Lista de Compras
ns.IntermediateBreakdowns = {
    [13423] = { -- Stonescale Oil
        yield = 1,
        reagents = {
            { itemID = 13422, count = 1, fallbackName = "Stonescale Eel" },
            { itemID = 3372,  count = 1, fallbackName = "Leaded Vial" },
        },
    },
    [6370] = { -- Blackmouth Oil
        yield = 1,
        reagents = {
            { itemID = 6358, count = 2, fallbackName = "Oily Blackmouth" },
            { itemID = 3371, count = 1, fallbackName = "Empty Vial" },
        },
    },
    [6371] = { -- Fire Oil
        yield = 1,
        reagents = {
            { itemID = 6359, count = 2, fallbackName = "Firefin Snapper" },
            { itemID = 3371, count = 1, fallbackName = "Empty Vial" },
        },
    },
    [2996] = {
        yield = 1,
        reagents = { { itemID = 2589, count = 2, fallbackName = "Linen Cloth" } },
    },
    [2997] = {
        yield = 1,
        reagents = { { itemID = 2592, count = 3, fallbackName = "Wool Cloth" } },
    },
    [4305] = {
        yield = 1,
        reagents = { { itemID = 4306, count = 4, fallbackName = "Silk Cloth" } },
    },
    [4339] = {
        yield = 1,
        reagents = { { itemID = 4338, count = 5, fallbackName = "Mageweave Cloth" } },
    },
    [14048] = {
        yield = 1,
        reagents = { { itemID = 14047, count = 5, fallbackName = "Runecloth" } },
    },
}
