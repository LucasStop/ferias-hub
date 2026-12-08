# Plano das férias: apps, redesigns e ferramentas (dez/2026 a fev/2027)

Nov 30, 2026 · @Lucas Stopinski Da Silva

**Plano finalizado para revisão.** Tudo o que ainda depende de você está na lista de decisões em aberto, no fim do documento.

## Visão e metas

Em 13 semanas (1/dez a 28/fev) saem 10 projetos de uso próprio e 3 redesigns completos, do diagnóstico ao deploy. Tudo é planejado aqui e executado nos terminais do Maestri, Orca ou Warp, com Figma (plano estudante) para as telas.

| Trilha | Projetos | Pronto quando |
| --- | --- | --- |
| Dev | DevDeck (menu bar), CLI de commit/PR em PT-BR, pendências por repo | DevDeck usado por 1 semana seguida no trabalho real; CLI com README e instalável |
| Estudo | Hub de prazos, notas para flashcards, coach de inglês + teleprompter | Hub instalado no iPhone com widget; flashcards gerados de notas reais; coach grava, transcreve e corrige |
| Pessoal | Rastreador de preços, gastos e assinaturas, planejador de viagem | Alertas reais disparando em pelo menos 5 produtos; gastos do mês importados; roteiro e checklist de viagem prontos |
| ONG | Plataforma white label de adoção e doações | Duas ONGs isoladas na demonstração publicada, cada uma com catálogo, painel de cadastro e doação por Pix |
| Redesigns | 3 casos (gov.br/Detran, Lattes, cliente SFTP e painel de hospedagem) | Cada um com diagnóstico, case study, Figma e protótipo do fluxo principal publicado |

Regra para todos: nenhum projeto começa sem a sua Definição de Pronto escrita (seção Briefs) e nenhum fecha sem testes no aparelho físico quando for iOS.

## Cronograma

As 13 frentes cabem em 13 semanas porque andam em paralelo, cada uma num terminal, e porque há dois pontos de corte (28/dez e 25/jan) que tiram do plano o que não andou.

&#91;embedded content: cronograma · 13 frentes, 2 pontos de corte\]

A semana 1 começa em 1/dez e a semana 13 termina em 28/fev. As barras são janelas de trabalho, não horas por dia: dentro de cada uma, marcos e prazos estão nas trilhas abaixo.

## Como operar

O Opus planeja e revisa, os modelos menores escrevem e testam, e o AGY revisa o que os outros não enxergam (prints, varreduras grandes). O mesmo desenho vale no Maestri, no Orca e no Warp.

| Terminal | Modelo | Papel |
| --- | --- | --- |
| Orquestrador | Opus 5.5 | Quebra o brief em tarefas, decide arquitetura, revisa PRs |
| Código principal | Sonnet 5.5 (1 ou 2) | Implementa features: SwiftUI, Next.js, Laravel |
| Testes e repetição | Haiku 5.5 (2) | Testes, migrações, código mecânico, docs |
| Revisão visual | AGY, Gemini 3.8 Flash | Compara prints do simulador com o Figma e aponta divergências |
| Revisão profunda | AGY, Gemini 4 Argon | Varre o repo inteiro atrás de bugs, duplicações e riscos |

**Ritmo da cota.** Opus só em planejamento, decisões de arquitetura e revisão final de cada marco. Volume vai para Haiku e Flash. Reserve a última semana de cada mês como folga: se a cota sobrar, vira polimento; se faltar, nada quebra.

**Rotina diária.**

1. Manhã: o Opus lê o `PENDENCIAS.md` do repo e distribui as tarefas do dia.
2. Dia: um terminal por tarefa, cada uma numa branch própria (`git worktree` evita conflito entre terminais).
3. Fim do dia: PRs revisados, `PENDENCIAS.md` atualizado, próximo passo escrito.

**Convenções.**

