[English](Exp-Share-All) | **Português (Brasil)**

Quando um Pokémon do seu time ganha experiência numa batalha, o resto do time também ganha um pouco, como se todos estivessem segurando um Compartilhador de Exp. Só os Pokémon de jogadores são afetados.

| Divisão de EXP | 100 de exp num time de 4 |
|---|---|
| **Multiplicada** (padrão, ×0.5) | 100 para o Pokémon que lutou, 50 para cada um dos outros |
| **Dividida, Igualitário** | 25 para todos |
| **Dividida, Equilibrado** | 50 para o Pokémon que lutou, cerca de 17 para cada um dos outros |

O Multiplicador de EXP vai de 0 a 1, com duas casas decimais.

## Itens segurados

- <img src="https://raw.githubusercontent.com/wiki/hadouz01/caraca-customs/images/items/cobblemon/lucky_egg.png" width="24" height="24" title="Ovo da Sorte" alt="Ovo da Sorte"> **Ovo da Sorte:** só aumenta a experiência de quem está segurando.
- <img src="https://raw.githubusercontent.com/wiki/hadouz01/caraca-customs/images/items/cobblemon/exp_share.png" width="24" height="24" title="Compartilhador de Exp." alt="Compartilhador de Exp."> **Compartilhador de Exp.:** quem segura um ganha +0.5× (configurável de 0 a 100) para cada membro do time segurando um Ovo da Sorte, dividido entre todos os que seguram um Compartilhador de Exp. Fica 3.5× com cinco Ovos da Sorte e um Compartilhador de Exp., ou 2× para cada um com quatro Ovos da Sorte e dois Compartilhadores de Exp.

## Regras

- Os Pokémon que ficaram fora da batalha ganham só experiência, sem EVs, a não ser que estejam segurando um Compartilhador de Exp. de verdade.
- A experiência de cada um continua parando no [limite de nível](Tiers-de-Jogador#limite-de-nível).
- As opções `awardExperienceOnBattleLoss` e `awardExperienceToFaintedPokemon` do próprio Cobblemon continuam valendo.
