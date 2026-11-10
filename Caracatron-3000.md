**English** | [Português (Brasil)](O-Caracatron-3000)

<img src="https://raw.githubusercontent.com/wiki/hadouz01/caraca-customs/images/items/caraca_customs/caracatron_3000.png" width="48" height="48" title="Caracatron 3000" alt="Caracatron 3000">

A handheld device (in Cobblemon's utility tab) that opens a Pokédex-style screen with your [tier](Player-Tiers) progress.

<table><tr></tr><tr><td>

- **Scanner**
  - Holding the use button with the Caracatron opens Cobblemon's Pokédex scanner.
  - It scans Pokémon faster than a Pokédex: 2× by default, from 1× to 5× with the "Caracatron Scan Speed" option.
  - A quick click opens the Caracatron.

</td></tr></table>

<table><tr></tr><tr><td>

- **Placing it**
  - Crouch and right-click a block to place the Caracatron in the world.
  - It floats there, gently bobbing, tilted back with its screen turned to you, and lights up its surroundings like a torch.
  - Its screen shows each player's own color. Right-click it to open the Caracatron.
  - Break it in 2.5 seconds, by hand or with any tool, to get it back.

</td></tr></table>

<table><tr></tr><tr><td>

- **Dynamic light**
  - With LambDynamicLights installed, the Caracatron lights up its surroundings at level 15.
  - Works while it's held or dropped on the ground.

</td></tr></table>

## Pages

<table><tr></tr><tr><td>

- **Switching pages**
  - The arrows at the top of the screen go through the Caracatron, Cobblemon's Pokédex, Drops, Materials and the Guide (still under construction).
  - Scrolling the mouse wheel over the arrows switches pages too.
  - The select at the top center shows the current page.
  - Pages you don't use (Caracatron, Drops, Materials or Guide) can be turned off in Mod Menu, just for you; the arrows skip them. With the Caracatron page off, the device opens on the Pokédex page.

</td></tr></table>

<table><tr></tr><tr><td>

- **Remembering where you were**
  - Coming back to the Caracatron keeps your selection, search and filter.
  - By default it opens on the page it was last closed on. The "Remember State When Closed" option can make it always open on its first page, or also bring back the searches, selected Pokémon and item, and tabs.

</td></tr></table>

<table><tr></tr><tr><td>

- **Filters**
  - Clicking the filter name opens a drawer listing every filter of the page.
  - The mouse wheel over the filter bar switches filters.
  - The color select and filter bar tooltips remind you the wheel works there.

</td></tr></table>

### Caracatron

<table><tr></tr><tr><td>

- **Header**
  - Your tier, or the world's while sharing tiers.
  - How many Pokémon are available up to it.
  - How many of them were caught.

</td></tr></table>

<table><tr></tr><tr><td>

- **Pokémon list**
  - Every Pokémon sorted by tier (the default), every Pokémon sorted by dex number, or only the Pokémon of one tier.
  - A Pokémon is listed in the first tier it can spawn in, even at a reduced rate, so every tier shows all the Pokémon that count towards reaching the next one.
  - Legendaries and mythicals without natural spawns are listed in their spawn group's tier.

</td></tr></table>

<table><tr></tr><tr><td>

- **Slots**
  - The Pokémon's model and dex number.
  - A Poké Ball icon, also shown next to the selected Pokémon's name: red when you caught it, yellow topped when only other players did, none when nobody did.
  - Each slot is tinted with its tier's color: yellow green, green, aqua, blue, magenta and red for the default six tiers. Past six tiers, the slots get a blended outline instead.
  - Uncaught Pokémon get a dark filter over their slot.

</td></tr></table>

<table><tr></tr><tr><td>

- **Search**
  - By name, ignoring upper case and accents, or by dex number.
  - While sharing tiers, the globe switches between everyone's captures and yours.

</td></tr></table>

<table><tr></tr><tr><td>

- **Spawn info**
  - Types, dex number, name and tier (written in the tier's color) of the selected Pokémon.
  - Every natural spawn for the picked rarity: place, biomes, time, weather, height, structures and weight.
  - When it unlocks, its spawn rate multiplier and the spawn levels of your tier.
  - Biome groups are marked with a "*". Hovering one (like "Forest") lists every biome in it, one per line, with where it comes from (Vanilla or the biome mod that adds it).

</td></tr></table>

<table><tr></tr><tr><td>

- **How to attract it**
  - The three best seasonings for the selected Pokémon come first.
  - Then the Campfire Pot grids of the Poké Snack and the Fishing Bait, with those seasonings in a row of three slots next to the grid's first row, and the result after an arrow.
  - Then every seasoning that boosts it, each after its icon: berries for its type or egg group (10× spawn rate each, multiplying each other), EV berries that leave only Pokémon giving that EV, and golden foods that favor rarer spawns.
  - Hovering any ingredient or seasoning shows how to get it: the biomes where a berry grows naturally and the berries that mutate into it when planted side by side, or the recipe of other items.
  - Clicking an item name or a grid slot opens it on the Materials page.

</td></tr></table>

### Pokédex

<table><tr></tr><tr><td>

- **Pokédex**
  - Cobblemon's Pokédex, opened on the selected Pokémon.
  - Inside the Caracatron's frame and dressed in your screen color.
  - Its textures are recolored in game, unless a resource pack provides `colors/<color>/pokedex/<texture>.png`.

</td></tr></table>

### Drops

<table><tr></tr><tr><td>

- **Search**
  - The same list, with every model showing whether caught or not.
  - The search looks for items, by name or id (like `minecraft:emerald`), and lists the Pokémon that drop them.
  - It also lists the Pokémon whose name or number matches; the matching part of the name shows underlined in green.
  - While searching, the "By biggest drop" filter puts first the Pokémon that drop the most of the item (amount times chance).

</td></tr></table>

<table><tr></tr><tr><td>

- **Drops panel**
  - The icon of every item the selected Pokémon drops (hover it for the name), with amounts and chances.
  - The searched items' lines are bold green.
  - Hovering an item underlines it, and clicking it searches its id.
  - With the Pasture Loot mod, a "(✔ Pasture)" or "(✘ Pasture)" tag after each chance tells whether Pokémon on a Pasture block can drop it (hover it for what it means).

</td></tr></table>

### Materials

<table><tr></tr><tr><td>

- **Search**
  - Any block or item, from any mod, by name or id (two letters or more).
  - Berries that grow naturally always come first.
  - Each line's label (dimension, altitude, structure...) is bold and colored to stand out.

</td></tr></table>

<table><tr></tr><tr><td>

- **Natural generation tab**
  - Dimension and biomes, up to six; the rest are in the tooltip of "And X more...". Biome groups are marked with a "*" and list their biomes when hovered.
  - Altitude with the most common range, tries per chunk, rarity and vein size.
  - Plants growing on the ground (crops, bushes and Cobblemon's berries) show the model of each growth stage at the top.
  - Hovering a growth stage shows its model bigger.
  - Items dropped by a block (like Raw Iron) show the block they drop from (Iron Ore).
  - Items picked from grown plants with a right click (apricorns, berries, Galarica Nuts, sweet berries, glow berries) show the grown plant (hover it to see it bigger), how many a harvest gives and how often. With RightClickHarvest installed, crops, cocoa and nether wart show up too, minus the seed it replants.
  - Berry groves, and how many Pokémon drop the item; clicking that line opens the Drops page searching it.
  - Berries that only come from mutations show the icons of the two berries to plant side by side; hover an icon for its name.

</td></tr></table>

<table><tr></tr><tr><td>

- **Structures tab**
  - The structures built with it: villages, ruins, shipwrecks, Cobblemon's structures and any datapack or mod structure made of templates.
  - Where they generate.
  - The chests holding it.

</td></tr></table>

<table><tr></tr><tr><td>

- **Recipes tab**
  - Every recipe making it, main one first.
  - Each with its grid, an arrow and the result with how many it makes.
  - Hovering an ingredient lights its square up; clicking it opens it.
  - Furnace recipes show which fuels work when hovering the flame.

</td></tr></table>

<table><tr></tr><tr><td>

- **Digging tab**
  - What you can dig up with a brush, Cobblemon fossils included.
  - Grouped by structure.

</td></tr></table>

## Screen color

<table><tr></tr><tr><td>

- **Picking a color**
  - In the select at the top center of every page, by scrolling the mouse wheel over it, or in Mod Menu.
  - It's a personal option, kept by each player even on servers.
  - The small lock left of the page name keeps the mouse wheel from changing the color. Click it to lock or unlock; it stays as you left it.

</td></tr></table>

<table><tr></tr><tr><td>

- **Colors**
  - Cerulean, Blanc, Canary, Lime, Noir and Pink come with the mod.
  - The header and filter texts stay white on every color.
  - The info panel uses the Pokédex's gray (a lighter gray on Noir), with titles in a shade matching each color.
  - The screen of the Caracatron you hold, and the ones you see other players holding, shows your own color.

</td></tr></table>

<table><tr></tr><tr><td>

- **Resource packs**
  - Every color folder in `assets/caraca_customs/textures/gui/caracatron/colors/` shows up in the list.
  - Each one needs a `models/item/caracatrons/screens/<color>.json` model for the held device.

</td></tr></table>