- Um repositório por projeto, com GitHub Projects, issues e template de PR.
- Commits em Conventional Commits, em português (`feat(menubar): adiciona status do deploy`).
- Todo repo nasce com `README.md`, `CLAUDE.md` (regras para os agentes), `docs/brief.md` e `docs/decisoes.md`.
- iOS: testar sempre em dispositivo físico antes de fechar uma tarefa.

## Trilha Dev

Os três projetos se conectam: o CLI de pendências alimenta o DevDeck, e o CLI de commit usa a mesma configuração de repos.

| Projeto | Stack | MVP | Depois |
| --- | --- | --- | --- |
| DevDeck | SwiftUI, macOS 14+, menu bar, Keychain | Status dos deploys da Vercel e fila de PRs do GitHub, com notificação nativa quando um build falha | Builds do EAS, health check dos servidores (SFTP/HTTP), pendências, widgets, uso da cota |
| CLI de commit e PR (`cm`) | TypeScript, npm | Lê o diff em stage e sugere o commit em Conventional Commits PT-BR | Descrição de PR a partir dos commits e do template do repo |
| Pendências por repo (`pend`) | TypeScript, arquivo `PENDENCIAS.md` por repo | `pend add`, `pend list` e `pend done` num repo | `pend list --all` agregando os 6 repos do O Parceiro e os demais projetos |

**Decisões já tomadas.**

- O `cm` chama o Claude Code em modo headless (`claude -p`) para gastar a cota da assinatura e não uma API paga. Confirmado por você.
- Tokens do GitHub e da Vercel ficam no Keychain, nunca em arquivo.
- O uso da cota no DevDeck depende de ler dados locais do Claude Code e do AGY. A viabilidade é um spike de 1 dia, e o item sai do escopo se não houver fonte confiável.

**Marcos.**

1. Semana 1: DevDeck MVP rodando no seu Mac.
2. Semana 2: `cm` e `pend` publicados em repos separados.
3. Semana 4: DevDeck v2 com EAS e health check.

## Trilha Estudo

Prazos, cartões e inglês viram um único app iOS com três abas e um banco compartilhado (SwiftData), em vez de três apps soltos. O teleprompter fica à parte, porque tem outro ciclo e depende dos óculos.

| Módulo | Stack | MVP | Depois |
| --- | --- | --- | --- |
| Prazos (aba 1) | SwiftUI, SwiftData, WidgetKit | Cadastro de disciplinas e entregas, widget com os próximos prazos, notificação 48h e 24h antes | Importar de calendário ou texto colado, Live Activity no dia da entrega |
| Cartões (aba 2) | SwiftUI, repetição espaçada (SM-2) | Estudar cartões a partir de um arquivo JSON | Gerar os cartões das suas notas em lote |
| Inglês (aba 3) | Speech e AVFoundation | Gravar um pitch, transcrever e mostrar palavras que o reconhecimento errou | Feedback de gramática e vocabulário, histórico de evolução |
| Teleprompter | Swift, pacote à parte | Núcleo que ouve a pergunta, busca no briefing do projeto e mostra a resposta num display simulado | Camada do Ray-Ban Display quando os óculos chegarem |

**Decisões já tomadas.**

- Os cartões são gerados fora do app, por um script na sua máquina que lê as notas e chama o Claude Code em modo headless. O app só estuda, sem custo de API.
- No teleprompter, a latência entre a pergunta e a resposta é o maior risco. Medir na semana 6. Plano B: respostas pré-preparadas para as perguntas mais prováveis da banca.
- O briefing do projeto é um Markdown seu, mantido por você. O app não inventa conteúdo sobre o projeto.

**Marcos.**

1. Semana 3: aba de prazos no iPhone com widget.
2. Semana 5: cartões com notas reais.
3. Semana 7: inglês com gravação e transcrição.
4. Semana 8: teleprompter com display simulado.

## Trilha Pessoal

Três apps nativos em SwiftUI para iPhone e Mac, com dados locais (SwiftData) e sincronização por iCloud, para integrar com widgets, Atalhos e notificações sem depender de serviço pago. O rastreador de preços vem primeiro porque já tem uso imediato.

