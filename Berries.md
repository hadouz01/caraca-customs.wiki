**English** | [Português (Brasil)](Bagas)

Every Cobblemon berry can be configured on its own, and any value left at `0` uses the global default.

- **Yield:** a minimum and maximum amount of berries per harvest (up to 6), also used by trees that spawn naturally.
- **Growth time:** a minimum and maximum time in minutes for each growth stage, rolled randomly per stage, with decimals: from 0.05 (3 seconds) to 300 minutes for the minimum, and from 0.10 (6 seconds) to 300 for the maximum. After a long stage the next one is kept shorter, and the tree grows right when the stage ends.
- **Fortune hoes:** each Fortune level has a configurable chance (57% by default) to give extra berries, 2 by default (Fortune Quantity Bonus, from 1 to 6, also per berry). With the default, a Fortune III hoe can add up to 6 berries, so a harvest without mulch can reach 12.
- **Trampling protection:** jumping or falling on farmland can be set to never break the crop or berry tree on it: Never (default, like vanilla), Always, or only while wearing Feather Falling, leather or netherite boots. Mobs still trample farmland.

## Mulch

| Mulch | Effect |
|---|---|
| <img src="https://raw.githubusercontent.com/wiki/hadouz01/caraca-customs/images/items/cobblemon/growth_mulch.png" width="24" height="24" title="Growth Mulch" alt="Growth Mulch"> Growth Mulch | Every growth stage is 3× faster |
| <img src="https://raw.githubusercontent.com/wiki/hadouz01/caraca-customs/images/items/cobblemon/rich_mulch.png" width="24" height="24" title="Rich Mulch" alt="Rich Mulch"> Rich Mulch | Doubles the yield, from 3 up to 12 berries per harvest |
| Any mulch | Lasts 4 harvests, then it's used up |

With Rich Mulch and a Fortune III hoe, a very lucky harvest gives 18 berries with the default bonus (12 from the tree and 6 from Fortune).

Each berry tree model only has room for 4 to 10 visible berries, depending on the berry, so a tree may show fewer berries than it gives. The harvest always gives the full amount.

## Example

```json
{
  "globalHoeFortuneChance": 0.57,
  "defaultBerryConfig": { "minYield": 1, "maxYield": 6, "minGrowthTime": 1.0, "maxGrowthTime": 5.0, "fortuneBonus": 2 },
  "berryOverrides": {
    "cobblemon:oran_berry": { "minYield": 3, "maxYield": 6, "minGrowthTime": 0.0, "maxGrowthTime": 0.0, "fortuneBonus": 0 }
  }
}
```

Here, <img src="https://raw.githubusercontent.com/wiki/hadouz01/caraca-customs/images/items/cobblemon/oran_berry.png" width="24" height="24" title="Oran Berry" alt="Oran Berry"> Oran trees always give 3 to 6 berries but keep the default growth time.

The **growth debugger** (in the config's Berries tab) shows in chat how long each berry stage will take and which mulch is active.
