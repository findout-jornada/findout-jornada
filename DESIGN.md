---
name: Findout Jornada
description: App gamificado de estudo para o ENEM, de tela inteira no celular e no computador.
colors:
  primary: "#2D4FD6"
  primary-deep: "#213DB0"
  primary-darkest: "#172C85"
  lilac: "#6E8CF0"
  lilac-light: "#D6E0FF"
  lavender: "#EAF0FF"
  navy-ink: "#010F2E"
  ink-soft: "#444D69"
  muted: "#5A6170"
  paper: "#FFFFFF"
  side-paper: "#F7F9FF"
  border: "#E5EAF5"
  line: "#DCE4F5"
  line-strong: "#BCC9EA"
  streak-orange: "#F7941E"
  streak-orange-deep: "#B85E08"
  streak-orange-light: "#FFEBD2"
  gold: "#FFD36A"
  gold-deep: "#8A6207"
  gold-shadow: "#C9A23E"
  correct-green: "#8FB569"
  correct-green-deep: "#5E8A3B"
  correct-green-light: "#EAF3DF"
  error-red: "#E0475B"
  error-red-deep: "#B8313F"
  error-red-light: "#FBE4E6"
  map-sea: "#2E6BB0"
  map-sea-deep: "#1B4F8F"
  map-gold-current: "#FFC93C"
  map-gold-tint: "#FFFBEB"
  map-gold-ink: "#7A5200"
  map-gold-shadow: "#C9971A"
  map-route-edge: "#7A4A1C"
typography:
  display:
    fontFamily: "Jost, system-ui, sans-serif"
    fontSize: "28px"
    fontWeight: 700
    lineHeight: 1.2
  headline:
    fontFamily: "Jost, system-ui, sans-serif"
    fontSize: "21px"
    fontWeight: 700
    lineHeight: 1.3
    letterSpacing: "-0.01em"
  title:
    fontFamily: "Jost, system-ui, sans-serif"
    fontSize: "18px"
    fontWeight: 700
  body:
    fontFamily: "Jost, system-ui, sans-serif"
    fontSize: "15px"
    fontWeight: 400
    lineHeight: 1.4
  label:
    fontFamily: "Jost, system-ui, sans-serif"
    fontSize: "12px"
    fontWeight: 700
    letterSpacing: "0.05em"
  game-number:
    fontFamily: "'Press Start 2P', ui-monospace, monospace"
    fontSize: "12px"
    fontWeight: 400
    letterSpacing: "0em"
  logo:
    fontFamily: "'Press Start 2P', ui-monospace, monospace"
    fontSize: "11px"
    fontWeight: 400
    lineHeight: 1.6
rounded:
  sm: "8px"
  md: "12px"
  lg: "14px"
  xl: "16px"
  unit: "18px"
  sheet: "28px"
  pill: "999px"
spacing:
  xs: "6px"
  sm: "10px"
  md: "14px"
  lg: "16px"
  xl: "20px"
  2xl: "24px"
