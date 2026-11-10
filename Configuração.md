[English](Configuration) | **Português (Brasil)**

Tudo fica em `config/caraca_customs/server_config.json` e também pode ser editado pelo **Mod Menu** (com o Cloth Config instalado).

## Ligar e desligar mecânicas

O topo da página Configuração Globais liga ou desliga cada mecânica sem precisar reiniciar: [Pokébolas Customizadas](Pokébolas) (receitas, baús, receitas do Cobblemon substituídas e aba do criativo), [Mecânicas de Bagas](Bagas), [Limite de Nível por Tier, Limite de Spawn por Tier, Níveis de Spawn por Tier](Tiers-de-Jogador), [Velocidade dos Pokémon ao Seguir](Velocidade-ao-Seguir), [Exp. Share para Todos](Exp-Share-para-Todos) e [Tiers Compartilhados entre Jogadores](Tiers-de-Jogador#tiers-compartilhados). Ligar ou desligar as Pokébolas Customizadas, ou trocar os materiais delas, recarrega os datapacks para as receitas mudarem na hora.

## Exemplo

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

Nesse exemplo, as árvores de Baga Oran sempre dão de 3 a 6 bagas, mas mantêm o tempo de crescimento padrão, e a Ultra Bola Açafrão mantém a taxa base das Ultra, mas ganha 10× contra Pokémon de Fogo. O Steve está na lista de jogadores fora do compartilhamento, o que só faz diferença quando os tiers compartilhados estão ligados.

## Servidores e comandos

- **Servidores:** a configuração do servidor é enviada para cada jogador que entra, então as tooltips e o HUD do Catch Rate Display batem com o servidor. A cor da tela do Caracatron continua sendo uma escolha de cada jogador.
- **`/caraca reload`** (só operadores): aplica as mudanças na configuração sem reiniciar e envia para todos que estão online.
- **`/caraca tier [jogador]`:** mostra o progresso do tier.
- **`/caraca sharedex rebuild`** (só operadores): adiciona as capturas antigas de todos os jogadores na Pokédex compartilhada do mundo.
- **Debug de crescimento:** mostra no chat quanto tempo cada estágio da baga vai levar e qual adubo está ativo.
