# Rede Católica

Aplicativo católico para acompanhar o calendário litúrgico, ler a Bíblia, explorar a fé, rezar e conhecer os santos. O aplicativo é desenvolvido em Flutter para Android e Web, com conteúdo e imagens armazenados localmente.

> **Versão 1.23.0** — slides editoriais com composições variadas, pinturas e fotografias de acervos públicos, textos ajustados à tela e destaques tipográficos; intenções cadastradas são recuperadas automaticamente durante o terço; navegação entre as cinco áreas por gesto horizontal; atualização Android obrigatória com verificação no início e tour de novidades por versão.

## Funcionalidades

- **Hoje** — destaque visual do tempo litúrgico, calendário local, jejum e abstinência quando previstos, santo do dia, rotina de oração, continuidade de leitura e acesso à Jornada da fé.
- **Jornada da fé** — três trilhas diárias (Palavra, Oração e Estudo livre), pontos de progresso, níveis, visão semanal e conquistas persistentes. As trilhas registram atividades de leitura, oração e descoberta; os pontos não medem a vida espiritual e não são retirados em dias de pausa.
- **Bíblia** — os 73 livros do cânone católico, incluindo os sete deuterocanônicos, com texto local da Bíblia Portuguesa Mundial (BPM), leitura por livro/capítulo/intervalo, seleção de vários versículos, comentários sob demanda, busca, favoritos, destaques, anotações, ajuste de fonte, modo noturno e sorteio de versículos.
- **Comentários bíblicos** — 245 notas locais de síntese catequética em perícopes selecionadas dos 73 livros do cânone. A cobertura inclui o Antigo Testamento, os deuterocanônicos e o Novo Testamento; algumas notas patrísticas identificam autor, obra e passagem. As sínteses não são apresentadas como citações literais.
- **Estudos e documentos** — cinco estudos temáticos de aprofundamento da fé, organizados por núcleos de assuntos e fontes de referência. A pessoa escolhe livremente o tema e a ordem de leitura; cada tema é apresentado em slides imersivos, com capítulos de aprofundamento, notas referenciadas, citações e perguntas para reflexão. Não existem duração estimada, plano obrigatório, pré-requisitos, notas, avaliações ou critérios de aprovação. A biblioteca de documentos permanece sem reproduções integrais cuja licença não esteja confirmada.
- **Oração** — orações bíblicas e fórmulas tradicionais da Igreja, Angelus dividido em etapas, terço guiado com mistérios automáticos conforme o dia da semana, sequência personalizada de orações, intenções cadastradas na biblioteca reapresentadas automaticamente no terço antes do Pai-Nosso da primeira dezena e acompanhamento visual das contas, exame de consciência e intenções pessoais. Os atalhos para Laudes, Vésperas, Completas e novena foram retirados enquanto não houver textos integrais revisados.
- **Santos** — catálogo local de 35 santos com retratos e oito páginas temáticas navegáveis: biografia, espiritualidade, citações, obras e missão, festa e devoção, legado, passagens bíblicas e fontes. Os 14 dossiês especializados preservam capítulos, obras e citações documentadas; os demais organizam a biografia já cadastrada em capítulos editoriais e exibem as fontes disponíveis. Quando não há citação textual autenticada, o aplicativo sinaliza a ausência em vez de fabricar uma atribuição.
- **Busca global e perfil** — pesquisa no conteúdo local, progresso, estatísticas e favoritos. O Perfil também oferece verificação manual de atualizações no Android.

## Identidade visual

A biblioteca reúne 35 temas distribuídos em cinco estudos, com capítulos de aprofundamento, subtemas, notas contextuais referenciadas, citações e perguntas abertas para reflexão. O leitor transforma esse conteúdo em uma apresentação de slides em tela cheia: capa visual, ideias centrais, capítulos, notas, citações e reflexão. Todos os temas utilizam o mesmo modelo de apresentação, em vez de oferecer slides como uma opção secundária. As páginas não exibem notas técnicas sobre armazenamento, versão ou funcionamento interno do aplicativo. A versão 1.18.0 substituiu o antigo fundo de papel por uma atmosfera arquitetônica noturna. Ornamentos e brilhos são mantidos em segundo plano para preservar o contraste dos retratos, a leitura bíblica e os estudos da fé. A base visual da versão 1.9.0 inclui rosáceas e arabescos vetoriais, molduras douradas, banners fotográficos com perspectiva sutil, superfícies translúcidas, galeria horizontal de santos e carrossel visual dos Evangelhos.


