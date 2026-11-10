**English** | [Português (Brasil)](Exp-Share-para-Todos)

When one Pokémon in your party earns battle experience, the rest of the party earns some too, as if everyone held an Exp. Share. Only players' Pokémon are affected.

| Division | 100 exp in a party of 4 |
|---|---|
| **Multiplied** (default, ×0.5) | 100 for the Pokémon that fought, 50 for each of the others |
| **Shared, Equally** | 25 for everyone |
| **Shared, Balanced** | 50 for the Pokémon that fought, about 17 for each of the others |

The multiplier goes from 0 to 1, with two decimals.

## Held items

- <img src="https://raw.githubusercontent.com/wiki/hadouz01/caraca-customs/images/items/cobblemon/lucky_egg.png" width="24" height="24" title="Lucky Egg" alt="Lucky Egg"> **Lucky Egg:** only boosts the Pokémon holding it.
- <img src="https://raw.githubusercontent.com/wiki/hadouz01/caraca-customs/images/items/cobblemon/exp_share.png" width="24" height="24" title="Exp. Share" alt="Exp. Share"> **Exp. Share:** a Pokémon holding one gets +0.5× (configurable from 0 to 100) for every party member holding a Lucky Egg, split between every Exp. Share holder: 3.5× with five Lucky Eggs and one Exp. Share, 2× each with four Lucky Eggs and two Exp. Shares.

## Rules

- Benched Pokémon get experience only, no EVs, unless they really hold an Exp. Share.
- Every slice still stops at the [level cap](Player-Tiers#level-cap).
- It follows Cobblemon's own `awardExperienceOnBattleLoss` and `awardExperienceToFaintedPokemon` options.
