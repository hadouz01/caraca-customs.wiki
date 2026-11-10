[English](Caracatron-3000) | **Português (Brasil)**

<img src="https://raw.githubusercontent.com/wiki/hadouz01/caraca-customs/images/items/caraca_customs/caracatron_3000.png" width="48" height="48" title="Caracatron 3000" alt="Caracatron 3000">

Um aparelho de mão (na aba Cobblemon: Itens utilitários) que abre uma tela parecida com a da Pokédex, com o progresso do seu [tier](Tiers-de-Jogador).

- **Scanner:** segurar o botão de usar com o Caracatron abre o scanner da Pokédex do Cobblemon, que escaneia Pokémon mais rápido que uma Pokédex (2× por padrão, de 1× a 5× na opção Velocidade de Scan do Caracatron). Um clique rápido abre o Caracatron.
- **Luz dinâmica:** com o LambDynamicLights instalado, o Caracatron ilumina em volta com nível 15 quando está na mão ou jogado no chão.

## Páginas

As setas no topo da tela trocam entre o Caracatron, a Pokédex do Cobblemon, Drops, Materiais e o Guia (ainda em construção). Girar a roda do mouse em cima das setas também troca de página, e o seletor no meio do topo mostra a página atual.

- Ao voltar para o Caracatron, a seleção, a pesquisa e o filtro continuam como estavam.
- O Caracatron abre na última página em que foi fechado, com as mesmas pesquisas, o mesmo Pokémon e item selecionados e as mesmas abas.
- Clicar no nome do filtro abre uma lista com todos os filtros da página, e a roda do mouse em cima da barra de filtro troca de filtro. As tooltips do seletor de cor e da barra de filtro lembram que a roda do mouse funciona ali.

### Caracatron

- **Topo:** o seu tier (o do mundo, se os tiers forem compartilhados), quantos Pokémon estão disponíveis até ele e quantos deles já foram capturados.
- **Lista de Pokémon:** todos os Pokémon por tier (o padrão), todos pelo número da Pokédex, ou só os Pokémon de um tier. Cada Pokémon aparece no primeiro tier em que ele pode aparecer na natureza, mesmo com taxa reduzida, então cada tier mostra todos os Pokémon que contam para chegar no próximo. Lendários e míticos que não aparecem na natureza ficam no tier do grupo deles.
- **Slots:** o modelo do Pokémon, o número dele na Pokédex e um ícone de Pokébola (que também aparece ao lado do nome do Pokémon selecionado): vermelho quando você já o capturou, com o topo amarelo quando só outros jogadores capturaram, e nenhum quando ninguém capturou. Cada slot tem a cor do seu tier (verde-amarelado, verde, água, azul, magenta e vermelho nos seis tiers padrão; com mais de seis tiers, os slots ganham um contorno com as cores misturadas), e os Pokémon não capturados ganham um filtro escuro por cima do slot.
- **Pesquisa:** pelo nome (sem diferenciar maiúsculas nem acentos) ou pelo número da Pokédex. Com os tiers compartilhados, o globo alterna entre as capturas de todos e só as suas.
- **Onde aparece:** tipos, número, nome, tier (escrito na cor do tier) e todos os lugares onde o Pokémon selecionado aparece naturalmente na raridade escolhida: posição, biomas, horário, clima, altura, estruturas e peso, além de quando ele é liberado, o multiplicador de spawn e os níveis de spawn do seu tier. Grupos de biomas são marcados com um "*", e passar o mouse em cima de um (como "Floresta") mostra todos os biomas dele, um por linha, com a origem (Nativo ou o mod que adiciona o bioma).
- **Como atraí-lo:** primeiro os três melhores temperos para o Pokémon selecionado. Depois as grades da Panela para Fogueira do Poké-lanche e da Isca de Pesca (com esses temperos nos três espaços à direita e o resultado depois de uma seta) e todos os temperos que o atraem, cada item depois do seu ícone: bagas do tipo ou do grupo de ovo dele (10× a taxa de aparição cada, multiplicando uma pela outra), bagas de EV que deixam aparecer só os Pokémon que dão aquele EV, e comidas douradas que favorecem aparições mais raras. Passar o mouse sobre qualquer ingrediente ou tempero mostra como conseguir o item: os biomas onde a baga nasce naturalmente e as bagas que viram ela por mutação quando plantadas lado a lado, ou a receita dos outros itens. Clicar no nome de um item ou num espaço da grade abre o item na página Materiais.