components:
  button-primary:
    backgroundColor: "{colors.primary}"
    textColor: "{colors.paper}"
    rounded: "{rounded.md}"
    height: "54px"
  button-outline:
    backgroundColor: "{colors.paper}"
    textColor: "{colors.primary}"
    rounded: "{rounded.md}"
    height: "48px"
  button-gold:
    backgroundColor: "{colors.gold}"
    textColor: "{colors.navy-ink}"
    rounded: "{rounded.md}"
    height: "54px"
  button-off:
    backgroundColor: "{colors.line}"
    textColor: "{colors.muted}"
    rounded: "{rounded.md}"
    height: "54px"
  card:
    backgroundColor: "{colors.paper}"
    rounded: "{rounded.xl}"
  side-block:
    backgroundColor: "{colors.paper}"
    rounded: "{rounded.xl}"
    padding: "16px"
  nav-item:
    textColor: "{colors.muted}"
    rounded: "{rounded.lg}"
    height: "52px"
  nav-item-active:
    backgroundColor: "{colors.lavender}"
    textColor: "{colors.primary}"
  unit-banner:
    backgroundColor: "{colors.primary}"
    textColor: "{colors.paper}"
    rounded: "{rounded.unit}"
    padding: "16px 18px"
  trail-node:
    rounded: "{rounded.pill}"
    size: "72px"
  answer-option:
    backgroundColor: "{colors.paper}"
    textColor: "{colors.navy-ink}"
    rounded: "{rounded.xl}"
    padding: "8px 12px"
  answer-option-selected:
    backgroundColor: "{colors.lavender}"
    textColor: "{colors.navy-ink}"
  input:
    backgroundColor: "{colors.paper}"
    rounded: "{rounded.lg}"
    padding: "0 16px"
    height: "50px"
  stat-counter:
    backgroundColor: "{colors.paper}"
    typography: "{typography.game-number}"
    rounded: "{rounded.lg}"
  map-cta:
    backgroundColor: "{colors.primary}"
    textColor: "{colors.paper}"
    rounded: "{rounded.xl}"
    padding: "14px 16px"
  toast:
    backgroundColor: "{colors.navy-ink}"
    textColor: "{colors.paper}"
    rounded: "{rounded.lg}"
    padding: "12px 14px"
---

# Design System: Findout Jornada

## Overview

**Creative North Star: "O caderno de jogo bem passado a limpo"**

O Findout Jornada segue o padrão da categoria de estudo gamificado, e o executa sem concessões. O fundo é branco, a tinta é azul-marinho, o azul faz a ação e o laranja marca progresso e conquista. A personalidade fica com a Rapozinha, com a trilha de nós e com os números em fonte de jogo. A interface em volta é limpa, de borda fina e sem enfeite. Nada nela imita um protótipo nem um celular emoldurado. No computador o app ocupa a tela inteira, com menu lateral, coluna central e uma coluna de resumo. No celular é o mesmo conteúdo, com navegação embaixo.

