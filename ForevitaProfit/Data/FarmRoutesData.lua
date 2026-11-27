-- ============================================================================
-- ForevitaProfit - Data/FarmRoutesData.lua
-- Base de datos bilingue (EN / ES) de rutas de farmeo (mazmorras sin
-- competencia + mundo abierto) y vendedores NPC para WoW Forever.
-- ============================================================================

local _, ns = ...

ns.ZoneMapIDs = {
    DUROTAR            = 1411,
    MULGORE            = 1412,
    THE_BARRENS        = 1413,
    ARATHI_HIGHLANDS   = 1417,
    BADLANDS           = 1418,
    BLASTED_LANDS      = 1419,
    TIRISFAL_GLADES    = 1420,
    SILVERPINE_FOREST  = 1421,
    WESTERN_PLAGUE     = 1422,
    EASTERN_PLAGUE     = 1423,
    HILLSBRAD          = 1424,
    HINTERLANDS        = 1425,
    DUN_MOROGH         = 1426,
    SEARING_GORGE      = 1427,
    BURNING_STEPPES    = 1428,
    ELWYNN_FOREST      = 1429,
    REDRIDGE           = 1433,
    STRANGLETHORN      = 1434,
    SWAMP_OF_SORROWS   = 1435,
    WESTFALL           = 1436,
    WETLANDS           = 1437,
    TELDRASSIL         = 1438,
    DARKSHORE          = 1439,
    ASHENVALE          = 1440,
    THOUSAND_NEEDLES   = 1441,
    STONETALON         = 1442,
    DESOLACE           = 1443,
    FERALAS            = 1444,
    DUSTWALLOW         = 1445,
    TANARIS            = 1446,
    AZSHARA            = 1447,
    FELWOOD            = 1448,
    UNGORO_CRATER      = 1449,
    SILITHUS           = 1451,
    WINTERSPRING       = 1452,
    STORMWIND          = 1453,
    ORGRIMMAR          = 1454,
}