### Pokédex

A Pokédex do Cobblemon, aberta no Pokémon selecionado, dentro da moldura do Caracatron e com a cor da sua tela. As texturas dela são recoloridas dentro do jogo, a não ser que um resource pack tenha o arquivo `colors/<cor>/pokedex/<textura>.png`.

### Drops

A mesma lista, com todos os modelos mostrando se o Pokémon foi capturado ou não, só que a pesquisa procura itens (pelo nome ou pelo id, como `minecraft:emerald`) e mostra os Pokémon que dropam esses itens, junto dos Pokémon cujo nome ou número bate com a pesquisa (a parte do nome que bate aparece sublinhada em verde).

- Durante uma pesquisa, o filtro "Por maior drop" coloca primeiro os Pokémon que mais dropam o item (quantidade vezes chance).
- O painel da direita mostra o ícone de cada item que o Pokémon selecionado dropa (passe o mouse para ver o nome), com quantidade e chance. As linhas dos itens pesquisados ficam em verde e negrito; passe o mouse num item para sublinhá-lo, e clique para pesquisar o id dele.
- Com o mod Pasture Loot, depois de cada chance aparece "(✔ Pasto)" ou "(✘ Pasto)", dizendo se Pokémon colocados no Bloco de Pastagem podem dropar aquele item (passe o mouse para ver a explicação).

### Materiais

Pesquise qualquer bloco ou item, de qualquer mod, pelo nome ou pelo id (a partir de duas letras) e selecione um. O nome de cada informação (dimensão, altitude, estrutura...) fica em negrito e colorido para se destacar. O painel tem quatro abas:

- **Geração natural:** dimensão, biomas (até seis, o resto na tooltip do "E mais X..."; grupos de biomas são marcados com um "*" e mostram os biomas deles ao passar o mouse), altitude e a faixa mais comum, tentativas por chunk, raridade e tamanho dos veios. Plantas que crescem no chão (plantações, arbustos e as bagas do Cobblemon) mostram o modelo de cada estágio de crescimento no topo. Itens que um bloco dropa (como o Ferro Bruto) mostram o bloco de onde eles saem (Minério de Ferro). Também aparecem os bosques de bagas e quantos Pokémon dropam o item; clicar nessa linha abre a página Drops pesquisando aquele item.
- **Estruturas:** as estruturas feitas com o item (vilas, ruínas, naufrágios, as estruturas do Cobblemon e qualquer estrutura de datapack ou mod feita com templates), onde elas são geradas e os baús que guardam o item.
- **Receitas:** todas as receitas que fazem o item, a principal primeiro, cada uma com a grade, uma seta e o resultado com quantos itens ela faz. Clicar num ingrediente abre ele. Nas receitas de fornalha, passar o mouse no fogo mostra os combustíveis que funcionam.
- **Escavação:** o que dá para desenterrar com o Pincel (fósseis do Cobblemon incluídos), separado por estrutura.

## Cor da tela

Escolhida no seletor no meio do topo de todas as páginas (ou no Mod Menu), ou girando a roda do mouse em cima dele. É uma opção pessoal, que cada jogador mantém mesmo em servidores.

- Cerulean, Blanc, Canary, Lime, Noir e Pink já vêm com o mod. Os textos do topo e da barra de filtro ficam brancos em todas as cores, e o painel de informações usa o cinza da Pokédex (um cinza mais claro na Noir), com títulos num tom que combina com cada cor.
- A tela do Caracatron na sua mão, e dos que você vê na mão de outros jogadores, aparece com a sua cor.
- Cada pasta de cor em `assets/caraca_customs/textures/gui/caracatron/colors/` aparece na lista (com um modelo `models/item/caracatrons/screens/<cor>.json` para o aparelho na mão), então resource packs podem adicionar telas novas.
