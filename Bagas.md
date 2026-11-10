[English](Berries) | **Português (Brasil)**

Cada baga do Cobblemon pode ser configurada separadamente, e qualquer valor deixado em `0` usa o padrão global.

- **Rendimento:** uma quantidade mínima e máxima de bagas por colheita (até 6), usada também pelas árvores que nascem sozinhas no mundo.
- **Tempo de crescimento:** um tempo mínimo e máximo, em minutos, para cada estágio de crescimento, sorteado a cada estágio, com decimais: de 0.05 (3 segundos) a 300 minutos para o mínimo, e de 0.10 (6 segundos) a 300 para o máximo. Depois de um estágio longo, o próximo fica mais curto, e a árvore cresce assim que o estágio termina.
- **Enxadas com Fortuna:** cada nível de Fortuna tem uma chance configurável (57% por padrão) de dar bagas a mais, 2 por padrão (Bônus de Quantidade da Fortuna, de 1 a 6, também por baga). Com o padrão, uma enxada com Fortuna III pode adicionar até 6 bagas, então uma colheita sem adubo pode chegar a 12.
- **Proteção contra pisoteio:** pular ou cair na terra arada pode deixar de quebrar a plantação ou a árvore de baga em cima: Nunca (padrão, como no vanilla), Sempre, ou só usando Botas com Peso-Pena, Botas de Couro ou de Netherita. Mobs continuam pisoteando.

## Adubo

| Adubo | Efeito |
|---|---|
| <img src="https://raw.githubusercontent.com/wiki/hadouz01/caraca-customs/images/items/cobblemon/growth_mulch.png" width="24" height="24" title="Adubo Nutritivo" alt="Adubo Nutritivo"> Adubo Nutritivo | Cada estágio de crescimento fica 3× mais rápido |
| <img src="https://raw.githubusercontent.com/wiki/hadouz01/caraca-customs/images/items/cobblemon/rich_mulch.png" width="24" height="24" title="Adubo Fértil" alt="Adubo Fértil"> Adubo Fértil | Dobra o rendimento, de 3 até 12 bagas por colheita |
| Qualquer adubo | Dura 4 colheitas e depois acaba |

Com Adubo Fértil e uma enxada com Fortuna III, uma colheita com muita sorte dá 18 bagas com o bônus padrão (12 da árvore e 6 da Fortuna).

O modelo de cada árvore só tem espaço para mostrar de 4 a 10 bagas, dependendo da baga, então a árvore pode mostrar menos bagas do que dá. A colheita sempre dá a quantidade completa.

## Exemplo

```json
{
  "globalHoeFortuneChance": 0.57,
  "defaultBerryConfig": { "minYield": 1, "maxYield": 6, "minGrowthTime": 1.0, "maxGrowthTime": 5.0, "fortuneBonus": 2 },
  "berryOverrides": {
    "cobblemon:oran_berry": { "minYield": 3, "maxYield": 6, "minGrowthTime": 0.0, "maxGrowthTime": 0.0, "fortuneBonus": 0 }
  }
}
```

Aqui, as árvores de <img src="https://raw.githubusercontent.com/wiki/hadouz01/caraca-customs/images/items/cobblemon/oran_berry.png" width="24" height="24" title="Baga Oran" alt="Baga Oran"> Baga Oran sempre dão de 3 a 6 bagas, mas mantêm o tempo de crescimento padrão.

A opção de debug de crescimento (na aba Bagas da configuração) mostra no chat quanto tempo cada estágio da baga vai levar e qual adubo está ativo.