| Projeto | Stack | MVP | Depois |
| --- | --- | --- | --- |
| Rastreador de preços | SwiftUI, SwiftData, Swift Charts; coletor em Node com Playwright no GitHub Actions; alertas por ntfy | Cadastrar link e preço-alvo, checagem diária, gráfico de histórico e alerta no celular quando cair abaixo do alvo | Comparar lojas do mesmo produto, detectar falsa promoção pelo histórico próprio, Firecrawl para páginas difíceis |
| Gastos e assinaturas | SwiftUI, SwiftData, CSV import | Importar extrato em CSV, categorizar, listar assinaturas recorrentes e comparar com o orçamento do mês | Regras de categoria aprendidas, linha dedicada ao gasto com IA, alerta de renovação |
| Planejador de viagem | SwiftUI, SwiftData, offline-first | Roteiro por dia e por trecho, checklist, orçamento e reservas num lugar só | Distâncias e paradas no mapa, custo por trecho, versão para imprimir |

**Primeiros casos de uso reais.**

- Rastreador: os itens que você já acompanha à mão, como a cadeira ergonômica e a estação de energia.
- Planejador: a viagem de estrada de abril de 2027.

**Decisões já tomadas.**

- Scraping próprio com Playwright rodando fora do Mac, num workflow agendado do GitHub Actions (plano B: a sua VM da Oracle; plano C: o Nitro via Tailscale). A Amazon BR pode usar o provedor da Alexandria. O Firecrawl na nuvem fica só como reserva para páginas que bloquearem o scraper, com teto de 300 créditos por mês. Lojas em ondas: Kabum, Pichau e Terabyte primeiro (hardware), depois Amazon e Mercado Livre, por último Shopee, Shein e TikTok Shop, que podem ser mais difíceis de coletar; avaliar na semana 1. Respeitar os termos de uso de cada loja.
- Alertas por ntfy (gratuito) em vez de push próprio. O app nativo não faz scraping: o coletor roda na nuvem e grava os preços num banco gratuito (proposta: Supabase), de onde o app lê de qualquer lugar, sem Tailscale e sem o Mac ligado. Na semana 1, testar se Kabum, Pichau e Terabyte respondem a partir dos IPs do GitHub.
- Nenhuma conexão bancária: o extrato entra por arquivo, e os dados ficam no seu aparelho e no seu iCloud.
- IA nos apps do Mac segue o padrão do [Atticus](https://www.everydev.ai/tools/atticus-mac), assistente de voz de código aberto: o app chama o `claude -p` instalado na máquina, com a sua assinatura e sem chave de API. Pedidos simples nem passam pela IA, o que se repete vira atalho, a memória é editável e cada comando fica num registro. O iPhone não executa `claude -p`: lá a IA fica no Mac ou nos scripts.
- Chamadas de IA por CLI: `claude -p` e `codex exec` funcionam com o login já feito no CLI. O `agy -p` foi testado no Mac (1.5.20) com pipe e redirect e devolveu a saída normalmente; falta testar aberto por `Process` do Swift, com stdin em pipe, e tratar o erro de autenticação quando não há login. Se o stdout vier vazio, plano B: rodar o `agy` num pseudo-terminal. Reconferir na semana 1 a mudança anunciada de crédito separado para `claude -p` e Agent SDK, hoje pausada.

**Marcos.**

1. Semana 1: rastreador com primeiro alerta real.
2. Semana 4: gastos importando o extrato do mês.
3. Semana 6: planejador com o roteiro de abril.

## Trilha ONG: plataforma white label de adoção

Revisto em 2026-12-08: em vez de um site sob medida, um produto próprio que qualquer ONG de animais pode contratar e usar com a sua marca. A Adote um Vira Lata é o primeiro cliente piloto, sem reunião marcada por enquanto.

| Parte | Stack | MVP (até 28/fev) | Depois |
| --- | --- | --- | --- |
| Base multi-ONG | Laravel, MySQL | Dados isolados por ONG, marca por ONG (nome, logo, cor), ONG criada manualmente por você | Cadastro autônomo, planos e cobrança, domínio próprio |
| Painel da equipe | Next.js sobre a API Laravel | Cadastro de animais, status (disponível, em tratamento, adotado) e fila de interessados | Ficha de saúde, vacinas, termo de adoção em PDF, voluntários temporários (cadastro, aprovação, presença, avaliação, lote) |
| Catálogo público | Next.js | Um catálogo por ONG, lista e página do animal, formulário de interesse que leva ao WhatsApp | Filtros por porte e idade, página compartilhável |
| Doações | Pix | QR Code com a chave da própria ONG e campanhas com meta e valor informado pela equipe | Prestação de contas por campanha |
| Posts | IA por API | Fora do MVP | Legenda e card de adoção a partir da ficha, com chave de API e modelo barato |

**Decisões já tomadas.**

- O isolamento entre ONGs entra no modelo de dados desde o início e tem teste automatizado.
- Dados de adotantes ficam só no painel, nunca no catálogo público. Você passa a ser operador desses dados pela LGPD; cada ONG é a controladora.
- Nada vai ao ar sem a coordenação da ONG aprovar o cadastro do animal.
- A doação vai direto para a chave Pix da ONG; a plataforma não recebe nem repassa dinheiro.
- Perfis do MVP: coordenação, cuidado e saúde, financeiro e visitante (sem conta). Ajudante temporário fica para depois.
- Sem cadastro autônomo e sem cobrança até 28/fev.
- Os perfis e fluxos partem de suposições, marcadas como tal até uma ONG real validar.

**Marcos.**

1. Semana 3: mapa de perfis e fluxos, modelo de dados multi-ONG, arquitetura e testes aprovados.
2. Semana 5: painel de cadastro com isolamento entre ONGs.
3. Semana 7: catálogo público com a marca de cada ONG.
4. Semana 9: doação por Pix e demonstração publicada com duas ONGs (a piloto e uma fictícia).

## Trilha Redesigns

Três casos, cada um centrado em um fluxo, exceto o terceiro, que tem dois, para o resultado ser profundo e não uma colagem de telas. Você não odeia nenhum app em particular, então a escolha veio da pesquisa e do seu uso diário; vete ou troque qualquer um.

| Caso | Fluxo principal | Por que este | Entregável funcional |
| --- | --- | --- | --- |
| Serviços de trânsito e gov.br | Recuperar acesso e baixar o documento | O [relatório de UX do próprio governo](https://www.gov.br/transportes/pt-br/assuntos/transformacao-digital/arquivos/experiencia-do-usuario/6-jornada-do-usuario-relatorio_cdt-crlv_final.pdf) aponta essas dores; há também [um redesign acadêmico de portal estadual](https://sol.sbc.org.br/index.php/wcge/article/view/43602) como referência de método | Case study e telas no Figma; protótipo clicável sem campos de login reais |
| Currículo Lattes | Atualizar a produção e gerar o currículo | Há um [redesign em TCC](https://repositorio.ufc.br/ri/bitstream/riufc/73731/1/2023_tcc_aasgomes.pdf) para comparar; você vai precisar dele na faculdade | Protótipo em Next.js com dados fictícios |
| Cliente SFTP e painel de hospedagem | Conectar e entender por que falhou; ver o estado do site e subir uma alteração | O timeout por negociação de algoritmo SSH que você teve no VS Code é o tipo de erro que a interface deveria explicar. O painel de hospedagem entra no mesmo caso porque o fluxo é o mesmo: subir arquivos e saber se o site respondeu | App Mac em SwiftUI com tela de conexão e diagnóstico de erros, mais o painel de status do site |

**Processo de cada caso.**

1. Escolher o fluxo principal e escrever a tarefa que o usuário quer cumprir.
2. Auditar o app atual com heurísticas de usabilidade, com prints numerados.
3. Comparar com 3 concorrentes ou referências.
4. Mapear a jornada atual e marcar os pontos de atrito.
5. Desenhar no Figma, de baixa para alta fidelidade, com um mini design system (cores, tipografia, componentes).
6. Construir o protótipo funcional do fluxo.
7. Testar com 3 a 5 pessoas e anotar o que mudou.
8. Publicar o case study: problema, decisões, antes e depois.

**Limites.** Os redesigns de serviços públicos são conceitos não oficiais: identidade visual própria, sem usar marca ou logotipo do órgão, e sem formulário de login ou senha funcionando, para não parecer o site de verdade.

## Briefs da semana 1

Três briefs prontos para copiar para o `docs/brief.md` de cada repo e para o `CLAUDE.md`. Cada um traz escopo, limites, definição de pronto e a divisão por terminal.

### 1. DevDeck

```markdown
# DevDeck: brief

Objetivo: app de menu bar no Mac que mostra, num olhar, o status dos deploys e dos PRs.
Stack: SwiftUI, Swift 6, macOS 14+, Keychain, UserNotifications.

## Escopo do MVP
- Ícone na menu bar: verde (tudo certo), vermelho (falha), cinza (sem dados)
- Deploys recentes da Vercel por projeto: estado, branch e horário
- Fila de PRs do GitHub: abertos por mim e pedidos de review
- Notificação nativa quando um deploy falha
- Ajustes: tokens (Keychain), projetos monitorados, intervalo de atualização (padrão 60 s)

## Fora do escopo (v2)
EAS, health check de servidores, pendências, widgets, uso da cota.

## Definição de pronto
- Abre no login e fica abaixo de 1% de CPU parado
- Tokens só no Keychain, nunca em arquivo ou log
- Clientes de API com testes usando respostas gravadas
- README com instalação e permissões necessárias

## Terminais
- Opus: módulos (APIClient, StatusStore, MenuBarView) e issues
- Sonnet: views e store
- Haiku 1: clientes Vercel e GitHub, com testes
- Haiku 2: Keychain, ajustes e notificações
- AGY Flash: revisar prints da menu bar nos três estados
```

### 2. Rastreador de preços

```markdown
# Rastreador de preços: brief

Objetivo: acompanhar o preço de produtos escolhidos e avisar quando cair abaixo do alvo.
Stack: app SwiftUI (iPhone e Mac) com SwiftData e Swift Charts; coletor em Node com TypeScript e Playwright, rodando no GitHub Actions, com dados no Supabase; alertas via ntfy.

## Escopo do MVP
- Cadastro de produto: URL e preço-alvo
- Workflow diário na nuvem (GitHub Actions) que extrai o preço de cada link e grava no banco
- Histórico por produto com gráfico
- Alerta no celular via ntfy ao cruzar o alvo
- Lojas em ondas: Kabum, Pichau e Terabyte primeiro; Amazon e Mercado Livre depois; Shopee, Shein e TikTok Shop por último, se o coletor aguentar

## Fora do escopo
Comparar lojas, detectar falsa promoção, Firecrawl.

## Definição de pronto
- 5 produtos reais monitorados por 3 dias seguidos
- Quando um extrator quebra, o erro é registrado e eu recebo aviso
- Testes dos extratores com HTML salvo (fixtures), sem acessar a loja
- Respeita robots.txt e termos de uso de cada loja

## Terminais
- Opus: modelo de dados e contrato dos extratores
- Sonnet: telas SwiftUI, gráfico e leitura dos dados do banco
- Haiku 1: extratores por loja com fixtures
- Haiku 2: workflow agendado, ntfy e tratamento de falhas
- AGY Flash: revisar prints do simulador
```

### 3. Redesign 1: diagnóstico

```markdown
# Redesign 1: diagnóstico do fluxo de acesso e documento

Objetivo: auditar o fluxo de recuperar acesso e baixar o documento de trânsito e propor o escopo do redesign.

## Entregas
- Roteiro da tarefa em passos, com prints numerados (cobrir CPF e dados pessoais)
- Auditoria por heurísticas de usabilidade, cada problema com severidade de 0 a 4
- Benchmark com 3 referências
- Jornada atual com os pontos de atrito marcados
- Escopo proposto do redesign em uma página

## Limites
- Conceito não oficial: identidade visual própria, sem marca do órgão
- Sem formulário de login ou senha funcionando em nenhum protótipo
- Eu executo o fluxo com a minha conta; ninguém automatiza o acesso

## Definição de pronto
- Pelo menos 15 problemas catalogados e priorizados
- Escopo aprovado por mim antes de abrir o Figma

## Terminais
- Opus: roteiro da auditoria e priorização
- AGY Flash: analisar cada print contra as heurísticas
- Sonnet: estrutura do case study
- Haiku: organizar prints e a planilha de problemas
```

## Riscos e decisões em aberto

O maior risco é escopo: são 13 frentes para 13 semanas. Por isso há dois pontos de corte (fim das semanas 4 e 8), em que o que não andou sai do plano sem culpa.

| Risco | Efeito | Plano B |
| --- | --- | --- |
| A cota acaba antes de fevereiro | Projetos parados no meio | Folga na última semana de cada mês; volume em Haiku e Flash; congelar escopo nos cortes |
| Scrapers quebram ou são bloqueados | Rastreador sem dados | Testes com HTML salvo, 3 lojas só, VPS no Brasil se o GitHub for bloqueado, Firecrawl como reserva |
| Latência do teleprompter | Resposta chega tarde demais | Respostas pré-preparadas para as perguntas mais prováveis |
| Redesign de serviço público parecer o site real | Confusão e risco de golpe | Conceito não oficial, marca própria, sem login funcional |
| Produto ONG construído sem usuário real | Fluxos errados e nenhum cliente | MVP pequeno; mostrar a demonstração à ONG piloto antes de investir em cobrança e cadastro autônomo |

**Decisões em aberto.**

- [x] Redesigns confirmados: 3 casos, sem o de torneios com ingresso
- [x] Ordem confirmada das ondas de lojas do rastreador de preços
- [x] Confirmado: o `claude -p` consome a cota da sua assinatura e não API paga
- [x] Uso da assinatura nos projetos pessoais aprovado; a IA dos apps pessoais fica em scripts offline com claude -p, um app da ONG que precisar de IA usa chave de API com modelo barato, e não há login de IA dentro dos apps
- [x] Lista de perfis da ONG aprovada: coordenação, cuidado e saúde, financeiro, ajudante temporário e visitante
- [x] Coletor confirmado no GitHub Actions, com dados no Supabase gratuito; planos B e C: VM da Oracle e Nitro
- [ ] Detalhar o que cada perfil da ONG vê e o fluxo de cada um (semana 3, por suposição) e validar com uma ONG real quando houver conversa

**Fontes.** Páginas consultadas por trechos de busca, não abertas por inteiro: [relatório de UX da Carteira Digital de Trânsito](https://www.gov.br/transportes/pt-br/assuntos/transformacao-digital/arquivos/experiencia-do-usuario/6-jornada-do-usuario-relatorio_cdt-crlv_final.pdf), [redesign de portal de trânsito (LASDIGOV 2026)](https://sol.sbc.org.br/index.php/wcge/article/view/43602), [redesign do Lattes (TCC UFC)](https://repositorio.ufc.br/ri/bitstream/riufc/73731/1/2023_tcc_aasgomes.pdf), [Obsidian: conectores oficiais](https://betanews.com/article/obsidian-ai-agent-connectors/), [DeployBar](https://apps.apple.com/app/id6761077944), [ShipBoard](https://www.producthunt.com/p/shipboard-4/shipboard-4).

**Fontes do rastreador.** [Autohospedagem do Firecrawl](https://docs.firecrawl.dev/contributing/self-host) (sem Fire-engine) e [scrapers agendados no GitHub Actions](https://www.firecrawl.dev/blog/deploy-web-scrapers) (2.000 minutos grátis por mês).
