**English** | [Português (Brasil)](Tiers-de-Jogador)

Every different species registered as caught in your Pokédex counts towards your **tier**, and each tier raises the **level cap** of your Pokémon. Traded and gifted Pokémon count too.

| Tier | Species caught | Level cap |
|---|---|---|
| 1 | 0 | 16 |
| 2 | 85 | 32 |
| 3 | 170 | 48 |
| 4 | 255 | 64 |
| 5 | 340 | 80 |
| 6 | 512 | 100 |

1 to 20 tiers and 50 to 1025 species for the last one can be configured. Levels and species are split evenly between tiers, the leftover goes to the last tier, and the max level follows Cobblemon's config.

Tiers drive four mechanics, each with its own on/off toggle: the level cap, the spawn cap, the spawn levels and shared tiers.

## Level cap

- **At the cap:** Pokémon stop gaining experience from battles and candies (candies aren't consumed). Commands like `/levelup` and `/pokeedit` still go past it.
- **Feedback:** messages when a Pokémon hits the cap (with how many species are missing for the next tier and its level cap) and when you reach a new tier, plus `/caraca tier [player]` to check the progress.

## Spawn cap

Species are split into 16 groups by evolutionary stage and potential (low, medium and high potential for each stage, starters, regular and mythical legendaries). Stronger groups only spawn naturally around players with a high enough tier, fishing and herds included (herd members above your tier are swapped for allowed ones). By default they unlock from tier 1 (low potential stage 1) to tier 6 (mythical legendaries).

- **Poké Snacks:** placed snacks follow the highest tier among the players within a chunk of them (the nearest player when nobody is that close), or the world's tier while sharing tiers.
- **Rules per group:** starting tier, max spawn rate multiplier (0.01 to 100), up to 3 early tiers at a reduced rate (25% by default, then half of that per tier; medium potential stage 1 shows up in tier 1 at 50%) and an optional gradual reduction in later tiers.
- **Groups:** all 1025 species are sorted by evolution stage and the strength of their final form (Pokémon that only evolve from a baby, like Lucario, go by their base stats as stage 2 or 3). Species in no group (like the ones from other mods) spawn normally, and the lists in `data/caraca_customs/spawn_groups/` can be changed by datapacks.
- **Enough species per tier:** each tier always offers enough spawnable species to reach the next one, plus a configurable surplus (40% by default). If it doesn't, the next groups are unlocked early at a reduced rate.

## Spawn levels

Wild Pokémon around you spawn between a minimum level (half your level cap minus 3, 5 or 10, depending on the cap) and your level cap. Most land in an average range from 40% to 80% of the way (at least 65% of the spawns), and levels further from it get rarer, so the minimum level and the cap are very rare. Pokémon attracted by a Poké Snack use the snack's tier. The range and share are configurable.

| Tier | Levels | Mostly |
|---|---|---|
| 1 | 5–16 | 9–14 |
| 2 | 13–32 | 21–28 |
| 3 | 21–48 | 32–43 |
| 4 | 27–64 | 42–57 |
| 5 | 30–80 | 50–70 |
| 6 | 40–100 | 64–88 |

## Shared tiers

With player-shared tiering on (off by default), every different species caught by any player counts towards everyone's tier, so two players with 40 different species each reach the tier that needs 80.

- Captures are kept in a world Pokédex that only stores which players caught each species, recorded even while the option is off. Older captures are added when each player joins, or all at once with `/caraca sharedex rebuild`.
- When someone's capture moves the world up a tier, everyone sharing it gets a message naming who caught it.
- Players in the **Tier-share Blocklist** progress with their own captures only, and the species only they caught don't count for the others.
