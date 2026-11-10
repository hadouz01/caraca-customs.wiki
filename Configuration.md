**English** | [Português (Brasil)](Configuração)

Everything lives in `config/caraca_customs/server_config.json`, and can also be edited through **Mod Menu** (with Cloth Config installed).

## Mechanic toggles

The top of the General page turns each mechanic on or off without restarting: custom [Poké Balls](Poke-Balls) (recipes, chest loot, native recipe replacements and creative tab), [berry mechanics](Berries), [level cap, spawn cap, tier spawn levels](Player-Tiers), [Pokémon follow speed](Following-Pokemon), [Exp. Share All](Exp-Share-All) and [player-shared tiering](Player-Tiers#shared-tiers). Turning the custom Poké Balls on or off, or changing their materials, reloads the datapacks so recipes update right away.

## Example

```json
{
  "customBallsEnabled": true,
  "regularBallMaterial": "minecraft:copper_ingot",
  "ultraBallMaterial": "minecraft:quartz",
  "ultraBallCornerFill": "none",
  "berryMechanicsEnabled": true,
  "dynamicFollowSpeedEnabled": true,
  "levelCapEnabled": true,
  "tierCount": 6,
  "maxTierCaptureCount": 512,
  "spawnCapEnabled": true,
  "tierSpawnLevelsEnabled": true,
  "averageSpawnLevelStart": 0.4,
  "averageSpawnLevelEnd": 0.8,
  "averageSpawnLevelChance": 0.65,
  "expShareAllEnabled": true,
  "defaultExpShareConfig": { "expDivisionMethod": "MULTIPLIED", "expShareMethod": "EQUALLY", "expShareMultiplier": 0.5, "expShareItemBonus": 0.5 },
  "playerSharedTieringEnabled": false,
  "tierShareBlocklist": ["Steve"],
  "caracatronScreenColor": "cerulean",
  "caracatronScanSpeed": 2,
  "globalHoeFortuneChance": 0.57,
  "defaultBerryConfig": { "minYield": 1, "maxYield": 6, "minGrowthTime": 1, "maxGrowthTime": 5 },
  "berryOverrides": {
    "cobblemon:oran_berry": { "minYield": 3, "maxYield": 6, "minGrowthTime": 0, "maxGrowthTime": 0 }
  },
  "defaultUltraPokeBallConfig": { "defaultCaptureRate": 3.35, "boostedCaptureRate": 6.7 },
  "pokeBallOverrides": {
    "ultra_saffron_ball": { "defaultCaptureRate": 0.0, "boostedCaptureRate": 10.0 }
  }
}
```

In this example, Oran trees always give 3 to 6 berries but keep the default growth time, and the Ultra Saffron Ball keeps the Ultra default rate but gets a 10× boost against Fire Pokémon. Steve is in the tier-share blocklist, which only matters once shared tiering is turned on.

## Servers and commands

- **Servers:** the server's config is sent to every player who joins, so tooltips and the catch rate HUD match the server. The Caracatron's screen color stays a personal choice of each player.
- **`/caraca reload`** (operators only): applies config changes without restarting and sends them to everyone online.
- **`/caraca tier [player]`:** shows the tier progress.
- **`/caraca sharedex rebuild`** (operators only): adds every player's older captures to the shared world Pokédex.
- **Growth debugger:** shows in chat how long each berry stage will take and which mulch is active.
