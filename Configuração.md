[English](Configuration) | **Português (Brasil)**

Tudo fica em `config/caraca_customs/server_config.json` e também pode ser editado pelo **Mod Menu** (com o Cloth Config instalado).

## Ligar e desligar mecânicas

A aba Mecânicas liga ou desliga cada mecânica sem precisar reiniciar: [Pokébolas Customizadas](Pokébolas) (receitas, baús, receitas do Cobblemon substituídas e aba do criativo), [Mecânicas de Bagas](Bagas), [Limite de Nível por Tier, Limite de Spawn por Tier, Níveis de Spawn por Tier](Tiers-de-Jogador), [Velocidade dos Pokémon ao Seguir](Velocidade-ao-Seguir), [Exp. Share para Todos](Exp-Share-para-Todos) e [Tiers Compartilhados entre Jogadores](Tiers-de-Jogador#tiers-compartilhados). Ligar ou desligar as Pokébolas Customizadas, ou trocar os materiais delas, recarrega os datapacks para as receitas mudarem na hora.

## Exemplo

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

O arquivo de verdade lista os 16 grupos de spawn; aqui aparecem só dois. Cada opção está explicada abaixo, junto com o que ela faz nesse exemplo.

## Opção por opção

### Ligar e desligar mecânicas

- **`customBallsEnabled`** (Pokébolas Customizadas, `true` por padrão): as pokébolas do mod, as receitas delas, os baús, as receitas do Cobblemon que passam a fazê-las e a aba delas no criativo.
  - No exemplo: `true`, então tudo das pokébolas do mod está ligado.
- **`berryMechanicsEnabled`** (Mecânicas de Bagas, `true`): os tempos de crescimento, rendimentos, bônus de Fortuna e limite do adubo mais abaixo. Desligada, as bagas funcionam como no Cobblemon.
  - No exemplo: `true`.
- **`dynamicFollowSpeedEnabled`** (Velocidade dos Pokémon ao Seguir, `true`): a [distância e a velocidade de acordo com o tamanho](Velocidade-ao-Seguir).
  - No exemplo: `true`.
- **`expShareAllEnabled`** (Exp. Share para Todos, `true`): [experiência para o time inteiro](Exp-Share-para-Todos).
  - No exemplo: `true`.
- **`levelCapEnabled`** (Limite de Nível por Tier, `true`): o [limite de nível](Tiers-de-Jogador#limite-de-nível) de cada tier.
  - No exemplo: `true`.
- **`spawnCapEnabled`** (Limite de Spawn por Tier, `true`): as espécies mais fortes só [aparecem a partir de tiers maiores](Tiers-de-Jogador#limite-de-spawn).
  - No exemplo: `true`.
- **`tierSpawnLevelsEnabled`** (Níveis de Spawn por Tier, `true`): os Pokémon selvagens [aparecem nos níveis do seu tier](Tiers-de-Jogador#níveis-de-spawn).
  - No exemplo: `true`.
- **`playerSharedTieringEnabled`** (Tiers Compartilhados entre Jogadores, `false`): as capturas de todos os jogadores contam para o tier de todo mundo.
  - No exemplo: `false`, então cada jogador sobe de tier com as próprias capturas.

### Pokébolas

- **`regularBallMaterial`** (Material Pokébolas Regulares, `minecraft:copper_ingot`): o item no meio das receitas das pokébolas regulares e Antigas. Opções: `minecraft:copper_ingot`, `minecraft:raw_copper`, `minecraft:iron_ingot`, `minecraft:raw_iron`, `minecraft:iron_nugget` ou `minecraft:cobblestone`.
  - No exemplo: `minecraft:iron_ingot`, então as pokébolas regulares pedem um Lingote de Ferro no lugar do Lingote de Cobre.
- **`ultraBallMaterial`** (Material Ultra Pokébolas, `minecraft:quartz`): o item dos dois lados das receitas Ultra e no topo da receita da Caraca Bola. Opções: `minecraft:quartz`, `minecraft:gold_ingot`, `minecraft:raw_gold`, `minecraft:gold_nugget`, `minecraft:diamond`, `minecraft:emerald`, `minecraft:ender_pearl` ou `minecraft:cobblestone`.
  - No exemplo: `minecraft:quartz`, o padrão.
- **`ultraBallCornerFill`** (Preencher Espaços Vazios com, `none`): um item para os 4 cantos vazios das receitas Ultra. Opções: `none`, `minecraft:iron_ingot` ou `minecraft:gold_ingot`.
  - No exemplo: `minecraft:gold_ingot`, então toda receita Ultra também pede 4 Lingotes de Ouro.
- **`defaultRegularPokeBallConfig`**, **`defaultUltraPokeBallConfig`** e **`defaultCaracaBallConfig`** (Configuração Global das Pokébolas Regulares, das Ultra e das Caraca Bolas): as taxas de captura de cada categoria. `defaultCaptureRate` é a taxa normal e `boostedCaptureRate` a usada contra os tipos da pokébola (dobrada se o Pokémon estiver dormindo).
  - No exemplo: os padrões, 1× / 1.5× nas regulares, 3.35× / 6.7× nas Ultra e 6.7× / 6.7× nas Caraca Bolas.
- **`pokeBallOverrides`** (Pokébolas Específicas): as taxas de uma pokébola só, pelo nome dela (como `ultra_saffron_ball`). Um `0` mantém a taxa da categoria.
  - No exemplo: a Ultra Bola Açafrão mantém a taxa base das Ultra (3.35×), mas ganha 10× contra Pokémon de Fogo.

### Bagas

- **`globalHoeFortuneChance`** (Chance Bônus de Rendimento de Fruta por Nível de Fortuna, `0.57`): de 0 a 1, a chance, para cada nível de Fortuna da enxada usada na colheita, de bagas a mais (tantas quanto o Bônus de Quantidade da Fortuna).
  - No exemplo: `0.57`, então uma enxada com Fortuna III tenta três vezes, com 57% cada, adicionar o bônus (até 6 bagas a mais com o padrão 2).
- **`defaultBerryConfig`** (Configuração Global das Bagas): o rendimento (`minYield` / `maxYield`, de 1 a 6 bagas, dobrado pelo Adubo Fértil) e o tempo de crescimento de cada estágio (`minGrowthTime` / `maxGrowthTime`, em minutos com decimais: o mínimo a partir de 0.05, 3 segundos, o máximo a partir de 0.10, os dois até 300), e as bagas a mais que cada acerto da Fortuna dá (`fortuneBonus`, de 1 a 6, 2 por padrão; 0 em `berryOverrides` usa este) de toda baga sem configuração própria.
  - No exemplo: toda baga dá de 1 a 6 bagas e leva de 1 a 5 minutos em cada estágio de crescimento.
- **`berryOverrides`** (Bagas Específicas): as mesmas opções para uma baga só, pelo id dela. Um `0` usa o valor global.
  - No exemplo: as árvores de Baga Oran sempre dão de 3 a 6 bagas e 3 bagas a mais por acerto da Fortuna, e mantêm o tempo de crescimento global.
- **`tramplingProtection`** (Proteção contra Pisoteio, `NEVER`): quando pular na terra arada não quebra a planta em cima: `NEVER` (nunca), `ALWAYS` (sempre) ou `BOOTS` (Botas com Peso-Pena, Botas de Couro ou de Netherita).
  - No exemplo: não aparece, então fica `NEVER`, como no vanilla.
- **`debugGrowthTick`** (aba Bagas, `false`): mostra no chat quanto tempo cada estágio da baga vai levar e qual adubo está ativo.
  - No exemplo: `false`, sem mensagens.

### Tiers

- **`tierCount`** (Quantidade de Tiers, `6`): quantos tiers existem, de 1 a 20. Os limites de nível são divididos igualmente entre eles.
  - No exemplo: `6`, com limites de nível 16, 32, 48, 64, 80 e 100.
- **`maxTierCaptureCount`** (Espécies Necessárias para o Último Tier, `512`): de 50 a 1025, as espécies que o último tier pede. Os outros tiers são divididos igualmente até ele.
  - No exemplo: `512`, então os tiers pedem 0, 85, 170, 255, 340 e 512 espécies.
- **`tierShareBlocklist`** (Jogadores Fora do Compartilhamento, vazia): jogadores que ficam fora dos tiers compartilhados e sobem só com as próprias capturas.
  - No exemplo: o Steve está nela, o que só faz diferença quando os tiers compartilhados estão ligados.

### Limite de spawn

- **`tierSpeciesSurplus`** (Folga de Espécies por Tier, `0.4`): de 0 a 2, quantas espécies que aparecem na natureza cada tier oferece além do que o próximo tier pede. Se um tier ficar abaixo disso, os próximos grupos são liberados antes, com taxa reduzida.
  - No exemplo: `0.4`, então o tier 1 precisa oferecer pelo menos 119 espécies (as 85 que o tier 2 pede, mais 40%).
- **`spawnGroups`** (Grupos de Spawn): as regras de cada um dos 16 grupos, pelo nome.
  - **`startTier`** (Tier Inicial): o tier em que o grupo aparece com a taxa cheia.
  - **`maxSpawnRateMultiplier`** (Multiplicador Máximo de Spawn): de 0.01 a 100, multiplica a taxa normal de aparição das espécies (1 mantém a taxa).
  - **`reducedRateInterval`** (Tiers Antecipados com Taxa Reduzida): de 0 a 3, quantos tiers antes do `startTier` o grupo já aparece.
  - **`earlyTierSpawnRate`** (Taxa de Spawn Antecipada): de 0.01 a 1, a parte da taxa cheia no tier logo antes do `startTier`; cada tier anterior tem metade disso.
  - **`reduceSpawnRateTier`** (Reduzir Spawn até o Tier): o tier em que o grupo chega no `maxReducedSpawnRate`, diminuindo em passos iguais a partir do `startTier`. `0` desliga.
  - **`maxReducedSpawnRate`** (Taxa de Spawn Reduzida Máxima): o multiplicador alcançado no `reduceSpawnRateTier`. `0` desliga.
  - No exemplo: as espécies do Estágio 3 - Potencial Alto aparecem com a taxa normal a partir do tier 5, e com 25% dela no tier 4. Os Lendários Comuns aparecem com 50% da taxa normal no tier 5 e 25% no tier 6, e já aparecem no tier 4 com 12.5% (25% daqueles 50%).

### Níveis de spawn

- **`averageSpawnLevelStart`** (Início da Faixa Média de Nível, `0.4`) e **`averageSpawnLevelEnd`** (Fim da Faixa Média de Nível, `0.8`): de 0 a 1, onde começam e terminam os níveis mais comuns, no caminho entre o nível mínimo de spawn do tier e o limite de nível dele.
- **`averageSpawnLevelChance`** (Parte Mínima da Faixa Média de Nível, `0.65`): de 0 a 1, a parte mínima dos Pokémon selvagens que aparece com um nível dessa faixa.
  - No exemplo: os padrões, então no tier 2 os Pokémon selvagens aparecem do nível 13 ao 32, e pelo menos 65% deles entre 21 e 28.

### Exp. Share para Todos

- **`defaultExpShareConfig`** (gaveta Exp. Share para Todos, na aba Progressão):
  - **`expDivisionMethod`** (Divisão de EXP): `MULTIPLIED` (Multiplicada) copia a experiência para o resto do time, `SHARED` (Dividida) reparte.
  - **`expShareMethod`** (Método de Divisão): só para a `SHARED`. `EQUALLY` (Igualitário) dá a mesma parte para todos, `BALANCED` (Equilibrado) deixa metade para o Pokémon que lutou.
  - **`expShareMultiplier`** (Multiplicador de EXP): de 0 a 1, só para a `MULTIPLIED`, a parte que cada outro membro recebe.
  - **`expShareItemBonus`** (Bônus de Lucky Egg no Exp. Share): de 0 a 100, a experiência extra que cada membro do time segurando um Ovo da Sorte dá ao Pokémon segurando um Compartilhador de Exp.
  - No exemplo: quando um Pokémon ganha 100 de exp, cada outro membro do time ganha 50. Um Pokémon segurando um Compartilhador de Exp. num time com 5 Ovos da Sorte ganha 3.5× a parte dele.

### Caracatron 3000

- **`caracatronScreenColor`** (Cor da Tela do Caracatron, `cerulean`): a cor da tela. É uma escolha de cada jogador, então o valor do servidor nunca substitui a dele.
  - No exemplo: `cerulean`.
- **`caracatronScanSpeed`** (Velocidade de Scan do Caracatron, `2`): de 1 a 5, quantas vezes mais rápido o Caracatron escaneia do que uma Pokédex.
  - No exemplo: `2`, duas vezes mais rápido.
- **`caracatronMemory`** (Gravar Estado ao Fechar, `PAGE`): o que o Caracatron traz de volta ao abrir: `NEVER` (nunca, a primeira página), `PAGE` (somente a página em que foi fechado) ou `PAGE_AND_SEARCH` (também as pesquisas, o Pokémon e o item selecionados e as abas). É uma escolha de cada jogador, como a cor da tela.
  - No exemplo: não aparece, então fica `PAGE`.
- **`caracatronDisabledPages`** (gaveta Páginas Visíveis da aba Caracatron 3000, vazia): as páginas que cada jogador desligou, entre `caraca`, `drops`, `materials` e `guide`. A página Pokédex não pode ser desligada, e com `caraca` desligada o Caracatron abre na Pokédex. Como a cor da tela, é uma escolha de cada jogador.
  - No exemplo: `["guide"]`, então as setas pulam a página Guia.

## Outros mods que fazem o mesmo

Se outro mod instalado já faz o Exp. Share para Todos (Cobblemon Exp All, Exp. All), o limite de nível (Cobblemon Level Cap, CobbleRegions, Ultimate Cobblemon Progression), o limite de spawn (Ultimate Cobblemon Progression) ou a proteção contra pisoteio (Trample No More, No Feather Trample, No Crop Trample, NoCropTrample, Trampleless, SafeTrample, Secure Crops, Disable Crop Trampling, Will's Farming Tweaks), essa mecânica é desligada ao abrir o jogo, e a tela inicial avisa, listando os mods. Dá para ligar de novo no Mod Menu.

## Servidores e comandos

- **Servidores:** a configuração do servidor é enviada para cada jogador que entra, então as tooltips e o HUD do Catch Rate Display batem com o servidor. A cor da tela do Caracatron continua sendo uma escolha de cada jogador.
- **Ctrl + Shift + X** (com Mod Menu e Cloth Config): abre estas configurações no jogo, na tela inicial ou no menu de pausa. O X pode ser trocado em Controles.
- **`/caraca reload`** (só operadores): aplica as mudanças na configuração sem reiniciar e envia para todos que estão online.
- **`/caraca tier [jogador]`:** mostra o progresso do tier.
- **`/caraca sharedex rebuild`** (só operadores): adiciona as capturas antigas de todos os jogadores na Pokédex compartilhada do mundo.
