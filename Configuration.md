**English** | [Português (Brasil)](Configuração)

Everything lives in `config/caraca_customs/server_config.json`, and can also be edited through **Mod Menu** (with Cloth Config installed).

## Mechanic toggles

The Mechanics tab turns each mechanic on or off without restarting: custom [Poké Balls](Poke-Balls) (recipes, chest loot, native recipe replacements and creative tab), [berry mechanics](Berries), [level cap, spawn cap, tier spawn levels](Player-Tiers), [Pokémon follow speed](Following-Pokemon), [Exp. Share All](Exp-Share-All) and [player-shared tiering](Player-Tiers#shared-tiers). Turning the custom Poké Balls on or off, or changing their materials, reloads the datapacks so recipes update right away.

## Example

```json
{
  "debugGrowthTick": false,
  "globalHoeFortuneChance": 0.57,
  "defaultBerryConfig": { "minYield": 1, "maxYield": 6, "minGrowthTime": 1.0, "maxGrowthTime": 5.0, "fortuneBonus": 2 },
  "berryOverrides": {
    "cobblemon:oran_berry": { "minYield": 3, "maxYield": 6, "minGrowthTime": 0.0, "maxGrowthTime": 0.0, "fortuneBonus": 3 }
  },
  "defaultRegularPokeBallConfig": { "defaultCaptureRate": 1.0, "boostedCaptureRate": 1.5 },
  "defaultUltraPokeBallConfig": { "defaultCaptureRate": 3.35, "boostedCaptureRate": 6.7 },
  "defaultCaracaBallConfig": { "defaultCaptureRate": 6.7, "boostedCaptureRate": 6.7 },
  "defaultExpShareConfig": { "expDivisionMethod": "MULTIPLIED", "expShareMethod": "EQUALLY", "expShareMultiplier": 0.5, "expShareItemBonus": 0.5 },
  "pokeBallOverrides": {
    "ultra_saffron_ball": { "defaultCaptureRate": 0.0, "boostedCaptureRate": 10.0 }
  },
  "customBallsEnabled": true,
  "regularBallMaterial": "minecraft:iron_ingot",
  "ultraBallMaterial": "minecraft:quartz",
  "ultraBallCornerFill": "minecraft:gold_ingot",
  "berryMechanicsEnabled": true,
  "dynamicFollowSpeedEnabled": true,
  "expShareAllEnabled": true,
  "levelCapEnabled": true,
  "tierCount": 6,
  "maxTierCaptureCount": 512,
  "spawnCapEnabled": true,
  "tierSpeciesSurplus": 0.4,
  "tierSpawnLevelsEnabled": true,
  "averageSpawnLevelStart": 0.4,
  "averageSpawnLevelEnd": 0.8,
  "averageSpawnLevelChance": 0.65,
  "spawnGroups": {
    "stage_3_high": { "startTier": 5, "maxSpawnRateMultiplier": 1.0, "reducedRateInterval": 1, "earlyTierSpawnRate": 0.25, "reduceSpawnRateTier": 0, "maxReducedSpawnRate": 0.0 },
    "regular_legendary": { "startTier": 5, "maxSpawnRateMultiplier": 0.5, "reducedRateInterval": 1, "earlyTierSpawnRate": 0.25, "reduceSpawnRateTier": 6, "maxReducedSpawnRate": 0.25 }
  },
  "playerSharedTieringEnabled": false,
  "tierShareBlocklist": ["Steve"],
  "caracatronScreenColor": "cerulean",
  "caracatronScanSpeed": 2,
  "caracatronDisabledPages": ["guide"]
}
```

The real file lists all 16 spawn groups; only two are shown here. Every option is explained below, with what it does in this example.

## Option by option

### Mechanic toggles

- **`customBallsEnabled`** (Custom Poké Balls, `true` by default): the mod's Poké Balls, their recipes, chest loot, the Cobblemon recipes that craft them and their creative tab.
  - In the example: `true`, so everything about the custom balls is on.
- **`berryMechanicsEnabled`** (Berry Mechanics, `true`): the growth times, yields, Fortune bonus and mulch limits below. Off, berries work like in Cobblemon.
  - In the example: `true`.
- **`dynamicFollowSpeedEnabled`** (Pokémon Follow Speed, `true`): the [size-based follow distance and speed](Following-Pokemon).
  - In the example: `true`.
- **`expShareAllEnabled`** (Exp. Share All, `true`): [experience for the whole party](Exp-Share-All).
  - In the example: `true`.
- **`levelCapEnabled`** (Tier Level Caps, `true`): the [level cap](Player-Tiers#level-cap) of each tier.
  - In the example: `true`.
- **`spawnCapEnabled`** (Tier Spawn Cap, `true`): stronger species only [spawn from higher tiers](Player-Tiers#spawn-cap).
  - In the example: `true`.
- **`tierSpawnLevelsEnabled`** (Tier Spawn Levels, `true`): wild Pokémon [spawn at your tier's levels](Player-Tiers#spawn-levels).
  - In the example: `true`.
- **`playerSharedTieringEnabled`** (Player-shared Tiering, `false`): every player's captures count for everyone's tier.
  - In the example: `false`, so each player goes up with their own captures.

### Poké Balls

- **`regularBallMaterial`** (Regular Poké Ball Material, `minecraft:copper_ingot`): the item in the middle of the regular and Ancient ball recipes. Options: `minecraft:copper_ingot`, `minecraft:raw_copper`, `minecraft:iron_ingot`, `minecraft:raw_iron`, `minecraft:iron_nugget` or `minecraft:cobblestone`.
  - In the example: `minecraft:iron_ingot`, so regular balls take an iron ingot instead of a copper ingot.
- **`ultraBallMaterial`** (Ultra Poké Ball Material, `minecraft:quartz`): the item on both sides of the Ultra recipes and on top of the Caraca Ball recipe. Options: `minecraft:quartz`, `minecraft:gold_ingot`, `minecraft:raw_gold`, `minecraft:gold_nugget`, `minecraft:diamond`, `minecraft:emerald`, `minecraft:ender_pearl` or `minecraft:cobblestone`.
  - In the example: `minecraft:quartz`, the default.
- **`ultraBallCornerFill`** (Fill Empty Spaces With, `none`): an item for the 4 empty corners of the Ultra recipes. Options: `none`, `minecraft:iron_ingot` or `minecraft:gold_ingot`.
  - In the example: `minecraft:gold_ingot`, so every Ultra recipe also takes 4 gold ingots.
- **`defaultRegularPokeBallConfig`**, **`defaultUltraPokeBallConfig`** and **`defaultCaracaBallConfig`** (Regular, Ultra and Caraca Poké Balls Configuration): the catch rates of each category. `defaultCaptureRate` is used normally and `boostedCaptureRate` against the ball's types (doubled if the Pokémon is asleep).
  - In the example: the defaults, 1× / 1.5× for regular balls, 3.35× / 6.7× for Ultra and 6.7× / 6.7× for Caraca Balls.
- **`pokeBallOverrides`** (Specific PokéBalls): catch rates of a single ball, by its name (like `ultra_saffron_ball`). A `0` keeps the category's rate.
  - In the example: the Ultra Saffron Ball keeps the Ultra default rate (3.35×), but gets 10× against Fire Pokémon.

### Berries

- **`globalHoeFortuneChance`** (Berry Yield per Fortune Level Bonus Chance, `0.57`): from 0 to 1, the chance, for each Fortune level of the hoe used to harvest, of extra berries (as many as the Fortune Quantity Bonus).
  - In the example: `0.57`, so a Fortune III hoe tries three times, at 57% each, to add the bonus (up to 6 more berries with the default 2).
- **`defaultBerryConfig`** (Global Berry Config): the yield (`minYield` / `maxYield`, from 1 to 6 berries, doubled by Rich Mulch) and the growth time of each stage (`minGrowthTime` / `maxGrowthTime`, in minutes with decimals: the min from 0.05, 3 seconds, the max from 0.10, both up to 300), and the extra berries each successful Fortune roll gives (`fortuneBonus`, 1 to 6, 2 by default; 0 in `berryOverrides` uses this one) of every berry without its own settings.
  - In the example: every berry gives 1 to 6 berries and takes 1 to 5 minutes per growth stage.
- **`berryOverrides`** (Specific Berries): the same settings for a single berry, by its id. A `0` uses the global value.
  - In the example: Oran Berry trees always give 3 to 6 berries and 3 extra berries per Fortune roll, and keep the global growth time.
- **`tramplingProtection`** (Trampling Protection, `NEVER`): when players jumping on farmland don't break the plant on it: `NEVER`, `ALWAYS` or `BOOTS` (Feather Falling, leather or netherite boots).
  - In the example: left out, so `NEVER`, like vanilla.
- **`debugGrowthTick`** (Berries tab, `false`): shows in chat how long each berry stage will take and which mulch is active.
  - In the example: `false`, no messages.

### Tiers

- **`tierCount`** (Tier Count, `6`): how many tiers there are, from 1 to 20. Level caps are split evenly between them.
  - In the example: `6`, with level caps 16, 32, 48, 64, 80 and 100.
- **`maxTierCaptureCount`** (Species Needed for the Last Tier, `512`): from 50 to 1025, the species needed for the last tier. The other tiers are split evenly up to it.
  - In the example: `512`, so the tiers need 0, 85, 170, 255, 340 and 512 species.
- **`tierShareBlocklist`** (Tier-share Blocklist, empty): players left out of the shared tiers, who go up with their own captures only.
  - In the example: Steve is on it, which only matters once shared tiering is on.

### Spawn cap

- **`tierSpeciesSurplus`** (Spawnable Species Surplus, `0.4`): from 0 to 2, how many spawnable species each tier offers beyond what the next tier needs. If a tier falls short, the next groups unlock early at a reduced rate.
  - In the example: `0.4`, so tier 1 must offer at least 119 spawnable species (the 85 tier 2 needs, plus 40%).
- **`spawnGroups`** (Spawn Groups): the rules of each of the 16 groups, by name.
  - **`startTier`** (Starting Tier): tier where the group spawns at its full rate.
  - **`maxSpawnRateMultiplier`** (Max Spawn Rate Multiplier): from 0.01 to 100, multiplies the species' normal spawn rate (1 keeps it).
  - **`reducedRateInterval`** (Early Tiers with Reduced Rate): from 0 to 3, how many tiers before `startTier` the group already shows up.
  - **`earlyTierSpawnRate`** (Early Tier Spawn Rate): from 0.01 to 1, the share of the full rate in the tier right before `startTier`; each earlier tier gets half of it.
  - **`reduceSpawnRateTier`** (Reduce Spawn Rate Until Tier): tier where the group reaches `maxReducedSpawnRate`, going down in equal steps from `startTier`. `0` turns it off.
  - **`maxReducedSpawnRate`** (Max Reduced Spawn Rate): the multiplier reached at `reduceSpawnRateTier`. `0` turns it off.
  - In the example: Stage 3 High Potential species spawn at their normal rate from tier 5, and at 25% of it in tier 4. Regular legendaries spawn at 50% of their normal rate in tier 5 and 25% in tier 6, and already show up in tier 4 at 12.5% (25% of those 50%).

### Spawn levels

- **`averageSpawnLevelStart`** (Average Spawn Level Start, `0.4`) and **`averageSpawnLevelEnd`** (Average Spawn Level End, `0.8`): from 0 to 1, where the most common levels start and end, on the way from the tier's minimum spawn level to its level cap.
- **`averageSpawnLevelChance`** (Average Spawn Level Minimum Share, `0.65`): from 0 to 1, the minimum share of wild Pokémon rolling a level from that range.
  - In the example: the defaults, so in tier 2 wild Pokémon spawn from level 13 to 32, and at least 65% of them between 21 and 28.

### Exp. Share All

- **`defaultExpShareConfig`** (Exp. Share All drawer, in the Progression tab):
  - **`expDivisionMethod`** (EXP Division): `MULTIPLIED` copies the experience to the rest of the party, `SHARED` splits it.
  - **`expShareMethod`** (Share Method): only for `SHARED`. `EQUALLY` gives everyone the same slice, `BALANCED` keeps half for the Pokémon that fought.
  - **`expShareMultiplier`** (EXP Multiplier): from 0 to 1, only for `MULTIPLIED`, the share every other member gets.
  - **`expShareItemBonus`** (Exp. Share Lucky Egg Bonus): from 0 to 100, extra experience each party member holding a Lucky Egg gives to the Pokémon holding an Exp. Share.
  - In the example: when a Pokémon gets 100 exp, every other party member gets 50. A Pokémon holding an Exp. Share in a party with 5 Lucky Eggs gets 3.5× its share.

### Caracatron 3000

- **`caracatronScreenColor`** (Caracatron Screen Color, `cerulean`): the screen color. It's each player's own choice, so the server's value never replaces it.
  - In the example: `cerulean`.
- **`caracatronScanSpeed`** (Caracatron Scan Speed, `2`): from 1 to 5, how many times faster the Caracatron scans than a Pokédex.
  - In the example: `2`, twice as fast.
- **`caracatronMemory`** (Remember State When Closed, `PAGE`): what the Caracatron brings back when opened: `NEVER` (its first page), `PAGE` (the page it was closed on) or `PAGE_AND_SEARCH` (also the searches, selected Pokémon and item, and tabs). Each player's own choice, like the screen color.
  - In the example: left out, so `PAGE`.
- **`caracatronDisabledPages`** (the Visible Pages drawer of the Caracatron 3000 tab, empty): pages each player turned off, from `caraca`, `drops`, `materials` and `guide`. The Pokédex page can't be turned off, and with `caraca` off the Caracatron opens on the Pokédex. Like the screen color, it's each player's own choice.
  - In the example: `["guide"]`, so the arrows skip the Guide page.

## Other mods doing the same

If another installed mod already does Exp. Share All (Cobblemon Exp All, Exp. All), the level cap (Cobblemon Level Cap, CobbleRegions, Ultimate Cobblemon Progression), the spawn cap (Ultimate Cobblemon Progression) or the trampling protection (Trample No More, No Feather Trample, No Crop Trample, NoCropTrample, Trampleless, SafeTrample, Secure Crops, Disable Crop Trampling, Will's Farming Tweaks), that mechanic is turned off on startup, and the title screen says so, listing the mods. It can be turned back on in Mod Menu.

## Servers and commands

- **Servers:** the server's config is sent to every player who joins, so tooltips and the catch rate HUD match the server. The Caracatron's screen color stays a personal choice of each player.
- **Ctrl + Shift + X** (with Mod Menu and Cloth Config): opens these settings in game, on the title screen or on the pause menu. The X can be changed in Controls.
- **`/caraca reload`** (operators only): applies config changes without restarting and sends them to everyone online.
- **`/caraca tier [player]`:** shows the tier progress.
- **`/caraca sharedex rebuild`** (operators only): adds every player's older captures to the shared world Pokédex.
