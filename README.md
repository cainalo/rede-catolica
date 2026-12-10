# Rede Católica

Aplicativo católico geral: **calendário litúrgico, Bíblia, estudo,
oração e santos** — em um só lugar, com visual sóbrio e minimalista,
em vermelho e dourado, cores da tradição da Igreja.

> **Versão 1.2.0** — tudo funciona localmente, sem conta e sem servidor.
> A parte de rede social (Feed e Comunidades) foi removida na fase 3, e
> o Caminho Neocatecumenal virou um módulo do Estudo: o aplicativo é
> agora católico geral, girando em torno do calendário litúrgico.

## Visão

Criar um espaço digital sóbrio e acolhedor para a vida de fé: saber o
que a Igreja celebra hoje, ler a Palavra, estudar a fé, rezar e
conhecer os santos — sem o ruído das redes sociais comuns.

## Funcionalidades (v1.2)

- **Hoje** — data litúrgica do dia (tempo, festa ou memória, cor
  litúrgica, leituras da missa quando conhecidas), jejum e abstinência,
  hora da Liturgia das Horas e lembrete do Angelus, "continuar de onde
  parei" e calendário litúrgico navegável de 2026.
- **Bíblia** — cânone católico completo (73 livros, com capítulos) e
  ferramentas de leitura: 21 capítulos com texto integral (Bíblia
  Portuguesa Mundial, domínio público; 632 versículos), marcadores,
  destaques, anotações, tamanho de fonte, modo noturno e busca nos
  textos incluídos. Os deuterocanônicos aguardam fonte de texto.
- **Estudo** — 4 módulos, 20 lições (O Caminho Neocatecumenal, O Credo
  e os Sacramentos, Os Mandamentos e a vida moral, Maria, Mãe da
  Igreja), com citações com referência e progresso salvo no aparelho.
  Inclui a seção **Documentos da Igreja** (Catecismo, Vaticano II e
  encíclicas, com resumos fiéis e trechos com referência exata).
- **Oração** — oração do dia (gira com o dia da semana), terço completo
  (4 conjuntos, 20 mistérios), 16 orações clássicas — 14 com a versão
  oficial em latim ao lado do português —, novena ao Espírito Santo,
  guia da Liturgia das Horas, exame de consciência e guia de confissão,
  contador do terço e intenções de oração.
- **Santos** — 32 santos com retrato, festa litúrgica e biografia
  completa, busca por nome e filtro por mês da festa.
- **Busca global** — orações (português e latim), santos, lições e
  documentos, a partir do cabeçalho flutuante.
- **Perfil** — nome, progresso de estudo, estatísticas e favoritos
  (lições, orações e santos). Abre pelo botão do cabeçalho.

## Identidade visual

A identidade combina **bordô, ouro antigo e marfim**, com títulos
serifados e componentes de leitura discretos. A nova marca usa um arco
arquitetônico que envolve a cruz e um livro aberto — uma referência
visual à Igreja, à Palavra e à formação cristã, sem ornamentos
excessivos.

- Símbolo vetorial: `assets/brand/rede-catolica-symbol.svg`
- Wordmark vetorial: `assets/brand/rede-catolica-wordmark.svg`
- Assinatura completa: `assets/brand/rede-catolica-lockup.svg`
- Ícone de instalação: `assets/brand/rede-catolica-app-icon.png`

A interface segue uma composição editorial: hierarquia tipográfica
clara, cartões com cantos consistentes, superfícies em cores chapadas,
ações centralizadas e navegação inferior de cinco áreas com largura
igual. A paleta principal é bordô (`#6E1423`), ouro (`#C9A227`),
marfim (`#FAF6EC`) e tinta quente (`#1E1410`).

## Como rodar

Pré-requisitos: Flutter SDK (stable) instalado.

```bash
flutter pub get
dart run flutter_launcher_icons
flutter analyze
flutter test
flutter run
```
