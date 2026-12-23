# Jogos: roteiro

O que vem depois do Templo Torto, em que ordem e com quais regras. Plano aprovado em 2026-12-23 e revisto no mesmo dia: primeiro os documentos e o repositório dos cinco jogos, depois o código. Cada jogo tem repositório próprio, e o GDD de cada um confirma ou muda o que está aqui.

Os jogos ficam fora das 5 trilhas do [plano das férias](plano.md) e disputam o mesmo tempo. O Corte 1 já foi feito em 2026-12-21, sem contar com eles; o próximo ponto para decidir o que cede é o Corte 2, em 25/01.

## Os jogos

| # | Jogo | Gancho | Tom da história | Primeiro lançamento | Modos depois, um por atualização |
|---|---|---|---|---|---|
| 0 | Templo Torto | O peso inclina o chão | Mistério | Co-op online (pronto, falta publicar) | História solo; contra o relógio; versus |
| 1 | Spa | Cada cliente traz um problema e um pedaço da trama | Aconchegante e engraçado, com um segredo da casa | História solo | Spa livre; desafio do dia; co-op 2 a 4 |
| 2 | Coice | A carroça só anda com o recuo dos canhões | Terror leve | Travessia co-op 2 a 4 | História solo; sobrevivência; duelo de carroças |
| 3 | Correio de Balão | Sem volante: subir e descer para achar o vento | Emocionante, contado pelas cartas | Entregas co-op 2 a 4 | História solo; voo livre; contra o relógio |
| 4 | Plataforma | Fases que inclinam com o seu peso | Engraçado, com mistério | História solo | Contra o relógio; co-op; fases de desafio |
| 5 | Corrida | Pista com itens e ladeira de rolimã, com cenário brasileiro | Engraçado | Pista e ladeira, solo com bots | Online 2 a 4; batalha; história; tripulação no mesmo carrinho |

Spa, Plataforma e Corrida ainda não têm nome. Plataforma e Corrida são jogos originais: nome, personagens, fases, itens, arte e música próprios.

Reserva, sem compromisso: Turno do Farol, Demolição Ltda, Dragão da Festa.

## Como cada um prova que funciona

Tamanho relativo ao Templo Torto (M).

| Jogo | Ciclo | Protótipo cinza | Passa quando | Tamanho |
|---|---|---|---|---|
| Spa | Receber, entender, atender, melhorar o spa, seguir a pista | 1 dia, 2 salas, 3 clientes | A pessoa quer ver o dia seguinte | M, com muito texto |
| Coice | Atirar para andar e lutar, escolher um upgrade por parada, chefe no fim | 1 estrada, 2 canhões, 1 inimigo, 1 penhasco | 2 pessoas chegam ao fim só com o coice em menos de 10 minutos, online | G |
| Correio de Balão | Aceitar encomenda, ler o vento, voar, soltar no alvo, melhorar o balão | 3 ilhas, 3 camadas de vento, 1 encomenda por vez | 2 pessoas fazem 3 entregas online e um terceiro entende o vento sem explicação | M |
| Plataforma | Correr, pular, inclinar o chão a favor, achar segredos | 1 fase de 2 minutos com 3 plataformas que inclinam | A pessoa termina sem explicação e tenta de novo para melhorar | M |
| Corrida | Largar, usar item ou o peso do corpo, chegar, abrir percurso | 1 ladeira de 1 minuto e 1 volta de pista | A pessoa repete para baixar o tempo; para o online, dirigir com 100 ms simulados | G |

## Ordem de execução

1. Publicar o Templo Torto.
2. Documentos e repositório dos cinco jogos, um por vez e com aprovação em cada um: Spa, Coice, Correio de Balão, plataforma, corrida.
3. Decidir o começo do código. Nenhum jogo novo tem código antes disso.
4. Templo Torto: modo história solo.
5. Spa, depois o spa livre.
6. Coice, depois a história solo.
7. Correio de Balão, depois a história solo.
8. Plataforma, depois contra o relógio.
9. Corrida, depois o online.

## Regras para todos

1. Documentos e repositório dos cinco jogos vêm antes do código de qualquer um. Depois, um jogo em programação por vez, e o GDD é revisto quando chega a vez do jogo.
2. Lança com um modo (a corrida, com dois percursos). Depois de cada lançamento sai uma atualização com um modo novo antes de programar o próximo jogo.
3. Regras em `core/`, movidas por comandos, mesmo em jogo solo. A rede entra só quando o modo entrar.
4. Texto da história em dado, em português e inglês, nunca no código.
5. Teste de diversão com blocos cinza é obrigatório. Se ninguém pedir para jogar de novo, muda o design ou o jogo sai da fila.

## Fases de cada jogo

| Fase | Sai | Lucas aprova |
|---|---|---|
| 1. Base e documentos | Repositório, busca de originalidade, 3 nomes, GDD, PRD, arquitetura, testes, backlog | Stack, GDD, PRD, arquitetura, testes, backlog e nome |
| 2. Arte | Identidade, um personagem e um pedaço de cenário no jogo | Direção de arte |
| 3. Protótipo cinza | Ciclo principal jogável, sem arte | Diversão, com 2 ou 3 pessoas |
| 4. Fatia vertical | Uma parte completa com arte, som e telas | Protótipos das telas |
| 5. Lançamento | Conteúdo, três sistemas, itch.io | Publicar |
| 6. Atualizações | Um modo por vez | Qual modo |