A identidade possui duas atmosferas. No modo escuro, fundo carvão-vinho, superfícies de pedra escura e ouro iluminado; no modo claro, pergaminho aquecido, superfícies marfim, tinta escura e ouro antigo. Em ambos, os ornamentos arquitetônicos, os banners fotográficos e os movimentos cinematográficos permanecem presentes. A ambientação combina vitrais e arabescos discretos, focos de luz animados, partículas douradas, imagens com câmera lenta e painéis de vidro escuro. O motion design aplica entradas escalonadas, feedbacks contidos, transições cinematográficas e navegação horizontal com acompanhamento do gesto entre as cinco áreas principais, sem comprometer a leitura e respeitando a opção de reduzir animações do sistema. O leitor de estudos alterna composições editoriais, imagens de acervos públicos e blocos tipográficos ajustados ao espaço disponível, sem rolagem dentro dos slides. A versão 1.23.0 também introduz atualização Android obrigatória na abertura e um tour visual das novidades após cada release. A versão 1.19.0 acrescenta cenas expansíveis em tela cheia, exploráveis por arraste e zoom, além de um oratório interativo com três objetos funcionais: Bíblia, vela e rosário. Cada objeto abre um painel contextual e encaminha para a experiência correspondente. Cartões têm camadas, sombras amplas e bordas metálicas; pop-ups e campos seguem a mesma linguagem. O movimento é deliberado: microinterações rápidas, componentes fluidos e transições de página com aproximação e deslocamento suaves, mantendo o texto legível e o conteúdo acessível.

O cabeçalho mostra somente a wordmark **Rede Católica**; os botões laterais recolhem durante a rolagem, enquanto a assinatura tipográfica permanece em uma pequena superfície translúcida. A navegação inferior usa uma cápsula de cantos integralmente arredondados e fundo semitransparente. O símbolo gráfico é reservado ao ícone de instalação.

- Símbolo vetorial: `assets/brand/rede-catolica-symbol.svg`
- Wordmark vetorial: `assets/brand/rede-catolica-wordmark.svg`
- Assinatura completa: `assets/brand/rede-catolica-lockup.svg`
- Ícone de instalação: `assets/brand/rede-catolica-app-icon.png`

## Conteúdo e funcionamento offline

O texto bíblico é gerado a partir de um pacote USFM arquivado no repositório. A edição é a Bíblia Portuguesa Mundial (BPM), de domínio público, mas a própria fonte a identifica como tradução em revisão. Ela não é apresentada como tradução oficial aprovada pela Igreja.

Os comentários bíblicos são textos de síntese próprios, relacionados a passagens específicas e acompanhados de referências doutrinais. Não são apresentados como citações literais dos Padres ou dos Papas, nem como reprodução integral da *Catena Aurea*. A biblioteca atual contém 245 notas em perícopes selecionadas dos 73 livros. Isso garante um ponto inicial de comentário para cada livro, mas não equivale a uma cobertura versículo por versículo nem a um comentário integral de toda a Bíblia.

A área de documentos não exibe atualmente nenhum título. Os antigos resumos e excertos foram retirados para cumprir o requisito de texto integral. A presença de um documento no portal do Vaticano não prova, por si só, que uma edição ou tradução possa ser redistribuída dentro do aplicativo.

O progresso da Jornada é armazenado localmente no aparelho, sem conta, sincronização ou chamadas de rede. Cada trilha concede pontos uma vez por dia, sem recompensas por repetição artificial.

**O conteúdo religioso funciona localmente.** A Bíblia, os comentários, o calendário, as orações, os cursos e as imagens são armazenados no próprio aplicativo; não há consultas a serviços externos para preencher leituras, liturgia ou biografias. A permissão Android de Internet é usada exclusivamente pelo atualizador: ao abrir o app, ao retornar a ele ou ao solicitar uma verificação manual, o aplicativo consulta o lançamento oficial no GitHub. O download do APK só começa depois da confirmação do usuário, e o arquivo é validado por SHA-256 antes que o instalador do Android seja aberto. Quando uma referência ou biografia não existe no acervo interno, ela não é substituída por uma consulta externa.

## Limitações atuais

- O calendário calcula a Páscoa, os tempos litúrgicos e as principais datas móveis por ano, incluindo as transferências nacionais do Brasil. O santoral geral e as celebrações próprias de cada diocese ainda exigem conferência no Diretório Litúrgico correspondente.
- A liturgia diária completa, com primeira leitura, salmo, Evangelho e versículo de destaque para todos os dias, ainda não está disponível localmente. O card incompleto foi retirado; não se apresenta uma seleção parcial como Lecionário anual.
- A tradução oficial da CNBB e outras traduções litúrgicas não foram embutidas porque não há licença de redistribuição confirmada para o texto integral.
- O sorteio da Bíblia começa em um versículo aleatório e segue a leitura até o fim do capítulo. A base BPM não contém os subtítulos editoriais das perícopes, portanto o aplicativo não identifica automaticamente o início de cada parábola ou seção.
- Os comentários bíblicos cobrem perícopes selecionadas dos 73 livros, não todos os versículos. A seleção continua em expansão e não substitui comentário exegético completo.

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
