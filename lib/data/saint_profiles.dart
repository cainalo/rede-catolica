import '../models/models.dart';

/// Perfis biográficos estruturados. Dossiês especializados preservam capítulos,
/// obras e citações documentadas; os demais organizam biografia e fontes sem
/// inventar citações, escritos ou episódios.
class SaintProfileSection {
  const SaintProfileSection({
    required this.id,
    required this.title,
    required this.paragraphs,
  });

  final String id;
  final String title;
  final List<String> paragraphs;
}

class SaintWork {
  const SaintWork({
    required this.title,
    required this.description,
    required this.kind,
  });

  final String title;
  final String description;
  final String kind;
}

class SaintProfileQuote {
  const SaintProfileQuote({
    required this.text,
    required this.source,
    this.note,
  });

  final String text;
  final String source;
  final String? note;
}

class SaintProfile {
  const SaintProfile({
    required this.sections,
    this.quotes = const <SaintProfileQuote>[],
    this.sources = const <String>[],
    this.works = const <SaintWork>[],
    this.legacy = const <String>[],
  });

  final List<SaintProfileSection> sections;
  final List<SaintProfileQuote> quotes;
  final List<String> sources;
  final List<SaintWork> works;
  final List<String> legacy;
}

const Map<String, SaintProfile> saintProfiles = {
  'tomas-aquino': SaintProfile(
    sections: [
      SaintProfileSection(id: 'origens', title: 'Família, infância e formação inicial', paragraphs: [
        'Tomás nasceu entre 1224 e 1225 no castelo de Roccasecca, perto de Aquino, no sul da atual Itália. Pertencia à família dos condes de Aquino, ligada à nobreza local e às disputas políticas entre o papado e o Império. Era filho de Landolfo e Teodora. A posição da família oferecia possibilidades de carreira eclesiástica e política, mas Tomás viria a escolher um caminho diferente do que seus parentes esperavam.',
        'Ainda criança, foi enviado ao mosteiro beneditino de Montecassino. A abadia era um dos grandes centros religiosos e culturais do Ocidente. Ali recebeu uma primeira formação e conheceu a vida monástica. A permanência no mosteiro foi interrompida pelas tensões políticas da região; a família o encaminhou então à Universidade de Nápoles, onde entrou em contato com o ambiente universitário e com a filosofia de Aristóteles, que circulava com renovado interesse nos meios intelectuais.',
        'A formação de Tomás reuniu desde cedo a tradição cristã, o estudo das artes liberais e a investigação filosófica. Em vez de tratar a razão como ameaça à fé, aprendeu a perguntar como a inteligência humana poderia servir à busca da verdade. Essa disposição marcaria toda a sua obra: rigor argumentativo, atenção às objeções e convicção de que a verdade não pode contradizer a verdade.'
      ]),
      SaintProfileSection(id: 'vocacao', title: 'A escolha dominicana e a oposição familiar', paragraphs: [
        'Em Nápoles, Tomás conheceu os frades pregadores, a Ordem dos Dominicanos, fundada por São Domingos para a pregação e o estudo. A escolha surpreendeu sua família. Para um jovem de origem nobre, esperava-se uma posição de maior prestígio, possivelmente ligada ao mosteiro de Montecassino. A vida mendicante dos dominicanos parecia, aos olhos dos parentes, uma renúncia social difícil de aceitar.',
        'A família tentou impedir que ele prosseguisse. Tomás foi retido por parentes durante um período, enquanto tentavam fazê-lo abandonar sua decisão. As narrativas tradicionais relatam pressões intensas, mas os pormenores dramáticos transmitidos por biografias posteriores precisam ser lidos com atenção à distância entre os acontecimentos e as fontes. O dado seguro é que ele perseverou na vocação e foi finalmente libertado para seguir a Ordem.',
        'Sua escolha não representava desprezo pelo estudo ou pela cultura. Ao contrário, os dominicanos compreendiam a pregação como tarefa que exigia formação sólida. Tomás encontrou na Ordem um modo de unir vida religiosa, oração, pobreza, ensino e serviço à verdade do Evangelho.'
      ]),
      SaintProfileSection(id: 'alberto', title: 'Santo Alberto Magno, Colônia e Paris', paragraphs: [
        'Tomás foi enviado a Paris e depois a Colônia, onde estudou sob a orientação de Santo Alberto Magno, um dos grandes mestres dominicanos de seu tempo. Alberto era conhecido pela amplitude de seus conhecimentos em filosofia e nas ciências naturais. A relação entre mestre e discípulo foi decisiva: Tomás recebeu uma formação que não reduzia Aristóteles a uma curiosidade pagã, mas procurava discernir o que sua filosofia podia oferecer à reflexão cristã.',
        'Os relatos de seus contemporâneos descrevem Tomás como reservado e de poucas palavras, a ponto de alguns colegas subestimarem sua capacidade. Alberto, porém, reconheceu sua inteligência. A tradição conserva episódios que expressam esse reconhecimento; o núcleo histórico mais importante é a confiança intelectual que o mestre depositou no discípulo e a colaboração entre os dois na vida acadêmica dominicana.',
        'De volta a Paris, Tomás ensinou como bacharel bíblico e depois como mestre em teologia. A universidade medieval era um espaço de debate público: questões eram apresentadas, objeções formuladas, argumentos examinados e respostas construídas. Esse método aparece de modo exemplar na obra de Tomás, que procura compreender a objeção em sua força antes de oferecer uma solução.'
      ]),
      SaintProfileSection(id: 'ensino', title: 'O professor e o método teológico', paragraphs: [
        'Tomás ensinou em Paris e em diferentes centros da Itália, incluindo Roma e outras casas de estudo ligadas à Ordem. Seu trabalho não foi apenas o de escritor: preparava aulas, comentava a Escritura, participava de debates e orientava estudantes. A teologia, para ele, começa com a Palavra de Deus e utiliza a razão como instrumento para compreender, explicar e defender a fé.',
        'O método escolástico não deve ser confundido com um jogo abstrato de conceitos. As questões discutidas envolviam problemas centrais: quem é Deus, como conhecemos a verdade, o que é a pessoa humana, como se relacionam liberdade e graça, o que é a lei moral, como se compreende a Encarnação e de que modo os sacramentos comunicam a graça.',
        'Tomás sustentava que a razão natural pode conhecer algumas verdades sobre Deus, mas que os mistérios centrais da fé dependem da Revelação. Fé e razão são distintas, porém não rivais. A filosofia tem autonomia em seu campo e pode ajudar a teologia, enquanto a fé amplia o horizonte da inteligência para realidades que a razão sozinha não alcança.'
      ]),
      SaintProfileSection(id: 'summa', title: 'A Suma Teológica e as grandes obras', paragraphs: [
        'A Suma Teológica é a obra mais conhecida de Tomás. Foi concebida como manual sistemático para a formação teológica e organizada em questões e artigos. A primeira parte trata de Deus, da criação e da pessoa humana; a segunda aborda o fim último, a felicidade, as virtudes, os vícios, a lei e a graça; a terceira considera Cristo e os sacramentos. A obra ficou inacabada, pois Tomás deixou de escrever antes de concluí-la.',
        'A Suma contra os Gentios apresenta uma exposição extensa sobre Deus, a criação, a providência e a verdade cristã, com especial atenção à argumentação racional. Tomás também escreveu comentários a livros da Escritura, comentários a Aristóteles, questões disputadas, opúsculos filosóficos e tratados sobre temas teológicos específicos. Seu trabalho não se limita, portanto, a uma única obra ou a um sistema fechado.',
        'A amplitude desse corpus exige leitura contextual. Algumas questões foram escritas para disputas acadêmicas específicas; outras serviam à instrução dos estudantes. A Igreja valoriza sua contribuição teológica, mas isso não significa que cada formulação medieval tenha o mesmo estatuto de uma definição dogmática. É preciso distinguir a autoridade do Magistério, a doutrina comum da Igreja e a opinião teológica do autor.'
      ]),
      SaintProfileSection(id: 'eucaristia', title: 'A liturgia e o ofício de Corpus Christi', paragraphs: [
        'Tomás também colocou seu talento a serviço da liturgia. No contexto da difusão da festa do Corpo de Cristo, recebeu a tarefa de preparar textos litúrgicos para a celebração. A tradição litúrgica associa a ele hinos eucarísticos como Pange Lingua, cuja parte final é conhecida como Tantum Ergo, além de Adoro Te Devote e outros textos tradicionalmente ligados à sua produção.',
        'Esses textos não são um apêndice devocional sem relação com sua teologia. Eles exprimem em linguagem de oração a fé na presença real de Cristo na Eucaristia e o reconhecimento de que o sacramento ultrapassa aquilo que os sentidos percebem. Na liturgia, a inteligência que investiga também se ajoelha e adora.',
        'A associação de Tomás à doutrina eucarística ajuda a compreender por que a Igreja o reconhece não apenas como filósofo, mas como teólogo e mestre da vida espiritual. Seu pensamento sobre o sacramento está ligado à celebração, à comunhão e à adoração.'
      ]),
      SaintProfileSection(id: 'ultimos-anos', title: 'A experiência mística e os últimos dias', paragraphs: [
        'Nos últimos anos, Tomás continuou ensinando e escrevendo. Em dezembro de 1273, durante a celebração da Missa, viveu uma experiência espiritual profunda. Depois desse acontecimento, interrompeu a redação da Suma Teológica. A tradição registra que considerava pequeno aquilo que havia escrito diante do que lhe fora dado contemplar. O episódio é transmitido por seus primeiros biógrafos e deve ser entendido como testemunho espiritual, não como desvalorização de seu trabalho intelectual.',
        'Em 1274, a caminho do Segundo Concílio de Lião, convocado para tratar também da unidade entre as Igrejas do Oriente e do Ocidente, Tomás adoeceu e foi acolhido na abadia cisterciense de Fossanova. Morreu ali em 7 de março de 1274. Tinha aproximadamente cinquenta anos. Sua morte interrompeu uma produção intelectual extraordinariamente ampla e deixou inacabada a Suma Teológica.',
        'Foi canonizado por João XXII em 1323. Em 1567, Pio V o proclamou Doutor da Igreja, e Leão XIII o apresentou como referência especial para os estudos filosóficos e teológicos. Sua memória litúrgica é celebrada em 28 de janeiro, data da trasladação de suas relíquias para Toulouse. A Igreja o reconhece como Doutor Angélico e patrono de escolas e universidades católicas.'
      ]),
    ],
    works: [
      SaintWork(title: 'Suma Teológica', kind: 'Síntese teológica', description: 'Obra em três grandes partes sobre Deus, o ser humano, a vida moral, Cristo e os sacramentos. Ficou inacabada em 1273.'),
      SaintWork(title: 'Suma contra os Gentios', kind: 'Teologia e filosofia', description: 'Exposição sobre Deus, a criação, a providência e a fé cristã, com amplo uso da argumentação racional.'),
      SaintWork(title: 'Comentários à Sagrada Escritura', kind: 'Exegese', description: 'Comentários e exposições sobre livros bíblicos, incluindo Jó, Isaías, os Salmos, os Evangelhos e as cartas de Paulo.'),
      SaintWork(title: 'Questões disputadas', kind: 'Debate universitário', description: 'Investigações sobre a verdade, o poder de Deus, a alma, o mal, as virtudes e outros temas que surgiam no ensino acadêmico.'),
      SaintWork(title: 'Hinos eucarísticos', kind: 'Liturgia', description: 'Textos litúrgicos tradicionalmente atribuídos a Tomás, entre eles Pange Lingua, Tantum Ergo e Adoro Te Devote.'),
      SaintWork(title: 'Comentários a Aristóteles', kind: 'Filosofia', description: 'Leituras filosóficas de obras de Aristóteles que ajudaram a incorporar criticamente sua filosofia ao pensamento medieval cristão.')
    ],
    legacy: [
      'Fé e razão: a investigação racional pode servir à fé sem perder sua consistência própria.',
      'Lei natural: a razão humana pode reconhecer princípios morais fundamentais inscritos na natureza humana.',
      'Virtudes: a vida moral é formação estável para o bem, aperfeiçoada pela graça.',
      'Analogia: podemos falar verdadeiramente de Deus, embora nenhuma palavra criada esgote o mistério divino.',
      'Eucaristia: Cristo está presente verdadeira, real e substancialmente sob as espécies sacramentais.'
    ],
    sources: [
      'Bento XVI, Audiência Geral de 2 de junho de 2010: São Tomás de Aquino (Vaticano).',
      'Bento XVI, Audiência Geral de 16 de junho de 2010: São Tomás de Aquino (Vaticano).',
      'Tomás de Aquino, Suma Teológica; Suma contra os Gentios; testemunhos biográficos antigos.',
    ],
    quotes: [
      SaintProfileQuote(text: 'A graça não destrói a natureza, mas a aperfeiçoa.', source: 'Suma Teológica, I, q. 1, a. 8, ad 2.', note: 'Tradução de uma formulação latina de Tomás.'),
      SaintProfileQuote(text: 'É necessário que, além das disciplinas filosóficas, haja uma ciência sagrada recebida pela Revelação.', source: 'Suma Teológica, I, q. 1, a. 1.', note: 'Síntese de sua argumentação, não citação literal.'),
      SaintProfileQuote(text: 'A contemplação da verdade é o maior dos bens da vida humana.', source: 'Suma contra os Gentios, III, cap. 37.', note: 'Tradução livre do argumento do autor.'),
    ],
  ),
  'agostinho': SaintProfile(
    sections: [
      SaintProfileSection(id: 'origens', title: 'Tagaste e a formação', paragraphs: [
        'Aurelius Augustinus nasceu em 354 em Tagaste, no norte da África romana, atual Argélia. Sua mãe, Mônica, era cristã; seu pai, Patrício, recebeu o Batismo apenas no fim da vida. Agostinho recebeu educação em gramática e retórica, disciplinas que abriam caminho para uma carreira pública e docente. A formação clássica marcou profundamente sua maneira de escrever e argumentar.',
        'Na juventude viveu relações afetivas e teve um filho, Adeodato. Mais tarde, recordaria esse período com franqueza nas Confissões. Sua autobiografia espiritual não é uma simples cronologia: procura mostrar como a inquietação humana, mesmo quando se desvia, permanece à procura da verdade e da felicidade.'
      ]),
      SaintProfileSection(id: 'busca', title: 'A busca da verdade e os anos em Cartago', paragraphs: [
        'A leitura de Hortênsio, de Cícero, despertou em Agostinho o desejo de sabedoria. Ele se aproximou do maniqueísmo, movimento religioso dualista que prometia explicar a origem do mal por meio de dois princípios em conflito. Durante anos permaneceu ligado a essa corrente, mas as respostas que recebeu não resolveram suas questões intelectuais e espirituais.',
        'Ensinou retórica em Cartago, Roma e Milão. Em Milão, conheceu o bispo Ambrósio e passou a ouvir a interpretação cristã das Escrituras. O contato com a filosofia neoplatônica também o ajudou a abandonar uma visão materialista de Deus e a compreender o mal não como substância independente, mas como privação do bem.'
      ]),
      SaintProfileSection(id: 'conversao', title: 'Conversão, Batismo e Mônica', paragraphs: [
        'A conversão de Agostinho foi um processo longo. Nas Confissões, descreve a luta interior entre o desejo de verdade e os hábitos que o prendiam. Em 386, em Milão, viveu a experiência decisiva de conversão que narra por meio da leitura de uma passagem paulina. Foi batizado por Ambrósio na Vigília Pascal de 387, junto com seu filho Adeodato.',
        'Mônica acompanhou sua caminhada com perseverança e oração. Ela morreu em Óstia, durante a viagem de retorno à África. O diálogo entre mãe e filho pouco antes da morte dela é uma das passagens mais conhecidas das Confissões. Agostinho não apresenta Mônica apenas como figura familiar, mas como testemunha de fé e de esperança.'
      ]),
      SaintProfileSection(id: 'hipona', title: 'Hipona: sacerdote e bispo', paragraphs: [
        'Depois de voltar ao norte da África, Agostinho desejava uma vida de oração e estudo. Em Hipona, foi ordenado sacerdote e, alguns anos depois, tornou-se bispo. Seu ministério foi marcado pela pregação frequente, pelo cuidado pastoral, pela resolução de conflitos e pela defesa da fé católica diante de controvérsias como o donatismo e o pelagianismo.',
        'Como bispo, não viveu isolado em atividade intelectual. Precisava acompanhar a comunidade, orientar clérigos, administrar bens da Igreja e responder a questões sociais e eclesiais. Reuniu clérigos numa forma de vida comunitária inspirada na vida apostólica; essa experiência influenciou a tradição agostiniana posterior.'
      ]),
      SaintProfileSection(id: 'obras', title: 'Escritos e controvérsias teológicas', paragraphs: [
        'As Confissões narram a busca espiritual e a conversão, mas também refletem sobre memória, tempo, criação e interpretação bíblica. A Cidade de Deus foi escrita num contexto de crise do Império Romano e procura mostrar que a história humana não pode ser reduzida ao destino de uma cidade terrena: duas formas de amor, dois modos de ordenar a vida, atravessam a história.',
        'Em A Trindade, Agostinho investiga o mistério do Deus uno e trino; em A Doutrina Cristã, trata da interpretação da Escritura e do serviço da palavra. Seus sermões e cartas revelam um pastor atento a problemas concretos. Escreveu também contra o maniqueísmo, o donatismo e o pelagianismo, contribuindo para a reflexão da Igreja sobre o pecado, a graça, a liberdade e a unidade.',
        'Sua teologia da graça é especialmente importante. Agostinho insistiu que a iniciativa da salvação pertence a Deus e que a liberdade humana precisa ser curada pela graça. A tradição católica recebeu profundamente sua reflexão, distinguindo, porém, as formulações históricas do bispo de Hipona das definições posteriores do Magistério.'
      ]),
      SaintProfileSection(id: 'ultimos-anos', title: 'A crise de Hipona e a morte', paragraphs: [
        'Agostinho morreu em 430, enquanto os vândalos sitiavam Hipona. A cidade atravessava uma crise política e militar que afetava toda a região. Seus últimos meses são lembrados pela oração e pela penitência. Sua morte ocorreu antes da queda da cidade, que se deu posteriormente.',
        'A influência de seus escritos atravessou os séculos. Teólogos medievais, reformadores católicos, filósofos e autores espirituais dialogaram continuamente com suas obras. A Igreja o celebra como bispo e Doutor da Graça; sua memória litúrgica ocorre em 28 de agosto.'
      ])
    ],
    works: [
      SaintWork(title: 'Confissões', kind: 'Autobiografia espiritual', description: 'Relato da conversão e meditação sobre memória, tempo, criação, desejo humano e misericórdia divina.'),
      SaintWork(title: 'A Cidade de Deus', kind: 'Teologia da história', description: 'Reflexão sobre as duas cidades, o amor, a história humana e a esperança cristã no contexto da crise romana.'),
      SaintWork(title: 'A Trindade', kind: 'Teologia', description: 'Investigação teológica e espiritual sobre o mistério do Deus uno e trino.'),
      SaintWork(title: 'A Doutrina Cristã', kind: 'Hermenêutica bíblica', description: 'Estudo sobre interpretação das Escrituras, sinais, caridade e a responsabilidade de ensinar a Palavra.'),
      SaintWork(title: 'Sermões e cartas', kind: 'Pastoral', description: 'Amplo conjunto de pregações e correspondências que mostram seu ministério episcopal e sua leitura da Escritura.')
    ],
    legacy: [
      'A inquietação humana encontra repouso em Deus.',
      'O mal não é uma substância eterna rival de Deus; é privação e corrupção do bem.',
      'A graça precede e cura a liberdade humana, capacitando-a para o bem.',
      'A interpretação bíblica exige atenção ao texto, à caridade e à unidade da fé.'
    ],
    sources: [
      'Bento XVI, ciclo de Audiências Gerais sobre Santo Agostinho, de 9 de janeiro a 27 de fevereiro de 2008 (Vaticano).',
      'Santo Agostinho, Confissões; Retratações; A Cidade de Deus.',
      'Possídio, Vida de Santo Agostinho.',
    ],
    quotes: [
      SaintProfileQuote(text: 'Tarde te amei, beleza tão antiga e tão nova, tarde te amei!', source: 'Confissões, X, 27, 38.', note: 'Tradução tradicional do texto latino.'),
      SaintProfileQuote(text: 'Fizeste-nos para ti, e inquieto está o nosso coração enquanto não repousa em ti.', source: 'Confissões, I, 1, 1.', note: 'Tradução tradicional do texto latino.'),
    ],
  ),
  'francisco-assis': SaintProfile(
    sections: [
      SaintProfileSection(id: 'origens', title: 'Juventude em Assis', paragraphs: [
        'Francisco nasceu em Assis, na Úmbria, por volta de 1181 ou 1182. Era filho de Pietro Bernardone, comerciante de tecidos, e de Pica. Cresceu numa família economicamente confortável e conheceu a cultura urbana de uma cidade marcada por tensões entre nobres e comerciantes. Na juventude, participou de festas e alimentou o ideal de conquistar honra e prestígio.',
        'A experiência de guerra entre Assis e Perugia, seguida de prisão e doença, abalou suas expectativas. Ao recuperar a liberdade, começou a olhar de outro modo para a própria vida. A transformação não aconteceu de uma só vez; foi um caminho de oração, serviço aos pobres e discernimento.'
      ]),
      SaintProfileSection(id: 'conversao', title: 'Conversão e encontro com os pobres', paragraphs: [
        'Francisco passou a aproximar-se de leprosos, pessoas das quais antes sentia repulsa. Esse encontro é central em seu Testamento: aquilo que lhe parecia amargo tornou-se doçura da alma e do corpo. A tradição também conserva a experiência diante do crucifixo de São Damião, que ele compreendeu como chamado a reparar a casa do Senhor.',
        'O conflito com o pai tornou-se público quando Francisco renunciou à herança e à segurança econômica familiar. Diante do bispo de Assis, devolveu as roupas que usava e declarou que, daquele momento em diante, teria somente o Pai do céu. O gesto simboliza uma escolha radical de pobreza e liberdade evangélica.'
      ]),
      SaintProfileSection(id: 'fraternidade', title: 'A fraternidade e a Ordem dos Frades Menores', paragraphs: [
        'Companheiros começaram a unir-se a Francisco, atraídos pela vida de pobreza, pregação e fraternidade. A forma de vida foi submetida ao discernimento eclesial e recebeu aprovação inicial de Inocêncio III, tradicionalmente situada em 1209 ou 1210. A fraternidade cresceu rapidamente e precisou organizar sua missão sem perder a simplicidade inicial.',
        'Francisco não desejava fundar um grupo separado da Igreja. Recomendava obediência ao papa, aos bispos e aos sacerdotes, mesmo quando a vida pessoal deles não fosse exemplar. A Ordem dos Frades Menores tornou-se uma grande família religiosa, com diferentes ramos e formas de vivência do carisma franciscano.'
      ]),
      SaintProfileSection(id: 'missao', title: 'Pregação, viagens e encontro com o sultão', paragraphs: [
        'Francisco percorreu regiões da Itália e procurou anunciar o Evangelho por meio da palavra e do exemplo. Em 1219, durante a Quinta Cruzada, viajou ao Egito e encontrou o sultão al-Malik al-Kamil. As fontes franciscanas recordam o encontro como gesto de diálogo e testemunho cristão em meio à guerra; é prudente não transformar os relatos em uma cena moderna de diálogo inter-religioso sem contexto.',
        'Francisco insistia que os irmãos podiam viver entre os muçulmanos de duas maneiras: sem disputas, submetendo-se a todos por amor de Deus, e anunciando explicitamente o Evangelho quando julgassem oportuno. Sua orientação combina respeito, humildade e fidelidade à missão cristã.'
      ]),
      SaintProfileSection(id: 'estigmas', title: 'O Evangelho vivido e os estigmas', paragraphs: [
        'Nos últimos anos, Francisco retirou-se com frequência para a oração. Em 1224, no monte Alverne, recebeu os estigmas segundo os testemunhos franciscanos antigos. A experiência foi interpretada como configuração profunda a Cristo crucificado. Os relatos sobre os detalhes pertencem às fontes hagiográficas e devem ser apresentados como testemunho da tradição, não como descrição médica.',
        'Francisco compôs o Cântico das Criaturas, um louvor a Deus pela criação, e deixou um Testamento que recorda o início de sua conversão, a importância dos pobres e a reverência pela Eucaristia e pela Palavra. Sua espiritualidade não é culto à natureza: vê as criaturas como irmãs e irmãos porque todas recebem o ser de Deus.'
      ]),
      SaintProfileSection(id: 'morte', title: 'Morte, canonização e legado', paragraphs: [
        'Francisco morreu em 3 de outubro de 1226, em Assis, e foi canonizado por Gregório IX em 1228. Seu corpo foi sepultado na basílica construída em sua honra. A rapidez da canonização revela a força de sua fama de santidade e a importância que sua vida teve para a Igreja de seu tempo.',
        'A tradição franciscana deixou marcas profundas na pregação, na vida religiosa, na arte, na espiritualidade da cruz e no cuidado dos pobres. Francisco continua sendo lembrado pela simplicidade evangélica, pela fraternidade e pela paz, sempre dentro de uma vida inteiramente orientada para Cristo.'
      ])
    ],
    works: [
      SaintWork(title: 'Cântico das Criaturas', kind: 'Louvor', description: 'Poema de louvor a Deus pela criação, composto nos últimos anos da vida de Francisco.'),
      SaintWork(title: 'Testamento', kind: 'Memória espiritual', description: 'Texto em que Francisco recorda sua conversão, sua relação com os pobres, os sacerdotes, a Eucaristia e os irmãos.'),
      SaintWork(title: 'Admoestações e cartas', kind: 'Ensinamento', description: 'Textos breves sobre humildade, obediência, caridade, vida fraterna e missão.')
    ],
    legacy: [
      'A pobreza evangélica como liberdade para servir e confiar na providência.',
      'A fraternidade como forma concreta de seguir Cristo.',
      'A reverência pela Eucaristia, pela Palavra e pelos sacerdotes.',
      'A criação como dom que conduz ao louvor do Criador.'
    ],
    sources: [
      'Bento XVI, Audiência Geral de 27 de janeiro de 2010: São Francisco de Assis (Vaticano).',
      'São Francisco de Assis, Testamento e Cântico das Criaturas.',
      'Tomás de Celano, Vida de São Francisco; Legenda dos Três Companheiros.',
    ],
    quotes: [
      SaintProfileQuote(text: 'Louvado sejas, meu Senhor, por nossa irmã a morte corporal, da qual nenhum homem vivente pode escapar.', source: 'Cântico das Criaturas, estrofe final.', note: 'Tradução do texto do Cântico.'),
      SaintProfileQuote(text: 'Altíssimo, onipotente, bom Senhor, teus são o louvor, a glória, a honra e toda bênção.', source: 'Cântico das Criaturas, abertura.', note: 'Tradução do texto do Cântico.'),
    ],
  ),
  'teresa-avila': SaintProfile(
    sections: [
      SaintProfileSection(id: 'origens', title: 'Infância e formação em Ávila', paragraphs: [
        'Teresa Sánchez de Cepeda y Ahumada nasceu em Ávila, na Espanha, em 1515. Cresceu numa família numerosa, em ambiente cristão e com acesso a leituras religiosas. Desde jovem demonstrou imaginação intensa e desejo de experiências que a conduzissem a Deus. Após a morte da mãe, recorreu à Virgem Maria como mãe espiritual.',
        'Entrou no mosteiro carmelita da Encarnação, em Ávila, em 1535. A vida conventual de seu tempo era diferente da clausura rigorosa que ela posteriormente defenderia. A comunidade recebia visitas e mantinha relações sociais amplas. Teresa passou por anos de enfermidades e por um processo de discernimento interior.'
      ]),
      SaintProfileSection(id: 'conversao', title: 'Oração e conversão interior', paragraphs: [
        'Teresa descreveu uma conversão progressiva, marcada pela leitura de textos espirituais, pela oração diante de imagens de Cristo e pela descoberta da misericórdia divina. A experiência não a afastou da vida concreta: fortaleceu nela o desejo de uma oração mais fiel, de humildade e de serviço à Igreja.',
        'A oração, para Teresa, é relação de amizade com Deus, estando muitas vezes a sós com quem sabemos que nos ama. Essa definição não reduz a oração a sentimento agradável. Ela conheceu aridez, distração, contradições interiores e dificuldades de discernimento; por isso insistia na perseverança e na humildade.'
      ]),
      SaintProfileSection(id: 'reforma', title: 'A reforma do Carmelo', paragraphs: [
        'Em 1562 fundou o convento de São José, em Ávila, com uma forma de vida mais recolhida e comunitária. Desejava recuperar a simplicidade, a oração e a pobreza do Carmelo. A reforma enfrentou resistências e exigiu negociações com autoridades civis e eclesiásticas, viagens difíceis e grande habilidade prática.',
        'Teresa trabalhou com São João da Cruz na renovação da família carmelita. A reforma masculina e feminina encontrou obstáculos e tensões internas, mas deu origem aos Carmelitas Descalços. Sua ação demonstra que a vida contemplativa não é passividade: exigiu planejamento, governo, cartas, deslocamentos e cuidado com as comunidades.'
      ]),
      SaintProfileSection(id: 'fundacoes', title: 'Fundações e governo espiritual', paragraphs: [
        'Ao longo de quase duas décadas, Teresa fundou diversos mosteiros em cidades espanholas. Viajava em condições difíceis e mantinha correspondência extensa com religiosas, confessores, autoridades e amigos. Suas cartas revelam humor, prudência, realismo e atenção às necessidades materiais das comunidades.',
        'Como superiora, buscava equilibrar recolhimento e caridade fraterna. A reforma não deveria produzir orgulho espiritual nem desprezo pelos outros. Teresa insistia que o amor a Deus se comprova no amor concreto às irmãs, na paciência diante das contrariedades e na fidelidade aos compromissos cotidianos.'
      ]),
      SaintProfileSection(id: 'obras', title: 'Escritos e doutrina espiritual', paragraphs: [
        'O Livro da Vida apresenta sua experiência espiritual e o caminho de discernimento que percorreu. O Caminho de Perfeição foi escrito para suas irmãs e trata da oração, do Pai-Nosso, da humildade e da caridade comunitária. O Castelo Interior, também conhecido como Moradas, descreve a vida espiritual por meio da imagem de um castelo com diversos aposentos, cujo centro é Deus.',
        'As Fundações narram o nascimento de novas comunidades; as cartas mostram a Teresa organizadora, conselheira e amiga. Sua doutrina é profundamente bíblica e cristocêntrica: a oração conduz ao amor e à disponibilidade para servir, não à busca de fenômenos extraordinários.'
      ]),
      SaintProfileSection(id: 'morte', title: 'Últimos anos e reconhecimento', paragraphs: [
        'Teresa morreu em Alba de Tormes em 4 de outubro de 1582, durante a reforma do calendário gregoriano. Foi canonizada por Gregório XV em 1622. Em 1970, Paulo VI a proclamou Doutora da Igreja, a primeira mulher a receber esse título.',
        'Seu legado espiritual é especialmente importante para a teologia da oração e da vida contemplativa. A Igreja a celebra em 15 de outubro. A experiência de Teresa recorda que a maturidade espiritual não se mede pela quantidade de visões, mas pela transformação da pessoa em humildade, liberdade interior e caridade.'
      ])
    ],
    works: [
      SaintWork(title: 'Livro da Vida', kind: 'Autobiografia espiritual', description: 'Relato de sua conversão, oração, experiências místicas e discernimento eclesial.'),
      SaintWork(title: 'Caminho de Perfeição', kind: 'Formação espiritual', description: 'Instrução às carmelitas sobre oração, humildade, caridade e vida comunitária.'),
      SaintWork(title: 'Castelo Interior ou Moradas', kind: 'Mística cristã', description: 'Exposição do itinerário da alma até a união com Deus, descrita por meio da imagem do castelo.'),
      SaintWork(title: 'Fundações', kind: 'História e espiritualidade', description: 'Narrativa das fundações carmelitas e orientações sobre a vida das comunidades.'),
      SaintWork(title: 'Cartas', kind: 'Correspondência', description: 'Cartas sobre governo, discernimento, amizade espiritual e questões práticas.')
    ],
    legacy: [
      'A oração como amizade e relação perseverante com Deus.',
      'A humildade como verdade diante de Deus e de si mesmo.',
      'A caridade fraterna como critério de autenticidade espiritual.',
      'A contemplação cristã como caminho que conduz ao serviço.'
    ],
    sources: [
      'Bento XVI, Audiência Geral de 2 de fevereiro de 2011: Santa Teresa de Ávila (Vaticano).',
      'Santa Teresa de Jesus, Livro da Vida; Caminho de Perfeição; Castelo Interior; Fundações.',
    ],
    quotes: [
      SaintProfileQuote(text: 'Nada te perturbe, nada te espante; tudo passa, Deus não muda.', source: 'Poema “Nada te turbe”, tradicionalmente atribuído a Teresa.', note: 'A atribuição é tradicional; não é usada como prova biográfica.'),
      SaintProfileQuote(text: 'Só Deus basta.', source: 'Poema “Nada te turbe”, tradicionalmente atribuído a Teresa.', note: 'A atribuição é tradicional.'),
    ],
  ),
  'teresinha': SaintProfile(
    sections: [
      SaintProfileSection(id: 'origens', title: 'Família e infância em Lisieux', paragraphs: [
        'Marie-Françoise-Thérèse Martin nasceu em Alençon, França, em 2 de janeiro de 1873. Seus pais, Luís e Zélia Martin, foram canonizados em 2015. Teresa era a caçula de nove filhos, dos quais cinco chegaram à idade adulta. A família cultivava a oração e a vida sacramental, mas também conheceu luto, doença e dificuldades.',
        'Depois da morte de Zélia, quando Teresa tinha quatro anos, a família mudou-se para Lisieux. Ela encontrou nas irmãs mais velhas referências afetivas e espirituais. A infância teve momentos de fragilidade e sensibilidade intensa; suas próprias lembranças mostram que a santidade não começou como uma trajetória sem conflitos.'
      ]),
      SaintProfileSection(id: 'vocacao', title: 'O desejo de entrar no Carmelo', paragraphs: [
        'Teresa desejou entrar no Carmelo de Lisieux ainda muito jovem. Encontrou resistência devido à idade e precisou recorrer a autoridades eclesiásticas para obter autorização. Em novembro de 1887, durante uma peregrinação a Roma com o pai e a irmã Celina, pediu ao papa Leão XIII permissão para entrar, mas recebeu a orientação de aguardar o discernimento dos superiores.',
        'Foi admitida no Carmelo em abril de 1888, com quinze anos. Sua vida passou a ser marcada pela oração, pelo trabalho cotidiano, pela vida comunitária e pela oferta de si a Deus. Não realizou grandes viagens missionárias nem fundou instituições; sua missão foi vivida no interior da clausura, com uma compreensão profundamente eclesial do amor.'
      ]),
      SaintProfileSection(id: 'pequena-via', title: 'A pequena via', paragraphs: [
        'Teresa desenvolveu o caminho espiritual que ficou conhecido como pequena via ou caminho da infância espiritual. Não se trata de infantilismo ou de ausência de responsabilidade. É confiança radical na misericórdia de Deus, acompanhada do reconhecimento da própria pobreza e da disposição de realizar com amor os deveres pequenos e concretos.',
        'Ela desejava ser santa, mas reconhecia que não possuía forças para grandes feitos. Em vez de buscar obras extraordinárias, entregava a Deus cada gesto, cada contrariedade e cada ato de caridade. A pequena via ensina que a santidade é obra da graça e que a confiança não dispensa a fidelidade.'
      ]),
      SaintProfileSection(id: 'provas', title: 'Provação da fé e sofrimento', paragraphs: [
        'Nos últimos anos, Teresa adoeceu de tuberculose e viveu intenso sofrimento físico. Também atravessou uma provação espiritual em que experimentou a dificuldade de sentir a presença de Deus e a tentação de interpretar a morte como aniquilamento. Em seus escritos, essa luta aparece ligada à solidariedade com aqueles que não conseguem crer ou esperar.',
        'A provação não foi apresentada por ela como vitória emocional fácil. Teresa procurou permanecer na fé por decisão e confiança, oferecendo seu sofrimento e rezando pelos que estavam afastados de Deus. A Igreja reconhece nesse testemunho uma experiência de esperança vivida em condições muito difíceis.'
      ]),
      SaintProfileSection(id: 'escritos', title: 'Manuscritos autobiográficos e missão', paragraphs: [
        'Teresa escreveu três manuscritos autobiográficos, reunidos posteriormente sob o título História de uma Alma. Eles foram preparados em contextos distintos e não são um diário contínuo escrito com a intenção original de publicação. A edição posterior organizou os textos e teve papel importante na difusão de sua espiritualidade.',
        'Teresa desejava ser missionária e compreendeu sua vocação como amor no coração da Igreja. Em seus escritos, descreveu a caridade como aquilo que anima todos os estados e ministérios. Foi reconhecida como padroeira das missões, embora tenha vivido toda a vida adulta no Carmelo de Lisieux.'
      ]),
      SaintProfileSection(id: 'morte', title: 'Morte e reconhecimento eclesial', paragraphs: [
        'Teresa morreu em 30 de setembro de 1897, aos vinte e quatro anos. Foi canonizada por Pio XI em 1925 e proclamada Doutora da Igreja por João Paulo II em 1997. Sua memória litúrgica é celebrada em 1º de outubro.',
        'A influência de Teresa alcança pessoas de diferentes condições de vida porque sua doutrina não exige feitos excepcionais. Ela convida a confiar na graça, amar concretamente e encontrar Deus nas tarefas ordinárias. A Igreja reconhece nela uma mestra de esperança, confiança e caridade.'
      ])
    ],
    works: [
      SaintWork(title: 'História de uma Alma', kind: 'Autobiografia espiritual', description: 'Conjunto dos três manuscritos autobiográficos que revelam sua infância, vocação, pequena via e provação da fé.'),
      SaintWork(title: 'Cartas', kind: 'Correspondência', description: 'Correspondência com familiares, religiosas e missionários, especialmente sobre confiança, oração e missão.'),
      SaintWork(title: 'Poesias e orações', kind: 'Espiritualidade', description: 'Textos poéticos e orações que expressam sua entrega a Cristo e seu desejo de amar no coração da Igreja.')
    ],
    legacy: [
      'Pequena via: confiança filial e entrega nas coisas pequenas.',
      'Santidade como resposta à graça, não como conquista autossuficiente.',
      'Amor como vocação que sustenta todos os ministérios da Igreja.',
      'Esperança que permanece mesmo na provação e na aridez.'
    ],
    sources: [
      'Santa Teresa do Menino Jesus, Manuscritos autobiográficos (História de uma Alma).',
      'Santa Teresa do Menino Jesus, Cartas e poesias.',
      'João Paulo II, Divini Amoris Scientia (1997), proclamação de Santa Teresinha como Doutora da Igreja.',
    ],
    quotes: [
      SaintProfileQuote(text: 'No coração da Igreja, minha Mãe, serei o amor.', source: 'Manuscrito autobiográfico B, 3v.', note: 'Tradução do texto autobiográfico.'),
      SaintProfileQuote(text: 'A minha vocação é o amor!', source: 'Manuscrito autobiográfico B, 3v.', note: 'Tradução do texto autobiográfico.'),
    ],
  ),
  'joao-paulo-ii': SaintProfile(
    sections: [
      SaintProfileSection(id: 'origens', title: 'Wadowice e a formação', paragraphs: [
        'Karol Józef Wojtyła nasceu em 18 de maio de 1920 em Wadowice, na Polônia. Foi o mais novo dos três filhos de Karol Wojtyła e Emilia Kaczorowska. Perdeu a mãe ainda criança e, alguns anos depois, o irmão Edmund. A morte do pai, em 1941, deixou-o sem familiares imediatos. Essas perdas marcaram sua vida, mas não devem ser usadas como explicação simplista para toda a sua personalidade.',
        'Estudou em Cracóvia e interessou-se por literatura, teatro e filosofia. Durante a ocupação nazista da Polônia, trabalhou em uma pedreira e depois numa fábrica química para evitar a deportação e manter-se próximo da vida clandestina. Participou de atividades culturais e religiosas discretas, num contexto em que a educação superior e a vida eclesial eram severamente ameaçadas.'
      ]),
      SaintProfileSection(id: 'sacerdocio', title: 'Vocação sacerdotal e ministério na Polônia', paragraphs: [
        'Wojtyła iniciou a formação sacerdotal em um seminário clandestino dirigido pelo arcebispo Adam Sapieha. Foi ordenado sacerdote em 1º de novembro de 1946 e enviado a Roma para estudos. Obteve doutorado em teologia e aprofundou questões sobre a experiência humana, a moral e a relação entre pessoa e vocação.',
        'Ao retornar à Polônia, trabalhou na pastoral universitária e juvenil, acompanhando grupos de estudantes e famílias. Foi professor de ética e teologia moral, bispo auxiliar de Cracóvia em 1958, arcebispo em 1964 e cardeal em 1967. Participou do Concílio Vaticano II e contribuiu especialmente para os debates sobre a Igreja no mundo contemporâneo e a dignidade da pessoa humana.'
      ]),
      SaintProfileSection(id: 'pontificado', title: 'Eleição e pontificado', paragraphs: [
        'Foi eleito papa em 16 de outubro de 1978, adotando o nome João Paulo II. Seu pontificado, um dos mais longos da história, foi marcado por viagens apostólicas, encontros com povos de diferentes continentes, defesa da dignidade humana e grande esforço de evangelização. A queda dos regimes comunistas no Leste Europeu ocorreu em contexto complexo, no qual sua voz teve influência moral, mas não pode ser explicada por um único agente.',
        'João Paulo II publicou encíclicas sobre Cristo, o Espírito Santo, a moral, a fé e a razão, o trabalho, a vida e a missão da Igreja. Convocou encontros mundiais de jovens, fortaleceu o diálogo inter-religioso e promoveu iniciativas ecumênicas. Seu magistério foi amplo e incluiu também decisões e controvérsias que precisam ser estudadas à luz dos textos oficiais e do contexto histórico.'
      ]),
      SaintProfileSection(id: 'doutrina', title: 'Pessoa humana, família e teologia do corpo', paragraphs: [
        'Um eixo importante de seu pensamento foi a dignidade da pessoa humana. Em suas catequeses sobre o amor humano, posteriormente conhecidas como Teologia do Corpo, refletiu sobre a criação do homem e da mulher, o sentido esponsal do corpo, a liberdade e a vocação ao amor. A intenção era apresentar uma visão integral da pessoa, sem reduzi-la a objeto de uso ou a realidade apenas biológica.',
        'Na moral, insistiu na relação entre verdade e liberdade. A liberdade não é simples capacidade de escolher qualquer coisa, mas capacidade de escolher o bem. Sua reflexão sobre a vida humana, a família e a responsabilidade social influenciou o ensino católico contemporâneo.'
      ]),
      SaintProfileSection(id: 'sofrimento', title: 'Atentado, doença e últimos anos', paragraphs: [
        'Em 13 de maio de 1981, João Paulo II sofreu um atentado na Praça de São Pedro e sobreviveu. Depois disso, enfrentou problemas de saúde e limitações físicas crescentes. Continuou exercendo o ministério público, embora suas condições tenham se deteriorado nos últimos anos.',
        'Nos últimos tempos, tornou-se um testemunho público de sofrimento e fragilidade. Não ocultou a doença nem tratou a velhice como perda de dignidade. Morreu em 2 de abril de 2005, na véspera do Domingo da Divina Misericórdia. Foi beatificado em 2011 e canonizado em 2014.'
      ]),
      SaintProfileSection(id: 'legado', title: 'Legado e recepção', paragraphs: [
        'A Igreja celebra sua memória em 22 de outubro, data de início de seu pontificado. Seu legado inclui o impulso missionário, as catequeses sobre a pessoa humana, o magistério social, os encontros com jovens e a defesa da liberdade religiosa. Seu pontificado também é objeto de pesquisa histórica, especialmente em relação ao governo da Igreja, às respostas institucionais a crises e às relações internacionais.',
        'A veneração de um santo não impede a pesquisa histórica nem exige que todos os aspectos de seu governo sejam considerados irrepreensíveis. A canonização reconhece sua santidade de vida e seu testemunho cristão; a análise histórica permanece necessária para compreender decisões, contextos e limites humanos.'
      ])
    ],
    works: [
      SaintWork(title: 'Redemptor Hominis', kind: 'Encíclica', description: 'Primeira encíclica do pontificado, centrada em Cristo Redentor e na dignidade do ser humano.'),
      SaintWork(title: 'Veritatis Splendor', kind: 'Encíclica moral', description: 'Reflexão sobre liberdade, verdade moral, consciência e mandamentos.'),
      SaintWork(title: 'Fides et Ratio', kind: 'Encíclica', description: 'Estuda a relação entre fé e razão e a busca humana pela verdade.'),
      SaintWork(title: 'Evangelium Vitae', kind: 'Encíclica', description: 'Apresenta o valor inviolável da vida humana e a responsabilidade da sociedade em protegê-la.'),
      SaintWork(title: 'Teologia do Corpo', kind: 'Catequeses', description: 'Conjunto de catequeses sobre a criação, o corpo, o matrimônio e a vocação humana ao amor.')
    ],
    legacy: [
      'A dignidade da pessoa humana como fundamento da vida social e moral.',
      'A relação entre liberdade e verdade.',
      'A vocação ao amor e a dimensão pessoal do corpo.',
      'A missão evangelizadora e o diálogo com os povos.'
    ],
    sources: [
      'Santa Sé, Perfil biográfico de João Paulo II (Vaticano).',
      'João Paulo II, Redemptor Hominis; Veritatis Splendor; Fides et Ratio; Evangelium Vitae.',
      'Documentos oficiais do Concílio Vaticano II e do pontificado.',
    ],
    quotes: [
      SaintProfileQuote(text: 'Não tenhais medo! Abri, antes, escancarai as portas a Cristo!', source: 'Homilia na inauguração do pontificado, 22 de outubro de 1978.', note: 'Tradução da homilia oficial.'),
      SaintProfileQuote(text: 'O homem não pode viver sem amor.', source: 'Redemptor Hominis, 10.', note: 'Tradução do texto da encíclica.'),
    ],
  ),
  'damaso': SaintProfile(
    sections: [
      SaintProfileSection(id: 'origens', title: 'Origens e serviço em Roma', paragraphs: [
        'As fontes sobre a juventude de Dâmaso são limitadas. Nasceu por volta de 305 e esteve ligado desde cedo à comunidade cristã de Roma. Seu pai, Antônio, teria servido como presbítero; Dâmaso exerceu funções de diácono e trabalhou na igreja ligada à memória de São Lourenço. A falta de dados biográficos mais completos é comum para cristãos do século IV e deve ser reconhecida, não preenchida com episódios inventados.',
        'Durante o pontificado de Libério, Dâmaso acompanhou as tensões que afetavam a Igreja romana no contexto das controvérsias arianas e das pressões imperiais. Sua experiência pastoral e administrativa o tornou uma figura conhecida na comunidade antes de sua eleição.'
      ]),
      SaintProfileSection(id: 'pontificado', title: 'Eleição e desafios do pontificado', paragraphs: [
        'Eleito bispo de Roma em 1º de outubro de 366, Dâmaso enfrentou uma disputa com os partidários de Ursino, que também reivindicou a cátedra. A rivalidade entre grupos provocou violência em Roma e envolveu as autoridades civis. As fontes sobre os confrontos são parciais: algumas provêm de adversários do papa, por isso os historiadores comparam os relatos antes de estabelecer conclusões.',
        'Ao longo de seu pontificado, até 384, Dâmaso procurou afirmar a fé nicena contra correntes que negavam a plena divindade do Filho e do Espírito Santo. Manteve contatos com bispos do Oriente e apoiou a recepção da fé trinitária professada em Constantinopla em 381. Não participou pessoalmente desse concílio, mas sua atuação se insere na defesa da comunhão doutrinal da Igreja.'
      ]),
      SaintProfileSection(id: 'martires', title: 'A memória dos mártires', paragraphs: [
        'Dâmaso promoveu a restauração e ornamentação de sepulturas de mártires romanos e compôs epigramas latinos em sua homenagem. Esses poemas foram gravados em placas de mármore com caracteres elegantes associados ao calígrafo Filócalo. Os textos recordam o testemunho dos mártires e ajudam a reconstruir a memória litúrgica e comunitária da Igreja romana do século IV.',
        'Essa iniciativa não foi apenas decorativa. Ao visitar os túmulos e ler as inscrições, os cristãos eram convidados a recordar a fidelidade dos que deram a vida por Cristo e a compreender a própria identidade como comunidade que recebeu a fé dos apóstolos e dos mártires.'
      ]),
      SaintProfileSection(id: 'jeronimo', title: 'Jerônimo e o trabalho bíblico', paragraphs: [
        'Dâmaso chamou Jerônimo a Roma e o teve como secretário e colaborador. Pediu-lhe aconselhamento sobre questões textuais e revisão de traduções latinas dos Evangelhos. O trabalho de Jerônimo prosseguiu depois, sobretudo na Terra Santa, e deu origem à tradução e revisão bíblica conhecida como Vulgata. É correto reconhecer o apoio de Dâmaso, mas não atribuir a ele a autoria da Vulgata.',
        'O chamado Decreto de Dâmaso e a atribuição de uma lista canônica ao sínodo romano de 382 são questões de história textual complexas. Não devem ser apresentadas como se o papa tivesse promulgado sozinho, naquele ano, uma definição dogmática definitiva do cânon. A história da recepção dos livros bíblicos é mais ampla e atravessa diferentes sínodos e concílios.'
      ]),
      SaintProfileSection(id: 'morte', title: 'Morte e legado', paragraphs: [
        'Dâmaso morreu em 11 de dezembro de 384. A Igreja celebra sua memória nessa data. Seu legado está ligado à defesa da fé nicena, ao cuidado com as sepulturas dos mártires e ao apoio ao trabalho bíblico de Jerônimo. A documentação é menos extensa do que a de grandes autores posteriores; por isso, uma biografia responsável precisa ser mais breve e explicitar o que permanece incerto.'
      ]),
    ],
    sources: [
      'Santa Sé, perfil biográfico de Dâmaso I, 37º Papa.',
      'Governadoria do Estado da Cidade do Vaticano, “11 de dezembro: São Dâmaso, Papa”.',
      'Inscrições damasianas; testemunhos de São Jerônimo.',
    ],
    works: [
      SaintWork(title: 'Epigramas damasianos', kind: 'Inscrições e poesia', description: 'Poemas latinos compostos em honra de mártires e ligados à restauração de seus lugares de sepultura.'),
      SaintWork(title: 'Apoio à revisão dos Evangelhos latinos', kind: 'Patrocínio eclesiástico', description: 'Dâmaso pediu a Jerônimo orientação e revisão textual; a Vulgata foi trabalho posterior e mais amplo do próprio Jerônimo.'),
      SaintWork(title: 'Cartas e decisões sinodais', kind: 'Governo pastoral', description: 'Testemunhos de sua atuação doutrinal e da comunhão entre as Igrejas no século IV.'),
    ],
    legacy: [
      'Defesa da fé nicena em meio às controvérsias trinitárias do século IV.',
      'Memória litúrgica dos mártires e preservação de suas sepulturas.',
      'Apoio ao estudo cuidadoso das Escrituras por meio de Jerônimo.',
    ],
  ),
  'leao-magno': SaintProfile(
    sections: [
      SaintProfileSection(id: 'origens', title: 'Formação e serviço antes do pontificado', paragraphs: [
        'Leão nasceu provavelmente na Itália central, por volta do início do século V. As fontes dizem pouco sobre sua infância e família. Antes de ser eleito bispo de Roma, era diácono e colaborador de papas anteriores, exercendo funções de administração e diplomacia. A experiência o preparou para um ministério que exigiria tanto discernimento doutrinal quanto habilidade pastoral.',
        'Em 440, enquanto se encontrava em missão na Gália, foi eleito bispo de Roma. Seu pontificado se estendeu até 461 e atravessou a crise política do Ocidente romano, com instabilidade imperial, invasões e dificuldades sociais. Leão procurou manter a unidade da Igreja, corrigir abusos e orientar os fiéis por meio da pregação.'
      ]),
      SaintProfileSection(id: 'calcedonia', title: 'O Tomo a Flaviano e a fé em Cristo', paragraphs: [
        'A controvérsia cristológica do século V envolvia a maneira de expressar a unidade de Jesus Cristo e a distinção entre sua divindade e sua humanidade. Leão escreveu a carta conhecida como Tomo a Flaviano, na qual afirma que o mesmo Cristo é verdadeiro Deus e verdadeiro homem. Suas duas naturezas permanecem distintas sem dividir a única Pessoa do Filho.',
        'A carta foi recebida com grande importância no Concílio de Calcedônia, em 451. A definição conciliar confessou Cristo em duas naturezas, sem confusão, mudança, divisão ou separação. A contribuição de Leão não deve ser isolada do trabalho dos bispos reunidos no concílio, mas mostra sua influência teológica e sua atenção à unidade da fé apostólica.'
      ]),
      SaintProfileSection(id: 'pastor', title: 'Governo pastoral e vida litúrgica', paragraphs: [
        'Leão escreveu numerosas cartas a bispos, presbíteros e autoridades, tratando de disciplina eclesiástica, ordenações, controvérsias doutrinais, penitência e organização pastoral. Sua correspondência revela um papa que compreendia a função de Roma como serviço à unidade, mas também precisava resolver problemas concretos em comunidades distantes.',
        'Seus sermões para o Natal, a Epifania, a Quaresma e a Páscoa contribuíram para a formação da teologia e da liturgia ocidentais. Leão contempla o mistério da Encarnação como fundamento da dignidade humana: o Filho assume a nossa natureza para nos reconciliar com o Pai e nos tornar participantes de sua vida.'
      ]),
      SaintProfileSection(id: 'roma', title: 'A diplomacia diante das invasões', paragraphs: [
        'Em 452, Leão encontrou-se com Átila, líder dos hunos, numa missão diplomática que contribuiu para evitar naquele momento um ataque a Roma. A tradição atribui grande importância ao encontro, mas o resultado também dependeu de fatores militares, políticos e logísticos. Em 455, Roma foi saqueada pelos vândalos; as fontes registram esforços de Leão para limitar a violência e proteger pessoas e lugares sagrados.',
        'Esses episódios mostram que o ministério do papa também tinha consequências públicas num tempo em que a autoridade imperial estava enfraquecida. Leão não foi um comandante militar; foi um pastor e diplomata que procurou proteger a população e preservar a vida eclesial em circunstâncias extremas.'
      ]),
      SaintProfileSection(id: 'legado', title: 'Morte e legado', paragraphs: [
        'Leão morreu em 10 de novembro de 461. Foi reconhecido como Doutor da Igreja e é celebrado como Leão Magno. Sua memória permanece ligada à confissão de Cristo verdadeiro Deus e verdadeiro homem, ao serviço da unidade e à pregação sobre a Encarnação. Seus sermões e cartas continuam sendo fontes importantes para conhecer a Igreja do século V.'
      ]),
    ],
    sources: [
      'São Leão Magno, Tomo a Flaviano (Epístola 28).',
      'Concílio de Calcedônia (451), definição da fé cristológica.',
      'São Leão Magno, Sermões e cartas.',
    ],
    works: [
      SaintWork(title: 'Tomo a Flaviano', kind: 'Cristologia', description: 'Carta que explica a unidade da Pessoa de Cristo e a permanência das naturezas divina e humana.'),
      SaintWork(title: 'Sermões litúrgicos', kind: 'Pregação', description: 'Homilias sobre Natal, Epifania, Quaresma, Paixão e Páscoa, com forte ênfase no mistério da Encarnação.'),
      SaintWork(title: 'Cartas pastorais', kind: 'Magistério e governo', description: 'Correspondência sobre doutrina, disciplina, sacramentos e unidade da Igreja.'),
    ],
    legacy: [
      'A formulação cristológica recebida em Calcedônia.',
      'O ministério de Roma entendido como serviço à unidade da Igreja.',
      'A dignidade humana iluminada pela Encarnação do Filho de Deus.',
    ],
  ),
  'basilio': SaintProfile(
    sections: [
      SaintProfileSection(id: 'origens', title: 'Família e formação em Cesareia', paragraphs: [
        'Basílio nasceu por volta de 330 em Cesareia da Capadócia, numa família cristã. Entre seus parentes estiveram Macrina, sua avó, Emélia, sua mãe, sua irmã Macrina e seus irmãos Gregório de Nissa e Pedro de Sebaste. A formação familiar reuniu cultura, fé e vida comunitária. Estudou em Cesareia, Constantinopla e Atenas, onde se tornou amigo de Gregório de Nazianzo.',
        'Depois de ensinar retórica, Basílio passou por um processo de conversão e decidiu dedicar-se à vida ascética. Visitou comunidades monásticas do Egito, Palestina, Síria e Mesopotâmia. Conheceu diversas experiências de oração e vida comum e procurou organizar uma forma de monaquismo que unisse contemplação, trabalho, obediência e serviço fraterno.'
      ]),
      SaintProfileSection(id: 'monasticismo', title: 'Vida ascética e regras monásticas', paragraphs: [
        'Ao retornar à Capadócia, Basílio reuniu discípulos e organizou comunidades de vida comum. Suas orientações, conhecidas como Regras, não apresentam a vida monástica como fuga individual do mundo: insistem na caridade, na oração, na leitura da Escritura e na ajuda mútua. O monge deve viver em comunidade para que a humildade e o amor sejam exercidos concretamente.',
        'A tradição monástica oriental recebeu profundamente sua orientação. Basílio é por isso lembrado como um dos grandes legisladores do monaquismo, embora a vida monástica posterior tenha sido formada também por muitas outras experiências, mosteiros e autores.'
      ]),
      SaintProfileSection(id: 'bispo', title: 'Bispo de Cesareia e defesa da fé', paragraphs: [
        'Basílio foi ordenado presbítero e, em 370, tornou-se bispo de Cesareia. Seu episcopado ocorreu durante as controvérsias arianas, que colocavam em questão a plena divindade do Filho. Basílio sustentou a fé nicena e trabalhou em comunhão com outros bispos para esclarecer a linguagem da fé trinitária.',
        'Em Sobre o Espírito Santo, defendeu que o Espírito Santo pertence à mesma glória e adoração do Pai e do Filho. Sua reflexão contribuiu para a recepção e a precisão da doutrina trinitária no século IV. Não escreveu sozinho a formulação que a Igreja viria a professar: atuou dentro de um amplo processo conciliar e teológico.'
      ]),
      SaintProfileSection(id: 'caridade', title: 'A Basiliad e a caridade organizada', paragraphs: [
        'Basílio organizou em Cesareia um complexo de assistência conhecido como Basiliad, que acolhia doentes, pobres, viajantes e pessoas sem recursos. A iniciativa expressava sua convicção de que a fé deve tornar-se cuidado concreto. A caridade não era um acessório da vida espiritual, mas uma consequência da confissão de que todos os seres humanos são criados por Deus.',
        'Suas homilias sobre a riqueza e a justiça criticam a acumulação indiferente às necessidades do próximo. Basílio pedia que os bens fossem usados em benefício dos necessitados e que a comunidade cristã não tratasse a pobreza como destino inevitável de quem sofre.'
      ]),
      SaintProfileSection(id: 'escritos', title: 'Obras, liturgia e últimos anos', paragraphs: [
        'Basílio deixou tratados teológicos, homilias sobre a criação, cartas, textos ascéticos e orientações pastorais. A tradição bizantina associa seu nome à Anáfora de São Basílio, utilizada em celebrações específicas do ano litúrgico. Seu trabalho uniu o estudo, a oração, a defesa da fé e a organização da vida da Igreja.',
        'Morreu em 1º de janeiro de 379, segundo a data tradicional. A Igreja latina celebra sua memória em 2 de janeiro, junto com São Gregório de Nazianzo. É reconhecido como Doutor da Igreja e venerado no Oriente e no Ocidente como um dos grandes Padres capadócios.'
      ]),
    ],
    sources: [
      'São Gregório de Nazianzo, Oração 43, Discurso fúnebre de São Basílio.',
      'São Basílio, Sobre o Espírito Santo; Regras Morais; homilias e cartas.',
    ],
    works: [
      SaintWork(title: 'Sobre o Espírito Santo', kind: 'Teologia trinitária', description: 'Defesa da divindade do Espírito Santo e de sua dignidade na adoração da Igreja.'),
      SaintWork(title: 'Hexaêmeron', kind: 'Homilias bíblicas', description: 'Homilias sobre os seis dias da criação, interpretando Gênesis e a bondade do mundo criado.'),
      SaintWork(title: 'Regras monásticas', kind: 'Vida consagrada', description: 'Orientações para a vida comunitária, a oração, a caridade e a obediência.'),
      SaintWork(title: 'Cartas', kind: 'Pastoral e teologia', description: 'Correspondência sobre a unidade da Igreja, a disciplina, a doutrina e a vida cristã.'),
    ],
    legacy: [
      'A fé na divindade do Espírito Santo.',
      'A vida monástica como caridade vivida em comunidade.',
      'A assistência organizada aos pobres e doentes como dever cristão.',
    ],
  ),

  'pedro': SaintProfile(
    sections: [
      SaintProfileSection(id: 'origens', title: 'Simão, pescador da Galileia', paragraphs: [
        "Simão, filho de João ou Jonas segundo as tradições textuais dos Evangelhos, era pescador da Galileia. Vivia ligado ao ambiente do lago e trabalhava com seu irmão André. Os Evangelhos situam sua casa em Cafarnaum, e João associa sua origem a Betsaida. O Novo Testamento não oferece uma biografia juvenil detalhada; o que conhecemos começa com o encontro com Jesus e o chamado para segui-lo.",
        "Jesus lhe deu o nome de Cefas, traduzido como Pedro. O nome novo antecipa uma missão, mas não significa que Simão já estivesse pronto ou livre de fraquezas. Os Evangelhos mostram um discípulo impulsivo, capaz de grande generosidade e também de incompreensão."
      ]),
      SaintProfileSection(id: 'discipulado', title: 'O chamado, a confissão e a cruz', paragraphs: [
        "Pedro aparece entre os discípulos mais próximos de Jesus. Está presente em momentos decisivos, como a transfiguração e a oração no Getsêmani. Em Cesareia de Filipe, confessa que Jesus é o Cristo; pouco depois, rejeita a ideia de um Messias que sofre e é corrigido pelo próprio Senhor. A fé precisa amadurecer e aceitar o caminho da cruz.",
        "Na Última Ceia, promete fidelidade, mas durante a Paixão nega conhecer Jesus. Os Evangelhos não escondem sua queda. Depois da Ressurreição, João narra o encontro à beira do lago, no qual Jesus lhe confia o cuidado de suas ovelhas e o chama novamente a segui-lo."
      ]),
      SaintProfileSection(id: 'igreja', title: 'Pedro nos Atos dos Apóstolos', paragraphs: [
        "Nos primeiros capítulos dos Atos, Pedro assume papel de destaque na comunidade de Jerusalém. Anuncia a Ressurreição em Pentecostes, participa da organização da comunidade, enfrenta perseguições e testemunha a ação de Deus. Sua autoridade não é apresentada como independência em relação aos outros apóstolos, mas como serviço à missão recebida de Cristo.",
        "A visita à casa de Cornélio é decisiva para a entrada dos gentios na Igreja. Pedro reconhece que Deus não faz acepção de pessoas e que o Espírito Santo também é concedido aos não judeus. No chamado Concílio de Jerusalém, sua experiência contribui para o discernimento comum sobre a missão universal.",
        "Paulo relata em Gálatas que houve um confronto público com Pedro em Antioquia sobre a convivência entre cristãos de origem judaica e gentílica. O episódio mostra que a autoridade apostólica não elimina a necessidade de correção fraterna e que a unidade da Igreja exige coerência com o Evangelho."
      ]),
      SaintProfileSection(id: 'roma', title: 'Roma e o testemunho final', paragraphs: [
        "A presença de Pedro em Roma e seu martírio nessa cidade pertencem à tradição cristã antiga, testemunhada por textos como a Primeira Carta de Clemente e por autores posteriores. O Novo Testamento não descreve seu processo nem informa uma data precisa de sua morte. A tradição situa o martírio no período de Nero, provavelmente na década de 60, e associa seu sepultamento à região do Vaticano.",
        "A antiga tradição segundo a qual Pedro teria sido crucificado de cabeça para baixo aparece em testemunhos posteriores e deve ser reconhecida como tradição, não como relato escrito nos Evangelhos. A memória de seu martírio tornou-se central para a Igreja de Roma e para a compreensão do serviço petrino à comunhão."
      ]),
      SaintProfileSection(id: 'legado', title: 'A missão petrina e o legado', paragraphs: [
        "A Igreja reconhece em Pedro o apóstolo a quem Cristo confiou uma missão particular de confirmar os irmãos e apascentar o rebanho. O primado petrino deve ser compreendido como serviço à unidade e à fidelidade apostólica, não como privilégio de domínio. A tradição católica vê na sucessão dos bispos de Roma a continuidade desse ministério.",
        "A Primeira Carta de Pedro é tradicionalmente atribuída ao apóstolo e encoraja comunidades provadas a permanecerem firmes na esperança. A Segunda Carta também é recebida no cânon como carta petrina, embora sua relação direta com a redação pessoal do apóstolo seja discutida por estudiosos. A Igreja celebra São Pedro em 29 de junho, juntamente com São Paulo."
      ])
    ],
    sources: [
      'Evangelhos: Mt 16,13-20; Lc 22,31-34; Jo 21,1-19.',
      'Atos dos Apóstolos 1–12; 15; Gálatas 2,11-14.',
      '1 Clemente 5; Santo Irineu, Contra as Heresias III, 3, 2; Eusébio, História Eclesiástica II, 25.',
      'Catecismo da Igreja Católica, 552–553; 880–882.',
    ],
    works: [
      SaintWork(title: 'Primeira Carta de Pedro', kind: 'Carta apostólica', description: 'Exortação à esperança, santidade e perseverança de comunidades cristãs provadas. Tradicionalmente atribuída ao apóstolo.'),
      SaintWork(title: 'Segunda Carta de Pedro', kind: 'Carta católica', description: 'Adverte contra falsos mestres e recorda a promessa da vinda do Senhor; sua história de composição é debatida.'),
      SaintWork(title: 'Testemunho apostólico', kind: 'Tradição da Igreja', description: 'Sua pregação e missão são preservadas sobretudo nos Evangelhos e nos Atos dos Apóstolos, não em uma autobiografia escrita.')
    ],
    legacy: [
      'A confissão de Jesus como Cristo e Filho do Deus vivo.',
      'A conversão de um discípulo frágil em pastor pela graça de Cristo.',
      'A missão de confirmar os irmãos e servir à unidade da Igreja.',
      'A abertura da comunidade apostólica à missão entre os gentios.'
    ],
    quotes: [
      SaintProfileQuote(text: 'Senhor, a quem iremos? Tu tens palavras de vida eterna.', source: 'Jo 6,68 — resposta de Pedro a Jesus.', note: 'Palavra preservada no Evangelho, não obra literária escrita por Pedro.'),
    ],
  ),
  'paulo': SaintProfile(
    sections: [
      SaintProfileSection(id: 'origens', title: 'Saulo de Tarso e a formação judaica', paragraphs: [
        "Saulo nasceu em Tarso, cidade importante da Cilícia, e foi formado na tradição judaica. Em suas cartas se apresenta como israelita, da tribo de Benjamim e fariseu quanto à Lei. Atos relata também sua cidadania romana. O ambiente de diáspora e a formação nas Escrituras de Israel ajudam a compreender sua linguagem e sua missão entre os povos.",
        "Antes de seguir Jesus, Saulo perseguiu a comunidade cristã, convencido de que defendia a fidelidade religiosa. Ele próprio reconhece essa história em suas cartas. A memória de sua antiga oposição não foi apagada: tornou-se parte de seu testemunho sobre a misericórdia que o alcançou."
      ]),
      SaintProfileSection(id: 'conversao', title: 'O encontro com Cristo', paragraphs: [
        "A experiência no caminho de Damasco transformou a direção de sua vida. Atos narra uma luz e uma voz que o confrontam com a perseguição aos discípulos; Paulo compreende que perseguir a Igreja é perseguir o próprio Cristo. As cartas descrevem esse acontecimento como revelação do Filho e chamado apostólico. A conversão não é simples mudança de opinião, mas encontro que reorganiza sua existência.",
        "Depois de um período inicial de recolhimento e discernimento, Paulo começa a anunciar Jesus. A comunidade cristã de Antioquia torna-se uma base importante para sua missão. Barnabé o acompanha e o integra à vida eclesial; sua vocação é vivida em comunhão, não como iniciativa isolada."
      ]),
      SaintProfileSection(id: 'missoes', title: 'Viagens missionárias e Igrejas', paragraphs: [
        "Paulo percorreu regiões da Ásia Menor e da Grécia, anunciando o Evangelho em sinagogas e cidades de cultura greco-romana. Fundou e acompanhou comunidades, formou colaboradores e manteve contato por meio de cartas. Entre seus companheiros estiveram Barnabé, Silas, Timóteo, Tito, Lucas e outros missionários.",
        "Sua missão enfrentou prisões, conflitos, naufrágios, rejeições e debates internos. Paulo não descreve uma carreira triunfal: insiste que a força do Evangelho se manifesta também na fraqueza do apóstolo. As comunidades precisavam aprender a viver a unidade apesar de diferenças sociais, culturais e de origem religiosa.",
        "O encontro de Jerusalém e as discussões sobre a circuncisão dos gentios foram decisivos para a missão. Paulo defendeu que os não judeus não deveriam ser obrigados a assumir os sinais rituais da antiga aliança para pertencer a Cristo. A unidade, contudo, não eliminava a comunhão com os apóstolos e a responsabilidade de construir uma Igreja reconciliada."
      ]),
      SaintProfileSection(id: 'teologia', title: 'O pensamento de Paulo', paragraphs: [
        "A teologia paulina está centrada na morte e Ressurreição de Jesus. A justificação é dom da graça acolhido na fé; o Batismo une a pessoa à morte e à vida de Cristo; o Espírito forma uma comunidade em que os dons existem para o bem comum. A liberdade cristã não é licença para o egoísmo, mas capacidade de amar e servir.",
        "Paulo desenvolve a imagem da Igreja como Corpo de Cristo, reflete sobre a Eucaristia, o matrimônio, a ressurreição dos mortos, a esperança e a vida moral. Suas cartas respondem a problemas concretos, por isso devem ser lidas em contexto, sem transformar frases isoladas em fórmulas que contradigam a unidade do Evangelho.",
        "Sete cartas são geralmente reconhecidas pela pesquisa histórica como indiscutivelmente paulinas: Romanos, 1 e 2 Coríntios, Gálatas, Filipenses, 1 Tessalonicenses e Filemon. Outras cartas do cânon são tradicionalmente paulinas, mas a autoria direta é debatida. A Igreja as recebe como Escritura inspirada, e a questão histórica não altera sua recepção canônica."
      ]),
      SaintProfileSection(id: 'prisao', title: 'Prisão, chegada a Roma e martírio', paragraphs: [
        "Atos termina com Paulo em Roma, vivendo sob custódia e anunciando o Reino. As cartas preservam referências a prisões, julgamentos e sofrimento. A tradição antiga afirma que foi martirizado em Roma durante a perseguição de Nero, provavelmente na década de 60. Ao contrário de Pedro, por ser cidadão romano, a tradição diz que foi decapitado; os detalhes pertencem ao testemunho antigo, não a uma narrativa do livro dos Atos.",
        "Paulo não deixou um relato de sua morte. Sua influência, porém, atravessou todas as gerações cristãs. A Igreja celebra sua memória em 29 de junho com Pedro e dedica a ele a festa da Conversão em 25 de janeiro."
      ])
    ],
    sources: [
      'Atos dos Apóstolos 9; 13–28; Gálatas 1–2.',
      'Cartas paulinas, especialmente Romanos, 1 Coríntios, Gálatas, Filipenses e 2 Coríntios.',
      'São Clemente de Roma, 1 Clemente 5; Santo Irineu, Contra as Heresias III, 3, 2.',
      'Bento XVI, Catequeses sobre São Paulo, Audiências Gerais de 2008 (Vaticano).',
      'Catecismo da Igreja Católica, 442; 601; 638; 787–801.',
    ],
    works: [
      SaintWork(title: 'Cartas paulinas', kind: 'Escritos apostólicos', description: 'Romanos, 1–2 Coríntios, Gálatas, Efésios, Filipenses, Colossenses, Tessalonicenses, Timóteo, Tito e Filemon. A autoria direta de algumas cartas é objeto de debate histórico.'),
      SaintWork(title: 'Discurso no Areópago', kind: 'Pregação missionária', description: 'Atos 17,16-34 apresenta o anúncio de Paulo em Atenas, dialogando com conceitos da cultura grega.'),
      SaintWork(title: 'Testemunho missionário', kind: 'Tradição apostólica', description: 'Sua vida e missão são preservadas em Atos e em suas cartas, que constituem fontes fundamentais para o cristianismo primitivo.')
    ],
    legacy: [
      'A centralidade da morte e Ressurreição de Cristo.',
      'A justificação pela graça e a vida nova no Espírito.',
      'A Igreja como Corpo de Cristo, chamado à unidade e à caridade.',
      'A missão universal do Evangelho entre judeus e gentios.'
    ],
    quotes: [
      SaintProfileQuote(text: 'Já não sou eu que vivo, é Cristo que vive em mim.', source: 'Gl 2,20.', note: 'Tradução bíblica; testemunho de Paulo em sua carta.'),
      SaintProfileQuote(text: 'Combati o bom combate, terminei a corrida, guardei a fé.', source: '2Tm 4,7.', note: 'Texto da carta tradicionalmente atribuída a Paulo.'),
    ],
  ),
  'jose': SaintProfile(
    sections: [
      SaintProfileSection(id: 'origens', title: 'José, descendente de Davi', paragraphs: [
        "José aparece nos Evangelhos de Mateus e Lucas como homem justo, ligado à casa de Davi e prometido em casamento a Maria. As genealogias apresentam perspectivas diferentes sobre a linhagem de Jesus; a função teológica comum é situá-lo na história de Israel e na promessa davídica. Os Evangelhos não oferecem dados seguros sobre a idade, os pais ou a profissão detalhada de José além de identificá-lo como artesão.",
        "A expressão grega tekton indica trabalhador manual, frequentemente traduzida como carpinteiro ou artesão. José vivia em ambiente judaico e sua vida estava ligada à observância da Lei e à vida familiar de Nazaré. Fora do que os Evangelhos relatam, não é possível reconstruir uma biografia civil detalhada."
      ]),
      SaintProfileSection(id: 'maria', title: 'A união com Maria e a obediência da fé', paragraphs: [
        "Mateus narra que José, ao saber da gravidez de Maria, decide agir com justiça e discrição. Em sonho, recebe a mensagem do anjo para acolhê-la, porque o que nela foi concebido vem do Espírito Santo. José responde sem discurso registrado: levanta-se e cumpre o que lhe foi pedido. Sua obediência protege Maria e acolhe Jesus na linhagem davídica.",
        "Lucas apresenta José participando da viagem a Belém, da apresentação de Jesus no Templo e da peregrinação a Jerusalém. O episódio do menino encontrado entre os doutores revela a angústia dos pais e a consciência de que a missão de Jesus ultrapassa a compreensão familiar comum. Maria e José guardam esses acontecimentos e amadurecem na fé."
      ]),
      SaintProfileSection(id: 'egito', title: 'Belém, Egito e Nazaré', paragraphs: [
        "O Evangelho de Mateus narra a fuga para o Egito diante da ameaça de Herodes e o retorno depois da morte do rei. José recebe em sonhos a orientação para proteger a criança e sua mãe. A narrativa apresenta Jesus recapitulando a história de Israel: chamado do Egito, caminhada e nova pertença ao povo da aliança.",
        "José estabelece a família em Nazaré, na Galileia. Os Evangelhos não descrevem sua vida cotidiana em detalhes, mas o apresentam como responsável pela proteção, sustento e educação humana de Jesus. A tradição cristã contempla nesse silêncio uma forma concreta de fidelidade: trabalho, cuidado, presença e obediência."
      ]),
      SaintProfileSection(id: 'silencio', title: 'O silêncio dos Evangelhos e a tradição', paragraphs: [
        "José não pronuncia nenhuma frase registrada nos Evangelhos. Esse silêncio não significa ausência de personalidade ou importância; destaca que sua missão se manifesta por decisões e ações. Os textos canônicos deixam de mencioná-lo depois dos relatos da infância, o que levou a tradição a considerar provável que tenha morrido antes do início público da missão de Jesus. Isso, porém, não é narrado explicitamente nas Escrituras.",
        "Relatos apócrifos posteriores desenvolveram histórias sobre a idade de José, sua morte e sua relação familiar. Esses textos influenciaram a arte e a devoção, mas não possuem o mesmo estatuto dos Evangelhos canônicos. A biografia histórica deve distinguir a informação bíblica, a tradição litúrgica e os elementos lendários."
      ]),
      SaintProfileSection(id: 'culto', title: 'Patrono da Igreja e modelo de vocação', paragraphs: [
        "A devoção a José cresceu ao longo dos séculos e foi enriquecida por mestres espirituais, ordens religiosas e papas. Pio IX proclamou-o patrono da Igreja universal em 1870. Leão XIII, na encíclica Quamquam Pluries, apresentou sua missão junto à Sagrada Família como fundamento especial de confiança na sua intercessão.",
        "A Igreja celebra São José em 19 de março e São José Operário em 1º de maio. Sua figura recorda a dignidade do trabalho, a paternidade vivida como cuidado e a santidade escondida nas tarefas comuns. José não substitui o Pai eterno nem ocupa o lugar de Cristo: serve ao mistério da Encarnação com fé e responsabilidade."
      ])
    ],
    sources: [
      'Evangelho segundo Mateus 1–2; Evangelho segundo Lucas 1–2.',
      'Pio IX, Quemadmodum Deus (1870), proclamação de São José como Patrono da Igreja Universal.',
      'Leão XIII, Quamquam Pluries (1889).',
      'Francisco, Patris Corde (2020).',
      'Catecismo da Igreja Católica, 437; 488–489; 531–534.',
    ],
    works: [
      SaintWork(title: 'Testemunho evangélico', kind: 'Fontes canônicas', description: 'A vida de José é preservada principalmente em Mateus 1–2 e Lucas 1–2; não há escritos atribuídos a ele.'),
      SaintWork(title: 'Quamquam Pluries', kind: 'Magistério sobre São José', description: 'Encíclica de Leão XIII sobre a devoção e a intercessão de São José.'),
      SaintWork(title: 'Patris Corde', kind: 'Carta apostólica', description: 'Francisco reflete sobre a paternidade, o trabalho, a coragem e a discrição de São José.')
    ],
    legacy: [
      'Paternidade como responsabilidade, proteção e serviço.',
      'Santificação do trabalho e das tarefas cotidianas.',
      'Obediência de fé e acolhida do mistério de Cristo.',
      'Presença discreta que sustenta a vida da Sagrada Família.'
    ],
  ),
  'joao-batista': SaintProfile(
    sections: [
      SaintProfileSection(id: 'origens', title: 'Nascimento e família sacerdotal', paragraphs: [
        "Lucas apresenta João como filho de Zacarias, sacerdote, e Isabel, parente de Maria. O anúncio de seu nascimento ocorre no contexto do culto do Templo e está ligado à promessa de que ele preparará um povo para o Senhor. A narrativa de sua infância o coloca em relação com Jesus desde antes do nascimento.",
        "O texto bíblico afirma que João crescia e se fortalecia em espírito, vivendo em regiões desérticas até o momento de sua manifestação a Israel. Não há dados suficientes para reconstruir sua formação exata ou a existência de uma ligação formal com comunidades ascéticas específicas."
      ]),
      SaintProfileSection(id: 'missao', title: 'A pregação no deserto', paragraphs: [
        "João aparece no deserto da Judeia anunciando um batismo de conversão para o perdão dos pecados. Sua mensagem convoca a produzir frutos dignos de conversão e denuncia a falsa segurança baseada apenas na descendência de Abraão. O profeta exige justiça nas relações econômicas e sociais: partilhar roupas e alimentos, não extorquir e não abusar do poder.",
        "Sua austeridade de vida e a imagem do deserto recordam os antigos profetas de Israel. João não se apresenta como Messias, mas como voz que prepara o caminho do Senhor. O Evangelho de João o descreve como testemunha da luz, cuja missão é apontar para Cristo."
      ]),
      SaintProfileSection(id: 'jesus', title: 'O batismo de Jesus e a humildade do precursor', paragraphs: [
        "Jesus procura João para receber o batismo no Jordão. Os Evangelhos apresentam esse gesto como manifestação da solidariedade do Filho com a humanidade e início de sua missão pública. João reconhece a precedência de Jesus e, no quarto Evangelho, afirma que convém que Cristo cresça e ele diminua.",
        "A relação entre ambos não deve ser lida como rivalidade entre dois movimentos religiosos. A missão de João é preparatória e encontra seu sentido em Jesus. A Igreja celebra o nascimento de João em 24 de junho e seu martírio em 29 de agosto, com destaque litúrgico raro para o nascimento de um santo, por seu papel singular na história da salvação."
      ]),
      SaintProfileSection(id: 'martirio', title: 'Confronto com Herodes e martírio', paragraphs: [
        "João denunciou a união de Herodes Antipas com Herodíades, considerada contrária à Lei. Foi preso e, segundo os Evangelhos, executado a pedido de Herodíades e por decisão de Herodes, durante um banquete. Marcos e Mateus relacionam o episódio à fidelidade profética e ao abuso do poder.",
        "O historiador judeu Flávio Josefo também menciona João Batista e relata sua execução por Herodes Antipas em Maqueronte. Sua explicação enfatiza a influência popular do pregador e o temor político de uma possível agitação. O testemunho de Josefo é uma fonte externa importante, ainda que não descreva os mesmos detalhes religiosos dos Evangelhos."
      ]),
      SaintProfileSection(id: 'legado', title: 'O precursor na liturgia e na tradição', paragraphs: [
        "João Batista é o último grande profeta antes da manifestação pública de Cristo e aquele que aponta diretamente para o Cordeiro de Deus. A liturgia o apresenta como modelo de testemunho, humildade e coragem diante do poder. Sua importância não diminui a missão de Jesus: mostra como a antiga aliança prepara a chegada do Salvador.",
        "A tradição cristã o chama Precursor porque prepara a vinda do Senhor e convida todos à conversão. Sua voz continua presente no Advento, quando a Igreja escuta o chamado para preparar os caminhos do Senhor e endireitar as veredas do coração."
      ])
    ],
    sources: [
      'Evangelhos: Mt 3; 11; 14; Mc 1; 6; Lc 1; 3; 7; Jo 1; 3.',
      'Flávio Josefo, Antiguidades Judaicas XVIII, 116–119.',
      'Catecismo da Igreja Católica, 523; 717–720.',
    ],
    works: [
      SaintWork(title: 'Pregação de João', kind: 'Testemunho profético', description: 'Não há escritos canônicos de João Batista; sua missão e suas palavras foram preservadas nos quatro Evangelhos.'),
      SaintWork(title: 'Testemunho histórico de Josefo', kind: 'Fonte antiga', description: 'Antiguidades Judaicas XVIII, 116–119, oferece um testemunho não cristão sobre João e sua execução.')
    ],
    legacy: [
      'Conversão que se manifesta em frutos concretos de justiça.',
      'Humildade de quem reconhece que a missão aponta para Cristo.',
      'Coragem profética diante do abuso de poder.',
      'Testemunho de uma vida totalmente orientada para o Salvador.'
    ],
    quotes: [
      SaintProfileQuote(text: 'É necessário que ele cresça e que eu diminua.', source: 'Jo 3,30.', note: 'Palavra preservada no Evangelho, que expressa a missão do Precursor.'),
    ],
  ),
  'jeronimo': SaintProfile(
    sections: [
      SaintProfileSection(id: 'origens', title: 'Formação e estudos em Roma', paragraphs: [
        "Jerônimo nasceu por volta de 347 em Stridon, localidade cuja localização exata é debatida, na região entre Dalmácia e Panônia. Recebeu formação literária e retórica em Roma, onde foi batizado. Sua educação clássica marcou profundamente seu estilo latino e sua capacidade de dialogar com autores pagãos e cristãos.",
        "Depois de uma viagem pelo Oriente, passou por um período de vida ascética no deserto de Cálcis, na Síria. Estudou grego e iniciou o aprendizado do hebraico, consciente de que a interpretação bíblica exigia contato direto com os idiomas originais. A experiência ascética e o estudo das Escrituras permaneceriam unidos em sua vida."
      ]),
      SaintProfileSection(id: 'roma', title: 'Secretário do papa Dâmaso', paragraphs: [
        "Jerônimo foi ordenado presbítero, mas não exerceu por muito tempo um ministério pastoral paroquial. Por volta de 382, foi chamado a Roma pelo papa Dâmaso, que lhe confiou tarefas de aconselhamento e revisão de textos bíblicos latinos. A colaboração não significa que Dâmaso tenha escrito a Vulgata; o trabalho de tradução e revisão foi realizado por Jerônimo ao longo de muitos anos.",
        "Em Roma, Jerônimo ganhou fama como estudioso e também enfrentou conflitos. Sua defesa de uma vida ascética rigorosa e suas críticas a costumes do clero e da sociedade provocaram resistência. Depois da morte de Dâmaso, deixou Roma e voltou ao Oriente."
      ]),
      SaintProfileSection(id: 'belem', title: 'Belém e a tradução das Escrituras', paragraphs: [
        "Jerônimo estabeleceu-se em Belém, onde viveu próximo a comunidades monásticas e recebeu apoio de Paula e Eustóquio, mulheres consagradas que promoveram mosteiros e o estudo da Escritura. Aprendeu hebraico com mestres judeus e trabalhou sobre os textos bíblicos em suas línguas originais.",
        "Sua revisão dos Evangelhos latinos e a tradução de grande parte do Antigo Testamento a partir do hebraico contribuíram decisivamente para a tradição bíblica ocidental. A Vulgata não foi produzida de uma só vez: houve versões latinas anteriores, revisões e processos de recepção. Ao longo dos séculos, o texto jeronimiano tornou-se referência na Igreja latina.",
        "Jerônimo também escreveu comentários bíblicos, tratados, cartas e obras históricas. Sua exegese combina filologia, conhecimento histórico, leitura espiritual e diálogo com a tradição judaica. Em alguns momentos, suas posições foram polêmicas e devem ser lidas no contexto dos debates antigos."
      ]),
      SaintProfileSection(id: 'obras', title: 'Escritos, controvérsias e erudição', paragraphs: [
        "Entre suas obras estão os comentários a Isaías, Jeremias, Ezequiel, os Profetas menores, Mateus, Gálatas, Efésios, Tito e Filemon. Escreveu também A Vida de Paulo, o Primeiro Eremita, Sobre os Homens Ilustres, tratados contra autores que considerava errôneos e um grande conjunto de cartas.",
        "Jerônimo defendia que a leitura espiritual da Bíblia não dispensava o sentido literal e a atenção às palavras. Sua conhecida insistência de que ignorar as Escrituras é ignorar Cristo expressa a centralidade da Palavra para a vida cristã. A tradição católica o reconhece como Doutor da Igreja e patrono dos estudiosos bíblicos."
      ]),
      SaintProfileSection(id: 'morte', title: 'Últimos anos e legado', paragraphs: [
        "Jerônimo morreu em Belém em 30 de setembro de 420, depois de décadas de trabalho bíblico e vida ascética. A memória de seu estudo marcou profundamente a formação da teologia latina e a história da Bíblia no Ocidente.",
        "A Vulgata foi usada durante muitos séculos na liturgia e no estudo da Igreja latina. A edição da Vulgata Clementina e, no século XX, a Nova Vulgata são etapas posteriores da história textual, não obras compostas diretamente por Jerônimo. Sua festa é celebrada em 30 de setembro."
      ])
    ],
    sources: [
      'São Jerônimo, Epístolas, especialmente cartas 53 e 57.',
      'São Jerônimo, Prefácios aos livros da Vulgata; Comentários Bíblicos.',
      'Bento XVI, Audiência Geral de 7 de novembro de 2007: São Jerônimo (Vaticano).',
      'Catecismo da Igreja Católica, 101–141; Dei Verbum 12.',
    ],
    works: [
      SaintWork(title: 'Vulgata', kind: 'Tradução bíblica', description: 'Revisão dos Evangelhos latinos e tradução de grande parte do Antigo Testamento a partir do hebraico, ao longo de muitos anos.'),
      SaintWork(title: 'Comentários bíblicos', kind: 'Exegese', description: 'Comentários a profetas, Evangelhos e cartas apostólicas, com atenção ao texto original e ao sentido espiritual.'),
      SaintWork(title: 'Sobre os Homens Ilustres', kind: 'História literária', description: 'Catálogo de autores cristãos e de suas obras, importante para a história da literatura antiga.'),
      SaintWork(title: 'Cartas', kind: 'Correspondência', description: 'Textos sobre Escritura, ascese, teologia, vida monástica e controvérsias eclesiais.')
    ],
    legacy: [
      'O estudo dos idiomas bíblicos a serviço da Igreja.',
      'A atenção ao sentido literal e ao contexto das Escrituras.',
      'A integração entre oração, ascese e estudo.',
      'A transmissão bíblica no Ocidente latino.'
    ],
    quotes: [
      SaintProfileQuote(text: 'A ignorância das Escrituras é ignorância de Cristo.', source: 'Comentário a Isaías, prólogo.', note: 'Tradução tradicional de uma frase de Jerônimo.'),
    ],
  ),

};

/// Garante uma estrutura navegável para todos os santos do catálogo.
/// Quando não existe dossiê especializado, distribui a biografia documentada
/// em capítulos editoriais, sem criar fatos adicionais.
SaintProfile saintProfileFor(Saint saint) {
  final existing = saintProfiles[saint.id];
  if (existing != null) return existing;
  final biography = saint.bio;
  final firstEnd = biography.length >= 5 ? 2 : 1;
  final lastStart = biography.length >= 5 ? biography.length - 2 : biography.length - 1;
  final middle = biography.skip(firstEnd).take(lastStart - firstEnd).toList();
  return SaintProfile(
    sections: [
      SaintProfileSection(id: 'contexto', title: 'Origens e contexto histórico', paragraphs: biography.take(firstEnd).toList()),
      if (middle.isNotEmpty) SaintProfileSection(id: 'missao', title: 'Vocação, missão e testemunho', paragraphs: middle),
      SaintProfileSection(id: 'memoria', title: 'Memória e legado', paragraphs: biography.skip(lastStart).toList()),
    ],
    sources: saint.sources,
  );
}

