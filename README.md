# Rede Católica

Aplicativo católico para acompanhar o calendário litúrgico, ler a Bíblia, estudar a fé, rezar e conhecer os santos. O aplicativo é desenvolvido em Flutter para Android e Web, com conteúdo e imagens armazenados localmente.

> **Versão 1.4.0** — nova identidade visual, navegação flutuante refinada, comentários bíblicos internos e remoção das consultas externas durante o uso.

## Funcionalidades

- **Hoje** — destaque visual do tempo litúrgico, calendário local, jejum e abstinência quando previstos, santo do dia somente quando existe biografia no catálogo local, referências bíblicas conhecidas e rotina de oração.
- **Bíblia** — os 73 livros do cânone católico, incluindo os sete deuterocanônicos, com texto local da Bíblia Portuguesa Mundial (BPM), leitura por livro/capítulo/intervalo, busca, favoritos, destaques, anotações, ajuste de fonte, modo noturno e sorteio de leituras.
- **Evangelhos** — acesso direto a Mateus, Marcos, Lucas e João; comentários originais integrados para perícopes selecionadas dos quatro Evangelhos, com referências ao Catecismo e ao Magistério. As notas aparecem somente quando correspondem ao capítulo e ao intervalo aberto.
- **Estudo e documentos** — módulos catequéticos, sínteses e trechos selecionados do Catecismo, do Concílio Vaticano II e de documentos pontifícios, todos guardados no aplicativo.
- **Oração** — orações clássicas, terço, novenas, Liturgia das Horas, exame de consciência, guia de confissão e intenções pessoais.
- **Santos** — catálogo local com biografias e datas litúrgicas.
- **Busca global e perfil** — pesquisa no conteúdo local, progresso, estatísticas e favoritos.

## Identidade visual

A identidade combina bordô, ouro antigo, marfim e acentos verdes, azuis e terracota. Títulos serifados, cartões editoriais, imagens locais, cores chapadas e superfícies arredondadas organizam a leitura.

O cabeçalho mostra somente a wordmark **Rede Católica**; os botões laterais recolhem durante a rolagem, enquanto a assinatura tipográfica permanece em uma pequena superfície translúcida. A navegação inferior usa uma cápsula de cantos integralmente arredondados e fundo semitransparente. O símbolo gráfico é reservado ao ícone de instalação.

- Símbolo vetorial: `assets/brand/rede-catolica-symbol.svg`
- Wordmark vetorial: `assets/brand/rede-catolica-wordmark.svg`
- Assinatura completa: `assets/brand/rede-catolica-lockup.svg`
- Ícone de instalação: `assets/brand/rede-catolica-app-icon.png`

## Conteúdo e funcionamento offline

O texto bíblico é gerado a partir de um pacote USFM arquivado no repositório. A edição é a Bíblia Portuguesa Mundial (BPM), de domínio público, mas a própria fonte a identifica como tradução em revisão. Ela não é apresentada como tradução oficial aprovada pela Igreja.

Os comentários bíblicos são textos de síntese próprios, relacionados a passagens específicas e acompanhados de referências doutrinais. Não são apresentados como citações literais dos Padres ou dos Papas, nem como reprodução integral da *Catena Aurea*. A biblioteca atual cobre perícopes selecionadas dos quatro Evangelhos; a cobertura versículo por versículo ainda precisa ser ampliada.

A área de documentos contém sínteses e excertos selecionados. Não se apresenta como texto integral dos documentos quando o conteúdo completo não está incorporado.

**O aplicativo não consulta serviços externos durante o uso.** Não há chamadas HTTP, abertura de páginas externas ou links externos na interface. A permissão Android de Internet foi removida. O conteúdo disponível, o calendário, as orações e as imagens são locais. Quando uma referência ou biografia não existe no acervo interno, ela não é substituída por uma consulta externa.

## Limitações atuais

- O calendário litúrgico local ainda contém regras e dados fixados para 2026; a edição anual de 2027 precisa ser preparada e validada.
- As referências da Missa são apresentadas apenas nos dias em que a base local possui informação conhecida. O Lecionário completo e os textos integrais da liturgia diária ainda não foram incorporados.
- A tradução oficial da CNBB não foi embutida porque não há licença de redistribuição confirmada para o texto integral.
- Os comentários dos Evangelhos cobrem perícopes selecionadas, não todos os versículos.

## Como rodar

Pré-requisitos: Python 3 e Flutter SDK (stable).

```bash
python3 scripts/generate_bible_text.py
flutter pub get
dart run flutter_launcher_icons
dart analyze
flutter test
flutter run
```

O pipeline Android compila e valida o APK, incluindo identidade do pacote e assinatura fixa para permitir atualizações sobre instalações anteriores.