ns.FarmRoutesData = {
    -- ========================================================================
    -- VENDOR SUPPLIES (VIALS, THREADS, DYES)
    -- ========================================================================
    [3371] = {
        name = "Empty Vial",
        isVendorItem = true,
        vendor = {
            npcAlliance = { es = "Maria Lumere (Barrio de los Magos)", en = "Maria Lumere (Mage Quarter)" },
            zoneAlliance = "Stormwind City",
            npcHorde = { es = "Kor'geld (El Circo)", en = "Kor'geld (The Drag)" },
            zoneHorde = "Orgrimmar",
            npcNeutral = { es = "Instructores y vendedores de Alquimia", en = "Alchemy Trainers & Supply Vendors" },
            unitCostCopper = 40,
            note = { es = "Compralo siempre a vendedores de Alquimia (cuesta monedas de cobre).", en = "Always buy from Alchemy vendors (costs only a few copper)." },
        },
        routes = {
            {
                zoneName = { es = "Capitales (Alianza / Horda)", en = "Capital Cities (Alliance / Horde)" },
                method = { es = "Vendedor NPC", en = "NPC Vendor" },
                mapID = 1453, x = 0.55, y = 0.85,
                note = { es = "Maria Lumere en Stormwind o Kor'geld en Orgrimmar venden pilas ilimitadas.", en = "Maria Lumere in Stormwind or Kor'geld in Orgrimmar sell unlimited stacks." },
            },
        },
    },
    [3372] = {
        name = "Leaded Vial",
        isVendorItem = true,
        vendor = {
            npcAlliance = { es = "Maria Lumere / Suministros de Alquimia", en = "Maria Lumere / Alchemy Supplies" },
            zoneAlliance = "Stormwind City / Ironforge",
            npcHorde = { es = "Kor'geld / Algernon", en = "Kor'geld / Algernon" },
            zoneHorde = "Orgrimmar / Undercity",
            npcNeutral = { es = "Vendedores de Alquimia de mundo", en = "World Alchemy Vendors" },
            unitCostCopper = 200,
            note = { es = "Vendido por 2 plata (menos con reputacion) en cualquier vendedor de alquimia.", en = "Sold for 2 silver (less with faction rep) at any alchemy vendor." },
        },
        routes = {
            {
                zoneName = { es = "Capitales (Vendedores de Alquimia)", en = "Capitals (Alchemy Vendors)" },
                method = { es = "Vendedor NPC", en = "NPC Vendor" },
                mapID = 1453, x = 0.55, y = 0.85,
                note = { es = "Evita la subasta: suele estar inflado 3x-10x sobre el precio NPC.", en = "Skip the AH: often marked up 3x-10x over NPC price." },
            },
        },
    },
    [8925] = {
        name = "Crystal Vial",
        isVendorItem = true,
        vendor = {
            npcAlliance = { es = "Maria Lumere / Suministros de Alquimia", en = "Maria Lumere / Alchemy Supplies" },
            zoneAlliance = "Stormwind City / Ironforge",
            npcHorde = { es = "Kor'geld / Algernon", en = "Kor'geld / Algernon" },
            zoneHorde = "Orgrimmar / Undercity",
            npcNeutral = "Evie Whirlbrew (Everlook) / Gadgetzan",
            unitCostCopper = 2500,
            note = { es = "Precio fijo NPC de ~25 plata (~22s50c con Honored). Nunca pages mas en subasta.", en = "Fixed NPC price of ~25s (~22s50c at Honored). Never pay more on the AH." },
        },
        routes = {
            {
                zoneName = { es = "Capitales y Everlook (Winterspring)", en = "Capitals & Everlook (Winterspring)" },
                method = { es = "Vendedor NPC", en = "NPC Vendor" },
                mapID = 1452, x = 0.61, y = 0.38,
                note = { es = "Disponible en vendedores de alquimia de capitales y en Everlook.", en = "Available from capital alchemy vendors and in Everlook." },
            },
        },
    },
    [2320] = {
        name = "Coarse Thread",
        isVendorItem = true,
        vendor = {
            npcAlliance = "Alexandra Bolero (Stormwind)",
            zoneAlliance = "Stormwind City",
            npcHorde = "Borya (Orgrimmar)",
            zoneHorde = "Orgrimmar",
            npcNeutral = { es = "Vendedores de Sastreria", en = "Tailoring Supply Vendors" },
            unitCostCopper = 10,
            note = { es = "Cuesta apenas 10 cobres junto al entrenador de Sastreria.", en = "Costs just 10 copper next to Tailoring trainers." },
        },
        routes = {
            { zoneName = { es = "Vendedor de Sastreria", en = "Tailoring Vendor" }, method = { es = "Vendedor NPC", en = "NPC Vendor" }, mapID = 1453, x = 0.53, y = 0.81, note = { es = "Siempre junto al instructor de sastreria.", en = "Always located right beside tailoring trainers." } },
        },
    },
    [2321] = {
        name = "Fine Thread",
        isVendorItem = true,
        vendor = {
            npcAlliance = "Alexandra Bolero / Outfitter Eric",
            zoneAlliance = "Stormwind / Ironforge",
            npcHorde = "Borya / Millie Gregorian",
            zoneHorde = "Orgrimmar / Undercity",
            unitCostCopper = 100,
            note = { es = "1 plata en vendedores de sastreria.", en = "1 silver from tailoring vendors." },
        },
        routes = {
            { zoneName = { es = "Vendedor de Sastreria", en = "Tailoring Vendor" }, method = { es = "Vendedor NPC", en = "NPC Vendor" }, mapID = 1453, x = 0.53, y = 0.81, note = { es = "Stock ilimitado en vendedores de sastreria.", en = "Unlimited stock at tailoring vendors." } },
        },
    },
    [4291] = {
        name = "Silken Thread",
        isVendorItem = true,
        vendor = {
            npcAlliance = "Alexandra Bolero / Outfitter Eric",
            zoneAlliance = "Stormwind / Ironforge",
            npcHorde = "Borya / Millie Gregorian",
            zoneHorde = "Orgrimmar / Undercity",
            unitCostCopper = 500,
            note = { es = "5 plata en vendedores de sastreria.", en = "5 silver from tailoring vendors." },
        },
        routes = {
            { zoneName = { es = "Vendedor de Sastreria", en = "Tailoring Vendor" }, method = { es = "Vendedor NPC", en = "NPC Vendor" }, mapID = 1453, x = 0.53, y = 0.81, note = { es = "Stock ilimitado junto al instructor.", en = "Unlimited stock beside trainers." } },
        },
    },
    [8343] = {
        name = "Heavy Silken Thread",
        isVendorItem = true,
        vendor = {
            npcAlliance = "Alexandra Bolero / Outfitter Eric",
            zoneAlliance = "Stormwind / Ironforge",
            npcHorde = "Borya / Millie Gregorian",
            zoneHorde = "Orgrimmar / Undercity",
            unitCostCopper = 2000,
            note = { es = "20 plata en vendedores de sastreria. No lo compres caro en AH.", en = "20 silver at tailoring vendors. Avoid AH markup." },
        },
        routes = {
            { zoneName = { es = "Vendedor de Sastreria", en = "Tailoring Vendor" }, method = { es = "Vendedor NPC", en = "NPC Vendor" }, mapID = 1453, x = 0.53, y = 0.81, note = { es = "Stock ilimitado en capitales.", en = "Unlimited stock in capitals." } },
        },
    },
    [14341] = {
        name = "Rune Thread",
        isVendorItem = true,
        vendor = {
            npcAlliance = "Alexandra Bolero / Outfitter Eric",
            zoneAlliance = "Stormwind / Ironforge",
            npcHorde = "Borya / Millie Gregorian",
            zoneHorde = "Orgrimmar / Undercity",
            npcNeutral = "Qia (Everlook, Winterspring)",
            unitCostCopper = 5000,
            note = { es = "50 plata en vendedores de sastreria (45s con Honored).", en = "50 silver at tailoring vendors (45s at Honored)." },
        },
        routes = {
            { zoneName = { es = "Capitales / Everlook", en = "Capitals / Everlook" }, method = { es = "Vendedor NPC", en = "NPC Vendor" }, mapID = 1452, x = 0.61, y = 0.37, note = { es = "Vendido por Qia en Everlook y vendedores de capitales.", en = "Sold by Qia in Everlook and capital vendors." } },
        },
    },
    [2604] = {
        name = "Red Dye",
        isVendorItem = true,
        vendor = {
            npcAlliance = "Alexandra Bolero", zoneAlliance = "Stormwind City",
            npcHorde = "Borya", zoneHorde = "Orgrimmar",
            unitCostCopper = 50,
            note = { es = "50 cobres en vendedores de sastreria.", en = "50 copper from tailoring vendors." },
        },
        routes = {
            { zoneName = { es = "Vendedor de Sastreria", en = "Tailoring Vendor" }, method = { es = "Vendedor NPC", en = "NPC Vendor" }, mapID = 1453, x = 0.53, y = 0.81, note = { es = "Disponible en cualquier vendedor de sastreria.", en = "Available at any tailoring supply vendor." } },
        },
    },
    [6260] = {
        name = "Blue Dye",
        isVendorItem = true,
        vendor = {
            npcAlliance = "Alexandra Bolero", zoneAlliance = "Stormwind City",
            npcHorde = "Borya", zoneHorde = "Orgrimmar",
            unitCostCopper = 50,
            note = { es = "50 cobres en vendedores de sastreria.", en = "50 copper from tailoring vendors." },
        },
        routes = {
            { zoneName = { es = "Vendedor de Sastreria", en = "Tailoring Vendor" }, method = { es = "Vendedor NPC", en = "NPC Vendor" }, mapID = 1453, x = 0.53, y = 0.81, note = { es = "Stock ilimitado.", en = "Unlimited stock." } },
        },
    },
    [4340] = {
        name = "Gray Dye",
        isVendorItem = true,
        vendor = {
            npcAlliance = "Alexandra Bolero", zoneAlliance = "Stormwind City",
            npcHorde = "Borya", zoneHorde = "Orgrimmar",
            unitCostCopper = 350,
            note = { es = "3s50c en vendedores de sastreria.", en = "3s50c from tailoring vendors." },
        },
        routes = {
            { zoneName = { es = "Vendedor de Sastreria", en = "Tailoring Vendor" }, method = { es = "Vendedor NPC", en = "NPC Vendor" }, mapID = 1453, x = 0.53, y = 0.81, note = { es = "Stock ilimitado.", en = "Unlimited stock." } },
        },
    },
    [2324] = {
        name = "Bleach",
        isVendorItem = true,
        vendor = {
            npcAlliance = "Alexandra Bolero", zoneAlliance = "Stormwind City",
            npcHorde = "Borya", zoneHorde = "Orgrimmar",
            unitCostCopper = 25,
            note = { es = "25 cobres en vendedores de sastreria.", en = "25 copper from tailoring vendors." },
        },
        routes = {
            { zoneName = { es = "Vendedor de Sastreria", en = "Tailoring Vendor" }, method = { es = "Vendedor NPC", en = "NPC Vendor" }, mapID = 1453, x = 0.53, y = 0.81, note = { es = "Stock ilimitado.", en = "Unlimited stock." } },
        },
    },

    -- ========================================================================
    -- HERBS (UNCONTESTED INSTANCES + OPEN WORLD)
    -- ========================================================================
    [2447] = {
        name = "Peacebloom",
        routes = {
            {
                zoneName = "Elwynn Forest / Durotar / Mulgore",
                method = { es = "Mundo Abierto - Ruta Circular", en = "Open World - Loop" },
                mapID = 1429, x = 0.45, y = 0.62, gathermateType = "Herb Gathering",
                note = { es = "Abundante alrededor de caminos y granjas en zonas iniciales (1-50).", en = "Abundant around roads and farms in starter zones (1-50)." },
            },
            {
                zoneName = "Tirisfal Glades / Dun Morogh",
                method = { es = "Mundo Abierto - Ruta Circular", en = "Open World - Loop" },
                mapID = 1420, x = 0.55, y = 0.52, gathermateType = "Herb Gathering",
                note = { es = "Recorrido rapido bordeando zonas abiertas alrededor de Brill o Kharanos.", en = "Quick open-field loop around Brill or Kharanos." },
            },
        },
    },
    [765] = {
        name = "Silverleaf",
        routes = {
            {
                zoneName = "Elwynn Forest / Teldrassil / Durotar",
                method = { es = "Mundo Abierto - Borde de Arboles", en = "Open World - Tree Bases" },
                mapID = 1429, x = 0.38, y = 0.72, gathermateType = "Herb Gathering",
                note = { es = "Aparece siempre junto a la base de arboles grandes; evita el centro despejado.", en = "Spawns next to tree trunks; stick to tree lines." },
            },
        },
    },
    [2449] = {
        name = "Earthroot",
        routes = {
            {
                zoneName = "Westfall / The Barrens / Darkshore",
                method = { es = "Mundo Abierto - Colinas y Rocas", en = "Open World - Hills & Cliffs" },
                mapID = 1436, x = 0.44, y = 0.36, gathermateType = "Herb Gathering",
                note = { es = "Crece pegada a riscos y colinas rocosas.", en = "Grows along rocky cliffs and hills." },
            },
        },
    },
    [785] = {
        name = "Mageroyal",
        routes = {
            {
                zoneName = "The Barrens / Westfall / Loch Modan",
                method = { es = "Mundo Abierto - Ruta Circular", en = "Open World - Loop" },
                mapID = 1413, x = 0.51, y = 0.34, gathermateType = "Herb Gathering",
                note = { es = "Muy denso en Crossroads Norte y en Westfall central.", en = "Very dense north of Crossroads and central Westfall." },
            },
        },
    },
    [2450] = {
        name = "Briarthorn",
        routes = {
            {
                zoneName = "Hillsbrad Foothills / Ashenvale",
                method = { es = "Mundo Abierto - Ruta Circular", en = "Open World - Loop" },
                mapID = 1424, x = 0.50, y = 0.46, gathermateType = "Herb Gathering",
                note = { es = "Abunda junto a arboles en Hillsbrad central y norte de The Barrens.", en = "Dense around trees in central Hillsbrad and northern Barrens." },
            },
            {
                zoneName = "The Barrens (North Oasis)",
                method = { es = "Mundo Abierto - Ruta Circular", en = "Open World - Loop" },
                mapID = 1413, x = 0.52, y = 0.25, gathermateType = "Herb Gathering",
                note = { es = "Ideal para combinar con Mageroyal y Bruiseweed en un solo bucle.", en = "Great combined loop with Mageroyal and Bruiseweed." },
            },
        },
    },
    [2453] = {
        name = "Bruiseweed",
        routes = {
            {
                zoneName = "The Barrens / Hillsbrad Foothills",
                method = { es = "Mundo Abierto - Ruinas y Campamentos", en = "Open World - Ruins & Camps" },
                mapID = 1424, x = 0.48, y = 0.52, gathermateType = "Herb Gathering",
                note = { es = "Suele salir cerca de muros, campamentos y ruinas en zonas nivel 15-30.", en = "Spawns near walls, camps, and ruins in level 15-30 zones." },
            },
        },
    },
    [3820] = {
        name = "Stranglekelp",
        routes = {
            {
                zoneName = "Wetlands (West Coast) / Stranglethorn",
                method = { es = "Mundo Abierto - Costa / Agua", en = "Open World - Coastal Water" },
                mapID = 1437, x = 0.14, y = 0.48, gathermateType = "Herb Gathering",
                note = { es = "Siempre bajo el agua en costas. Usa Elixir de Respiracion Acuatica o Forma Acuatica.", en = "Spawns underwater along coastlines. Bring Water Breathing or Aquatic Form." },
            },
            {
                zoneName = "Swamp of Sorrows / Dustwallow Marsh",
                method = { es = "Mundo Abierto - Costa", en = "Open World - Coast" },
                mapID = 1435, x = 0.88, y = 0.55, gathermateType = "Herb Gathering",
                note = { es = "Costa este de Swamp of Sorrows tiene nodos constantes con poca competencia.", en = "East coast of Swamp of Sorrows has steady nodes with low competition." },
            },
        },
    },
    [3355] = {
        name = "Wild Steelbloom",
        routes = {
            {
                zoneName = "Arathi Highlands / Thousand Needles",
                method = { es = "Mundo Abierto - Colinas", en = "Open World - Hills & Ridges" },
                mapID = 1417, x = 0.46, y = 0.50, gathermateType = "Herb Gathering",
                note = { es = "Crece en cimas y desniveles rocosos; Arathi tiene una ruta muy compacta.", en = "Spawns on rocky ridges and hilltops; Arathi offers a tight loop." },
            },
        },
    },
    [3356] = {
        name = "Kingsblood",
        routes = {
            {
                zoneName = "Stranglethorn Vale / Swamp of Sorrows",
                method = { es = "Mundo Abierto - Ruta Circular", en = "Open World - Loop" },
                mapID = 1434, x = 0.38, y = 0.34, gathermateType = "Herb Gathering",
                note = { es = "Muy abundante en todo el norte de STV, Arathi y Badlands.", en = "Very common across northern STV, Arathi, and Badlands." },
            },
        },
    },
    [3357] = {
        name = "Liferoot",
        routes = {
            {
                zoneName = "Stranglethorn Vale (Rivers) / Wetlands",
                method = { es = "Mundo Abierto - Riberas", en = "Open World - Riverbanks" },
                mapID = 1434, x = 0.42, y = 0.41, gathermateType = "Herb Gathering",
                note = { es = "Recorre las orillas de rios y lagos; aparece casi exclusivamente junto al agua dulce.", en = "Follow riverbanks and lakeshores; spawns almost exclusively beside fresh water." },
            },
        },
    },
    [3821] = {
        name = "Goldthorn",
        routes = {
            {
                zoneName = "Arathi Highlands / Hinterlands / Feralas",
                method = { es = "Mundo Abierto - Laderas", en = "Open World - Slopes" },
                mapID = 1425, x = 0.44, y = 0.56, gathermateType = "Herb Gathering",
                note = { es = "Excelente densidad en Hinterlands y laderas de Feralas junto a Sungrass.", en = "Great density in The Hinterlands and Feralas hills alongside Sungrass." },
            },
            {
                zoneName = "Razorfen Downs (Instance)",
                method = { es = "Mazmorra - Solo / Sigilo", en = "Dungeon - Solo / Stealth" },
                mapID = 1413, x = 0.49, y = 0.94,
                note = { es = "Entrada al sur de The Barrens: genera nodos garantizados de Goldthorn sin competencia.", en = "Southern Barrens entrance: guaranteed uncontested Goldthorn nodes inside." },
            },
        },
    },
    [3358] = {
        name = "Khadgar's Whisker",
        routes = {
            {
                zoneName = "The Hinterlands / Swamp of Sorrows",
                method = { es = "Mundo Abierto - Base de Arboles", en = "Open World - Tree Bases" },
                mapID = 1425, x = 0.48, y = 0.52, gathermateType = "Herb Gathering",
                note = { es = "Altisima densidad en Hinterlands y Swamp of Sorrows.", en = "Very high node density across Hinterlands and Swamp of Sorrows." },
            },
        },
    },
    [8838] = {
        name = "Sungrass",
        routes = {
            {
                zoneName = "Feralas / Un'Goro Crater / Hinterlands",
                method = { es = "Mundo Abierto - Ruta Circular", en = "Open World - Loop" },
                mapID = 1444, x = 0.62, y = 0.45, gathermateType = "Herb Gathering",
                note = { es = "En WoW Forever, Feralas y Hinterlands ofrecen rotaciones rapidas con poco trafico.", en = "In WoW Forever, Feralas and Hinterlands give fast loops with light traffic." },
            },
            {
                zoneName = "Dire Maul East (Courtyard / Entrance)",
                method = { es = "Mazmorra - Solo", en = "Dungeon - Solo" },
                mapID = 1444, x = 0.59, y = 0.44,
                note = { es = "Puedes combinar el farmeo de Feralas con resets rapidos de Dire Maul Este.", en = "Pair Feralas open-world laps with quick Dire Maul East resets." },
            },
        },
    },
    [8839] = {
        name = "Blindweed",
        routes = {
            {
                zoneName = "Maraudon (Earth Song Falls / Princess)",
                method = { es = "Mazmorra - Sigilo / Solo (Sin Competencia)", en = "Dungeon - Stealth / Solo (Uncontested)" },
                mapID = 1443, x = 0.29, y = 0.62,
                note = { es = "EL MEJOR METODO EN WOW FOREVER: Entra por puerta morada/naranja o cetro a Cascadas; 3-5 nodos de Blindweed y Ghost Mushroom por reset (~6 min).", en = "BEST METHOD IN WOW FOREVER: Enter Purple/Orange or Scepter to Falls; 3-5 Blindweed + Ghost Mushroom nodes per ~6 min reset." },
            },
            {
                zoneName = "Swamp of Sorrows",
                method = { es = "Mundo Abierto - Pantano", en = "Open World - Swamp Basin" },
                mapID = 1435, x = 0.52, y = 0.48, gathermateType = "Herb Gathering",
                note = { es = "Si prefieres mundo abierto, toda la cuenca central tiene respawn rapido.", en = "Open-world alternative: fast respawns throughout the central swamp." },
            },
        },
    },
    [8845] = {
        name = "Ghost Mushroom",
        routes = {
            {
                zoneName = "Maraudon (Caves & Purple/Orange Wings)",
                method = { es = "Mazmorra - Sigilo / Solo (Sin Competencia)", en = "Dungeon - Stealth / Solo (Uncontested)" },
                mapID = 1443, x = 0.29, y = 0.62,
                note = { es = "Instancia privada ideal: recolecta 4-6 Ghost Mushroom + Blindweed y reinicia mazmorra (hasta 5/hora).", en = "Private instance farm: gather 4-6 Ghost Mushroom + Blindweed per reset (up to 5/hr)." },
            },
            {
                zoneName = "The Hinterlands (Skulk Rock Cave)",
                method = { es = "Mundo Abierto - Cueva", en = "Open World - Cave" },
                mapID = 1425, x = 0.57, y = 0.43, gathermateType = "Herb Gathering",
                note = { es = "Cueva con buena aparicion si Maraudon esta en lockout.", en = "Solid cave spawns if you hit the Maraudon hourly reset cap." },
            },
        },
    },
    [8846] = {
        name = "Gromsblood",
        routes = {
            {
                zoneName = "Dire Maul East (Alzzin / Satyrs)",
                method = { es = "Mazmorra - Sigilo / AoE Solo", en = "Dungeon - Stealth / AoE Solo" },
                mapID = 1444, x = 0.59, y = 0.44,
                note = { es = "Dire Maul Este ofrece Gromsblood y Dreamfoil en resets rapidos junto a Felcloth.", en = "Dire Maul East yields Gromsblood + Dreamfoil on fast resets alongside Felcloth." },
            },
            {
                zoneName = "Felwood / Blasted Lands",
                method = { es = "Mundo Abierto - Zona Corrupta", en = "Open World - Tainted Woods" },
                mapID = 1448, x = 0.48, y = 0.52, gathermateType = "Herb Gathering",
                note = { es = "Alta concentracion en el norte de Felwood y crater de Blasted Lands.", en = "High density in northern Felwood and Blasted Lands crater." },
            },
        },
    },
    [13463] = {
        name = "Dreamfoil",
        routes = {
            {
                zoneName = "Dire Maul East (Jump Run / Conservatory)",
                method = { es = "Mazmorra - AoE / Solo / Duo", en = "Dungeon - AoE / Solo / Duo" },
                mapID = 1444, x = 0.59, y = 0.44,
                note = { es = "CERO COMPETENCIA: 2-4 Dreamfoil + Gromsblood por run, mas libros y vendibles.", en = "ZERO COMPETITION: 2-4 Dreamfoil + Gromsblood per run, plus class books and vendor loot." },
            },
            {
                zoneName = "Un'Goro Crater / Azshara",
                method = { es = "Mundo Abierto - Ruta Circular", en = "Open World - Loop" },
                mapID = 1449, x = 0.52, y = 0.48, gathermateType = "Herb Gathering",
                note = { es = "Circuito perimetral de Un'Goro da Golden Sansam, Mountain Silversage y Dreamfoil.", en = "Un'Goro perimeter loop provides Golden Sansam, Mountain Silversage, and Dreamfoil." },
            },
        },
    },
    [13464] = {
        name = "Golden Sansam",
        routes = {
            {
                zoneName = "Un'Goro Crater / Azshara",
                method = { es = "Mundo Abierto - Ruta Circular", en = "Open World - Loop" },
                mapID = 1449, x = 0.48, y = 0.55, gathermateType = "Herb Gathering",
                note = { es = "El anillo interior de Un'Goro esta repleto de Golden Sansam.", en = "Un'Goro's inner jungle ring is packed with Golden Sansam." },
            },
            {
                zoneName = "Eastern Plaguelands / Felwood",
                method = { es = "Mundo Abierto - Ruta Circular", en = "Open World - Loop" },
                mapID = 1423, x = 0.46, y = 0.54, gathermateType = "Herb Gathering",
                note = { es = "Buen farmeo secundario mientras buscas Plaguebloom.", en = "Great secondary pickup while looping for Plaguebloom." },
            },
        },
    },
    [13465] = {
        name = "Mountain Silversage",
        routes = {
            {
                zoneName = "Winterspring (North / South Ridges)",
                method = { es = "Mundo Abierto - Bordes Montañosos", en = "Open World - Mountain Ridges" },
                mapID = 1452, x = 0.56, y = 0.46, gathermateType = "Herb Gathering",
                note = { es = "Crece pegada a laderas y rocas; excelente combinacion con Icecap.", en = "Spawns along rocky cliffs and mountainsides; pairs well with Icecap." },
            },
            {
                zoneName = "Un'Goro Crater (Outer Rim) / Felwood",
                method = { es = "Mundo Abierto - Borde del Crater", en = "Open World - Crater Rim" },
                mapID = 1449, x = 0.34, y = 0.42, gathermateType = "Herb Gathering",
                note = { es = "Menos disputado en horas pico que Winterspring.", en = "Often less contested during peak hours than Winterspring." },
            },
        },
    },
    [13466] = {
        name = "Plaguebloom",
        routes = {
            {
                zoneName = "Eastern Plaguelands (North Loop / Tyr's Hand)",
                method = { es = "Mundo Abierto - Ruta Circular", en = "Open World - Loop" },
                mapID = 1423, x = 0.62, y = 0.36, gathermateType = "Herb Gathering",
                note = { es = "Mejor densidad de Plaguebloom de todo Classic; rota entre Northpass Tower y Plaguewood.", en = "Best Plaguebloom density in the game; loop between Northpass Tower and Plaguewood." },
            },
            {
                zoneName = "Western Plaguelands / North Felwood",
                method = { es = "Mundo Abierto - Ruta Circular", en = "Open World - Loop" },
                mapID = 1422, x = 0.54, y = 0.38, gathermateType = "Herb Gathering",
                note = { es = "Alternativa solida si Eastern Plaguelands esta con mucha competencia.", en = "Solid alternative when EPL is crowded." },
            },
        },
    },
    [13467] = {
        name = "Icecap",
        routes = {
            {
                zoneName = "Winterspring (Everlook -> Frostwhisper Gorge)",
                method = { es = "Mundo Abierto - Ruta Circular", en = "Open World - Loop" },
                mapID = 1452, x = 0.58, y = 0.58, gathermateType = "Herb Gathering",
                note = { es = "Exclusiva de Winterspring; sigue las crestas nevadas alrededor de Frostwhisper Gorge y Owl Wing Thicket.", en = "Winterspring exclusive; follow snowy ridges around Frostwhisper Gorge and Owl Wing Thicket." },
            },
        },
    },
    [13468] = {
        name = "Black Lotus",
        routes = {
            {
                zoneName = "Burning Steppes / EPL / Silithus / Winterspring",
                method = { es = "Mundo Abierto - Puntos de Spawn Fijos", en = "Open World - Fixed Spawn Points" },
                mapID = 1428, x = 0.52, y = 0.44, gathermateType = "Herb Gathering",
                note = { es = "Vigila los puntos de aparicion en las 4 zonas endgame y revisa spawns/drops propios de WoW Forever.", en = "Camp/patrol spawn points in the 4 endgame zones and check WoW Forever lotus rules." },
            },
        },
    },

    -- ========================================================================
    -- CLOTH, LEATHER, FISHING & ELEMENTALS
    -- ========================================================================
    [2589] = {
        name = "Linen Cloth",
        routes = {
            {
                zoneName = "Westfall (Moonbrook) / The Barrens",
                method = { es = "Mundo Abierto - AoE Humanoides", en = "Open World - Humanoid AoE" },
                mapID = 1436, x = 0.44, y = 0.68,
                note = { es = "Humanoides nivel 10-18 en Westfall, Loch Modan o Silverpine dan stacks rapidos.", en = "Level 10-18 humanoids in Westfall, Loch Modan, or Silverpine drop fast stacks." },
            },
        },
    },
    [2592] = {
        name = "Wool Cloth",
        routes = {
            {
                zoneName = "Shadowfang Keep / The Stockade",
                method = { es = "Mazmorra - AoE Farm (Sin Competencia)", en = "Dungeon - AoE Farm (Uncontested)" },
                mapID = 1421, x = 0.45, y = 0.67,
                note = { es = "Instancia privada ideal para WoW Forever: pulls masivos de humanoides en SFK o Stockade.", en = "Private instance farm: big humanoid pulls in SFK or Stockade." },
            },
            {
                zoneName = "Hillsbrad Foothills / Wetlands",
                method = { es = "Mundo Abierto - AoE", en = "Open World - AoE" },
                mapID = 1424, x = 0.52, y = 0.42,
                note = { es = "Mucha densidad en Dun Garok y Mosshide Fen.", en = "High humanoid density at Dun Garok and Mosshide Fen." },
            },
        },
    },
    [4306] = {
        name = "Silk Cloth",
        routes = {
            {
                zoneName = "Scarlet Monastery (Armory / Cathedral)",
                method = { es = "Mazmorra - AoE Farm (Sin Competencia)", en = "Dungeon - AoE Farm (Uncontested)" },
                mapID = 1420, x = 0.85, y = 0.32,
                note = { es = "REY DE LA SILK CLOTH: 1 run de Cathedral/Armory da decenas de Silk Cloth, verdes y oro crudo.", en = "KING OF SILK CLOTH: 1 Armory/Cathedral run yields stacks of Silk, greens, and raw gold." },
            },
            {
                zoneName = "Stranglethorn Vale / Alterac",
                method = { es = "Mundo Abierto - AoE Humanoides", en = "Open World - Humanoid AoE" },
                mapID = 1434, x = 0.46, y = 0.35,
                note = { es = "Ogros y piratas en STV si prefieres mundo abierto.", en = "Ogres and pirates in STV for open-world farming." },
            },
        },
    },
    [4338] = {
        name = "Mageweave Cloth",
        routes = {
            {
                zoneName = "Zul'Farrak (ZF Solo / Zombie Pulls)",
                method = { es = "Mazmorra - AoE Farm (Sin Competencia)", en = "Dungeon - AoE Farm (Uncontested)" },
                mapID = 1446, x = 0.39, y = 0.21,
                note = { es = "La mejor instancia para Mageweave Cloth: cientos de troles + tumbas con altisimo oro/hora.", en = "Best Mageweave instance: massive troll & zombie pulls with huge gold/hr." },
            },
            {
                zoneName = "Tanaris (Lost Rigger Cove Pirates)",
                method = { es = "Mundo Abierto - AoE", en = "Open World - AoE" },
                mapID = 1446, x = 0.72, y = 0.46,
                note = { es = "Respawn rapidisimo de piratas nivel 44-46.", en = "Very fast pirate respawns (level 44-46)." },
            },
        },
    },
    [14047] = {
        name = "Runecloth",
        routes = {
            {
                zoneName = "Dire Maul East (Satyrs) / Stratholme Live",
                method = { es = "Mazmorra - AoE / Solo (Sin Competencia)", en = "Dungeon - AoE / Solo (Uncontested)" },
                mapID = 1444, x = 0.59, y = 0.44,
                note = { es = "Dire Maul Este combina Runecloth + Felcloth + hierbas sin competir con nadie.", en = "Dire Maul East combines Runecloth + Felcloth + herbs with zero competition." },
            },
            {
                zoneName = "Eastern Plaguelands (Tyr's Hand) / WPL",
                method = { es = "Mundo Abierto - AoE Humanoides", en = "Open World - Humanoid AoE" },
                mapID = 1423, x = 0.75, y = 0.78,
                note = { es = "Tyr's Hand y Hearthglen sueltan Runecloth y verdes nivel 55+ constantemente.", en = "Tyr's Hand and Hearthglen drop steady Runecloth and 55+ greens." },
            },
        },
    },
    [14256] = {
        name = "Felcloth",
        routes = {
            {
                zoneName = "Dire Maul East (Satyrs)",
                method = { es = "Mazmorra - Solo / Sigilo / AoE", en = "Dungeon - Solo / Stealth / AoE" },
                mapID = 1444, x = 0.59, y = 0.44,
                note = { es = "Mejor farmeo garantizado sin competencia: los satiros dentro de DME tienen alto drop de Felcloth.", en = "Best uncontested farm: DME satyrs have high Felcloth drop rates." },
            },
            {
                zoneName = "Azshara (Ruins of Eldarath) / Felwood (Jaedenar)",
                method = { es = "Mundo Abierto - Farmeo Demonios", en = "Open World - Demon Farming" },
                mapID = 1447, x = 0.36, y = 0.53,
                note = { es = "Satiros de Azshara y Jaedenar dropean Felcloth + Demonic Runes.", en = "Azshara and Jaedenar satyrs drop both Felcloth and Demonic Runes." },
            },
        },
    },
    [8170] = {
        name = "Rugged Leather",
        routes = {
            {
                zoneName = "Un'Goro Crater (Devilsaurs / Raptors / Gorillas)",
                method = { es = "Mundo Abierto - Desuello", en = "Open World - Skinning" },
                mapID = 1449, x = 0.55, y = 0.50,
                note = { es = "Altisima densidad de bestias nivel 50-55.", en = "Very dense level 50-55 beasts." },
            },
            {
                zoneName = "Blackrock Spire (UBRS / LBRS) / Winterspring",
                method = { es = "Mazmorra / Mundo Abierto", en = "Dungeon / Open World" },
                mapID = 1452, x = 0.50, y = 0.42,
                note = { es = "Yetis de Winterspring y dragones de UBRS entregan grandes cantidades de Rugged Leather.", en = "Winterspring Yetis and UBRS dragonkin yield massive Rugged Leather." },
            },
        },
    },
    [13422] = {
        name = "Stonescale Eel",
        routes = {
            {
                zoneName = "Azshara (Bay of Storms) / Tanaris / Feralas",
                method = { es = "Pesca Nocturna / Cardumenes", en = "Night Fishing / Pools" },
                mapID = 1447, x = 0.58, y = 0.52, gathermateType = "Fishing",
                note = { es = "Mayor probabilidad entre las 00:00 y 06:00 hora servidor (o en bancos de peces en Feralas/Azshara).", en = "Highest catch rate 00:00-06:00 server time (or from coastal schools in Feralas/Azshara)." },
            },
        },
    },
    [6358] = {
        name = "Oily Blackmouth",
        routes = {
            {
                zoneName = "Stranglethorn / The Barrens (Ratchet) / Wetlands",
                method = { es = "Pesca en Cardumenes Costeros", en = "Coastal School Fishing" },
                mapID = 1413, x = 0.64, y = 0.38, gathermateType = "Fishing",
                note = { es = "Busca 'School of Oily Blackmouth' en la costa de Ratchet, Menethil o Booty Bay.", en = "Fish 'School of Oily Blackmouth' along Ratchet, Menethil, or Booty Bay coasts." },
            },
        },
    },
    [6359] = {
        name = "Firefin Snapper",
        routes = {
            {
                zoneName = "Tanaris (Steamwheedle) / Stranglethorn / Azshara",
                method = { es = "Pesca en Cardumenes", en = "School Fishing" },
                mapID = 1446, x = 0.68, y = 0.25, gathermateType = "Fishing",
                note = { es = "Muy abundante en bancos costeros de Tanaris y STV.", en = "Abundant in Tanaris and STV coastal schools." },
            },
        },
    },
    [7068] = {
        name = "Elemental Fire",
        routes = {
            {
                zoneName = "Arathi Highlands (Circle of Inner Binding) / Un'Goro",
                method = { es = "Mundo Abierto - Elementales", en = "Open World - Elementals" },
                mapID = 1417, x = 0.36, y = 0.58,
                note = { es = "Tambien sale al transmutar Heart of Fire o en Molten Core.", en = "Also obtained via Transmute: Elemental Fire or inside Molten Core." },
            },
        },
    },
    [7067] = {
        name = "Elemental Earth",
        routes = {
            {
                zoneName = "Maraudon (Rock Elementals) / Badlands",
                method = { es = "Mazmorra - Solo (Sin Competencia)", en = "Dungeon - Solo (Uncontested)" },
                mapID = 1443, x = 0.29, y = 0.62,
                note = { es = "Maraudon es el mejor lugar sin competencia para Elemental Earth + Solid Stone.", en = "Maraudon is the top uncontested spot for Elemental Earth + Solid Stone." },
            },
        },
    },

    -- ========================================================================
    -- INTERMEDIATE CRAFTS & TEMPLATE ITEMS
    -- ========================================================================
    [118]   = { name = "Minor Healing Potion", routes = { { zoneName = { es = "Alquimia (1-60)", en = "Alchemy (1-60)" }, method = { es = "Crafteo Intermedio", en = "Intermediate Craft" }, mapID = 1453, x = 0.55, y = 0.85, note = { es = "Crafteado en el tramo 1-60 con Peacebloom + Silverleaf + Empty Vial.", en = "Crafted in 1-60 using Peacebloom + Silverleaf + Empty Vial." } } } },
    [2996]  = { name = "Bolt of Linen Cloth", routes = { { zoneName = { es = "Sastreria (1-45)", en = "Tailoring (1-45)" }, method = { es = "Crafteo Intermedio", en = "Intermediate Craft" }, mapID = 1453, x = 0.53, y = 0.81, note = { es = "2x Linen Cloth por madeja.", en = "2x Linen Cloth per bolt." } } } },
    [2997]  = { name = "Bolt of Woolen Cloth", routes = { { zoneName = { es = "Sastreria (75-105)", en = "Tailoring (75-105)" }, method = { es = "Crafteo Intermedio", en = "Intermediate Craft" }, mapID = 1453, x = 0.53, y = 0.81, note = { es = "3x Wool Cloth por madeja.", en = "3x Wool Cloth per bolt." } } } },
    [4305]  = { name = "Bolt of Silk Cloth", routes = { { zoneName = { es = "Sastreria (125-145)", en = "Tailoring (125-145)" }, method = { es = "Crafteo Intermedio", en = "Intermediate Craft" }, mapID = 1453, x = 0.53, y = 0.81, note = { es = "4x Silk Cloth por madeja.", en = "4x Silk Cloth per bolt." } } } },
    [4339]  = { name = "Bolt of Mageweave", routes = { { zoneName = { es = "Sastreria (205-220)", en = "Tailoring (205-220)" }, method = { es = "Crafteo Intermedio", en = "Intermediate Craft" }, mapID = 1453, x = 0.53, y = 0.81, note = { es = "5x Mageweave Cloth por madeja.", en = "5x Mageweave Cloth per bolt." } } } },
    [14048] = { name = "Bolt of Runecloth", routes = { { zoneName = { es = "Sastreria (250-260)", en = "Tailoring (250-260)" }, method = { es = "Crafteo Intermedio", en = "Intermediate Craft" }, mapID = 1453, x = 0.53, y = 0.81, note = { es = "5x Runecloth por madeja.", en = "5x Runecloth per bolt." } } } },
    [13423] = { name = "Stonescale Oil", routes = { { zoneName = { es = "Alquimia (250+)", en = "Alchemy (250+)" }, method = { es = "Crafteo Intermedio", en = "Intermediate Craft" }, mapID = 1447, x = 0.58, y = 0.52, note = { es = "1x Stonescale Eel + 1x Leaded Vial.", en = "1x Stonescale Eel + 1x Leaded Vial." } } } },
    [6370]  = { name = "Blackmouth Oil", routes = { { zoneName = { es = "Alquimia (80+)", en = "Alchemy (80+)" }, method = { es = "Crafteo Intermedio", en = "Intermediate Craft" }, mapID = 1413, x = 0.64, y = 0.38, note = { es = "2x Oily Blackmouth + 1x Empty Vial.", en = "2x Oily Blackmouth + 1x Empty Vial." } } } },
    [2835]  = { name = "Rough Stone", routes = { { zoneName = "Elwynn / Durotar / Dun Morogh", method = { es = "Mineria (Copper Vein)", en = "Mining (Copper Vein)" }, mapID = 1429, x = 0.42, y = 0.55, gathermateType = "Mining", note = { es = "Sale junto al cobre en zonas iniciales.", en = "Drops alongside Copper Ore in starter zones." } } } },
    [2840]  = { name = "Copper Bar", routes = { { zoneName = "Darkshore / Durotar / Elwynn", method = { es = "Mineria + Fundicion", en = "Mining + Smelting" }, mapID = 1439, x = 0.44, y = 0.50, gathermateType = "Mining", note = { es = "Mena de cobre abundante en Darkshore y Durotar.", en = "Abundant Copper Veins in Darkshore and Durotar." } } } },
    [12359] = { name = "Thorium Bar", routes = { { zoneName = "Dire Maul East (Rich Thorium) / Un'Goro / Winterspring", method = { es = "Mazmorra / Mundo Abierto", en = "Dungeon / Open World" }, mapID = 1444, x = 0.59, y = 0.44, gathermateType = "Mining", note = { es = "Jump runs de Dire Maul Este garantizan 2-3 Rich Thorium Veins por run sin competencia.", en = "Dire Maul East jump runs guarantee 2-3 uncontested Rich Thorium Veins per run." } } } },
    [2318]  = { name = "Light Leather", routes = { { zoneName = "The Barrens / Westfall / Loch Modan", method = { es = "Desuello", en = "Skinning" }, mapID = 1413, x = 0.48, y = 0.40, note = { es = "Bestias nivel 10-20.", en = "Level 10-20 beasts." } } } },
    [4234]  = { name = "Heavy Leather", routes = { { zoneName = "Stranglethorn / Arathi / Feralas", method = { es = "Desuello", en = "Skinning" }, mapID = 1434, x = 0.40, y = 0.38, note = { es = "Tigres, panteras y raptores nivel 30-42.", en = "Level 30-42 tigers, panthers, and raptors." } } } },
    [10940] = { name = "Strange Dust", routes = { { zoneName = { es = "Desencantado de verdes nivel 1-20", en = "Disenchanting level 1-20 greens" }, method = { es = "Desencantar Sastreria/Herreria", en = "Disenchant Tailoring/BS" }, mapID = 1453, x = 0.53, y = 0.81, note = { es = "Muy barato desencantando piezas de Linen/Wool.", en = "Cheap when disenchanting crafted Linen/Wool greens." } } } },
    [16204] = { name = "Illusion Dust", routes = { { zoneName = { es = "Desencantado de verdes nivel 51-60 (Dire Maul / Strat)", en = "Disenchanting level 51-60 greens (DM / Strat)" }, method = { es = "Desencantar", en = "Disenchanting" }, mapID = 1444, x = 0.59, y = 0.44, note = { es = "Desencanta piezas de Runecloth o drops de mazmorra 55+.", en = "Disenchant crafted Runecloth pieces or 55+ dungeon greens." } } } },
    [2672]  = { name = "Stringy Wolf Meat", routes = { { zoneName = "Elwynn Forest / Mulgore / Tirisfal Glades", method = { es = "Mundo Abierto - Lobos", en = "Open World - Wolves" }, mapID = 1429, x = 0.46, y = 0.72, note = { es = "Lobos nivel 5-12 en bosques iniciales.", en = "Level 5-12 wolves in starter zones." } } } },
}
