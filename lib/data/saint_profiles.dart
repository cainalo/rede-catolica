/// Perfis biográficos estruturados para santos cuja documentação permite
/// aprofundamento temático. O tamanho varia conforme a vida e as fontes.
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

class SaintProfile {
  const SaintProfile({
    required this.sections,
    this.works = const <SaintWork>[],
    this.legacy = const <String>[],
  });

  final List<SaintProfileSection> sections;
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
  ),
};
