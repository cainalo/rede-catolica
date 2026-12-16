/// Temas doutrinais e bíblicos da Rede Católica.
/// Cada verbete é uma síntese catequética própria, sustentada por referências
/// bíblicas e pelo Catecismo ou Magistério. As referências são navegáveis.
class TopicBibleReference {
  const TopicBibleReference({
    required this.label,
    required this.bookId,
    required this.chapter,
    required this.startVerse,
    required this.endVerse,
  });

  final String label;
  final String bookId;
  final int chapter;
  final int startVerse;
  final int endVerse;
}

class TopicSection {
  const TopicSection({required this.title, required this.paragraphs});

  final String title;
  final List<String> paragraphs;
}

class StudyTopic {
  const StudyTopic({
    required this.id,
    required this.term,
    required this.summary,
    required this.keywords,
    required this.sections,
    required this.bibleReferences,
    required this.churchReferences,
  });

  final String id;
  final String term;
  final String summary;
  final List<String> keywords;
  final List<TopicSection> sections;
  final List<TopicBibleReference> bibleReferences;
  final List<String> churchReferences;
}

const List<StudyTopic> studyTopics = [
  StudyTopic(
    id: 'alianca',
    term: 'Aliança',
    summary: 'A relação de comunhão que Deus estabelece livremente com a humanidade e leva à plenitude em Jesus Cristo.',
    keywords: ['aliança', 'alianças'],
    sections: [
      TopicSection(title: 'Deus toma a iniciativa', paragraphs: [
        'Na Bíblia, aliança não é apenas um acordo entre partes com poder equivalente. É a iniciativa de Deus que chama, promete, estabelece uma relação e convida o ser humano a responder com fé e fidelidade. A criação já manifesta a bondade de Deus; depois da queda, a história da salvação mostra o Senhor procurando o homem e reabrindo o caminho da comunhão.',
        'A aliança com Noé manifesta a fidelidade de Deus à vida e à criação. Com Abraão, a promessa ganha uma dimensão histórica: dele surgirá um povo e, nele, serão abençoadas todas as nações. A escolha de Israel nunca é um privilégio fechado em si mesmo; carrega uma missão em favor de todos os povos.',
      ]),
      TopicSection(title: 'Sinai, reis e profetas', paragraphs: [
        'No Sinai, Deus liberta Israel da escravidão antes de lhe dar os mandamentos. A Lei, portanto, é resposta à libertação, não o preço para comprá-la. O povo é chamado a viver como propriedade particular de Deus, reino de sacerdotes e nação santa. A infidelidade de Israel não anula a fidelidade divina, mas provoca a pregação dos profetas, que denunciam a idolatria e anunciam uma renovação interior.',
        'A promessa feita à casa de Davi alimenta a esperança de um rei justo. Os profetas falam de uma aliança nova, na qual a Lei será inscrita no coração e o conhecimento de Deus não ficará restrito a uma observância exterior.',
      ]),
      TopicSection(title: 'A nova e eterna aliança em Cristo', paragraphs: [
        'Na Última Ceia, Jesus identifica o cálice com o sangue da nova aliança. Sua entrega na cruz e sua Ressurreição realizam aquilo para o qual as alianças anteriores apontavam. A Eucaristia torna sacramentalmente presente o sacrifício de Cristo e reúne o povo da nova aliança. A Igreja não substitui a fidelidade de Deus a Israel por uma interpretação de desprezo; lê a história bíblica à luz de Cristo, reconhecendo a raiz judaica da fé cristã.',
        'Viver a aliança significa acolher a graça, permanecer em Cristo e deixar que a comunhão com Deus transforme relações, justiça, perdão e caridade. A aliança é dom e também vocação: Deus é fiel e chama seu povo a responder com todo o coração.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Gn 9,8-17', bookId: 'gen', chapter: 9, startVerse: 8, endVerse: 17),
      TopicBibleReference(label: 'Gn 15,1-18', bookId: 'gen', chapter: 15, startVerse: 1, endVerse: 18),
      TopicBibleReference(label: 'Ex 19,3-8', bookId: 'exo', chapter: 19, startVerse: 3, endVerse: 8),
      TopicBibleReference(label: 'Jr 31,31-34', bookId: 'jer', chapter: 31, startVerse: 31, endVerse: 34),
      TopicBibleReference(label: 'Lc 22,14-20', bookId: 'luk', chapter: 22, startVerse: 14, endVerse: 20),
      TopicBibleReference(label: '1Cor 11,23-26', bookId: '1co', chapter: 11, startVerse: 23, endVerse: 26),
    ],
    churchReferences: ['Catecismo da Igreja Católica, 54–64; 781–786; 1612–1617; 1961–1964', 'Dei Verbum, 14–16'],
  ),
  StudyTopic(
    id: 'batismo',
    term: 'Batismo',
    summary: 'O primeiro sacramento da iniciação cristã: novo nascimento em Cristo, perdão dos pecados e incorporação à Igreja.',
    keywords: ['batismo', 'batizar', 'batizado', 'batizada'],
    sections: [
      TopicSection(title: 'Fundamento bíblico', paragraphs: [
        'Jesus ressuscitado envia os discípulos a fazer discípulos de todos os povos, batizando em nome do Pai, do Filho e do Espírito Santo. O batismo cristão não é apenas um símbolo público de uma decisão já concluída: é sacramento instituído por Cristo, no qual Deus age e comunica a vida nova.',
        'No diálogo com Nicodemos, Jesus fala de nascer da água e do Espírito. Paulo descreve o batismo como participação na morte e na Ressurreição de Cristo: o batizado é chamado a viver uma existência nova, já não escravizada ao pecado.',
      ]),
      TopicSection(title: 'O que a Igreja ensina', paragraphs: [
        'Pelo Batismo, os pecados são perdoados, a pessoa renasce como filha de Deus pela graça, torna-se membro de Cristo e é incorporada à Igreja. O caráter batismal é permanente; por isso, o sacramento é recebido uma única vez e não pode ser repetido. A água e a fórmula trinitária são os sinais essenciais do rito.',
        'A Igreja batiza também crianças porque a salvação é dom gratuito e a fé é acolhida numa comunidade que se compromete a educá-las. No caso dos adultos, exige-se preparação catequética, conversão e profissão de fé. Em todos os casos, o Batismo chama a uma vida que deve amadurecer na fé e na caridade.',
      ]),
      TopicSection(title: 'Vida batismal', paragraphs: [
        'Ser batizado é participar do sacerdócio comum dos fiéis, da missão profética e da missão real de Cristo. Isso não elimina as diferenças entre os ministérios na Igreja; estabelece a dignidade fundamental comum a todos os cristãos. A identidade batismal deve aparecer na oração, no perdão, na vida moral, no serviço e no testemunho.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Mt 28,18-20', bookId: 'mat', chapter: 28, startVerse: 18, endVerse: 20),
      TopicBibleReference(label: 'Jo 3,1-8', bookId: 'jhn', chapter: 3, startVerse: 1, endVerse: 8),
      TopicBibleReference(label: 'At 2,37-41', bookId: 'act', chapter: 2, startVerse: 37, endVerse: 41),
      TopicBibleReference(label: 'Rm 6,3-11', bookId: 'rom', chapter: 6, startVerse: 3, endVerse: 11),
      TopicBibleReference(label: 'Gl 3,26-28', bookId: 'gal', chapter: 3, startVerse: 26, endVerse: 28),
    ],
    churchReferences: ['Catecismo da Igreja Católica, 1213–1284', 'Lumen Gentium, 11; 31'],
  ),
  StudyTopic(
    id: 'caridade',
    term: 'Caridade',
    summary: 'A virtude teologal pela qual amamos a Deus sobre todas as coisas e ao próximo por amor de Deus.',
    keywords: ['caridade', 'amor ao próximo', 'amar'],
    sections: [
      TopicSection(title: 'O amor tem sua fonte em Deus', paragraphs: [
        'A caridade cristã não se reduz a simpatia, filantropia ou sentimento espontâneo. É virtude infundida por Deus, pela qual o ser humano participa do próprio amor divino. Seu primeiro movimento é amar a Deus por Ele mesmo; desse amor nasce a disposição de amar o próximo como criatura querida por Deus.',
        'Jesus reúne a Lei e os Profetas no duplo mandamento do amor a Deus e ao próximo. Ele não apresenta dois caminhos concorrentes: o amor ao próximo torna visível a autenticidade do amor a Deus, e o amor a Deus purifica e amplia nosso modo de amar as pessoas.',
      ]),
      TopicSection(title: 'A caridade toma forma concreta', paragraphs: [
        'A parábola do bom samaritano mostra que o próximo não é apenas quem pertence ao nosso círculo. É aquele cuja necessidade encontramos e a quem nos fazemos próximos. As obras de misericórdia corporais e espirituais traduzem esse princípio em gestos concretos: alimentar, acolher, visitar, consolar, ensinar, aconselhar e perdoar.',
        'Paulo afirma que dons extraordinários perdem seu valor quando falta a caridade. Ela não substitui a verdade nem a justiça; impede que sejam usadas sem amor. A correção fraterna, a defesa da dignidade humana e a busca do bem comum também podem ser expressões da caridade quando praticadas com retidão.',
      ]),
      TopicSection(title: 'Caridade e santidade', paragraphs: [
        'A caridade é a forma de todas as virtudes porque ordena a vida inteira para Deus. Não significa aprovar qualquer comportamento ou eliminar a necessidade de conversão; significa desejar verdadeiramente o bem da pessoa, inclusive sua salvação. A santidade cresce quando a fé se torna operante pelo amor.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Dt 6,4-5', bookId: 'deu', chapter: 6, startVerse: 4, endVerse: 5),
      TopicBibleReference(label: 'Mt 22,34-40', bookId: 'mat', chapter: 22, startVerse: 34, endVerse: 40),
      TopicBibleReference(label: 'Lc 10,25-37', bookId: 'luk', chapter: 10, startVerse: 25, endVerse: 37),
      TopicBibleReference(label: '1Cor 13,1-13', bookId: '1co', chapter: 13, startVerse: 1, endVerse: 13),
      TopicBibleReference(label: '1Jo 4,7-21', bookId: '1jn', chapter: 4, startVerse: 7, endVerse: 21),
    ],
    churchReferences: ['Catecismo da Igreja Católica, 1822–1829; 1939–1942; 2447', 'Deus Caritas Est, 1–18'],
  ),
  StudyTopic(
    id: 'criacao',
    term: 'Criação',
    summary: 'A verdade de que tudo o que existe recebe de Deus o ser, é bom e depende continuamente do Criador.',
    keywords: ['criação', 'criador', 'criatura', 'criaturas'],
    sections: [
      TopicSection(title: 'Deus é o Criador', paragraphs: [
        'A fé na criação afirma que o mundo não é Deus nem existe por necessidade própria: tudo recebe o ser de Deus, que cria livremente e por amor. A criação não é uma parte de Deus, e o Criador não se confunde com as criaturas. Essa distinção fundamenta a dignidade do mundo e, ao mesmo tempo, impede sua divinização.',
        'Gênesis proclama que a criação é boa e que o ser humano é criado à imagem e semelhança de Deus. A linguagem do relato é teológica e litúrgica, não um manual de física. A Igreja ensina que a interpretação deve considerar os gêneros literários, o contexto histórico e a unidade da Escritura, sem opor a verdade da fé à investigação legítima da natureza.',
      ]),
      TopicSection(title: 'A dignidade humana e o cuidado da casa comum', paragraphs: [
        'Homem e mulher recebem uma vocação particular: cuidar da criação e cultivá-la de modo responsável. O domínio humano não é licença para exploração destrutiva. A criação é dom confiado à liberdade humana, e o uso dos bens deve respeitar a dignidade das pessoas, especialmente dos pobres, e o bem das gerações futuras.',
        'A providência divina sustenta o universo sem anular a ação das causas criadas. A fé cristã pode, portanto, acolher o estudo científico do mundo, reconhecendo que ciência e teologia tratam de perguntas distintas e podem dialogar sem confusão.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Gn 1,1-31', bookId: 'gen', chapter: 1, startVerse: 1, endVerse: 31),
      TopicBibleReference(label: 'Gn 2,4-25', bookId: 'gen', chapter: 2, startVerse: 4, endVerse: 25),
      TopicBibleReference(label: 'Sl 104,1-35', bookId: 'psa', chapter: 104, startVerse: 1, endVerse: 35),
      TopicBibleReference(label: 'Cl 1,15-20', bookId: 'col', chapter: 1, startVerse: 15, endVerse: 20),
    ],
    churchReferences: ['Catecismo da Igreja Católica, 279–324; 355–373', 'Dei Verbum, 11–13', 'Laudato Si’, 65–75'],
  ),
  StudyTopic(
    id: 'eucaristia',
    term: 'Eucaristia',
    summary: 'O sacramento do Corpo e Sangue de Cristo, memorial sacramental de sua Páscoa e fonte e ápice da vida cristã.',
    keywords: ['eucaristia', 'eucarístico', 'comunhão', 'santíssimo sacramento'],
    sections: [
      TopicSection(title: 'Instituição e promessa', paragraphs: [
        'A Eucaristia está enraizada na Páscoa de Israel e foi instituída por Jesus na Última Ceia. Ao entregar o pão e o cálice, Cristo anuncia que sua vida será oferecida por nós e manda que a Igreja faça isso em sua memória. O memorial bíblico não é simples lembrança mental: na liturgia, a Igreja celebra sacramentalmente o único sacrifício de Cristo.',
        'Em João 6, Jesus se apresenta como pão vivo descido do céu e afirma que sua carne é verdadeira comida e seu sangue verdadeira bebida. A Igreja lê esse discurso em unidade com a instituição da Eucaristia e com a fé apostólica transmitida desde as primeiras comunidades.',
      ]),
      TopicSection(title: 'Presença real e sacrifício', paragraphs: [
        'A Igreja ensina que Cristo está presente verdadeira, real e substancialmente sob as espécies do pão e do vinho. Pela consagração, ocorre a conversão de toda a substância do pão no Corpo de Cristo e de toda a substância do vinho no seu Sangue; a Igreja chama essa mudança de transubstanciação. Permanecem as aparências sensíveis do pão e do vinho.',
        'A Missa torna presente sacramentalmente o sacrifício da cruz, sem repeti-lo. A celebração inclui a proclamação da Palavra, a oração eucarística, a comunhão e o envio. A adoração eucarística prolonga a fé na presença do Senhor e conduz à caridade, não se separando da participação na liturgia.',
      ]),
      TopicSection(title: 'Comunhão e vida eclesial', paragraphs: [
        'Receber a Comunhão exige disposição adequada, fé e preparação espiritual; quem tem consciência de pecado grave deve buscar antes o sacramento da Reconciliação. A Eucaristia une a Cristo e fortalece a unidade da Igreja, mas também compromete o cristão a reconhecer o Corpo de Cristo nos irmãos, sobretudo nos pobres e necessitados.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Mt 26,26-29', bookId: 'mat', chapter: 26, startVerse: 26, endVerse: 29),
      TopicBibleReference(label: 'Jo 6,51-58', bookId: 'jhn', chapter: 6, startVerse: 51, endVerse: 58),
      TopicBibleReference(label: '1Cor 10,16-17', bookId: '1co', chapter: 10, startVerse: 16, endVerse: 17),
      TopicBibleReference(label: '1Cor 11,23-29', bookId: '1co', chapter: 11, startVerse: 23, endVerse: 29),
    ],
    churchReferences: ['Catecismo da Igreja Católica, 1322–1419', 'Sacrosanctum Concilium, 47–48', 'Ecclesia de Eucharistia, 11–20'],
  ),
  StudyTopic(
    id: 'encarnacao',
    term: 'Encarnação',
    summary: 'O mistério pelo qual o Filho eterno de Deus assumiu verdadeira natureza humana em Jesus Cristo.',
    keywords: ['encarnação', 'encarnado', 'verbo', 'palavra feita carne'],
    sections: [
      TopicSection(title: 'O Verbo se fez carne', paragraphs: [
        'A Encarnação não significa que Deus deixou de ser Deus ou que Jesus apenas aparentou ser humano. O Filho eterno assumiu uma natureza humana completa, corpo e alma racional, sem deixar de possuir a natureza divina. Jesus Cristo é uma só Pessoa divina em duas naturezas, verdadeira Deus e verdadeiro homem.',
        'Os Evangelhos apresentam essa realidade de modos complementares: Mateus e Lucas narram a concepção virginal e o nascimento; João proclama que o Verbo se fez carne e habitou entre nós. A Encarnação acontece para a nossa salvação: o Filho entra na história humana para nos reconciliar com o Pai e comunicar a vida divina.',
      ]),
      TopicSection(title: 'Consequências para a fé', paragraphs: [
        'Porque o Filho assumiu a condição humana, a humanidade não é desprezada nem substituída. Cristo santifica as realidades humanas e revela plenamente o homem ao próprio homem. Sua vida concreta, suas relações, seu trabalho, sua compaixão e sua obediência ao Pai pertencem ao mistério da salvação.',
        'A Igreja combateu desde os primeiros séculos interpretações que negavam a divindade ou a humanidade de Cristo. O Concílio de Calcedônia confessou que o mesmo Filho é reconhecido em duas naturezas, sem confusão, mudança, divisão ou separação. Essa linguagem protege o mistério anunciado nas Escrituras.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Mt 1,18-25', bookId: 'mat', chapter: 1, startVerse: 18, endVerse: 25),
      TopicBibleReference(label: 'Lc 1,26-38', bookId: 'luk', chapter: 1, startVerse: 26, endVerse: 38),
      TopicBibleReference(label: 'Jo 1,1-18', bookId: 'jhn', chapter: 1, startVerse: 1, endVerse: 18),
      TopicBibleReference(label: 'Fl 2,5-11', bookId: 'php', chapter: 2, startVerse: 5, endVerse: 11),
    ],
    churchReferences: ['Catecismo da Igreja Católica, 456–483', 'Dei Verbum, 2', 'Gaudium et Spes, 22'],
  ),
  StudyTopic(
    id: 'esperanca',
    term: 'Esperança',
    summary: 'A virtude teologal pela qual desejamos e esperamos de Deus a vida eterna e as graças necessárias para alcançá-la.',
    keywords: ['esperança', 'esperar', 'vida eterna'],
    sections: [
      TopicSection(title: 'A promessa que sustenta o caminho', paragraphs: [
        'A esperança cristã não é otimismo psicológico nem previsão de que tudo dará certo segundo nossos planos. É confiança em Deus, que prometeu a vida eterna e permanece fiel. Seu fundamento é a Ressurreição de Jesus: porque Cristo venceu a morte, o futuro não está fechado no fracasso, no pecado ou no túmulo.',
        'A esperança permite atravessar o sofrimento sem chamar o mal de bem. Ela sustenta a perseverança, a oração e o trabalho pela justiça. O cristão não foge das responsabilidades do mundo; age nele sabendo que o Reino de Deus já começou em Cristo e ainda aguarda sua consumação.',
      ]),
      TopicSection(title: 'Esperança, paciência e vida eterna', paragraphs: [
        'A virtude da esperança protege do desânimo e da presunção. Não presume que a salvação possa ser conquistada pelas próprias forças, nem conclui que a misericórdia de Deus torna desnecessária a conversão. Esperar é permanecer aberto à graça e caminhar com fidelidade.',
        'A esperança também se expressa na oração pelos mortos e na fé na ressurreição da carne. A vida eterna não é mera sobrevivência da alma: é comunhão plena com Deus, que inclui a redenção da pessoa inteira.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Rm 5,1-5', bookId: 'rom', chapter: 5, startVerse: 1, endVerse: 5),
      TopicBibleReference(label: 'Rm 8,18-25', bookId: 'rom', chapter: 8, startVerse: 18, endVerse: 25),
      TopicBibleReference(label: '1Pd 1,3-9', bookId: '1pe', chapter: 1, startVerse: 3, endVerse: 9),
      TopicBibleReference(label: 'Ap 21,1-7', bookId: 'rev', chapter: 21, startVerse: 1, endVerse: 7),
    ],
    churchReferences: ['Catecismo da Igreja Católica, 1817–1821; 988–1019', 'Spe Salvi, 1–12'],
  ),
  StudyTopic(
    id: 'fe',
    term: 'Fé',
    summary: 'A resposta livre e sobrenatural do ser humano a Deus que se revela: confiar nele e acolher como verdade o que comunica.',
    keywords: ['fé', 'crer', 'crença', 'fiel'],
    sections: [
      TopicSection(title: 'Deus chama e o ser humano responde', paragraphs: [
        'A fé começa pela iniciativa de Deus, que se revela e oferece sua amizade. O ser humano responde livremente, entregando-se a Deus e acolhendo a verdade que Ele comunica. Por isso, a fé envolve a inteligência e a vontade: não é sentimento passageiro, nem aceitação cega de uma opinião sem fundamento.',
        'A fé é dom da graça e, ao mesmo tempo, ato verdadeiramente humano. A pessoa não é forçada a crer; é movida por Deus e pode responder com liberdade. A fé cristã tem como centro Jesus Cristo, mediador e plenitude da Revelação.',
      ]),
      TopicSection(title: 'Fé recebida e professada na Igreja', paragraphs: [
        'Ninguém inventa sozinho o conteúdo da fé. O cristão recebe o testemunho apostólico, transmitido na Escritura e na Tradição, e professa a fé na comunhão da Igreja. O Credo resume os principais artigos dessa fé e acompanha a vida litúrgica e catequética.',
        'A fé busca compreender: estudar, perguntar e aprofundar não são atitudes contrárias à confiança em Deus. A razão pode reconhecer sinais de credibilidade e servir a uma compreensão mais profunda do mistério, sem pretender esgotá-lo.',
      ]),
      TopicSection(title: 'A fé age pela caridade', paragraphs: [
        'A fé viva transforma a existência. As obras não compram a graça, mas a fé que acolheu a graça produz frutos de caridade. Uma profissão de fé sem conversão concreta contradiz o próprio chamado de Cristo. A perseverança inclui oração, sacramentos, formação e vida comunitária.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Gn 15,1-6', bookId: 'gen', chapter: 15, startVerse: 1, endVerse: 6),
      TopicBibleReference(label: 'Mc 9,14-29', bookId: 'mrk', chapter: 9, startVerse: 14, endVerse: 29),
      TopicBibleReference(label: 'Jo 20,24-31', bookId: 'jhn', chapter: 20, startVerse: 24, endVerse: 31),
      TopicBibleReference(label: 'Rm 10,8-17', bookId: 'rom', chapter: 10, startVerse: 8, endVerse: 17),
      TopicBibleReference(label: 'Hb 11,1-6', bookId: 'heb', chapter: 11, startVerse: 1, endVerse: 6),
    ],
    churchReferences: ['Catecismo da Igreja Católica, 142–165; 1814–1816', 'Dei Verbum, 5', 'Fides et Ratio, 13'],
  ),
  StudyTopic(
    id: 'graca',
    term: 'Graça',
    summary: 'O dom gratuito pelo qual Deus nos torna participantes de sua vida e nos capacita a responder ao seu chamado.',
    keywords: ['graça', 'graças', 'gracioso'],
    sections: [
      TopicSection(title: 'Dom gratuito', paragraphs: [
        'A graça é favor, auxílio e participação gratuita na vida de Deus. Não é uma energia impessoal nem uma recompensa que Deus paga por desempenho. A iniciativa da salvação pertence a Deus, que nos ama primeiro e torna possível nossa resposta.',
        'A graça santificante é um dom habitual que aperfeiçoa a pessoa para viver com Deus e agir por amor. As graças atuais são intervenções e auxílios de Deus que iluminam a inteligência e fortalecem a vontade em situações concretas. A graça não destrói a liberdade; cura-a e eleva-a.',
      ]),
      TopicSection(title: 'Graça e liberdade', paragraphs: [
        'A salvação é sempre dom, mas o dom pede acolhida. A liberdade humana, ferida pelo pecado, pode cooperar com a ação divina. Isso não significa que a pessoa seja autora da própria salvação: até a capacidade de responder é sustentada pela graça.',
        'As boas obras são fruto da graça e têm valor porque Deus quis associar a criatura à sua obra. O mérito cristão não coloca Deus em dívida conosco; é possível porque Ele, em sua bondade, permite que os frutos de sua graça sejam também atos verdadeiramente nossos.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Jo 1,14-17', bookId: 'jhn', chapter: 1, startVerse: 14, endVerse: 17),
      TopicBibleReference(label: 'Rm 3,21-26', bookId: 'rom', chapter: 3, startVerse: 21, endVerse: 26),
      TopicBibleReference(label: 'Ef 2,1-10', bookId: 'eph', chapter: 2, startVerse: 1, endVerse: 10),
      TopicBibleReference(label: '2Cor 12,7-10', bookId: '2co', chapter: 12, startVerse: 7, endVerse: 10),
    ],
    churchReferences: ['Catecismo da Igreja Católica, 1996–2005; 2006–2011', 'Dei Verbum, 2'],
  ),
  StudyTopic(
    id: 'igreja',
    term: 'Igreja',
    summary: 'O povo reunido pelo Pai, constituído Corpo de Cristo e templo do Espírito Santo, enviado em missão.',
    keywords: ['igreja', 'igrejas', 'povo de deus', 'corpo de cristo'],
    sections: [
      TopicSection(title: 'Origem e mistério', paragraphs: [
        'A Igreja não nasce de uma associação espontânea de pessoas que admiram Jesus. Ela está no desígnio do Pai, é fundada por Cristo e manifestada pelo Espírito Santo. Jesus anuncia o Reino, reúne discípulos, escolhe os Doze e confia a Pedro uma missão particular de serviço e unidade.',
        'Em Pentecostes, o Espírito capacita os apóstolos a testemunhar a Ressurreição. A comunidade persevera no ensinamento apostólico, na comunhão, na fração do pão e nas orações. A Igreja é, ao mesmo tempo, realidade visível e mistério de comunhão com Deus.',
      ]),
      TopicSection(title: 'Una, santa, católica e apostólica', paragraphs: [
        'A Igreja é una porque tem um só Senhor, uma só fé, um só Batismo e vive da unidade do Espírito. É santa porque Cristo a santifica e lhe comunica os meios de santidade, embora seus membros ainda precisem de conversão. É católica porque recebe a plenitude dos meios de salvação e é enviada a todos os povos. É apostólica porque está fundada no testemunho dos apóstolos e continua sua missão.',
        'A Igreja possui uma estrutura hierárquica instituída para servir à comunhão e à missão. Pastores e fiéis compartilham a dignidade batismal, mas exercem responsabilidades diferentes. A diversidade de carismas e vocações não destrói a unidade; deve servir à edificação do único Corpo.',
      ]),
      TopicSection(title: 'Missão e história', paragraphs: [
        'A missão da Igreja é evangelizar, santificar e servir. Ao longo da história, ela gerou obras de educação, cuidado dos enfermos, missão e cultura, mas seus membros também cometeram pecados e causaram feridas que exigem reconhecimento, purificação e reforma. A visão católica da história não precisa esconder falhas para reconhecer a ação da graça.',
        'A Igreja peregrina caminha na história, sustentada pela promessa de Cristo, e aguarda a consumação do Reino. Por isso, não se identifica simplesmente com qualquer regime, povo ou cultura, embora esteja presente em todos e dialogue com eles.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Mt 16,13-20', bookId: 'mat', chapter: 16, startVerse: 13, endVerse: 20),
      TopicBibleReference(label: 'Mt 28,16-20', bookId: 'mat', chapter: 28, startVerse: 16, endVerse: 20),
      TopicBibleReference(label: 'At 2,42-47', bookId: 'act', chapter: 2, startVerse: 42, endVerse: 47),
      TopicBibleReference(label: '1Cor 12,12-27', bookId: '1co', chapter: 12, startVerse: 12, endVerse: 27),
      TopicBibleReference(label: 'Ef 4,1-16', bookId: 'eph', chapter: 4, startVerse: 1, endVerse: 16),
    ],
    churchReferences: ['Catecismo da Igreja Católica, 748–870', 'Lumen Gentium, 1–8; 18–29', 'Ad Gentes, 2–6'],
  ),
  StudyTopic(
    id: 'misericordia',
    term: 'Misericórdia',
    summary: 'O amor de Deus que se inclina sobre a miséria humana, perdoa, cura e chama à conversão.',
    keywords: ['misericórdia', 'misericordioso', 'perdão'],
    sections: [
      TopicSection(title: 'O rosto misericordioso do Pai', paragraphs: [
        'A misericórdia não é indiferença diante do mal. É o amor de Deus que vê a miséria humana e age para libertar, curar e restaurar a comunhão. Na parábola do pai misericordioso, o Pai acolhe o filho que retorna, mas o reencontro também revela a necessidade de reconhecer o próprio pecado e levantar-se.',
        'Em Jesus, a misericórdia torna-se visível nos encontros com pecadores, enfermos e excluídos. Ele oferece perdão e dignidade, mas também chama à conversão: “vai e não peques mais” é parte da lógica evangélica da misericórdia.',
      ]),
      TopicSection(title: 'Perdão e justiça', paragraphs: [
        'Perdoar não significa declarar que a injustiça nunca aconteceu nem dispensar a reparação possível. A reconciliação exige verdade, arrependimento e, quando possível, restituição. A misericórdia cristã não protege abusos nem obriga vítimas a permanecer em situações de perigo; ela procura a conversão do pecador e a proteção de quem sofreu.',
        'As obras de misericórdia corporais e espirituais educam a Igreja para reconhecer Cristo nos necessitados. A misericórdia recebida de Deus deve tornar-se misericórdia praticada, especialmente com os vulneráveis.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Ex 34,5-7', bookId: 'exo', chapter: 34, startVerse: 5, endVerse: 7),
      TopicBibleReference(label: 'Sl 51,1-19', bookId: 'psa', chapter: 51, startVerse: 1, endVerse: 19),
      TopicBibleReference(label: 'Lc 15,11-32', bookId: 'luk', chapter: 15, startVerse: 11, endVerse: 32),
      TopicBibleReference(label: 'Jo 8,1-11', bookId: 'jhn', chapter: 8, startVerse: 1, endVerse: 11),
    ],
    churchReferences: ['Catecismo da Igreja Católica, 1422–1498; 2447', 'Misericordiae Vultus, 1–25'],
  ),
  StudyTopic(
    id: 'oracao',
    term: 'Oração',
    summary: 'A relação viva e pessoal com Deus: diálogo de aliança, escuta da Palavra, louvor, súplica e contemplação.',
    keywords: ['oração', 'orar', 'rezar', 'prece'],
    sections: [
      TopicSection(title: 'Deus chama ao diálogo', paragraphs: [
        'A oração cristã nasce porque Deus toma a iniciativa e chama o ser humano à comunhão. A resposta pode ser louvor, ação de graças, súplica, intercessão, pedido de perdão ou silêncio contemplativo. A oração não serve para informar Deus sobre o que Ele ignora, mas para abrir o coração à sua vontade e à sua presença.',
        'Jesus ensina os discípulos a rezar e entrega o Pai-Nosso como síntese do Evangelho. Ele próprio se retira para orar, agradece ao Pai, intercede e permanece fiel em meio à Paixão. A oração cristã participa da oração filial de Jesus no Espírito Santo.',
      ]),
      TopicSection(title: 'Formas e fontes da oração', paragraphs: [
        'A Igreja distingue oração vocal, meditação e contemplação, sem separá-las. A oração vocal envolve o corpo e a comunidade; a meditação busca compreender e acolher a Palavra; a contemplação é olhar de fé e amor para Deus. A liturgia é a fonte e o ápice da vida de oração da Igreja.',
        'A Sagrada Escritura, especialmente os Salmos, é alimento privilegiado da oração. A tradição cristã também conserva orações litúrgicas e devocionais, como o Rosário e o Angelus, que conduzem à contemplação dos mistérios de Cristo.',
      ]),
      TopicSection(title: 'Dificuldades e perseverança', paragraphs: [
        'Distração, aridez, cansaço e aparente silêncio de Deus fazem parte da experiência de oração. Não são prova automática de ausência de fé. O cristão é chamado a perseverar com humildade, a examinar o próprio coração e a buscar acompanhamento espiritual quando necessário.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Mt 6,5-15', bookId: 'mat', chapter: 6, startVerse: 5, endVerse: 15),
      TopicBibleReference(label: 'Lc 11,1-13', bookId: 'luk', chapter: 11, startVerse: 1, endVerse: 13),
      TopicBibleReference(label: 'Sl 63,1-9', bookId: 'psa', chapter: 63, startVerse: 1, endVerse: 9),
      TopicBibleReference(label: '1Ts 5,16-18', bookId: '1th', chapter: 5, startVerse: 16, endVerse: 18),
    ],
    churchReferences: ['Catecismo da Igreja Católica, 2558–2865', 'Sacrosanctum Concilium, 10; 83–101'],
  ),
  StudyTopic(
    id: 'pecado',
    term: 'Pecado',
    summary: 'Uma ruptura livre da relação com Deus, com o próximo e com a própria dignidade, que exige conversão e graça.',
    keywords: ['pecado', 'pecados', 'pecador', 'pecadora'],
    sections: [
      TopicSection(title: 'A realidade do pecado', paragraphs: [
        'A Bíblia apresenta o pecado como desobediência, ruptura de aliança e recusa da confiança em Deus. Não é apenas erro social ou fragilidade psicológica: é um ato pelo qual a liberdade humana se afasta do bem. O pecado fere a relação com Deus, prejudica a pessoa e atinge a comunhão humana.',
        'O pecado original designa a condição ferida em que todos nascem, não uma culpa pessoal cometida por cada criança. A doutrina católica ensina que essa condição é transmitida por propagação e é remida pelo Batismo; permanecem, porém, inclinações ao mal e a necessidade de combate espiritual.',
      ]),
      TopicSection(title: 'Pecado mortal e venial', paragraphs: [
        'A Igreja distingue pecado mortal e venial. Para que haja pecado mortal, é necessária matéria grave, pleno conhecimento e consentimento deliberado. O pecado venial enfraquece a caridade, mas não rompe totalmente a aliança com Deus. O discernimento não deve ser superficial: exige formação da consciência e consideração das circunstâncias.',
        'Reconhecer o pecado não é cultivar culpa sem saída. O Evangelho anuncia que Cristo veio salvar e reconciliar. A conversão inclui arrependimento, mudança concreta, reparação possível e confiança na misericórdia de Deus.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Gn 3,1-24', bookId: 'gen', chapter: 3, startVerse: 1, endVerse: 24),
      TopicBibleReference(label: 'Sl 51,1-19', bookId: 'psa', chapter: 51, startVerse: 1, endVerse: 19),
      TopicBibleReference(label: 'Rm 5,12-21', bookId: 'rom', chapter: 5, startVerse: 12, endVerse: 21),
      TopicBibleReference(label: '1Jo 1,5-10', bookId: '1jn', chapter: 1, startVerse: 5, endVerse: 10),
    ],
    churchReferences: ['Catecismo da Igreja Católica, 385–421; 1846–1876', 'Reconciliatio et Paenitentia, 13–18'],
  ),
  StudyTopic(
    id: 'ressurreicao',
    term: 'Ressurreição',
    summary: 'A vitória real de Jesus sobre a morte e a promessa da ressurreição dos mortos no fim dos tempos.',
    keywords: ['ressurreição', 'ressuscitar', 'ressuscitado', 'ressuscitou'],
    sections: [
      TopicSection(title: 'A Ressurreição de Cristo', paragraphs: [
        'A Ressurreição não é apenas a sobrevivência da mensagem de Jesus na memória dos discípulos, nem uma metáfora para a renovação interior. O Novo Testamento anuncia que o Crucificado foi ressuscitado por Deus e apareceu aos seus. O corpo de Jesus é o mesmo que foi crucificado, mas entra numa condição gloriosa, não mais sujeito à morte.',
        'A fé pascal nasce do encontro com o Ressuscitado e do testemunho apostólico. O túmulo vazio, as aparições e a transformação dos discípulos são apresentados nos Evangelhos e nas cartas como sinais convergentes. A Ressurreição é o centro da pregação cristã e a confirmação da identidade e da missão de Jesus.',
      ]),
      TopicSection(title: 'Nossa esperança', paragraphs: [
        'Cristo é as primícias dos que morreram. A Ressurreição inaugura o futuro prometido à humanidade: a morte não terá a última palavra. A esperança cristã inclui a ressurreição do corpo, porque Deus salva a pessoa inteira, e não apenas uma dimensão espiritual desligada da criação.',
        'A vida ressuscitada permanece mistério que ultrapassa as imagens humanas. A Igreja confessa a ressurreição da carne e a vida eterna, aguardando a vinda gloriosa de Cristo e a renovação de todas as coisas.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Mt 28,1-10', bookId: 'mat', chapter: 28, startVerse: 1, endVerse: 10),
      TopicBibleReference(label: 'Lc 24,1-12', bookId: 'luk', chapter: 24, startVerse: 1, endVerse: 12),
      TopicBibleReference(label: 'Jo 20,1-29', bookId: 'jhn', chapter: 20, startVerse: 1, endVerse: 29),
      TopicBibleReference(label: '1Cor 15,12-28', bookId: '1co', chapter: 15, startVerse: 12, endVerse: 28),
    ],
    churchReferences: ['Catecismo da Igreja Católica, 638–658; 988–1019', 'Lumen Gentium, 48'],
  ),
  StudyTopic(
    id: 'salvacao',
    term: 'Salvação',
    summary: 'A libertação do pecado e da morte e a comunhão com Deus, oferecidas gratuitamente em Jesus Cristo.',
    keywords: ['salvação', 'salvar', 'salvador', 'redenção', 'redentor'],
    sections: [
      TopicSection(title: 'A iniciativa de Deus', paragraphs: [
        'A salvação é obra de Deus: o Pai envia o Filho, que se entrega por nós, e o Espírito comunica os frutos da Páscoa. O ser humano não consegue libertar-se do pecado e da morte apenas por esforço moral. A graça precede, acompanha e sustenta a resposta de fé.',
        'A história de Israel prepara a compreensão cristã da salvação: Deus liberta, estabelece aliança, perdoa e promete um Salvador. Em Jesus, essas promessas chegam à plenitude. Sua cruz não é derrota acidental, mas entrega livre por amor; sua Ressurreição vence o poder da morte.',
      ]),
      TopicSection(title: 'Justificação e vida nova', paragraphs: [
        'A justificação é a passagem do estado de pecado para a vida da graça em Cristo. Inclui perdão e renovação interior: Deus não apenas declara alguém exteriormente justo, mas o torna participante de sua vida. A fé acolhe o dom, e a caridade manifesta a transformação recebida.',
        'A salvação é oferecida a todos, mas não anula a liberdade humana. A pessoa é chamada a cooperar com a graça, viver os mandamentos, receber os sacramentos e perseverar na fé. A Igreja proclama que Deus deseja a salvação de todos e que Cristo é o único Mediador e Salvador.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Jo 3,16-21', bookId: 'jhn', chapter: 3, startVerse: 16, endVerse: 21),
      TopicBibleReference(label: 'At 4,8-12', bookId: 'act', chapter: 4, startVerse: 8, endVerse: 12),
      TopicBibleReference(label: 'Rm 3,21-26', bookId: 'rom', chapter: 3, startVerse: 21, endVerse: 26),
      TopicBibleReference(label: 'Ef 2,1-10', bookId: 'eph', chapter: 2, startVerse: 1, endVerse: 10),
      TopicBibleReference(label: '1Tm 2,1-6', bookId: '1ti', chapter: 2, startVerse: 1, endVerse: 6),
    ],
    churchReferences: ['Catecismo da Igreja Católica, 599–618; 1987–2029', 'Lumen Gentium, 14–16'],
  ),
  StudyTopic(
    id: 'santissima-trindade',
    term: 'Santíssima Trindade',
    summary: 'O mistério central da fé cristã: um só Deus em três Pessoas realmente distintas, Pai, Filho e Espírito Santo.',
    keywords: ['trindade', 'santíssima trindade', 'pai filho e espírito santo'],
    sections: [
      TopicSection(title: 'Um só Deus, três Pessoas', paragraphs: [
        'A fé cristã não professa três deuses nem três partes de Deus. Existe um só Deus, cuja única natureza divina subsiste eternamente em três Pessoas: Pai, Filho e Espírito Santo. As Pessoas são realmente distintas pelas relações de origem, mas possuem a mesma divindade, glória e majestade.',
        'A Trindade é mistério revelado por Deus. O Antigo Testamento prepara a revelação, enquanto o Novo Testamento manifesta a relação do Pai com o Filho e a missão do Espírito. No Batismo de Jesus, na promessa do Paráclito e na fórmula batismal de Mateus, a fé trinitária aparece de modo progressivo e explícito.',
      ]),
      TopicSection(title: 'A Trindade na vida cristã', paragraphs: [
        'A vida cristã começa no nome do Pai, do Filho e do Espírito Santo. A oração, a liturgia e os sacramentos são trinitários: dirigimo-nos ao Pai, por Cristo, no Espírito Santo. A criação, a redenção e a santificação são obras inseparáveis do único Deus, embora a tradição atribua certas missões de modo apropriado a cada Pessoa.',
        'A Trindade não é um problema matemático a resolver, mas a verdade de que Deus é comunhão de amor. Essa fé ilumina a dignidade humana, a vocação à comunhão e a missão da Igreja.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Mt 3,13-17', bookId: 'mat', chapter: 3, startVerse: 13, endVerse: 17),
      TopicBibleReference(label: 'Mt 28,18-20', bookId: 'mat', chapter: 28, startVerse: 18, endVerse: 20),
      TopicBibleReference(label: 'Jo 14,15-26', bookId: 'jhn', chapter: 14, startVerse: 15, endVerse: 26),
      TopicBibleReference(label: '2Cor 13,13', bookId: '2co', chapter: 13, startVerse: 13, endVerse: 13),
    ],
    churchReferences: ['Catecismo da Igreja Católica, 232–267', 'Concílio de Niceia (325); Concílio de Constantinopla I (381)'],
  ),
  StudyTopic(
    id: 'espirito-santo',
    term: 'Espírito Santo',
    summary: 'A terceira Pessoa da Santíssima Trindade, Senhor e vivificador, que santifica a Igreja e conduz os fiéis a Cristo.',
    keywords: ['espírito santo', 'espírito', 'paráclito', 'consolador'],
    sections: [
      TopicSection(title: 'Pessoa divina e dom', paragraphs: [
        'O Espírito Santo não é uma força impessoal nem apenas um símbolo da ação de Deus. É Pessoa divina, consubstancial ao Pai e ao Filho, que procede eternamente do Pai e do Filho segundo a fé católica. Ele é enviado à Igreja e aos corações dos fiéis para fazer presente a vida de Cristo.',
        'Jesus promete o Paráclito, que ensinará e recordará suas palavras, dará testemunho dele e conduzirá os discípulos à verdade. No Pentecostes, o Espírito desce sobre a comunidade reunida e a torna capaz de anunciar o Evangelho a todos os povos.',
      ]),
      TopicSection(title: 'Dons, frutos e missão', paragraphs: [
        'O Espírito distribui carismas para o bem comum, concede dons que aperfeiçoam a vida cristã e produz frutos como caridade, alegria, paz, paciência e domínio de si. Os carismas devem ser discernidos e vividos em comunhão com a Igreja; nenhum dom particular autoriza desprezar a unidade e o serviço.',
        'O Espírito age na liturgia, nos sacramentos, na leitura da Escritura e na vida de oração. Sua missão é glorificar Cristo e configurar os fiéis a Ele, conduzindo a Igreja à santidade e ao testemunho.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Jo 14,15-27', bookId: 'jhn', chapter: 14, startVerse: 15, endVerse: 27),
      TopicBibleReference(label: 'Jo 16,5-15', bookId: 'jhn', chapter: 16, startVerse: 5, endVerse: 15),
      TopicBibleReference(label: 'At 2,1-13', bookId: 'act', chapter: 2, startVerse: 1, endVerse: 13),
      TopicBibleReference(label: '1Cor 12,4-13', bookId: '1co', chapter: 12, startVerse: 4, endVerse: 13),
      TopicBibleReference(label: 'Gl 5,16-25', bookId: 'gal', chapter: 5, startVerse: 16, endVerse: 25),
    ],
    churchReferences: ['Catecismo da Igreja Católica, 683–747; 1830–1832', 'Lumen Gentium, 4; 12'],
  ),
  StudyTopic(
    id: 'revelacao',
    term: 'Revelação',
    summary: 'A autocomunicação de Deus na história, que alcança sua plenitude em Jesus Cristo e é transmitida na Escritura e na Tradição.',
    keywords: ['revelação', 'revelar', 'palavra de deus'],
    sections: [
      TopicSection(title: 'Deus se dá a conhecer', paragraphs: [
        'A Revelação não é apenas informação religiosa sobre Deus. É o próprio Deus que, por amor, se comunica e convida à comunhão. Ele se revela por palavras e acontecimentos ligados entre si, conduzindo progressivamente a humanidade ao conhecimento de seu desígnio de salvação.',
        'Jesus Cristo é o mediador e a plenitude da Revelação. Depois dele, não se espera uma nova revelação pública que complete o Evangelho. A Igreja aprofunda ao longo do tempo a compreensão do único depósito da fé, sem acrescentar outro fundamento àquilo que recebeu dos apóstolos.',
      ]),
      TopicSection(title: 'Escritura, Tradição e Magistério', paragraphs: [
        'A Palavra de Deus foi transmitida na Sagrada Escritura e na Sagrada Tradição, que brotam da mesma fonte divina e tendem ao mesmo fim. O Magistério não está acima da Palavra, mas a serve, guardando-a e interpretando-a autenticamente em nome de Cristo.',
        'A interpretação católica da Bíblia considera o que os autores humanos quiseram afirmar, os gêneros literários, o contexto histórico e cultural, a unidade de toda a Escritura, a Tradição viva da Igreja e a analogia da fé. Isso evita tanto o fundamentalismo quanto leituras que separam o texto da fé da Igreja.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Hb 1,1-4', bookId: 'heb', chapter: 1, startVerse: 1, endVerse: 4),
      TopicBibleReference(label: 'Jo 1,1-18', bookId: 'jhn', chapter: 1, startVerse: 1, endVerse: 18),
      TopicBibleReference(label: 'Jo 14,6-11', bookId: 'jhn', chapter: 14, startVerse: 6, endVerse: 11),
      TopicBibleReference(label: '2Tm 3,14-17', bookId: '2ti', chapter: 3, startVerse: 14, endVerse: 17),
    ],
    churchReferences: ['Dei Verbum, 2–13', 'Catecismo da Igreja Católica, 50–141'],
  ),

  StudyTopic(
    id: 'justificacao',
    term: 'Justificação',
    summary: 'A ação gratuita de Deus que perdoa o pecado e renova interiormente o ser humano em Cristo.',
    keywords: ['justificação', 'justificar', 'justificado', 'justificada'],
    sections: [
      TopicSection(title: 'Iniciativa da graça', paragraphs: [
        'A justificação é obra da graça de Deus. Não é simples declaração exterior que deixe a pessoa no mesmo estado, nem conquista humana obtida por esforço moral. Em Cristo, Deus perdoa os pecados e comunica uma vida nova, reconciliando o ser humano consigo.',
        'Paulo ensina que ninguém pode gloriar-se diante de Deus como se tivesse comprado a salvação. A fé acolhe a promessa e une a pessoa a Cristo. A graça precede a resposta humana, sustenta-a e torna possível a conversão.',
      ]),
      TopicSection(title: 'Fé, obras e transformação', paragraphs: [
        'A Igreja afirma a prioridade absoluta da graça e também a cooperação livre que a graça suscita. As boas obras não são pagamento pela salvação, mas frutos da fé viva e da caridade. Paulo combate a confiança na observância da Lei como título de mérito; Tiago combate uma profissão de fé sem obras de misericórdia. Os dois testemunhos convergem na necessidade de uma fé que transforma a vida.',
        'A justificação inicia uma existência nova, mas a pessoa continua chamada a crescer na santidade e a perseverar. A graça recebida nos sacramentos, especialmente no Batismo e na Reconciliação, restaura a comunhão e fortalece a resposta cristã.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Rm 3,21-31', bookId: 'rom', chapter: 3, startVerse: 21, endVerse: 31),
      TopicBibleReference(label: 'Rm 5,1-11', bookId: 'rom', chapter: 5, startVerse: 1, endVerse: 11),
      TopicBibleReference(label: 'Gl 2,15-21', bookId: 'gal', chapter: 2, startVerse: 15, endVerse: 21),
      TopicBibleReference(label: 'Tg 2,14-26', bookId: 'jas', chapter: 2, startVerse: 14, endVerse: 26),
    ],
    churchReferences: ['Catecismo da Igreja Católica, 1987–2029', 'Concílio de Trento, Decreto sobre a Justificação (1547)'],
  ),
  StudyTopic(
    id: 'liturgia',
    term: 'Liturgia',
    summary: 'A celebração do mistério pascal de Cristo, na qual a Igreja participa de sua obra sacerdotal e é santificada.',
    keywords: ['liturgia', 'litúrgico', 'litúrgica', 'celebração'],
    sections: [
      TopicSection(title: 'A obra de Cristo na celebração', paragraphs: [
        'A liturgia é obra de Cristo sacerdote e de seu Corpo, que é a Igreja. Não é apenas reunião, lembrança ou expressão cultural: é ação sagrada na qual o Senhor associa a comunidade à sua Páscoa e comunica a graça. A celebração torna presente sacramentalmente o mistério de Cristo, sobretudo na Eucaristia.',
        'A liturgia possui sinais, palavras, gestos, tempos e espaços. Esses elementos não são decoração dispensável; expressam e realizam, segundo a natureza sacramental, a ação de Deus e a resposta da Igreja. A Palavra proclamada, a oração e os sacramentos formam uma unidade.',
      ]),
      TopicSection(title: 'Participação e vida espiritual', paragraphs: [
        'A participação ativa dos fiéis não significa que todos devam exercer todas as funções, mas que cada pessoa participe com fé, atenção, oração e consciência do próprio lugar na assembleia. A liturgia é fonte e ápice da vida da Igreja, mas não esgota toda a sua atividade: conduz à missão e à caridade.',
        'O ano litúrgico permite percorrer os mistérios de Cristo e santifica o tempo. A Liturgia das Horas une a Igreja à oração de Cristo e santifica as diversas horas do dia por meio dos Salmos, leituras e intercessões.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Lc 22,14-20', bookId: 'luk', chapter: 22, startVerse: 14, endVerse: 20),
      TopicBibleReference(label: 'At 2,42-47', bookId: 'act', chapter: 2, startVerse: 42, endVerse: 47),
      TopicBibleReference(label: '1Cor 11,23-29', bookId: '1co', chapter: 11, startVerse: 23, endVerse: 29),
      TopicBibleReference(label: 'Cl 3,16-17', bookId: 'col', chapter: 3, startVerse: 16, endVerse: 17),
    ],
    churchReferences: ['Sacrosanctum Concilium, 5–14; 47–48; 83–101', 'Catecismo da Igreja Católica, 1066–1209'],
  ),
  StudyTopic(
    id: 'mandamentos',
    term: 'Mandamentos',
    summary: 'Os ensinamentos de Deus que orientam a liberdade para amar a Ele e ao próximo e conduzem à vida.',
    keywords: ['mandamento', 'mandamentos', 'decálogo', 'dez mandamentos', 'lei de deus'],
    sections: [
      TopicSection(title: 'A Lei como caminho de liberdade', paragraphs: [
        'Os mandamentos são dados a Israel depois da libertação do Egito. Deus liberta primeiro e, em seguida, ensina o povo a viver como povo da aliança. Por isso, a Lei não é instrumento para comprar o amor de Deus; é resposta à graça e caminho de liberdade, justiça e comunhão.',
        'Jesus não revoga a Lei, mas a leva à plenitude. O Sermão da Montanha revela que os mandamentos alcançam as intenções do coração: não basta evitar o homicídio se se alimenta o ódio, nem evitar o adultério se o outro é tratado como objeto.',
      ]),
      TopicSection(title: 'O duplo mandamento do amor', paragraphs: [
        'Jesus resume a Lei no amor a Deus de todo o coração e ao próximo como a si mesmo. Os Dez Mandamentos permanecem uma referência fundamental para a formação da consciência. Eles protegem bens essenciais: o culto verdadeiro, a vida, a família, a verdade, a justiça, a fidelidade e os bens alheios.',
        'O cumprimento cristão não é legalismo. A graça do Espírito Santo capacita a liberdade para o bem. A obediência amadurece quando nasce da caridade e se torna expressão de uma relação filial com Deus.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Ex 20,1-17', bookId: 'exo', chapter: 20, startVerse: 1, endVerse: 17),
      TopicBibleReference(label: 'Dt 6,4-9', bookId: 'deu', chapter: 6, startVerse: 4, endVerse: 9),
      TopicBibleReference(label: 'Mt 5,17-48', bookId: 'mat', chapter: 5, startVerse: 17, endVerse: 48),
      TopicBibleReference(label: 'Mt 22,34-40', bookId: 'mat', chapter: 22, startVerse: 34, endVerse: 40),
    ],
    churchReferences: ['Catecismo da Igreja Católica, 2052–2557', 'Veritatis Splendor, 12–21'],
  ),
  StudyTopic(
    id: 'maria',
    term: 'Maria',
    summary: 'A Mãe de Jesus, verdadeira Mãe de Deus, discípula fiel e figura da Igreja.',
    keywords: ['maria', 'virgem maria', 'mãe de deus', 'mãe de jesus', 'mariologia'],
    sections: [
      TopicSection(title: 'Maria na história da salvação', paragraphs: [
        'Maria é uma mulher real de Israel, chamada por Deus a ser a mãe do Messias. Sua resposta livre na Anunciação abre espaço para a Encarnação do Filho. A Igreja a chama Mãe de Deus porque aquele que ela concebeu e deu à luz segundo a humanidade é a Pessoa divina do Filho eterno.',
        'Os Evangelhos mostram Maria na Anunciação, na visita a Isabel, no nascimento de Jesus, em Caná, junto à cruz e em oração com os discípulos. Ela não ocupa o lugar de Cristo: toda a sua missão está ligada a Ele e conduz à obediência à sua Palavra.',
      ]),
      TopicSection(title: 'Doutrina e culto', paragraphs: [
        'A Igreja confessa a Imaculada Conceição, a virgindade perpétua, a maternidade divina e a Assunção de Maria. Esses privilégios são entendidos como dons da graça de Cristo e sinais daquilo que Deus realiza na Igreja. A veneração mariana é diferente da adoração, que pertence somente a Deus.',
        'Maria é modelo de fé, esperança e caridade. Sua grandeza aparece na disponibilidade à vontade de Deus, na humildade e na perseverança. A devoção autêntica não termina em Maria, mas aprofunda a união com Jesus e a vida eclesial.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Lc 1,26-38', bookId: 'luk', chapter: 1, startVerse: 26, endVerse: 38),
      TopicBibleReference(label: 'Lc 1,39-56', bookId: 'luk', chapter: 1, startVerse: 39, endVerse: 56),
      TopicBibleReference(label: 'Jo 2,1-11', bookId: 'jhn', chapter: 2, startVerse: 1, endVerse: 11),
      TopicBibleReference(label: 'Jo 19,25-27', bookId: 'jhn', chapter: 19, startVerse: 25, endVerse: 27),
      TopicBibleReference(label: 'At 1,12-14', bookId: 'act', chapter: 1, startVerse: 12, endVerse: 14),
    ],
    churchReferences: ['Catecismo da Igreja Católica, 484–511; 963–975', 'Lumen Gentium, 52–69'],
  ),
  StudyTopic(
    id: 'purgatorio',
    term: 'Purgatório',
    summary: 'A purificação final dos que morrem na graça de Deus, ainda necessitados de purificação, antes da visão de Deus.',
    keywords: ['purgatório', 'purificação final', 'sufrágio pelos mortos'],
    sections: [
      TopicSection(title: 'A comunhão dos santos e a purificação', paragraphs: [
        'A doutrina do purgatório afirma que aqueles que morrem na graça e amizade de Deus, mas ainda imperfeitamente purificados, passam por uma purificação final. Não é uma segunda oportunidade de conversão depois da morte, nem uma condenação eterna. Os que se encontram nessa condição já pertencem a Cristo e estão destinados à comunhão plena com Deus.',
        'A purificação não deve ser imaginada como um lugar físico descrito em detalhes pela Escritura. A Igreja ensina a realidade da purificação final e deixa de lado especulações sobre sua duração ou seus mecanismos. O fundamento está na santidade de Deus e na necessidade de a pessoa ser plenamente curada para entrar na visão beatífica.',
      ]),
      TopicSection(title: 'Oração pelos falecidos', paragraphs: [
        'A Igreja reza pelos mortos desde a antiguidade, oferecendo sufrágios, especialmente o sacrifício eucarístico, esmolas e orações. A prática expressa a comunhão em Cristo que não termina com a morte. Não se compra o perdão: a Igreja intercede, confiando tudo à misericórdia e à justiça de Deus.',
        'A doutrina não diminui a suficiência da cruz de Cristo; é inteiramente dependente de sua obra redentora. A purificação é aplicação da graça de Cristo àqueles que morreram unidos a Ele.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: '2Mc 12,38-46', bookId: '2ma', chapter: 12, startVerse: 38, endVerse: 46),
      TopicBibleReference(label: '1Cor 3,10-15', bookId: '1co', chapter: 3, startVerse: 10, endVerse: 15),
      TopicBibleReference(label: 'Mt 12,31-32', bookId: 'mat', chapter: 12, startVerse: 31, endVerse: 32),
    ],
    churchReferences: ['Catecismo da Igreja Católica, 1030–1032; 958', 'Concílio de Florença; Concílio de Trento, Decreto sobre o Purgatório'],
  ),
  StudyTopic(
    id: 'reino-de-deus',
    term: 'Reino de Deus',
    summary: 'O reinado salvador de Deus, inaugurado por Jesus, presente na Igreja e aguardando sua consumação.',
    keywords: ['reino de deus', 'reino dos céus', 'reino'],
    sections: [
      TopicSection(title: 'Jesus anuncia o Reino', paragraphs: [
        'O Reino de Deus não é apenas um território, um regime político ou uma realidade exclusivamente futura. É o reinado de Deus que se aproxima em Jesus: os pecadores são chamados à conversão, os pobres recebem a boa notícia, os enfermos são curados e o poder do mal é confrontado.',
        'As parábolas mostram o Reino como dom que cresce de modo discreto e exige acolhida. O grão de mostarda, o fermento e a semente revelam que a ação de Deus não se mede pelas aparências imediatas. O Reino pertence a Deus, mas transforma as escolhas e relações humanas.',
      ]),
      TopicSection(title: 'Já presente, ainda esperado', paragraphs: [
        'O Reino está presente onde Cristo age e onde sua Palavra é acolhida, mas ainda não chegou à plenitude. A Igreja é sinal e instrumento do Reino, não sua realização perfeita nem um projeto de poder político. A comunidade cristã anuncia, celebra e serve, aguardando a vinda gloriosa do Senhor.',
        'A esperança no Reino não justifica passividade. Quem espera a justiça definitiva trabalha desde agora pela dignidade humana, pela paz, pela verdade e pela caridade, sem identificar qualquer programa histórico com a plenitude do Reino.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Mc 1,14-15', bookId: 'mrk', chapter: 1, startVerse: 14, endVerse: 15),
      TopicBibleReference(label: 'Mt 13,1-52', bookId: 'mat', chapter: 13, startVerse: 1, endVerse: 52),
      TopicBibleReference(label: 'Lc 17,20-21', bookId: 'luk', chapter: 17, startVerse: 20, endVerse: 21),
      TopicBibleReference(label: 'Ap 21,1-7', bookId: 'rev', chapter: 21, startVerse: 1, endVerse: 7),
    ],
    churchReferences: ['Catecismo da Igreja Católica, 541–550; 763–769', 'Lumen Gentium, 5'],
  ),
  StudyTopic(
    id: 'sacramentos',
    term: 'Sacramentos',
    summary: 'Sinais eficazes da graça, instituídos por Cristo e confiados à Igreja, pelos quais a vida divina é comunicada.',
    keywords: ['sacramento', 'sacramentos', 'sacramental'],
    sections: [
      TopicSection(title: 'Sinais eficazes da graça', paragraphs: [
        'Os sacramentos não são apenas símbolos que recordam a fé da comunidade. São sinais eficazes da graça, instituídos por Cristo e confiados à Igreja, pelos quais a vida divina é comunicada. Neles, a ação de Cristo e do Espírito Santo opera por meio de sinais sensíveis e palavras.',
        'A Igreja celebra sete sacramentos: Batismo, Confirmação, Eucaristia, Penitência, Unção dos Enfermos, Ordem e Matrimônio. Eles acompanham os momentos fundamentais da vida cristã e não se reduzem a ritos sociais de passagem.',
      ]),
      TopicSection(title: 'Iniciação, cura e serviço', paragraphs: [
        'Batismo, Confirmação e Eucaristia formam a iniciação cristã. Penitência e Unção dos Enfermos são sacramentos de cura. Ordem e Matrimônio estão ordenados à salvação dos outros e à edificação da comunhão eclesial. Essa organização mostra a unidade da vida sacramental.',
        'A eficácia dos sacramentos não depende da santidade pessoal do ministro, pois é Cristo quem age. Contudo, a disposição de quem os recebe é importante para que os frutos da graça sejam acolhidos e amadureçam na vida.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Mt 28,18-20', bookId: 'mat', chapter: 28, startVerse: 18, endVerse: 20),
      TopicBibleReference(label: 'Jo 3,1-8', bookId: 'jhn', chapter: 3, startVerse: 1, endVerse: 8),
      TopicBibleReference(label: 'Lc 22,14-20', bookId: 'luk', chapter: 22, startVerse: 14, endVerse: 20),
      TopicBibleReference(label: 'Jo 20,19-23', bookId: 'jhn', chapter: 20, startVerse: 19, endVerse: 23),
      TopicBibleReference(label: 'Tg 5,13-16', bookId: 'jas', chapter: 5, startVerse: 13, endVerse: 16),
    ],
    churchReferences: ['Catecismo da Igreja Católica, 1113–1134; 1210–1666', 'Sacrosanctum Concilium, 59'],
  ),
  StudyTopic(
    id: 'santidade',
    term: 'Santidade',
    summary: 'A vocação universal de todos os batizados a viver em comunhão com Deus e a ser configurados a Cristo.',
    keywords: ['santidade', 'santo', 'santa', 'santificar', 'santificação'],
    sections: [
      TopicSection(title: 'Chamados por Deus', paragraphs: [
        'A santidade não é privilégio de um pequeno grupo nem ausência de fragilidade humana. É a vocação de todos os batizados a viver em comunhão com Deus e deixar-se transformar pela graça. Cristo é a fonte da santidade e o Espírito Santo configura os fiéis a Ele.',
        'A santidade pode amadurecer em vocações diferentes: matrimônio, vida consagrada, ministério ordenado, trabalho, cuidado da família e serviço aos pobres. Não existe uma única forma exterior de vida santa; existe uma mesma caridade que assume expressões concretas segundo a vocação.',
      ]),
      TopicSection(title: 'Virtudes, cruz e caridade', paragraphs: [
        'A santidade cresce pela fé, esperança, caridade, oração, sacramentos e exercício das virtudes. Não significa triunfalismo nem busca de experiências extraordinárias. A união com Cristo inclui a cruz, o perdão, a perseverança e o amor concreto ao próximo.',
        'A Igreja reconhece oficialmente alguns fiéis como santos, propondo-os como exemplos e intercessores. A canonização não cria a santidade, mas declara que uma pessoa viveu em comunhão com Deus e pode ser venerada publicamente. A adoração, porém, pertence somente ao Senhor.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Lv 19,1-2', bookId: 'lev', chapter: 19, startVerse: 1, endVerse: 2),
      TopicBibleReference(label: 'Mt 5,1-12', bookId: 'mat', chapter: 5, startVerse: 1, endVerse: 12),
      TopicBibleReference(label: '1Ts 4,1-8', bookId: '1th', chapter: 4, startVerse: 1, endVerse: 8),
      TopicBibleReference(label: '1Pd 1,13-16', bookId: '1pe', chapter: 1, startVerse: 13, endVerse: 16),
    ],
    churchReferences: ['Catecismo da Igreja Católica, 2012–2016; 946–962', 'Lumen Gentium, 39–42'],
  ),
  StudyTopic(
    id: 'vida-eterna',
    term: 'Vida eterna',
    summary: 'A comunhão definitiva com Deus, prometida por Cristo e antecipada na vida de graça e nos sacramentos.',
    keywords: ['vida eterna', 'eternidade', 'céu', 'visão beatífica'],
    sections: [
      TopicSection(title: 'Conhecer a Deus em Cristo', paragraphs: [
        'Jesus define a vida eterna como conhecer o Pai e aquele que Ele enviou. Não se trata apenas de duração sem fim, mas de comunhão pessoal com Deus. Essa vida começa já na graça, embora sua plenitude só seja alcançada depois da morte e na consumação final.',
        'A esperança cristã inclui a visão beatífica, na qual os santos contemplam Deus face a face. Nenhuma imagem humana consegue descrever plenamente essa realidade, porque Deus ultrapassa tudo o que a inteligência criada pode compreender.',
      ]),
      TopicSection(title: 'A esperança da ressurreição', paragraphs: [
        'A vida eterna não é desprezo pelo corpo nem fuga da criação. A fé católica confessa a ressurreição da carne e a renovação de todas as coisas. A pessoa humana é salva integralmente e sua história é assumida pela misericórdia de Deus.',
        'A esperança na vida eterna orienta a vida presente. Não conduz ao desprezo do mundo, mas relativiza os poderes e bens passageiros e fortalece o compromisso com a justiça e a caridade.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Jo 17,1-5', bookId: 'jhn', chapter: 17, startVerse: 1, endVerse: 5),
      TopicBibleReference(label: 'Jo 6,37-40', bookId: 'jhn', chapter: 6, startVerse: 37, endVerse: 40),
      TopicBibleReference(label: '1Cor 15,35-58', bookId: '1co', chapter: 15, startVerse: 35, endVerse: 58),
      TopicBibleReference(label: 'Ap 21,1-7', bookId: 'rev', chapter: 21, startVerse: 1, endVerse: 7),
    ],
    churchReferences: ['Catecismo da Igreja Católica, 1023–1060', 'Lumen Gentium, 48–51'],
  ),
  StudyTopic(
    id: 'discernimento',
    term: 'Discernimento',
    summary: 'O caminho de reconhecer, à luz do Evangelho, o bem a realizar e a vontade de Deus nas decisões concretas.',
    keywords: ['discernimento', 'discernir', 'vontade de Deus', 'consciência', 'prudência', 'decisão cristã'],
    sections: [
      TopicSection(title: 'Escutar antes de decidir', paragraphs: [
        'O discernimento cristão nasce da relação com Deus e da disposição de deixar que a Palavra ilumine a vida. Não é adivinhação nem procura de sinais extraordinários em qualquer acontecimento. É um processo de oração, reflexão, conhecimento da fé e exame das circunstâncias reais, no qual a pessoa procura reconhecer o que conduz ao amor de Deus e ao bem do próximo.',
        'A oração não dispensa a inteligência. Pelo contrário, ajuda a libertar o juízo do egoísmo, do medo e da pressa. Uma decisão importante deve considerar os deveres já assumidos, as consequências previsíveis, os conselhos prudentes e os princípios morais que não podem ser relativizados. A vontade de Deus não contradiz a verdade nem autoriza o mal como meio para um resultado aparentemente bom.',
      ]),
      TopicSection(title: 'Consciência e prudência', paragraphs: [
        'A consciência é o juízo da razão pelo qual a pessoa reconhece a qualidade moral de um ato concreto. Ela precisa ser formada continuamente pela Escritura, pelo ensinamento da Igreja, pela oração e pela experiência. Pode errar por ignorância, hábitos desordenados, pressões sociais ou falta de conhecimento; por isso, agir com sinceridade também exige buscar a verdade e corrigir o próprio juízo.',
        'A prudência ajuda a aplicar os princípios morais às situações particulares. Ela considera as pessoas envolvidas, os meios disponíveis e as consequências de cada escolha. O acompanhamento espiritual pode oferecer luz e perguntas importantes, mas não elimina a responsabilidade pessoal. O cristão é chamado a decidir com liberdade, consciência formada e confiança na graça.',
      ]),
      TopicSection(title: 'Os frutos de uma escolha', paragraphs: [
        'O discernimento também observa os frutos. Uma decisão coerente com o Evangelho tende a favorecer a caridade, a verdade, a justiça, a fidelidade e a comunhão. Isso não significa que toda escolha boa será confortável ou produzirá resultados imediatos. A cruz faz parte da vida cristã, e uma decisão exigente pode ser precisamente aquela que protege a dignidade de alguém ou cumpre um dever.',
        'É necessário distinguir paz interior de simples ausência de conflito. Às vezes, a verdade provoca resistência; em outras, uma sensação de alívio pode nascer apenas da fuga de uma responsabilidade. Por isso, o discernimento combina oração, razão, doutrina, conselho e avaliação dos frutos ao longo do tempo.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Rm 12,1-2', bookId: 'rom', chapter: 12, startVerse: 1, endVerse: 2),
      TopicBibleReference(label: 'Fl 1,9-10', bookId: 'php', chapter: 1, startVerse: 9, endVerse: 10),
      TopicBibleReference(label: '1Ts 5,19-22', bookId: '1th', chapter: 5, startVerse: 19, endVerse: 22),
      TopicBibleReference(label: 'Mt 7,15-20', bookId: 'mat', chapter: 7, startVerse: 15, endVerse: 20),
    ],
    churchReferences: ['Catecismo da Igreja Católica, 1776–1802; 1806', 'Gaudium et Spes, 16'],
  ),
  StudyTopic(
    id: 'tradicao-apostolica',
    term: 'Tradição apostólica',
    summary: 'A transmissão viva do Evangelho recebido de Cristo e confiado aos apóstolos, conservado e transmitido pela Igreja.',
    keywords: ['tradição apostólica', 'tradição', 'depósito da fé', 'sucessão apostólica', 'magistério', 'transmissão da fé'],
    sections: [
      TopicSection(title: 'A fé recebida dos apóstolos', paragraphs: [
        'A Tradição apostólica é a transmissão viva do Evangelho confiado por Cristo aos apóstolos. Não é uma coleção de costumes locais nem uma autorização para criar qualquer crença. A Igreja transmite aquilo que recebeu do Senhor por meio da pregação, da vida de comunhão, do culto, da sucessão apostólica e do testemunho dos cristãos ao longo das gerações.',
        'A Sagrada Escritura e a Sagrada Tradição brotam da mesma fonte divina e estão intimamente unidas. A Escritura é a Palavra de Deus consignada por escrito sob a inspiração do Espírito Santo; a Tradição transmite integralmente a Palavra confiada aos apóstolos. Ambas constituem um só depósito sagrado da fé, que a Igreja procura guardar e compreender com fidelidade.',
      ]),
      TopicSection(title: 'O Magistério a serviço da Palavra', paragraphs: [
        'O Magistério da Igreja, exercido pelos bispos em comunhão com o sucessor de Pedro, tem a missão de interpretar autenticamente a Palavra de Deus. Ele não está acima da Escritura e da Tradição, mas a serviço delas: deve ouvir, guardar e explicar fielmente aquilo que foi transmitido. Essa distinção impede que a autoridade eclesial seja confundida com poder para alterar a Revelação.',
        'A sucessão apostólica exprime a continuidade do ministério recebido dos apóstolos. Os bispos são chamados a ensinar, santificar e governar em comunhão com toda a Igreja. A sucessão não é apenas uma lista histórica de nomes; está ligada à transmissão da fé, à comunhão sacramental e à responsabilidade pastoral de cada geração.',
      ]),
      TopicSection(title: 'Tradição viva e tradições históricas', paragraphs: [
        'A Tradição apostólica deve ser distinguida das tradições teológicas, disciplinares, litúrgicas e devocionais surgidas em determinados contextos. Muitas dessas formas podem mudar, amadurecer ou ser reformadas sem que a Igreja abandone a fé recebida. O critério é a continuidade com o Evangelho e com a comunhão eclesial.',
        'A compreensão da doutrina pode crescer ao longo dos séculos. Esse desenvolvimento não significa mudança contraditória da Revelação, mas explicitação mais profunda da mesma fé diante de novas perguntas e desafios. A Igreja não inventa outro Evangelho: procura expressar com clareza crescente o que recebeu de Cristo e dos apóstolos.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'At 2,42-47', bookId: 'act', chapter: 2, startVerse: 42, endVerse: 47),
      TopicBibleReference(label: '1Cor 11,23-26', bookId: '1co', chapter: 11, startVerse: 23, endVerse: 26),
      TopicBibleReference(label: '2Ts 2,15', bookId: '2th', chapter: 2, startVerse: 15, endVerse: 15),
      TopicBibleReference(label: '2Tm 1,13-14', bookId: '2ti', chapter: 1, startVerse: 13, endVerse: 14),
    ],
    churchReferences: ['Dei Verbum, 7–10', 'Catecismo da Igreja Católica, 75–100'],
  ),
,

  StudyTopic(
    id: 'direito-canonico',
    term: 'Direito Canônico',
    summary: 'O conjunto de normas pelas quais a Igreja organiza sua vida, protege os direitos dos fiéis e regula sua missão e disciplina.',
    keywords: ['direito canônico', 'cânon', 'cânones', 'código de direito canônico', 'disciplina eclesiástica', 'lei da igreja'],
    sections: [
      TopicSection(title: 'O que é e para que serve', paragraphs: [
        'O Direito Canônico é o ordenamento jurídico próprio da Igreja Católica. Ele organiza a vida eclesial, define competências, estabelece procedimentos e protege direitos e deveres dos fiéis. Não é um código civil paralelo nem uma lista de costumes: é uma disciplina jurídica a serviço da comunhão, da justiça, da missão evangelizadora e da administração dos bens espirituais e temporais da Igreja. Sua finalidade última deve permanecer vinculada ao bem das pessoas e à salvação das almas.',
        'O Código de Direito Canônico latino atualmente vigente foi promulgado por São João Paulo II em 1983. As Igrejas católicas orientais possuem um código próprio, promulgado em 1990. O Código latino não substitui a Bíblia, o Catecismo ou os documentos conciliares; ele regula juridicamente aspectos concretos da vida da Igreja. Para interpretar uma norma, é necessário considerar seu texto, seu contexto, as demais leis aplicáveis, o direito particular e a autoridade competente.',
      ]),
      TopicSection(title: 'Os fiéis, a hierarquia e as comunidades', paragraphs: [
        'O Código reconhece que todos os batizados incorporados a Cristo possuem verdadeira igualdade em dignidade e ação, embora tenham funções e responsabilidades diferentes. Os cânones 208 a 223 apresentam direitos e deveres fundamentais: conservar a comunhão, buscar a santidade, participar da missão, receber os bens espirituais da Igreja, manifestar necessidades e opiniões com respeito, proteger a própria boa fama e exercer os direitos sem prejudicar o bem comum.',
        'A Igreja é estruturada em níveis e organismos com competências distintas. O Romano Pontífice exerce a autoridade suprema, plena, imediata e universal; os bispos governam as Igrejas particulares confiadas a eles; a diocese é organizada em paróquias, normalmente confiadas a um pároco sob a autoridade do bispo. Conselhos, cúrias, tribunais e conferências episcopais têm funções definidas. Nem toda decisão de um padre é uma norma universal, e nem toda prática de uma paróquia possui força de lei para toda a Igreja.',
      ]),
      TopicSection(title: 'Normas, sacramentos e justiça eclesial', paragraphs: [
        'O Direito Canônico regula também a administração dos sacramentos, a formação e as obrigações dos ministros, a vida consagrada, as associações de fiéis, os bens eclesiásticos, os processos e as sanções penais. Existem normas universais, normas particulares de uma diocese ou conferência episcopal e regras legítimas de institutos e comunidades. A aplicação concreta pode depender do estado de vida da pessoa, da competência do ministro, de uma delegação válida ou de circunstâncias previstas na própria lei.',
        'A disciplina canônica não deve ser usada para intimidar, humilhar ou improvisar punições. Os fiéis têm direito à proteção jurídica, à defesa e a procedimentos justos. Quando surge uma dúvida prática, convém identificar o cânon, verificar se houve alteração legislativa, consultar o direito particular e procurar a autoridade competente. Uma explicação pastoral pode ajudar, mas não substitui uma decisão jurídica quando o caso exige competência formal.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Mt 16,18-19', bookId: 'mat', chapter: 16, startVerse: 18, endVerse: 19),
      TopicBibleReference(label: 'Mt 18,15-18', bookId: 'mat', chapter: 18, startVerse: 15, endVerse: 18),
      TopicBibleReference(label: 'At 15,1-29', bookId: 'act', chapter: 15, startVerse: 1, endVerse: 29),
      TopicBibleReference(label: '1Cor 14,40', bookId: '1co', chapter: 14, startVerse: 40, endVerse: 40),
    ],
    churchReferences: ['Código de Direito Canônico (1983), cânones 1–22; 204–223; 330–572', 'Catecismo da Igreja Católica, 871–896', 'Lumen Gentium, 18–27'],
  ),
  StudyTopic(
    id: 'estrutura-missa',
    term: 'Estrutura da Santa Missa',
    summary: 'A celebração eucarística se desenvolve em ritos iniciais, liturgia da Palavra, liturgia eucarística e ritos finais.',
    keywords: ['santa missa', 'missa', 'estrutura da missa', 'rito romano', 'liturgia da palavra', 'liturgia eucarística', 'consagração', 'comunhão'],
    sections: [
      TopicSection(title: 'Uma única celebração em partes articuladas', paragraphs: [
        'A Missa é a ação de Cristo e da Igreja, memorial sacramental do mistério pascal. Não é uma reunião comum acrescida de uma oração: nela, a assembleia é reunida por Deus, escuta a Escritura, apresenta os dons, participa da Oração Eucarística e é enviada em missão. O rito romano organiza a celebração de modo que Palavra e Eucaristia formem um só ato de culto. Os gestos, textos, ministros e objetos litúrgicos possuem significado e seguem livros aprovados pela autoridade da Igreja.',
        'A celebração começa com os ritos iniciais: canto de entrada, saudação, ato penitencial, invocações do Kyrie, Glória quando previsto e oração da coleta. Esses elementos reúnem a assembleia e introduzem o mistério celebrado. Não são um prólogo descartável: ajudam os fiéis a reconhecer que estão diante de Deus e que a ação litúrgica é realizada pela Igreja reunida, não por cada pessoa isoladamente.',
      ]),
      TopicSection(title: 'Liturgia da Palavra e liturgia eucarística', paragraphs: [
        'Na liturgia da Palavra são proclamadas as leituras bíblicas próprias do dia, intercaladas pelo salmo responsorial. Aos domingos e solenidades há normalmente duas leituras antes do Evangelho; nos dias feriais, normalmente uma. Seguem o Aleluia ou outra aclamação, a proclamação do Evangelho, a homilia, a profissão de fé quando prevista e a oração dos fiéis. A homilia explica a Palavra e sua relação com a vida cristã; não substitui as leituras nem é uma palestra independente da liturgia.',
        'Na liturgia eucarística, o altar é preparado e os dons de pão e vinho são apresentados. A Oração Eucarística é o centro e ápice da celebração: inclui prefácio, Santo, epiclese, narrativa da instituição e consagração, anamnese, oblação, intercessões e doxologia, conforme a oração utilizada. Seguem o Pai-Nosso, o rito da paz, a fração do pão, o Cordeiro de Deus e a Comunhão. A presença real de Cristo na Eucaristia exige fé, reverência e disposição adequada para comungar.',
      ]),
      TopicSection(title: 'Ritos finais e participação dos fiéis', paragraphs: [
        'Depois da Comunhão, pode haver silêncio, canto e oração depois da Comunhão. Os ritos finais incluem avisos quando necessários, saudação e bênção, despedida e, em determinadas celebrações, outros gestos previstos. A palavra “ide” recorda que a Missa não termina num recolhimento individual: os fiéis são enviados a viver aquilo que celebraram, testemunhando o Evangelho e servindo o próximo.',
        'A participação ativa não significa que todos devam executar uma função visível. A assembleia participa ouvindo, respondendo, cantando, guardando silêncio, assumindo as posturas próprias e oferecendo a vida com Cristo. Leitores, salmistas, ministros extraordinários e acólitos exercem serviços específicos, sem substituir o ministério próprio do sacerdote ou do diácono. O cuidado com a liturgia pede fidelidade aos livros litúrgicos, preparação e respeito ao caráter sagrado da celebração.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Lc 22,14-20', bookId: 'luk', chapter: 22, startVerse: 14, endVerse: 20),
      TopicBibleReference(label: '1Cor 10,16-17', bookId: '1co', chapter: 10, startVerse: 16, endVerse: 17),
      TopicBibleReference(label: '1Cor 11,23-29', bookId: '1co', chapter: 11, startVerse: 23, endVerse: 29),
      TopicBibleReference(label: 'At 2,42', bookId: 'act', chapter: 2, startVerse: 42, endVerse: 42),
    ],
    churchReferences: ['Instrução Geral do Missal Romano, 24–90; 128–186', 'Catecismo da Igreja Católica, 1345–1381', 'Sacrosanctum Concilium, 47–56'],
  ),
  StudyTopic(
    id: 'preceitos-igreja',
    term: 'Preceitos da Igreja',
    summary: 'Práticas mínimas que ajudam os católicos a sustentar a vida de oração, sacramentos, penitência e caridade.',
    keywords: ['preceitos da igreja', 'mandamentos da igreja', 'obrigação dominical', 'dias santos de guarda', 'jejum', 'abstinência', 'confissão anual', 'comunhão pascal'],
    sections: [
      TopicSection(title: 'O sentido dos preceitos', paragraphs: [
        'Os preceitos da Igreja indicam um mínimo indispensável de participação na vida eclesial. Não esgotam a vocação à santidade nem substituem a conversão do coração. São orientações concretas para que os fiéis não se afastem da oração, da Eucaristia, da penitência e da caridade. O Catecismo apresenta cinco preceitos tradicionais, que devem ser lidos juntamente com o direito universal e as determinações legítimas da Igreja local.',
        'O primeiro preceito chama os fiéis a participar da Missa aos domingos e festas de guarda e a abster-se de trabalhos ou atividades que impeçam o culto, a alegria própria do Dia do Senhor e o descanso necessário. O direito canônico determina quais dias são festas de preceito e prevê que, quando a participação presencial se torna impossível por motivo grave, a pessoa se una à oração e observe o espírito do domingo. A obrigação não deve ser tratada como simples presença física sem fé.',
      ]),
      TopicSection(title: 'Confissão, Comunhão e penitência', paragraphs: [
        'O segundo preceito recomenda confessar os pecados graves ao menos uma vez por ano. Essa frequência é um mínimo jurídico, não uma meta espiritual. Quem tem consciência de pecado mortal deve buscar o sacramento da Reconciliação antes de comungar, salvo as condições excepcionais previstas pela disciplina da Igreja. A confissão também é caminho de cura, formação da consciência e recomeço, e pode ser recebida com maior frequência conforme a necessidade espiritual.',
        'O terceiro preceito chama a receber a Eucaristia ao menos uma vez durante o tempo pascal, salvo causa justa, procurando preparar-se para o sacramento. A Comunhão não deve ser reduzida a um costume social: requer fé, estado de graça e observância das normas sacramentais. O quarto preceito recorda os dias de jejum e abstinência estabelecidos pela Igreja, especialmente a Quarta-feira de Cinzas e a Sexta-feira Santa no calendário latino, além das sextas-feiras conforme as normas universais e particulares.',
      ]),
      TopicSection(title: 'Sustentar a missão da Igreja', paragraphs: [
        'O quinto preceito convida a ajudar a Igreja em suas necessidades materiais, cada um conforme suas possibilidades. Isso permite que a comunidade mantenha o culto, a evangelização, a formação, a caridade e o cuidado com os ministros e os lugares sagrados. A contribuição não compra sacramentos nem concede privilégios; exprime responsabilidade pela missão comum e deve ser administrada com transparência e justiça.',
        'A vida de um católico praticante, porém, não se resume aos cinco preceitos. Inclui conhecer a fé, participar da liturgia, cultivar oração diária, praticar as obras de misericórdia, buscar reconciliação, respeitar a dignidade humana e permanecer em comunhão com a Igreja. As normas concretas podem variar de acordo com a disciplina universal e as disposições da conferência episcopal; em caso de doença, idade, impossibilidade ou dúvida, é importante procurar orientação pastoral segura.',
      ]),
    ],
    bibleReferences: [
      TopicBibleReference(label: 'Ex 20,8-11', bookId: 'exo', chapter: 20, startVerse: 8, endVerse: 11),
      TopicBibleReference(label: 'Lc 22,19-20', bookId: 'luk', chapter: 22, startVerse: 19, endVerse: 20),
      TopicBibleReference(label: '1Cor 11,27-29', bookId: '1co', chapter: 11, startVerse: 27, endVerse: 29),
      TopicBibleReference(label: 'Tg 2,14-17', bookId: 'jas', chapter: 2, startVerse: 14, endVerse: 17),
    ],
    churchReferences: ['Catecismo da Igreja Católica, 2041–2043', 'Código de Direito Canônico, cânones 989; 920; 1246–1253', 'Conferência Nacional dos Bispos do Brasil: normas sobre penitência e abstinência'],
  ),

];

StudyTopic studyTopicById(String id) =>
    studyTopics.firstWhere((topic) => topic.id == id);
