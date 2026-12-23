# Férias Hub

Central dos projetos das férias (1/dez/2026 a 28/fev/2027): plano, status e links. Cada projeto vive em uma subpasta com repositório próprio (ignorada por este repo).

Plano completo: [docs/plano.md](docs/plano.md). Metas marcadas semana a semana em [docs/metas.md](docs/metas.md). Roteiro dos jogos, fora das trilhas: [docs/jogos.md](docs/jogos.md).

**Goal:** até 28/fev/2027, cumprir o "Pronto quando" das 5 trilhas do plano, cortando sem culpa em 28/dez e 25/jan o que não andou. Cortes de escopo no fim das semanas 4 (28/dez) e 8 (25/jan).

| Projeto | Repo | Trilha | Stack | Próximo marco | Status |
|---|---|---|---|---|---|
| DevDeck | [devdeck](https://github.com/LucasStop/devdeck) | Dev | SwiftUI (macOS) | Sem 4: v2 com EAS e health check | v2 entregue (2026-12-21): EAS, servidores, Ajustes em duas colunas e notificação com ações |
| cm | [cm](https://github.com/LucasStop/cm) | Dev | Node/TS CLI | Sem 2: publicado | publicado no GitHub (2026-12-08) |
| pend | [pend](https://github.com/LucasStop/pend) | Dev | Node/TS CLI | Sem 2: publicado | publicado no GitHub (2026-12-08) |
| Hub de Estudos | [hub-estudos](https://github.com/LucasStop/hub-estudos) | Estudo | SwiftUI (iOS) | Sem 3: prazos + widget | no iPhone, aba Prazos com widget (2026-12-08) |
| Teleprompter | [teleprompter-meta](https://github.com/LucasStop/teleprompter-meta) | Estudo | Swift | Sem 8: display simulado | repo existente |
| Rastreador de Preços (app) | [rastreador-precos](https://github.com/LucasStop/rastreador-precos) | Pessoal | SwiftUI | Sem 2: 5 produtos por 3 dias | no iPhone, em uso desde 2026-12-08 |
| Rastreador de Preços (coletor) | [rastreador-coletor](https://github.com/LucasStop/rastreador-coletor) | Pessoal | Node/TS + Playwright | Sem 1: primeiro alerta | S1 feita: coleta diária e alerta (só Kabum) |
| Gastos e Assinaturas | [gastos](https://github.com/LucasStop/gastos) | Pessoal | SwiftUI | — | cortado do plano no Corte 1 (2026-12-21) |
| Planejador de Viagem | [viagem](https://github.com/LucasStop/viagem) | Pessoal | SwiftUI | Sem 6: roteiro de abril | adiado no Corte 1 (2026-12-21): volta só se sobrar tempo depois da S9 |
| Adote um Vira Lata (API) | [ong-api](https://github.com/ong-plataforma/ong-api) | ONG | Laravel + MySQL | Sem 3: modelo multi-ONG | arquitetura, dados e testes aprovados (2026-12-08) |
| Adote um Vira Lata (painel) | [ong-painel](https://github.com/ong-plataforma/ong-painel) | ONG | Next.js | Sem 5: cadastro | base criada; docs aprovados (2026-12-21) |
| Adote um Vira Lata (catálogo) | [ong-catalogo](https://github.com/ong-plataforma/ong-catalogo) | ONG | Next.js | Sem 7: catálogo por marca | base criada; docs aprovados (2026-12-21) |
| Plataforma de Adoção (documentação) | [ong-docs](https://github.com/ong-plataforma/ong-docs) | ONG | Documentação e Figma | Antes do código | repo criado em 2026-12-09; migração dos docs feita |
| Redesign: Trânsito e gov.br | [redesign-transito](https://github.com/LucasStop/redesign-transito) | Redesign | Next.js | Figma e protótipo | diagnóstico feito, escopo aprovado |
| Redesign: Lattes | [redesign-lattes](https://github.com/LucasStop/redesign-lattes) | Redesign | Next.js | Diagnóstico | base criada; só na janela de fevereiro (S10 a S13) |
| Redesign: SFTP e Hospedagem | [redesign-sftp](https://github.com/LucasStop/redesign-sftp) | Redesign | SwiftUI (macOS) | Diagnóstico | base criada; só na janela de fevereiro (S10 a S13) |

## GitHub Projects
| Project | Repos |
|---|---|
| [#13 Férias Dev+Estudo](https://github.com/users/LucasStop/projects/13) | ferias-hub, devdeck, cm, pend, hub-estudos |
| [#14 Férias Pessoal](https://github.com/users/LucasStop/projects/14) | rastreador-precos, rastreador-coletor, gastos, viagem |
| [#15 Férias Redesigns](https://github.com/users/LucasStop/projects/15) | redesign-transito, redesign-lattes, redesign-sftp |
| [Plataforma de Adoção](https://github.com/orgs/ong-plataforma/projects/1) (organização `ong-plataforma`) | ong-api, ong-painel, ong-catalogo, ong-docs |

Teleprompter segue no fluxo do repo existente.

## Regras
- Nenhum projeto começa sem a Definição de Pronto no `docs/brief.md` e sem arquitetura e testes aprovados.
- iOS: testar em aparelho físico antes de fechar tarefa.
- Atualizar a coluna Status ao fechar cada marco.
- PAT do `PROJECT_TOKEN` expira em 1/mar/2027: gerar outro (classic, escopos `repo` + `project`) e rodar `bash scripts/set-project-token.sh`.
