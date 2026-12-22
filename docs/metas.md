# Metas das férias

Fonte única das metas do [plano](plano.md). Cada meta vira uma issue no repo do projeto no início da semana dela. Marcar `[x]` com a data e o link da issue só quando o PR que fecha a issue estiver mergeado com CI verde (iOS: testado no aparelho).

## Goal

**Geral:** até 28/fev/2027, cumprir o "Pronto quando" das 5 trilhas do plano, cortando sem culpa em 28/dez e 25/jan o que não andou, com cada meta marcada aqui.

**Da semana** (colar no `/goal` trocando N):

> Fechar todas as metas da seção "SN" de `docs/metas.md` do hub FÉRIAS. Meta só conta como feita quando a issue do repo está fechada por PR mergeado com CI verde, ARCHITECTURE e TESTING do projeto têm "aprovado em AAAA-MM-DD" antes do primeiro código, iOS foi testado em aparelho físico e o `[x]` com data está marcado neste arquivo. Trabalho pesado vai para o agy; o Claude planeja, revisa e mergeia. Parar e perguntar ao Lucas em decisão de arquitetura, escopo ou qualquer coisa fora do brief.

## S1 (1 a 7/dez)
- [x] Probe das lojas nos IPs do GitHub ([rastreador-coletor#2](https://github.com/LucasStop/rastreador-coletor/issues/2)), 2026-12-01: Kabum ok; Pichau e Terabyte bloqueiam em qualquer IP
- [x] Spike: `agy -p` aberto por `Process` do Swift, com stdin em pipe e erro de login tratado ([devdeck#26](https://github.com/LucasStop/devdeck/issues/26)), 2026-12-01: `Pipe` puro basta, sem PTY; sem sessão o `agy` espera o OAuth e o runner devolve erro de login
- [x] Spike de 1 dia: fonte confiável para o uso da cota no DevDeck ([devdeck#21](https://github.com/LucasStop/devdeck/issues/21)), 2026-12-01: sem fonte local confiável, saiu do escopo
- [x] DevDeck MVP rodando no Mac, 2026-12-01 (notificação [devdeck#18](https://github.com/LucasStop/devdeck/issues/18), IDV [devdeck#52](https://github.com/LucasStop/devdeck/issues/52) e validação do Lucas no uso real, feita)
- [x] Rastreador-coletor com primeiro alerta real da Kabum ([rastreador-coletor#18](https://github.com/LucasStop/rastreador-coletor/issues/18)), 2026-12-05: cron diário 3 dias seguidos, 5/5 produtos; alerta no iPhone em 2026-12-02 com alvo elevado para o teste; o app iOS fica na S2
- [x] Redesign trânsito: diagnóstico com pelo menos 15 problemas e escopo aprovado ([redesign-transito#2](https://github.com/LucasStop/redesign-transito/issues/2)), 2026-12-01: 29 problemas, escopo aprovado

## S2 (8 a 14/dez)
- [x] `cm` publicado ([cm#4](https://github.com/LucasStop/cm/issues/4)), 2026-12-08: instalável pelo GitHub, sem npm
- [x] `pend` publicado ([pend#4](https://github.com/LucasStop/pend/issues/4)), 2026-12-08: instalável pelo GitHub, sem npm
- [ ] Rastreador-precos (app iOS): IDV (B00), protótipos e 5 produtos reais por 3 dias no aparelho ([rastreador-precos#19](https://github.com/LucasStop/rastreador-precos/issues/19))

## S3 (15 a 21/dez)
- [x] Hub de estudos: aba de prazos no iPhone com widget ([hub-estudos#9](https://github.com/LucasStop/hub-estudos/issues/9)), 2026-12-08: instalação direta; widget e aviso de 24h conferidos no aparelho
- [x] ONG: mapa de perfis e fluxos, modelo de dados multi-ONG, arquitetura e testes aprovados (ong-plataforma/ong-api #16), 2026-12-08: com revisão de LGPD

## S4 (22 a 28/dez): folga do mês
- [x] DevDeck v2 com EAS e health check ([devdeck#82](https://github.com/LucasStop/devdeck/issues/82)), 2026-12-21: abas EAS e Servidores (HTTP, SFTP, SSH), Ajustes em duas colunas, notificação com commit e ações; falta só o uso de 1 semana seguida no trabalho
- ~~Gastos importando o extrato do mês~~ cortado em 2026-12-21 (Corte 1): o repo nunca saiu da base criada em 1/dez
- [x] Corte 1 (28/dez), feito em 2026-12-21 ([ferias-hub#42](https://github.com/LucasStop/ferias-hub/issues/42)): Gastos sai do plano; Planejador adiado (volta só se sobrar tempo depois da S9, antes da viagem de abril); Lattes e SFTP seguem só na janela de fevereiro, sem trabalho antes; publicar `cm` e `pend` no npm não será feito (a instalação pelo GitHub cumpre o plano)

## S5 (29/dez a 4/jan)
- [x] Cartões com notas reais, 2026-12-22: 68 cartões das notas de Data Analytics importados no iPhone
- [x] ONG: painel de cadastro com isolamento entre ONGs ([ferias-hub#44](https://github.com/LucasStop/ferias-hub/issues/44)), 2026-12-21

## S6 (5 a 11/jan)
- [ ] ~~Planejador com o roteiro de abril~~ adiado no Corte 1 (2026-12-21): só entra de volta se sobrar tempo depois da S9
- [ ] Teleprompter: latência medida

## S7 (12 a 18/jan)
- [ ] Inglês com gravação e transcrição
- [x] ONG: catálogo público com a marca de cada ONG ([ferias-hub#44](https://github.com/LucasStop/ferias-hub/issues/44)), 2026-12-21

## S8 (19 a 25/jan)
- [ ] Teleprompter com display simulado
- [ ] Corte 2 (25/jan): revisar o que não andou e tirar do plano

## S9 (26/jan a 1/fev): folga do mês
- [ ] ONG: doação por Pix e demonstração publicada com duas ONGs

## S10 a S13 (2 a 28/fev)
Janela dos redesigns Lattes e SFTP a confirmar (o cronograma do plano é imagem e não veio no Markdown). S13 é folga.
- [ ] Redesign Lattes: diagnóstico, Figma, protótipo e case study
- [ ] Redesign SFTP e hospedagem: diagnóstico, Figma, protótipo e case study
- [ ] Redesign trânsito: Figma, protótipo e case study

## Pronto quando (fechamento das trilhas)
- [ ] Dev: DevDeck usado 1 semana seguida no trabalho real; `cm` e `pend` com README e instaláveis
- [ ] Estudo: hub instalado no iPhone com widget; cartões de notas reais; coach grava, transcreve e corrige
- [ ] Pessoal: alertas reais em pelo menos 5 produtos (gastos cortado e roteiro de viagem adiado no Corte 1, 2026-12-21)
- [ ] ONG: demonstração publicada com duas ONGs isoladas, cada uma com catálogo, painel de cadastro e doação por Pix
- [ ] Redesigns: 3 casos com diagnóstico, case study, Figma e protótipo publicado
