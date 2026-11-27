# ForevitaProfit

**ForevitaProfit** is a lightweight, bilingual (English / Spanish) profession leveling tracker, live material deficit calculator, and farming route assistant tailored for **WoW Forever (`16001`)** and **WoW Classic Era (`1.15.x`)**.

---

## Features

- **Automatic Skill Detection & Live Material Deficit:**
  - Automatically reads your character's profession levels (`GetProfessions` / `C_TradeSkillUI` / `GetSkillLineInfo`).
  - Filters out completed brackets and calculates only the materials required from your current skill up to `300` (with a one-click toggle to view the full `1–300` route).
  - Scans bags and bank in real time (`C_Item.GetItemCount` / `GetItemCount`) to show `Have / Need (Missing X)` and automatically nets intermediate crafts (such as *Bolts of Cloth* and *Minor Healing Potions*).
- **Complete 1–300 Routes + Templates:**
  - Full `1–300` optimal routes for **Alchemy** and **Tailoring**.
  - Structured templates for **Blacksmithing**, **Engineering**, **Enchanting**, **Leatherworking**, **Cooking**, and **First Aid**.
- **Uncontested Farming Routes & NPC Vendor Warnings:**
  - Click any material to view optimized WoW Forever dungeon farms (e.g., *Maraudon* stealth runs for Blindweed/Ghost Mushroom, *Dire Maul East* for Dreamfoil/Gromsblood/Felcloth/Runecloth, *Scarlet Monastery* for Silk Cloth, *Zul'Farrak* for Mageweave) alongside open-world loops.
  - Highlights cheap NPC vendors (vials, threads, dyes, bleach) so you never overpay on the Auction House.
- **External Addon Integrations:**
  - **Auctionator (`Auctionator.API.v1`)**: Shows live unit prices and total estimated gold cost for missing materials.
  - **GatherMate2 / Routes / TomTom / Native Map Pins (`C_Map.SetUserWaypoint`)**: One-click **"Set Route on Map"** marks coordinates on the World Map and activates compatible tracking plugins.
- **Floating Live Tracker HUD (`/fp mini`):**
  - Compact black-and-purple quest-tracker-style overlay with live progress bars that plays a subtle completion sound (`IG_QUEST_LIST_COMPLETE`) as soon as you finish farming a material quota.
- **Custom Shopping & Raid Crafting Queue:**
  - Add goals such as *20x Elixir of the Mongoose*, *10x Flask of Supreme Power*, or any custom `ItemID`, with optional recursive breakdown into raw base materials.
- **Bilingual (English & Español):**
  - Auto-detects client language (`enUS` / `esES` / `esMX`) and includes an instant `EN / ES` switcher in the header.

---

## Slash Commands

- `/fp` or `/forevitaprofit` — Toggle main window (`ESC` closes it)
- `/fp mini` — Toggle floating Tracker HUD
- `/fp lock` — Lock/unlock Tracker HUD dragging
- `/fp scan` — Rescan professions, bags, and item metadata
- `/fp lang [en|es|auto]` — Switch language between English and Spanish
- `/fp reset` — Reset window positions
- `/fp help` — Print command reference

---

## Instalación en Español

Copia la carpeta `ForevitaProfit` dentro de tu carpeta `Interface\AddOns\` (por ejemplo `_forever_\Interface\AddOns\ForevitaProfit`), activa el addon en la pantalla de personajes y usa **`/fp`** o **`/fp mini`** dentro del juego.
