[English](Player-Tiers) | **Português (Brasil)**

Cada espécie diferente registrada como capturada na sua Pokédex conta para o seu **tier**, e cada tier aumenta o **limite de nível** dos seus Pokémon. Pokémon recebidos em trocas ou de presente também contam.

| Tier | Espécies capturadas | Limite de nível |
|---|---|---|
| 1 | 0 | 16 |
| 2 | 85 | 32 |
| 3 | 170 | 48 |
| 4 | 255 | 64 |
| 5 | 340 | 80 |
| 6 | 512 | 100 |

Dá para configurar de 1 a 20 tiers e de 50 a 1025 espécies para o último. Os níveis e as espécies são divididos igualmente entre os tiers, o que sobra vai para o último, e o nível máximo segue a configuração do Cobblemon.

Os tiers controlam quatro mecânicas, cada uma com a sua opção para ligar ou desligar: o limite de nível, o limite de spawn, os níveis de spawn e os tiers compartilhados.

## Limite de nível

- **No limite:** os Pokémon param de ganhar experiência de batalhas e de doces (os doces não são gastos). Comandos como `/levelup` e `/pokeedit` ainda passam do limite.
- **Avisos:** uma mensagem quando um Pokémon chega no limite (dizendo quantas espécies faltam para o próximo tier e qual será o novo limite) e outra quando você sobe de tier. O comando `/caraca tier [jogador]` mostra o progresso.

## Limite de spawn

As espécies são separadas em 16 grupos pelo estágio de evolução e pelo potencial (potencial baixo, médio e alto em cada estágio, iniciais, lendários comuns e lendários míticos). Os grupos mais fortes só aparecem naturalmente perto de jogadores com tier alto o suficiente, inclusive na pesca e nos bandos (membros do bando acima do seu tier são trocados por outros liberados). Por padrão, eles vão sendo liberados do tier 1 (estágio 1 de potencial baixo) até o tier 6 (lendários míticos).

- **Poké-lanches:** um Poké-lanche colocado no chão usa o maior tier entre os jogadores a até um chunk de distância (ou o do jogador mais próximo, se ninguém estiver tão perto), ou o tier do mundo quando os tiers são compartilhados.
- **Regras por grupo:** tier inicial, multiplicador máximo de spawn (de 0.01 a 100), até 3 tiers antecipados com taxa reduzida (25% por padrão, e metade disso a cada tier anterior; o estágio 1 de potencial médio já aparece no tier 1 com 50%) e uma redução gradual opcional nos tiers seguintes.
- **Grupos:** todas as 1025 espécies estão separadas pelo estágio de evolução e pela força da forma final (Pokémon que só evoluem de um bebê, como o Lucario, são colocados no estágio 2 ou 3 pelos status base). Espécies fora dos grupos (como as de outros mods) aparecem normalmente, e as listas em `data/caraca_customs/spawn_groups/` podem ser mudadas por datapacks.
- **Espécies suficientes em cada tier:** cada tier sempre oferece espécies suficientes para chegar no próximo, mais uma folga configurável (40% por padrão). Se não oferecer, os próximos grupos são liberados antes, com a taxa reduzida.

## Níveis de spawn

Os Pokémon selvagens perto de você aparecem entre um nível mínimo (metade do seu limite de nível menos 3, 5 ou 10, dependendo do limite) e o seu limite de nível. A maioria cai numa faixa média, que vai de 40% a 80% desse caminho (pelo menos 65% dos Pokémon), e quanto mais longe dela, mais raro o nível, então o nível mínimo e o limite são bem raros. Pokémon atraídos por um Poké-lanche usam o tier do lanche. A faixa e a parte mínima dela podem ser configuradas.

| Tier | Níveis | Na maioria das vezes |
|---|---|---|
| 1 | 5–16 | 9–14 |
| 2 | 13–32 | 21–28 |
| 3 | 21–48 | 32–43 |
| 4 | 27–64 | 42–57 |
| 5 | 30–80 | 50–70 |
| 6 | 40–100 | 64–88 |

## Tiers compartilhados

Com a opção Tiers Compartilhados entre Jogadores ligada (desligada por padrão), cada espécie diferente capturada por qualquer jogador conta para o tier de todos. Assim, dois jogadores com 40 espécies diferentes cada um chegam no tier que pede 80.

- As capturas ficam guardadas numa Pokédex do mundo que só registra quais jogadores capturaram cada espécie, e isso é registrado mesmo com a opção desligada. As capturas antigas entram quando cada jogador entra no mundo, ou todas de uma vez com `/caraca sharedex rebuild`.
- Quando a captura de alguém faz o mundo subir de tier, todo mundo que compartilha recebe uma mensagem dizendo quem capturou.
- Os jogadores na lista **Jogadores Fora do Compartilhamento** sobem de tier só com as próprias capturas, e as espécies que só eles capturaram não contam para os outros.