A profundidade vem da sombra sólida vertical, uma faixa da cor escura do próprio elemento logo abaixo dele, como uma tecla. Quando se aperta, a peça desce e a faixa some. Cartões e painéis são planos: só uma borda de 2px (#E5EAF5) e o raio de 16px. A Jost carrega todo o texto. A Press Start 2P aparece só no logotipo e nos números de jogo (ofensiva, moedas, corações, XP).

Este sistema substitui o visual anterior do app do aluno (pílula de vidro flutuante, gradientes nos botões, sombras azuladas difusas, sombra deslocada na diagonal). O painel (`painel/`) fica fora dele.

**Key Characteristics:**
- Tela inteira em qualquer largura: menu lateral a partir de 700px, coluna de resumo a partir de 1100px.
- Cartões planos com borda de 2px e raio de 16px; sem sombra em repouso.
- Sombra sólida vertical (0 3 a 5px 0) em botões, nós da trilha e faixa da unidade, no tom escuro da própria cor.
- Azul para agir e navegar, laranja para ofensiva e progresso, ouro para moedas e coroas.
- Jost em tudo; Press Start 2P só em números de jogo e no logotipo.
- Ícones SVG em traço único (1.5 a 2.5px), `stroke="currentColor"`.

## Colors

Fundo branco e tinta marinho, um azul de ação forte e uma família quente (laranja e ouro) reservada para o que o aluno conquista.

### Primary
- **Azul Jornada** (#2D4FD6, `--primary`): botão principal, aba ativa, links de ação ("Ver liga"), nó atual, faixa da unidade quando a matéria não tem cor própria, CTA do Mapa. É também a `theme-color` do PWA.
- **Azul profundo** (#213DB0, `--primary-d`) e **Azul noturno** (#172C85, `--primary-dd`): só como sombra sólida embaixo das peças azuis (`--sh`) e texto de selo sobre lavanda.
- **Lilás** (#6E8CF0, `--lilac`) e **Lilás claro** (#D6E0FF, `--lilac-l`): borda de hover e borda da aba ativa e da linha "Você"; o claro também é a cor da seleção de texto.
- **Lavanda** (#EAF0FF, `--lav`): fundo da aba ativa, da opção selecionada, da linha do próprio aluno no ranking e trilho vazio das barras.

### Secondary
- **Laranja Ofensiva** (#F7941E, `--teal`; o nome da variável é herdado e não significa verde-azulado): ofensiva, combo, revisão de seção, prova pendente, anel de foco e o brilho quente do fundo. **Laranja queimado** (#B85E08, `--teal-d`) é a sombra e o texto sobre ele; **Laranja claro** (#FFEBD2, `--teal-l`) é o fundo.
- **Ouro** (#FFD36A, `--gold`) com **Ouro profundo** (#8A6207, `--gold-d`) e **Ouro sombra** (#C9A23E, `--gold-s`): moedas, coroas, baús, troféu conquistado e o preenchimento das barras de missão.

### Tertiary
- **Verde acerto** (#8FB569, `--green`), **Verde profundo** (#5E8A3B, `--green-d`), **Verde claro** (#EAF3DF, `--green-l`): resposta certa, missão feita, pino de acerto no duelo.
- **Vermelho erro** (#E0475B, `--red`), **Vermelho profundo** (#B8313F, `--red-d`), **Vermelho claro** (#FBE4E6, `--red-l`): resposta errada, corações, contador de avisos, prazo com menos de 24h.
- **Mar do Mapa** (#2E6BB0): exclusivo do Mapa do ENEM e do cartão que leva até ele.
- Cada matéria tem sua cor de trilha (`corDaLinha`): a faixa da unidade e os nós feitos usam essa cor e a sombra no tom escuro dela.

### Neutral
- **Tinta marinho** (#010F2E, `--navy`): todo o texto, o fundo do aviso flutuante e o botão escuro.
- **Tinta suave** (#444D69, `--ink2`) e **Cinza texto** (#5A6170, `--muted`): rótulos, legendas, abas inativas, posições no ranking.
- **Papel** (#FFFFFF): fundo do app, dos cartões, do cabeçalho e da navegação. **Papel lateral** (#F7F9FF): fundo da coluna de resumo.
- **Borda** (#E5EAF5, `--borda`): a borda de 2px de cartões, cabeçalho, navegação, menu lateral e coluna de resumo. **Linha** (#DCE4F5, `--line`) e **Linha forte** (#BCC9EA, `--line2`): opções de resposta, nós bloqueados, tracejado da trilha.

O fundo do app ainda leva dois brilhos radiais muito leves (azul no topo, laranja no canto inferior direito) e um papel de parede de ícones da matéria em mosaico de 360px.

### Named Rules
**A Regra da Cor que Significa.** Azul é ação e lugar atual; laranja e ouro são conquista; verde e vermelho só respondem se a resposta está certa ou errada. Um elemento decorativo não ganha nenhuma dessas cores.

**A Regra da Tinta Marinho.** O texto é #010F2E, nunca preto puro. O contrato de direção citava #0B1A4A, mas o app entregou #010F2E, e vale o que foi entregue.

## Typography

**Fonte de texto:** Jost (com system-ui, sans-serif), pesos 400 a 700. É geométrica e amigável, e mantém os acentos do português legíveis em todos os tamanhos.
**Fonte de jogo:** Press Start 2P (com ui-monospace, monospace), usada só para números de jogo e para o logotipo "FINDOUT JORNADA". Ela não tem todos os acentos, por isso nunca aparece em rótulos com texto.

### Hierarchy
- **Display** (700, 28px, `clamp(24px,6.5vw,28px)` na entrada, line-height 1.2): título das telas de entrada e de boas-vindas.
- **Headline** (700, 21px, line-height 1.3, tracking -0.01em, `text-wrap: balance`): enunciado da questão na lição; 19px abaixo de 360px. O enunciado de verdadeiro ou falso sobe para 24px.
- **Title** (700, 18px): título do cabeçalho e da faixa da unidade; 17px nos blocos da coluna de resumo; 15px (`.h2`, `.t15`) nos títulos de seção e linhas de cartão.
- **Body** (400 a 500, 15px no celular e 16px a partir de 700px, line-height 1.4): texto corrido; 13px para legendas (`.sub`) e 17px para o texto das opções de resposta.
- **Label** (700, 12px, tracking 0.05em, caixa alta no próprio texto): selos como "MÚLTIPLA ESCOLHA" e o rótulo do balão "COMEÇAR". Essa é a classe `.px`, que hoje usa Jost.
- **Número de jogo** (Press Start 2P 400, 12px no contador do cabeçalho, 17px nos contadores do perfil, 13px na coluna de resumo, que cai para 10px entre 1100 e 1279px): ofensiva, moedas, corações e XP.

### Named Rules
**A Regra do Pixel Só no Número.** Press Start 2P aparece só no logotipo e em contadores numéricos de jogo. Rótulos, botões e títulos usam Jost.

## Layout

O app ocupa a tela inteira em qualquer aparelho, sem moldura de celular. O conteúdo fica numa coluna central de `--conteudo` (760px, 820px a partir de 1600px). Cabeçalho, rodapé e barra de verificação acompanham essa mesma largura por padding calculado, e as bordas continuam até a lateral da tela.

- **Celular (até 699px):** cabeçalho de 60px, conteúdo rolável com padding 16px 20px 24px e espaço de 14px entre blocos, navegação lisa embaixo com 6 abas (56px de altura, borda superior de 2px). Abaixo de 360px o padding cai para 12px 14px.
- **Tablet (700 a 1099px):** menu lateral de 96px (`--rail`) só com ícones (botões de 64px), logotipo de 40px no topo.
- **Computador (1100px ou mais):** menu lateral de 248px (216px entre 1100 e 1279px) com ícone e nome (botões de 52px, 16px/600, ativo em 700). Nas abas principais aparece a coluna de resumo à direita (`--lado`: 320px, 372px a partir de 1280px, 400px a partir de 1600px), com fundo #F7F9FF, borda esquerda de 2px e blocos espaçados de 16px. Nessa largura os contadores saem do cabeçalho e vão para a coluna.
- Folha inferior (máx. 600px), aviso flutuante (máx. 460px) e botão flutuante se centralizam no espaço entre o menu e a coluna de resumo.
- Telas de entrada usam uma coluna de 440px.

Ritmo de espaço: 6, 10, 14, 16, 20 e 24px. Dentro dos cartões, 14 a 16px; entre cartões, 14px; na coluna de resumo, 16px.

### Named Rules
**A Regra da Tela Inteira.** Em nenhuma largura o app aparece dentro de uma moldura de aparelho. Quanto mais largo o espaço, mais navegação e resumo ficam à vista, e o conteúdo não estica além de `--conteudo`.

## Elevation & Depth

O sistema é plano, com uma única exceção: a sombra sólida vertical. Cartões, blocos, cabeçalho e navegação não têm sombra em repouso. Eles se separam do fundo pela borda de 2px e, na coluna de resumo, pelo papel lateral #F7F9FF. Peças que se apertam (botões, nós, faixa da unidade, CTA do Mapa) ficam sobre uma faixa sólida da cor escura delas. Ao toque elas descem pelo mesmo número de pixels (`translateY(4px)`) e a faixa some.

**Shadow Vocabulary:**
- `0 4px 0 var(--sh, var(--primary-dd))`: botões `.pxbtn` e nós da trilha. `--sh` recebe o tom escuro da cor da peça (ouro sombra no botão dourado, tom escuro da matéria no nó feito, linha forte no nó bloqueado).
- `0 5px 0 var(--uc, var(--primary-dd))`: faixa da unidade.
- `0 4px 0 var(--primary-dd)`: CTA "Mapa do ENEM" na coluna de resumo.
- `0 4px 0 var(--primary)`: botão flutuante "Retomar lição".
- `0 3px 0 rgba(45,79,214,.18)`: balão "COMEÇAR" sobre o nó atual.
- `0 -4px 0 var(--teal), 0 -20px 50px rgba(1,15,46,.25)`: folha inferior (faixa laranja no topo).
- `0 14px 34px rgba(1,15,46,.28)`: aviso flutuante, a única sombra difusa do sistema, porque flutua sobre o conteúdo.
- As opções de resposta e as fichas de palavras ganham profundidade pela borda inferior de 4px, sem sombra.

### Named Rules
**A Regra da Tecla.** Toda sombra de peça é sólida, vertical e da cor escura da própria peça. Nada de desfoque em botões, nada de deslocamento diagonal.

**A Regra do Cartão Plano.** Um cartão em repouso tem borda de 2px #E5EAF5 e nenhuma sombra.

## Shapes

Cantos arredondados e generosos, que crescem com o tamanho da peça. 8px em peças pequenas (balão "COMEÇAR", letra da opção, lacunas), 12px em botões e ícones de linha, 14px em abas, campos e contadores, 16px em cartões, opções e blocos, 18px na faixa da unidade, 28px no topo da folha inferior, e círculo nos nós da trilha (72px), avatares e botão flutuante. Pílula (999px) em selos, combo e barra de progresso da lição.

As bordas são sempre sólidas: 2px nos cartões e estruturas, 3px nos nós, 1.5px nos botões de matéria e do Mapa. A trilha é ligada por um tracejado vertical de 3px (#BCC9EA). Barras de progresso têm 8 a 12px de altura com cantos arredondados.

## Components

### Buttons
Teclas firmes, de cor chapada, que afundam ao toque.
- **Primário** (`.btn.btn-primary.pxbtn`): fundo #2D4FD6 chapado, texto branco Jost 700 16px, altura de 54px (48px dentro do balão da trilha, 50px abaixo de 360px), raio de 12px, sombra `0 4px 0` azul noturno. Ao apertar desce 4px e a sombra some. No hover com mouse, `brightness(1.06)`.
- **Dourado** (`.btn-gold`): fundo #FFD36A, texto marinho, sombra ouro sombra. Serve para abrir baú e para recompensas.
- **Contorno** (`.btn-outline`): 48px, borda de 2px azul, texto azul 14px/600, fundo branco; no hover o fundo fica lavanda. Fica nas ações secundárias ("Pular", "Voltar").
- **Fantasma** (`.btn-ghost`): 44px, texto cinza sublinhado; no hover fica azul.
- **Desligado** (`.btn-off`, `:disabled`): fundo #DCE4F5, texto cinza, opacidade .6.
- **Botão de chip** (`.chipbtn`): 40px, raio de 10px, borda de 2px azul, texto 13px/700.
- Foco: contorno de 3px laranja (#F7941E) com afastamento de 2px em todo botão, link e campo.

### Cards
- **Cartão** (`.card`): fundo branco, borda de 2px #E5EAF5, raio de 16px, sem sombra. As linhas internas (`.row`, padding 14px 16px) se separam por 1px lavanda.
- **Bloco da coluna de resumo** (`.lado .bloco`): mesmo cartão com padding de 16px, cabeçalho com título 17px/700 e um link de ação azul 13px/700 à direita ("Ver liga", "Ver todas", "Abrir turma"). As linhas (`.lin`) são 14px/500 com filete lavanda. A linha do próprio aluno vai em fundo lavanda, texto azul 700 e raio de 10px.

### Inputs
- **Campo** (`input.inp`): 50px, padding 0 16px, borda de 2px #DCE4F5, raio de 14px. No foco a borda fica azul e ganha um halo `0 0 0 4px rgba(45,79,214,.14)`. Rótulo 12px/600 em tinta suave.

### Navigation
- **Celular:** barra branca lisa embaixo, 6 colunas, borda superior de 2px, ícone com rótulo 10px/600.
- **Tablet e computador:** menu lateral branco com borda direita de 2px, logotipo no topo (ícone de 40px e "FINDOUT / JORNADA" em Press Start 2P 11px, com "JORNADA" em azul).
- **Aba ativa:** fundo lavanda, borda de 2px lilás claro, texto e ícone azuis, peso 700. Aba inativa no hover: fundo #F3F6FF, texto marinho.
- **Contador de avisos** (`.navbadge`): círculo vermelho de 18px com número branco 11px/700; no menu lateral fica alinhado à direita do rótulo.

### Answer options
- **Opção** (`.opt`): mínimo de 56px, raio de 16px, borda de 2px #DCE4F5 com borda inferior de 4px, letra em quadrado de 30px com borda azul, texto Jost 500 17px.
- **Selecionada:** borda azul, fundo lavanda, letra em azul cheio com texto branco.
- **Certa / errada:** borda verde profundo com fundo verde claro, ou borda vermelho profundo com fundo vermelho claro, acompanhadas de um pulso ou de um tremor.
- As fichas (`.chip`) e lacunas (`.slot`) seguem a mesma anatomia, com borda inferior mais grossa.

### Signature: trilha de nós
- **Faixa da unidade** (`.unit`): cor da matéria chapada, raio de 18px, padding 16px 18px, sombra sólida `0 5px 0` no tom escuro da matéria. Título 18px/700, linha "Seção · Unidade" 13px/500 a 85% de opacidade, barra de progresso dourada de 6px e botão "Guia" com contorno branco translúcido. Unidade bloqueada: fundo branco, texto cinza, sem sombra.
- **Nó** (`.node.pxbtn`): círculo de 72px, borda de 3px, sombra sólida `0 4px 0 var(--sh)`. Feito: cor da matéria cheia, ícone branco, coroa dourada no canto. Atual: fundo branco, borda e ícone na cor da matéria, anel pulsante e balão "COMEÇAR" acima. Bloqueado: #DCE4F5. Baú e troféu usam o ouro.
- **Balão do nó** (`.pop-card`): caixa de borda de 2px e raio de 14px, com seta, título 16px/700, contagem da lição em rótulo e botão de ação de 48px na cor da matéria.
- A Rapozinha fica ao lado do nó atual, em sprite animado.

### Signature: contadores de jogo
- **Contadores da coluna de resumo** (`.stats4`): grade de 4 colunas, cada uma num botão branco com borda de 2px e raio de 14px. Ícone colorido de 22px, número em Press Start 2P 13px e legenda 11px/600 cinza. Ofensiva em laranja queimado, moedas em ouro profundo, corações em vermelho profundo, XP em azul.
- **CTA do Mapa** (`.mapacta`): bloco azul chapado, raio de 16px, sombra `0 4px 0` azul noturno, bússola de 26px e duas linhas (título 700, legenda 13px lilás claro).

### Signature: Mapa do ENEM
- **Oceano em tela cheia** (`.mapascroll`): o mapa ocupa toda a área livre, sem a coluna central de 760px. O mar vai de #2E6BB0 (topo) a #1B4F8F (fundo), com um clarão radial branco a 10% no centro e marolas em padrão de 40px que correm devagar. À noite (18h às 6h), o mar escurece para #17336B / #0B1E45 e aparecem lua e estrelas.
- **Ilhas**: arte em SVG com camadas de terra, areia, espuma tracejada branca e grama, sombra elíptica marinha a 26% na água e dois anéis de marola que se abrem em volta. Ilha conquistada ganha aura dourada tracejada, bandeira #FFD36A e brilhos.
- **Rótulo da ilha** (`.rotulo`): cartão branco de 140×48 com raio de 14px e sombra sólida marinha deslocada para baixo. Tem círculo de 26px na cor da ilha com o ícone, nome 12,5px/700 em tinta, siglas 8,5px/600 #56607A, barra de 6px e porcentagem na cor escura da ilha. Selo numerado no canto, com o número do roteiro, ou selo de check em ouro quando a ilha está conquistada. Na ilha atual, a borda fica em #FFC93C e pulsa.
- **Rota**: curva suave (Catmull-Rom) que passa pelas ilhas na ordem do roteiro e termina no castelo. O trecho já percorrido é ouro #FFD36A sobre contorno #7A4A1C e se desenha ao abrir o mapa. O que falta é tracejado branco a 80%, com o tracejado correndo. O barco segue as amostras da própria curva e espelha conforme o sentido da viagem.
- **Celular e tablet**: faixa de progresso no topo, sobre o mar claro, com avatar, "Volta ao mundo", "x de y ilhas", barra dourada e porcentagem em Press Start 2P. Embaixo fica o cartão branco "Próxima parada" (`.mapadock`), com sombra sólida `0 4px 0`.
- **Computador (≥1100px)**: coluna branca de 380px (`.roteiro`) com o progresso geral e a lista "Roteiro sugerido". Cada ilha é um botão com borda de 2px, número em círculo de 32px com sombra sólida na cor escura da ilha, matérias, barra e status. A ilha atual fica em #FFFBEB com borda #FFC93C, e as conquistadas trocam o número por check em ouro (#FFD36A sobre #C9971A, texto #7A5200).

### Movimento
- **Momento autoral**: no Mapa do ENEM, as ilhas sobem da água em sequência, a rota dourada se desenha (1,2s, `cubic-bezier(.65,0,.35,1)`) e o barco navega pela curva até a ilha tocada.
- **Entrada de aba**: os nós da trilha chegam em cascata (0,5s, 34ms entre um e outro, no máximo 14 passos), os blocos da coluna de resumo entram um a um (60ms) e as barras de progresso enchem a partir do zero (0,9s). Tudo usa desaceleração exponencial `cubic-bezier(.16,1,.3,1)` e só roda ao trocar de aba.
- Com `prefers-reduced-motion: reduce`, tudo isso para. A rota aparece já desenhada e as marolas somem.

### Toast e folha inferior
- **Aviso** (`.toast`): fundo marinho chapado, texto branco 14px, raio de 14px, sombra difusa, entra de cima.
- **Folha inferior** (`.sheet`): branca, raio de 28px no topo, faixa laranja de 4px em cima, véu marinho a 55% atrás e máx. 92% da altura com rolagem interna.

## Do's and Don'ts

### Do:
- **Do** usar a borda de 2px #E5EAF5 e o raio de 16px para separar cartões e blocos, sem sombra.
- **Do** dar a toda peça apertável a sombra sólida vertical no tom escuro da própria cor (`0 4px 0 var(--sh)`) e fazê-la descer 4px ao toque.
- **Do** reservar #2D4FD6 para ação, aba ativa e lugar atual, e #F7941E / #FFD36A para ofensiva, progresso e recompensa.
- **Do** usar Press Start 2P só em números de jogo e no logotipo; o resto vai em Jost.
- **Do** manter o app em tela inteira: navegação embaixo no celular, menu lateral de 96px no tablet, menu de 248px e coluna de resumo no computador.
- **Do** desenhar ícones SVG em traço único com `currentColor`.
- **Do** desligar toda animação de entrada, pulso, brilho e transição sob `prefers-reduced-motion: reduce`.
- **Do** usar o foco laranja de 3px com afastamento de 2px em tudo que é interativo.

### Don't:
- **Don't** mostrar o app dentro de uma moldura de celular no computador, nem deixá-lo com cara de protótipo.
- **Don't** usar sombra deslocada na diagonal (`4px 4px 0`) nem sombra difusa em botões e nós.
- **Don't** pôr gradiente, reflexo ou varredura de luz em botões, cartões, faixas da unidade ou navegação. Os gradientes ficam só no Mapa do ENEM, nas telas cheias de celebração e na barra de progresso da lição.
- **Don't** usar vidro fosco (`backdrop-filter`) no cabeçalho, na navegação ou no aviso.
- **Don't** escrever rótulos com acento em Press Start 2P.
- **Don't** usar preto puro no texto; a tinta é #010F2E.
- **Don't** pôr um sobretítulo em caixa alta acima de títulos, nem usar caracteres de texto (como ►) no lugar de ícones.
- **Don't** copiar o visual do Duolingo: a Rapozinha, a cor da matéria e o Mapa do ENEM são a identidade.
