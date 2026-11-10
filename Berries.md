**English** | [Português (Brasil)](Bagas)

Every Cobblemon berry can be configured on its own, and any value left at `0` uses the global default.

- **Yield:** a minimum and maximum amount of berries per harvest (up to 6), also used by trees that spawn naturally.
- **Growth time:** a minimum and maximum time in minutes for each growth stage, rolled randomly per stage. After a long stage the next one is kept shorter.
- **Fortune hoes:** each Fortune level has a configurable chance (57% by default) to give an extra berry.

## Mulch

| Mulch | Effect |
|---|---|
| <img src="https://raw.githubusercontent.com/wiki/hadouz01/caraca-customs/images/items/cobblemon/growth_mulch.png" width="24" height="24" title="Growth Mulch" alt="Growth Mulch"> Growth Mulch | Every growth stage is 3× faster |
| <img src="https://raw.githubusercontent.com/wiki/hadouz01/caraca-customs/images/items/cobblemon/rich_mulch.png" width="24" height="24" title="Rich Mulch" alt="Rich Mulch"> Rich Mulch | +3 berries per harvest (up to 6) |
| Any mulch | Lasts 4 harvests, then it's used up |

## Example

```json
{
  "globalHoeFortuneChance": 0.57,
  "defaultBerryConfig": { "minYield": 1, "maxYield": 6, "minGrowthTime": 1, "maxGrowthTime": 5 },
  "berryOverrides": {
    "cobblemon:oran_berry": { "minYield": 3, "maxYield": 6, "minGrowthTime": 0, "maxGrowthTime": 0 }
  }
}
```

Here, <img src="https://raw.githubusercontent.com/wiki/hadouz01/caraca-customs/images/items/cobblemon/oran_berry.png" width="24" height="24" title="Oran Berry" alt="Oran Berry"> Oran trees always give 3 to 6 berries but keep the default growth time.

The **growth debugger** (in the config's Debuggers category) shows in chat how long each berry stage will take and which mulch is active.
