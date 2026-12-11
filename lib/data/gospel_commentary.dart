/// Comentários bíblicos originais, guardados integralmente no aplicativo.
/// As notas são organizadas por perícope e apoiadas em referências do
/// Catecismo e do Magistério; não substituem o texto inspirado nem
/// pretendem reproduzir integralmente a Catena Aurea.
class GospelCommentary {
  const GospelCommentary({
    required this.bookId, required this.chapter, required this.startVerse,
    required this.endVerse, required this.title, required this.body,
    required this.sources,
    this.author,
    this.sourceReference,
  });
  final String bookId;
  final int chapter;
  final int startVerse;
  final int endVerse;
  final String title;
  final String body;
  final String sources;
  final String? author;
  final String? sourceReference;
  String get reference => '$chapter,$startVerse–$endVerse';
}

const List<GospelCommentary> gospelCommentaries = [

  GospelCommentary(
    bookId: 'mat',
    chapter: 1,
    startVerse: 18,
    endVerse: 25,
    title: 'A justiça e a delicadeza de José',
    body: 'São João Crisóstomo chama a atenção para a discrição de José: mesmo diante da perplexidade, ele não procura expor Maria publicamente. A homilia lê esse comportamento como sinal de mansidão e justiça. Esta é uma síntese do argumento do Padre da Igreja, não uma citação literal.',
    sources: 'Mt 1,18-25',
    author: 'São João Crisóstomo',
    sourceReference: 'Homilia IV sobre Mateus, especialmente §10 (Mt 1,18-25).',
  ),
  GospelCommentary(
    bookId: 'jhn',
    chapter: 20,
    startVerse: 24,
    endVerse: 29,
    title: 'Tomé e a fé dos que não viram',
    body: 'Santo Agostinho observa que a palavra de Jesus sobre os que creem sem ver alcança também os cristãos de gerações posteriores: eles não tocaram as chagas, mas receberam o testemunho apostólico e creram. A passagem aponta para a fé que acolhe o testemunho e encontra vida em Cristo.',
    sources: 'Jo 20,24-29',
    author: 'Santo Agostinho',
    sourceReference: 'Tratados sobre o Evangelho de João, Tratado 121 (Jo 20,10-29).',
  ),


  GospelCommentary(
    bookId: 'jhn',
    chapter: 3,
    startVerse: 6,
    endVerse: 21,
    title: 'Nascer da água e do Espírito',
    body: 'Santo Agostinho lê o diálogo com Nicodemos à luz da vida nova que vem do Espírito: não se trata de uma simples mudança exterior, mas de um nascimento que tem origem em Deus e conduz à fé no Filho. A água e o Espírito apontam para a regeneração sacramental e para a ação gratuita da graça. Esta nota resume o argumento do tratado, sem reproduzir literalmente a tradução.',
    sources: 'Jo 3,6-21',
    author: 'Santo Agostinho',
    sourceReference: 'Tratados sobre o Evangelho de João, Tratado 12 (Jo 3,6-21).',
  ),
  GospelCommentary(
    bookId: 'jhn',
    chapter: 6,
    startVerse: 41,
    endVerse: 59,
    title: 'O pão da vida e a fé em Cristo',
    body: 'Santo Agostinho conduz o leitor do alimento material ao mistério de Cristo, pão vivo descido do céu. A fé é indispensável para reconhecer o dom; comer o pão da vida significa permanecer unido a Cristo e participar da vida que ele comunica. A leitura patrística relaciona a comunhão com o Senhor à unidade do seu Corpo, a Igreja. Esta é uma síntese, não uma citação literal.',
    sources: 'Jo 6,41-59',
    author: 'Santo Agostinho',
    sourceReference: 'Tratados sobre o Evangelho de João, Tratado 26 (Jo 6,41-59).',
  ),

  GospelCommentary(bookId: "mat", chapter: 1, startVerse: 18, endVerse: 25, title: "O nascimento de Jesus: Deus conosco", body: "Mateus apresenta a origem humana de Jesus sem esconder o mistério: Maria concebe por obra do Espírito Santo, e José é chamado a acolher esse dom em obediência e confiança. O nome Jesus anuncia a missão de salvar; Emanuel proclama que a salvação não é uma ideia distante, mas a presença de Deus entre nós. A justiça de José aparece como fidelidade que protege a vida e se deixa conduzir pela Palavra.", sources: "CIC 430–452; 484–489; Dei Verbum 2"),
  GospelCommentary(bookId: "mat", chapter: 2, startVerse: 1, endVerse: 12, title: "Os magos e a manifestação do Rei", body: "Os magos representam os povos que procuram a verdade e reconhecem em Jesus o Rei prometido. A estrela conduz, mas é a Escritura que esclarece o lugar do nascimento: fé e razão não competem, antes se ajudam na busca de Deus. Herodes, ao contrário, transforma o poder em ameaça; os magos oferecem seus dons e regressam por outro caminho, imagem de uma vida renovada pelo encontro com Cristo.", sources: "CIC 528; 711–716"),
  GospelCommentary(bookId: "mat", chapter: 4, startVerse: 1, endVerse: 11, title: "A tentação de Jesus no deserto", body: "Jesus enfrenta o tentador como Filho obediente, recusando transformar a filiação divina em privilégio, espetáculo ou domínio. As respostas retiradas da Escritura mostram que a liberdade humana amadurece na confiança e na adoração do Pai. Cristo vence onde Israel foi infiel e abre para nós o caminho da conversão: não basta conhecer a Palavra, é preciso vivê-la.", sources: "CIC 538–540; 1505"),
  GospelCommentary(bookId: "mat", chapter: 5, startVerse: 1, endVerse: 12, title: "As bem-aventuranças: a forma de vida do Reino", body: "As bem-aventuranças não elogiam a miséria nem mandam aceitar injustiças; revelam onde a graça de Deus faz nascer uma felicidade que o mundo não consegue produzir. Pobreza de espírito, mansidão, misericórdia, pureza de coração e trabalho pela paz descrevem o próprio caminho de Jesus. São promessa e chamado: a santidade começa quando deixamos o Reino ordenar nossos desejos e nossas relações.", sources: "CIC 1716–1724; Lumen Gentium 40"),
  GospelCommentary(bookId: "mat", chapter: 16, startVerse: 13, endVerse: 20, title: "A profissão de Pedro e a Igreja", body: "Pedro confessa que Jesus é o Cristo, o Filho do Deus vivo; essa fé não nasce de cálculo humano, mas é dom do Pai. A missão confiada a Pedro não o coloca acima de Cristo: ele serve à unidade da Igreja fundada pelo Senhor. A imagem das chaves indica responsabilidade pastoral, autoridade para servir e guardar a comunhão na fé apostólica.", sources: "CIC 424; 552–553; 880–882; Lumen Gentium 18"),
  GospelCommentary(bookId: "mat", chapter: 25, startVerse: 31, endVerse: 46, title: "O juízo final e a caridade concreta", body: "Jesus identifica-se com os famintos, estrangeiros, enfermos e presos: o amor a Deus torna-se verificável no modo como tratamos o próximo vulnerável. As obras de misericórdia não compram a salvação; são frutos de uma fé que acolheu a graça e se tornou caridade. O texto também recorda a seriedade da liberdade e da responsabilidade por cada pessoa encontrada no caminho.", sources: "CIC 544; 1038–1041; 2447"),
  GospelCommentary(bookId: "mat", chapter: 28, startVerse: 16, endVerse: 20, title: "A missão e a presença de Cristo", body: "O Ressuscitado envia os discípulos a todos os povos. A missão da Igreja não é acrescentar uma cultura religiosa às nações, mas anunciar Cristo, batizar e ensinar a viver o que Ele confiou. A promessa final — permanecer com os seus — sustenta a missão em todas as épocas: a Igreja não anuncia sozinha, é enviada pelo Senhor que continua presente.", sources: "CIC 849–856; 1122; Lumen Gentium 17"),
  GospelCommentary(bookId: "mrk", chapter: 1, startVerse: 1, endVerse: 15, title: "O começo do Evangelho", body: "Marcos inicia com uma boa notícia: Jesus é o Cristo e Filho de Deus. João Batista prepara o caminho chamando à conversão; no batismo, o Pai revela o Filho e o Espírito repousa sobre Ele. Depois do deserto, Jesus anuncia que o Reino está próximo: conversão e fé são resposta à iniciativa misericordiosa de Deus.", sources: "CIC 535–537; 541–542; 1223"),
  GospelCommentary(bookId: "mrk", chapter: 2, startVerse: 1, endVerse: 12, title: "O paralítico: perdão que restaura", body: "Antes de curar o corpo, Jesus declara perdoados os pecados do paralítico. A cura visível manifesta a autoridade do Filho do Homem para reconciliar a pessoa inteira com Deus. Os amigos que o carregam mostram a força da fé comunitária: por vezes, a caridade dos irmãos abre caminho para quem já não consegue caminhar sozinho.", sources: "CIC 1441–1442; 1502–1505"),
  GospelCommentary(bookId: "mrk", chapter: 4, startVerse: 1, endVerse: 20, title: "A parábola do semeador", body: "A semente é a Palavra, oferecida com generosidade; os terrenos representam modos diferentes de a acolher. A parábola não autoriza julgar os outros, mas convida cada ouvinte a examinar o próprio coração: superficialidade, medo, ansiedade e apego podem sufocar a Palavra. O fruto nasce da escuta perseverante, da liberdade e da graça.", sources: "CIC 546; 1100; 131"),
  GospelCommentary(bookId: "mrk", chapter: 8, startVerse: 27, endVerse: 35, title: "O Messias e o caminho da cruz", body: "Pedro reconhece corretamente quem é Jesus, mas ainda imagina uma messianidade sem sofrimento. Cristo revela que sua missão passa pela entrega e ensina que o discípulo não pode separar a glória da cruz. Renunciar a si mesmo não é desprezar a própria dignidade: é deixar de fazer do ego o centro e seguir o amor que se doa.", sources: "CIC 440; 555–556; 618"),
  GospelCommentary(bookId: "mrk", chapter: 10, startVerse: 17, endVerse: 31, title: "O homem rico e a liberdade", body: "O homem procura a vida eterna, mas sua tristeza revela que os bens o possuem mais do que ele os possui. Jesus olha para ele com amor e o chama a uma liberdade maior, não a uma pobreza vazia. O episódio ensina que a salvação é dom impossível de comprar; diante de Deus, porém, o impossível torna-se possível pela graça.", sources: "CIC 2544–2547; 1723"),
  GospelCommentary(bookId: "mrk", chapter: 14, startVerse: 22, endVerse: 25, title: "A instituição da Eucaristia", body: "Na ceia, Jesus toma pão e vinho e os entrega como seu Corpo e seu Sangue, antecipando sacramentalmente a oferta da cruz. A Eucaristia não é apenas lembrança afetiva: é memorial da Páscoa, presença real de Cristo e alimento da Igreja. Receber esse dom conduz à comunhão e à forma de vida daquele que se oferece por amor.", sources: "CIC 1322–1327; 1337–1344; 1362–1367"),
  GospelCommentary(bookId: "mrk", chapter: 16, startVerse: 1, endVerse: 8, title: "O túmulo vazio", body: "As mulheres encontram o túmulo aberto e recebem o anúncio de que Jesus ressuscitou. O medo e o silêncio inicial não anulam a verdade do acontecimento; mostram a dificuldade humana diante de uma novidade que ultrapassa nossas expectativas. A ressurreição é obra de Deus e fundamento da esperança cristã: o Crucificado vive e precede os discípulos.", sources: "CIC 638–658; 656–657"),
  GospelCommentary(bookId: "luk", chapter: 1, startVerse: 26, endVerse: 38, title: "A Anunciação e o sim de Maria", body: "A iniciativa é inteiramente de Deus: a graça precede a resposta de Maria. Ela pergunta, escuta e confia; seu sim é livre e consciente, não uma atitude passiva. Na encarnação, o Filho eterno assume nossa humanidade para nos salvar. Maria aparece como primeira discípula, cuja fé acolhe a Palavra e a oferece ao mundo.", sources: "CIC 484–489; 494; 2617"),
  GospelCommentary(bookId: "luk", chapter: 1, startVerse: 46, endVerse: 55, title: "O Magnificat: a oração dos pequenos", body: "Maria louva a Deus porque reconhece que a história é conduzida por sua misericórdia. O cântico une a alegria pessoal da serva do Senhor à memória das promessas feitas a Israel; Deus eleva os humildes e não esquece os pobres. A oração cristã aprende aqui a agradecer, recordar as obras de Deus e esperar sua justiça.", sources: "CIC 722; 2097; 2619"),
  GospelCommentary(bookId: "luk", chapter: 2, startVerse: 1, endVerse: 20, title: "O nascimento de Jesus", body: "O Salvador nasce na humildade e é anunciado primeiro aos pastores, pessoas simples e pouco prestigiadas. O sinal oferecido pelos anjos não é um palácio, mas uma criança envolta em faixas. Deus entra na história sem violência e revela que sua glória se manifesta como proximidade, paz e salvação para todos.", sources: "CIC 525–526; 563"),
  GospelCommentary(bookId: "luk", chapter: 4, startVerse: 16, endVerse: 21, title: "Hoje se cumpre a Escritura", body: "Na sinagoga de Nazaré, Jesus aplica a si a promessa do Espírito que unge para anunciar a Boa-Nova aos pobres, libertar e curar. O advérbio 'hoje' mostra que a salvação não é somente recordação do passado: em Cristo, a promessa torna-se presença. A missão da Igreja deve conservar essa mesma atenção aos pobres, cativos e feridos.", sources: "CIC 436; 544; 714; Evangelii Gaudium 48"),
  GospelCommentary(bookId: "luk", chapter: 10, startVerse: 25, endVerse: 37, title: "O bom samaritano", body: "Jesus desloca a pergunta: em vez de definir quem merece ser chamado próximo, ensina a tornar-se próximo de quem sofre. O samaritano interrompe a própria viagem, aproxima-se, cuida e assume o custo do cuidado. A misericórdia cristã não fica em sentimentos; transforma-se em ação concreta, sem perguntar primeiro pela origem ou pelo mérito do outro.", sources: "CIC 1825; 1931; 2447; Fratelli Tutti 56–86"),
  GospelCommentary(bookId: "luk", chapter: 15, startVerse: 11, endVerse: 32, title: "O pai misericordioso", body: "A parábola revela um pai que corre ao encontro do filho antes que ele consiga reparar o passado. O arrependimento é real: o filho reconhece sua condição e volta; mas a reconciliação nasce da misericórdia que o acolhe e restitui sua dignidade. O irmão mais velho alerta contra uma obediência sem alegria, que calcula méritos e se ressente da graça concedida ao outro.", sources: "CIC 1439; 1468; 1846–1848"),
  GospelCommentary(bookId: "luk", chapter: 24, startVerse: 13, endVerse: 35, title: "Os discípulos de Emaús", body: "Jesus aproxima-se dos discípulos desanimados, escuta sua tristeza e interpreta as Escrituras antes de se revelar ao partir o pão. A passagem apresenta uma estrutura essencial da vida cristã: Palavra que ilumina, mesa eucarística que reúne, coração que arde e missão que faz regressar à comunidade. O Ressuscitado educa a fé, não apenas remove a decepção.", sources: "CIC 1347; 1329; 1094; Dei Verbum 21"),
  GospelCommentary(bookId: "jhn", chapter: 1, startVerse: 1, endVerse: 18, title: "O Verbo se fez carne", body: "O prólogo apresenta Jesus como a Palavra eterna que está voltada para Deus e é Deus. Tudo foi criado por meio dele; nele, a vida e a luz vencem as trevas. Quando o Verbo se faz carne, Deus não abandona sua transcendência: entra verdadeiramente na nossa história para nos tornar filhos no Filho. A encarnação é o centro da fé cristã.", sources: "CIC 241; 456–463; Dei Verbum 2"),
  GospelCommentary(bookId: "jhn", chapter: 2, startVerse: 1, endVerse: 11, title: "As bodas de Caná", body: "Maria percebe a necessidade dos noivos e a apresenta a Jesus; sua orientação permanece exemplar: fazer tudo o que Ele disser. O sinal da água transformada em vinho manifesta a abundância messiânica e aponta para a nova aliança. A alegria humana não é desprezada por Deus: é visitada e elevada pela presença de Cristo.", sources: "CIC 1613; 2618; 486"),
  GospelCommentary(bookId: "jhn", chapter: 3, startVerse: 1, endVerse: 21, title: "Nicodemos e o novo nascimento", body: "Nicodemos chega de noite, imagem de uma fé ainda em busca de luz. Jesus ensina que entrar no Reino exige nascer da água e do Espírito: a vida nova não é conquista moral isolada, mas dom recebido no Batismo e vivido na fé. O amor de Deus pelo mundo se revela no envio do Filho, não para condenar, mas para salvar.", sources: "CIC 456; 458; 1213–1216; 1262"),
  GospelCommentary(bookId: "jhn", chapter: 4, startVerse: 5, endVerse: 26, title: "A samaritana e a água viva", body: "Jesus atravessa barreiras religiosas e sociais para dialogar com uma mulher samaritana. A água viva aponta para o dom de Deus e para a vida no Espírito, que sacia uma sede mais profunda do que qualquer necessidade imediata. O encontro não humilha a mulher: conduz à verdade, desperta sua missão e faz dela testemunha entre os seus.", sources: "CIC 2560–2565; 728; 1999"),
  GospelCommentary(bookId: "jhn", chapter: 6, startVerse: 51, endVerse: 58, title: "O pão vivo descido do céu", body: "Jesus não oferece apenas um ensinamento sobre o pão: declara que dará sua própria carne pela vida do mundo. A linguagem do discurso conduz à fé na presença real e no dom sacrificial de Cristo, que a Igreja celebra na Eucaristia. A comunhão não é consumo privado; une o fiel ao Senhor que se entrega e forma um só Corpo.", sources: "CIC 1336; 1373–1381; 1391–1396"),
  GospelCommentary(bookId: "jhn", chapter: 10, startVerse: 11, endVerse: 18, title: "O bom Pastor", body: "Jesus é o Pastor que conhece as ovelhas e entrega a vida por elas. Seu cuidado não é domínio: é amor que protege, reúne e se sacrifica. A imagem também define a responsabilidade dos pastores na Igreja, chamados a servir à maneira de Cristo, sem tratar o rebanho como propriedade própria.", sources: "CIC 754; 764; 1551; 1566"),
  GospelCommentary(bookId: "jhn", chapter: 11, startVerse: 17, endVerse: 27, title: "Jesus, ressurreição e vida", body: "Diante da morte de Lázaro, Jesus não oferece uma explicação abstrata: aproxima-se do sofrimento e revela sua identidade como Ressurreição e Vida. Marta faz uma profissão de fé que ultrapassa a esperança de um consolo futuro: ela reconhece o Senhor presente. A promessa cristã não nega o luto, mas afirma que a morte não terá a última palavra.", sources: "CIC 994; 1002–1004; 1681"),
  GospelCommentary(bookId: "jhn", chapter: 13, startVerse: 1, endVerse: 15, title: "O lava-pés e o serviço", body: "Sabendo que sua hora chegou, Jesus realiza o gesto reservado ao servo e revela o sentido de sua autoridade. Pedro precisa deixar-se lavar antes de compreender que a comunhão com Cristo é recebida como dom. O mandamento novo não é uma ideia abstrata: seguir Jesus significa reproduzir, nas relações concretas, seu amor humilde e serviçal.", sources: "CIC 1823; 520; 609; 2407"),
  GospelCommentary(bookId: "jhn", chapter: 20, startVerse: 19, endVerse: 29, title: "Tomé e a fé no Ressuscitado", body: "Jesus encontra os discípulos no medo, oferece a paz e comunica o Espírito para a missão e o perdão. Tomé não é descartado por sua dificuldade: Cristo vem ao seu encontro e o conduz à profissão de fé. A bem-aventurança final dirige-se também a nós, que cremos pelo testemunho apostólico recebido na Igreja.", sources: "CIC 645; 659; 730; 976; Dei Verbum 7"),
];

/// Retorna apenas notas que tocam o intervalo efetivamente aberto.
List<GospelCommentary> gospelCommentariesFor(
  String bookId,
  int chapter, {
  int? startVerse,
  int? endVerse,
}) {
  return List.unmodifiable(gospelCommentaries.where((note) {
    if (note.bookId != bookId || note.chapter != chapter) return false;
    if (startVerse != null && note.endVerse < startVerse) return false;
    if (endVerse != null && note.startVerse > endVerse) return false;
    return true;
  }).toList());
}
