# Rede Católica

Aplicativo católico geral: **calendário litúrgico, Bíblia, estudo,
oração e santos** — em um só lugar, com visual sóbrio e minimalista,
em vermelho e dourado, cores da tradição da Igreja.

> **Versão 1.3.0** — Bíblia católica offline, leitura por trechos, recursos
> patrísticos, referências da liturgia diária e uma rotina simples de oração.
> O conteúdo bíblico local funciona offline; a consulta diária da liturgia e
> os documentos externos dependem de conexão.

## Visão

Criar um espaço digital sóbrio e acolhedor para a vida de fé: saber o
que a Igreja celebra hoje, ler a Palavra, estudar a fé, rezar e
conhecer os santos — sem o ruído das redes sociais comuns.

## Funcionalidades (v1.2)

- **Hoje** — tempo e cor litúrgicos, leituras e referências da Missa
  carregadas diariamente, acesso ao lecionário oficial das Edições CNBB,
  santo do dia quando consta no catálogo local (com consulta externa como
  alternativa), jejum e abstinência, hora de oração, rotina com Pai-Nosso,
  Angelus e Credo, leituras aleatórias e "continuar de onde parei".
  O calendário local continua limitado ao ano de 2026 nesta versão.
- **Bíblia** — texto integral offline dos 73 livros do cânone católico,
  incluindo os sete deuterocanônicos. Ester e Daniel usam as formas
  gregas que contêm os acréscimos recebidos no cânone católico. Leitor
  com marcadores, destaques, anotações, tamanho de fonte, modo noturno,
  compartilhamento e busca em todo o corpus. Tradução: Bíblia Portuguesa
  Mundial (BPM), declarada em domínio público pela eBible.org; a própria
  fonte identifica a edição usada como rascunho ainda em revisão.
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
- **Evangelhos e tradição** — o leitor dos quatro Evangelhos oferece acesso
  à *Catena Aurea*, de São Tomás de Aquino, com comentários dos Padres da
  Igreja por passagem, além dos documentos *Dei Verbum* e *Verbum Domini*.
  A tradução portuguesa da Catena disponível online ainda está em revisão e
  cobre apenas parte de Marcos, Lucas e João; o aplicativo informa essa
  limitação e não reproduz textos de terceiros sem licença.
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

## Texto bíblico e proveniência

O corpus é gerado a partir do pacote USFM da Bíblia Portuguesa Mundial
(BPM), publicado pela eBible.org e identificado como domínio público.
A edição-fonte de 19/08/2026 está marcada pela própria fonte como
rascunho em revisão; por isso o aplicativo informa essa condição ao
leitor, sem apresentar a tradução como edição oficial aprovada pela
Igreja.

- Fonte: https://ebible.org/details.php?id=porbrbsl
- Pacote: https://ebible.org/Scriptures/porbrbsl_usfm.zip
- Revisão fixada: 19/08/2026
- SHA-256 do pacote: `52eae6cc562494ac9d68e618e271ff764628dec34017cc2a4f37fd446f3e66bd`
- Arquivo arquivado no repositório: `assets/source/porbrbsl_usfm_2026-08-19.zip`
- Gerador reproduzível: `scripts/generate_bible_text.py`
- Saída gerada: `lib/data/bible_text_generated.dart` (não editar manualmente)

O gerador confere a assinatura SHA-256 e o tamanho do pacote, valida os
81 arquivos USFM da fonte, seleciona exatamente os 73 livros do cânone
do aplicativo, preserva intervalos de versículos e não promove notas
editoriais a texto bíblico. O texto é embarcado no app, sem depender de
internet durante a leitura.

## Tradução bíblica e fontes de comentário

A CNBB publicou uma tradução oficial da Bíblia para referência da Igreja
no Brasil, traduzida dos textos hebraicos, aramaicos e gregos em diálogo
com a Nova Vulgata. Ela é apresentada no aplicativo como edição de
referência para consulta. Como não foi identificada uma licença pública
que permita redistribuir o texto integral da edição, o corpus offline
permanece na BPM, sempre marcada como tradução em revisão.

- Bíblia oficial da CNBB: https://www.edicoescnbb.com.br/biblia-sagrada-traducao-oficial-6-edicao
- Apresentação da tradução oficial pela CNBB:
  https://www.cnbb.org.br/cnbb-lanca-nova-edicao-da-biblia-sagrada/
- Bíblia Portuguesa Mundial / eBible: https://ebible.org/details.php?id=porbrbsl

A seção de comentário dos Evangelhos encaminha à *Catena Aurea*, compilada
por São Tomás de Aquino a partir de mais de oitenta autores patrísticos.
A tradução portuguesa disponível em Santadoutrina está em andamento e em
revisão; sua cobertura é parcial, especialmente nos Evangelhos de Marcos,
Lucas e João. Também são oferecidos links para a Constituição *Dei Verbum*,
do Concílio Vaticano II, e para a exortação *Verbum Domini*, de Bento XVI.

- Catena Aurea: https://santadoutrina.com/catena/
- *Dei Verbum*: https://press.vatican.va/archive/hist_councils/ii_vatican_council/documents/vat-ii_const_19651118_dei-verbum_po.html
- *Verbum Domini*: https://www.vatican.va/content/benedict-xvi/pt/apost_exhortations/documents/hf_ben-xvi_exh_20100930_verbum-domini.html

## Liturgia diária

O painel Hoje consulta referências de leitura por data através da API
comunitária Dancrf (v2). Essa integração serve como índice de referências,
não como substituto do lecionário oficial. O usuário pode abrir diretamente
o serviço *Igreja em Oração*, das Edições CNBB, que disponibiliza leituras,
cores litúrgicas e antífonas conforme os textos litúrgicos oficiais.

- Documentação da API comunitária: https://github.com/Dancrf/liturgia-diaria
- Lecionário oficial CNBB: https://liturgiadiaria.edicoescnbb.com.br/app/user/user/UserView.php

## Como rodar

Pré-requisitos: Python 3 e Flutter SDK (stable) instalados.

```bash
python3 scripts/generate_bible_text.py
flutter pub get
dart run flutter_launcher_icons
flutter analyze
flutter test
flutter run
```
