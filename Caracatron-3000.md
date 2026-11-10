**English** | [Português (Brasil)](O-Caracatron-3000)

<img src="https://raw.githubusercontent.com/wiki/hadouz01/caraca-customs/images/items/caraca_customs/caracatron_3000.png" width="48" height="48" title="Caracatron 3000" alt="Caracatron 3000">

A handheld device (in Cobblemon's utility tab) that opens a Pokédex-style screen with your [tier](Player-Tiers) progress.

- **Scanner:** holding the use button with the Caracatron opens Cobblemon's Pokédex scanner, scanning Pokémon faster than a Pokédex (2× by default, from 1× to 5× with the "Caracatron Scan Speed" option); a quick click opens the Caracatron.
- **Dynamic light:** with LambDynamicLights installed, the Caracatron lights up its surroundings at level 15 while held or dropped.

## Pages

The arrows at the top of the screen switch between the Caracatron, Cobblemon's Pokédex, Drops, Materials and the Guide (still under construction). Scrolling the mouse wheel over the arrows switches pages too, and the select at the top center shows the current page.

- Coming back to the Caracatron keeps your selection, search and filter.
- The Caracatron opens on the page it was last closed on, with the same searches, selected Pokémon and item, and tabs.
- Clicking the filter name opens a drawer listing every filter of the page, and the mouse wheel over the filter bar switches filters. The color select and filter bar tooltips remind you the wheel works there.

### Caracatron

- **Header:** your tier (the world's while sharing tiers), how many Pokémon are available up to it and how many of them were caught.
- **Pokémon list:** every Pokémon sorted by tier (the default), every Pokémon sorted by dex number, or only the Pokémon of one tier. A Pokémon is listed in the first tier it can spawn in, even at a reduced rate, so every tier shows all the Pokémon that count towards reaching the next one; legendaries and mythicals without natural spawns are listed in their spawn group's tier.
- **Slots:** model, dex number and a Poké Ball icon (also shown next to the selected Pokémon's name): red when you caught it, yellow topped when only other players did, and none when nobody caught it. Each slot is tinted with its tier's color (yellow green, green, aqua, blue, magenta and red for the default six tiers; past six tiers the slots get a blended outline instead), and uncaught Pokémon get a dark filter over their slot.
- **Search:** by name (ignoring upper case and accents) or dex number. While sharing tiers, the globe switches between everyone's captures and yours.
- **Spawn info:** types, dex number, name, tier (written in the tier's color) and every natural spawn of the selected Pokémon for the picked rarity: place, biomes, time, weather, height, structures and weight, plus when it unlocks, its spawn rate multiplier and the spawn levels of your tier. Biome groups are marked with a "*", and hovering one (like "Forest") lists every biome in it, one per line with where it comes from (Vanilla or the biome mod that adds it).
- **How to attract it:** the three best seasonings for the selected Pokémon first, then the Campfire Pot grids of the Poké Snack and the Fishing Bait (with those seasonings in the three slots on the right and the result after an arrow), and every seasoning that boosts it, each item after its icon: berries for its type or egg group (10× spawn rate each, multiplying each other), EV berries that leave only Pokémon giving that EV, and golden foods that favor rarer spawns. Hovering any ingredient or seasoning shows how to get it: the biomes where a berry grows naturally and the berries that mutate into it when planted side by side, or the recipe of other items. Clicking an item name or a grid slot opens it on the Materials page.

### Pokédex

Cobblemon's Pokédex, opened on the selected Pokémon, inside the Caracatron's frame and dressed in your screen color. Its textures are recolored in game, unless a resource pack provides `colors/<color>/pokedex/<texture>.png`.

### Drops

The same list, with every model showing whether caught or not, but the search looks for items (by name or id, like `minecraft:emerald`) and lists the Pokémon that drop them, along with the Pokémon whose name or number matches (the matching part of the name shows underlined in green).

- While searching, the "By biggest drop" filter puts first the Pokémon that drop the most of the item (amount times chance).
- The right panel shows the icon of every item the selected Pokémon drops (hover it for the name), with amounts and chances. The searched items' lines are bold green; hover an item to underline it, click it to search its id.
- With the Pasture Loot mod, a "(✔ Pasture)" or "(✘ Pasture)" tag after each chance tells whether Pokémon on a Pasture block can drop it (hover it for what it means).

### Materials

Search any block or item, from any mod, by name or id (two letters or more) and pick it. Each line's label (dimension, altitude, structure...) is bold and colored to stand out. The panel has four tabs:

- **Natural generation:** dimension, biomes (up to six, the rest in the tooltip of "And X more..."; biome groups are marked with a "*" and list their biomes when hovered), altitude with the most common range, tries per chunk, rarity and vein size. Plants growing on the ground (crops, bushes and Cobblemon's berries) show the model of each growth stage at the top. Items dropped by a block (like Raw Iron) show the block they drop from (Iron Ore). It also lists berry groves and how many Pokémon drop it, which opens the Drops page searching that item when clicked.
- **Structures:** the structures built with it (villages, ruins, shipwrecks, Cobblemon's structures and any datapack or mod structure made of templates) with where they generate, and the chests holding it.
- **Recipes:** every recipe making it, main one first, each with its grid, an arrow and the result with how many it makes. Clicking an ingredient opens it. Furnace recipes show which fuels work when hovering the flame.
- **Digging:** what you can dig up with a brush (Cobblemon fossils included), grouped by structure.

## Screen color

Picked in the select at the top center of every page (or in Mod Menu), or by scrolling the mouse wheel over it. It's a personal option, kept by each player even on servers.

- Cerulean, Blanc, Canary, Lime, Noir and Pink come with the mod. The header and filter texts stay white on every color, while the info panel uses the Pokédex's gray (a lighter gray on Noir), with titles in a shade matching each color.
- The screen of the Caracatron you hold, and the ones you see other players holding, shows your own color.
- Every color folder in `assets/caraca_customs/textures/gui/caracatron/colors/` shows up in the list (with a `models/item/caracatrons/screens/<color>.json` model for the held device), so resource packs can add new screens.
