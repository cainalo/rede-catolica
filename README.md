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

Paleta da tradição da Igreja: vermelho profundo e bordô (`#7A1F1F`,
`#8B1A1A`, `#6E1423`), dourado (`#C9A227`, `#D4AF37`, `#B8860B`),
marfim (`#FAF6EC`, `#F5EFE0`) e tom escuro quente (`#1E1410`) para o
modo noturno. Azul-petróleo sobrevive só como acento mínimo. Tipografia
serifada nos títulos, ícones próprios em CustomPaint, movimento sereno:
Hero entre lista e detalhe, entradas escalonadas, parallax sutil,
micro-interações e progresso animado.

## Como rodar

Pré-requisitos: Flutter SDK (stable) instalado.

```bash
flutter pub get
flutter analyze
flutter test
flutter run
```
