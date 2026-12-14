/// Notas bíblicas originais para os 73 livros, organizadas por livro, capítulo e perícope selecionada.
/// São sínteses catequéticas e patrísticas com referências de consulta;
/// não reproduzem comentários protegidos nem substituem a exegese acadêmica.
class BiblicalCommentary {
  const BiblicalCommentary({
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

const List<BiblicalCommentary> biblicalCommentaries = [

  BiblicalCommentary(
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
  BiblicalCommentary(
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


  BiblicalCommentary(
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
  BiblicalCommentary(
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

  BiblicalCommentary(bookId: "mat", chapter: 1, startVerse: 18, endVerse: 25, title: "O nascimento de Jesus: Deus conosco", body: "Mateus apresenta a origem humana de Jesus sem esconder o mistério: Maria concebe por obra do Espírito Santo, e José é chamado a acolher esse dom em obediência e confiança. O nome Jesus anuncia a missão de salvar; Emanuel proclama que a salvação não é uma ideia distante, mas a presença de Deus entre nós. A justiça de José aparece como fidelidade que protege a vida e se deixa conduzir pela Palavra.", sources: "CIC 430–452; 484–489; Dei Verbum 2"),
  BiblicalCommentary(bookId: "mat", chapter: 2, startVerse: 1, endVerse: 12, title: "Os magos e a manifestação do Rei", body: "Os magos representam os povos que procuram a verdade e reconhecem em Jesus o Rei prometido. A estrela conduz, mas é a Escritura que esclarece o lugar do nascimento: fé e razão não competem, antes se ajudam na busca de Deus. Herodes, ao contrário, transforma o poder em ameaça; os magos oferecem seus dons e regressam por outro caminho, imagem de uma vida renovada pelo encontro com Cristo.", sources: "CIC 528; 711–716"),
  BiblicalCommentary(bookId: "mat", chapter: 4, startVerse: 1, endVerse: 11, title: "A tentação de Jesus no deserto", body: "Jesus enfrenta o tentador como Filho obediente, recusando transformar a filiação divina em privilégio, espetáculo ou domínio. As respostas retiradas da Escritura mostram que a liberdade humana amadurece na confiança e na adoração do Pai. Cristo vence onde Israel foi infiel e abre para nós o caminho da conversão: não basta conhecer a Palavra, é preciso vivê-la.", sources: "CIC 538–540; 1505"),
  BiblicalCommentary(bookId: "mat", chapter: 5, startVerse: 1, endVerse: 12, title: "As bem-aventuranças: a forma de vida do Reino", body: "As bem-aventuranças não elogiam a miséria nem mandam aceitar injustiças; revelam onde a graça de Deus faz nascer uma felicidade que o mundo não consegue produzir. Pobreza de espírito, mansidão, misericórdia, pureza de coração e trabalho pela paz descrevem o próprio caminho de Jesus. São promessa e chamado: a santidade começa quando deixamos o Reino ordenar nossos desejos e nossas relações.", sources: "CIC 1716–1724; Lumen Gentium 40"),
  BiblicalCommentary(bookId: "mat", chapter: 16, startVerse: 13, endVerse: 20, title: "A profissão de Pedro e a Igreja", body: "Pedro confessa que Jesus é o Cristo, o Filho do Deus vivo; essa fé não nasce de cálculo humano, mas é dom do Pai. A missão confiada a Pedro não o coloca acima de Cristo: ele serve à unidade da Igreja fundada pelo Senhor. A imagem das chaves indica responsabilidade pastoral, autoridade para servir e guardar a comunhão na fé apostólica.", sources: "CIC 424; 552–553; 880–882; Lumen Gentium 18"),
  BiblicalCommentary(bookId: "mat", chapter: 25, startVerse: 31, endVerse: 46, title: "O juízo final e a caridade concreta", body: "Jesus identifica-se com os famintos, estrangeiros, enfermos e presos: o amor a Deus torna-se verificável no modo como tratamos o próximo vulnerável. As obras de misericórdia não compram a salvação; são frutos de uma fé que acolheu a graça e se tornou caridade. O texto também recorda a seriedade da liberdade e da responsabilidade por cada pessoa encontrada no caminho.", sources: "CIC 544; 1038–1041; 2447"),
  BiblicalCommentary(bookId: "mat", chapter: 28, startVerse: 16, endVerse: 20, title: "A missão e a presença de Cristo", body: "O Ressuscitado envia os discípulos a todos os povos. A missão da Igreja não é acrescentar uma cultura religiosa às nações, mas anunciar Cristo, batizar e ensinar a viver o que Ele confiou. A promessa final — permanecer com os seus — sustenta a missão em todas as épocas: a Igreja não anuncia sozinha, é enviada pelo Senhor que continua presente.", sources: "CIC 849–856; 1122; Lumen Gentium 17"),
  BiblicalCommentary(bookId: "mrk", chapter: 1, startVerse: 1, endVerse: 15, title: "O começo do Evangelho", body: "Marcos inicia com uma boa notícia: Jesus é o Cristo e Filho de Deus. João Batista prepara o caminho chamando à conversão; no batismo, o Pai revela o Filho e o Espírito repousa sobre Ele. Depois do deserto, Jesus anuncia que o Reino está próximo: conversão e fé são resposta à iniciativa misericordiosa de Deus.", sources: "CIC 535–537; 541–542; 1223"),
  BiblicalCommentary(bookId: "mrk", chapter: 2, startVerse: 1, endVerse: 12, title: "O paralítico: perdão que restaura", body: "Antes de curar o corpo, Jesus declara perdoados os pecados do paralítico. A cura visível manifesta a autoridade do Filho do Homem para reconciliar a pessoa inteira com Deus. Os amigos que o carregam mostram a força da fé comunitária: por vezes, a caridade dos irmãos abre caminho para quem já não consegue caminhar sozinho.", sources: "CIC 1441–1442; 1502–1505"),
  BiblicalCommentary(bookId: "mrk", chapter: 4, startVerse: 1, endVerse: 20, title: "A parábola do semeador", body: "A semente é a Palavra, oferecida com generosidade; os terrenos representam modos diferentes de a acolher. A parábola não autoriza julgar os outros, mas convida cada ouvinte a examinar o próprio coração: superficialidade, medo, ansiedade e apego podem sufocar a Palavra. O fruto nasce da escuta perseverante, da liberdade e da graça.", sources: "CIC 546; 1100; 131"),
  BiblicalCommentary(bookId: "mrk", chapter: 8, startVerse: 27, endVerse: 35, title: "O Messias e o caminho da cruz", body: "Pedro reconhece corretamente quem é Jesus, mas ainda imagina uma messianidade sem sofrimento. Cristo revela que sua missão passa pela entrega e ensina que o discípulo não pode separar a glória da cruz. Renunciar a si mesmo não é desprezar a própria dignidade: é deixar de fazer do ego o centro e seguir o amor que se doa.", sources: "CIC 440; 555–556; 618"),
  BiblicalCommentary(bookId: "mrk", chapter: 10, startVerse: 17, endVerse: 31, title: "O homem rico e a liberdade", body: "O homem procura a vida eterna, mas sua tristeza revela que os bens o possuem mais do que ele os possui. Jesus olha para ele com amor e o chama a uma liberdade maior, não a uma pobreza vazia. O episódio ensina que a salvação é dom impossível de comprar; diante de Deus, porém, o impossível torna-se possível pela graça.", sources: "CIC 2544–2547; 1723"),
  BiblicalCommentary(bookId: "mrk", chapter: 14, startVerse: 22, endVerse: 25, title: "A instituição da Eucaristia", body: "Na ceia, Jesus toma pão e vinho e os entrega como seu Corpo e seu Sangue, antecipando sacramentalmente a oferta da cruz. A Eucaristia não é apenas lembrança afetiva: é memorial da Páscoa, presença real de Cristo e alimento da Igreja. Receber esse dom conduz à comunhão e à forma de vida daquele que se oferece por amor.", sources: "CIC 1322–1327; 1337–1344; 1362–1367"),
  BiblicalCommentary(bookId: "mrk", chapter: 16, startVerse: 1, endVerse: 8, title: "O túmulo vazio", body: "As mulheres encontram o túmulo aberto e recebem o anúncio de que Jesus ressuscitou. O medo e o silêncio inicial não anulam a verdade do acontecimento; mostram a dificuldade humana diante de uma novidade que ultrapassa nossas expectativas. A ressurreição é obra de Deus e fundamento da esperança cristã: o Crucificado vive e precede os discípulos.", sources: "CIC 638–658; 656–657"),
  BiblicalCommentary(bookId: "luk", chapter: 1, startVerse: 26, endVerse: 38, title: "A Anunciação e o sim de Maria", body: "A iniciativa é inteiramente de Deus: a graça precede a resposta de Maria. Ela pergunta, escuta e confia; seu sim é livre e consciente, não uma atitude passiva. Na encarnação, o Filho eterno assume nossa humanidade para nos salvar. Maria aparece como primeira discípula, cuja fé acolhe a Palavra e a oferece ao mundo.", sources: "CIC 484–489; 494; 2617"),
  BiblicalCommentary(bookId: "luk", chapter: 1, startVerse: 46, endVerse: 55, title: "O Magnificat: a oração dos pequenos", body: "Maria louva a Deus porque reconhece que a história é conduzida por sua misericórdia. O cântico une a alegria pessoal da serva do Senhor à memória das promessas feitas a Israel; Deus eleva os humildes e não esquece os pobres. A oração cristã aprende aqui a agradecer, recordar as obras de Deus e esperar sua justiça.", sources: "CIC 722; 2097; 2619"),
  BiblicalCommentary(bookId: "luk", chapter: 2, startVerse: 1, endVerse: 20, title: "O nascimento de Jesus", body: "O Salvador nasce na humildade e é anunciado primeiro aos pastores, pessoas simples e pouco prestigiadas. O sinal oferecido pelos anjos não é um palácio, mas uma criança envolta em faixas. Deus entra na história sem violência e revela que sua glória se manifesta como proximidade, paz e salvação para todos.", sources: "CIC 525–526; 563"),
  BiblicalCommentary(bookId: "luk", chapter: 4, startVerse: 16, endVerse: 21, title: "Hoje se cumpre a Escritura", body: "Na sinagoga de Nazaré, Jesus aplica a si a promessa do Espírito que unge para anunciar a Boa-Nova aos pobres, libertar e curar. O advérbio 'hoje' mostra que a salvação não é somente recordação do passado: em Cristo, a promessa torna-se presença. A missão da Igreja deve conservar essa mesma atenção aos pobres, cativos e feridos.", sources: "CIC 436; 544; 714; Evangelii Gaudium 48"),
  BiblicalCommentary(bookId: "luk", chapter: 10, startVerse: 25, endVerse: 37, title: "O bom samaritano", body: "Jesus desloca a pergunta: em vez de definir quem merece ser chamado próximo, ensina a tornar-se próximo de quem sofre. O samaritano interrompe a própria viagem, aproxima-se, cuida e assume o custo do cuidado. A misericórdia cristã não fica em sentimentos; transforma-se em ação concreta, sem perguntar primeiro pela origem ou pelo mérito do outro.", sources: "CIC 1825; 1931; 2447; Fratelli Tutti 56–86"),
  BiblicalCommentary(bookId: "luk", chapter: 15, startVerse: 11, endVerse: 32, title: "O pai misericordioso", body: "A parábola revela um pai que corre ao encontro do filho antes que ele consiga reparar o passado. O arrependimento é real: o filho reconhece sua condição e volta; mas a reconciliação nasce da misericórdia que o acolhe e restitui sua dignidade. O irmão mais velho alerta contra uma obediência sem alegria, que calcula méritos e se ressente da graça concedida ao outro.", sources: "CIC 1439; 1468; 1846–1848"),
  BiblicalCommentary(bookId: "luk", chapter: 24, startVerse: 13, endVerse: 35, title: "Os discípulos de Emaús", body: "Jesus aproxima-se dos discípulos desanimados, escuta sua tristeza e interpreta as Escrituras antes de se revelar ao partir o pão. A passagem apresenta uma estrutura essencial da vida cristã: Palavra que ilumina, mesa eucarística que reúne, coração que arde e missão que faz regressar à comunidade. O Ressuscitado educa a fé, não apenas remove a decepção.", sources: "CIC 1347; 1329; 1094; Dei Verbum 21"),
  BiblicalCommentary(bookId: "jhn", chapter: 1, startVerse: 1, endVerse: 18, title: "O Verbo se fez carne", body: "O prólogo apresenta Jesus como a Palavra eterna que está voltada para Deus e é Deus. Tudo foi criado por meio dele; nele, a vida e a luz vencem as trevas. Quando o Verbo se faz carne, Deus não abandona sua transcendência: entra verdadeiramente na nossa história para nos tornar filhos no Filho. A encarnação é o centro da fé cristã.", sources: "CIC 241; 456–463; Dei Verbum 2"),
  BiblicalCommentary(bookId: "jhn", chapter: 2, startVerse: 1, endVerse: 11, title: "As bodas de Caná", body: "Maria percebe a necessidade dos noivos e a apresenta a Jesus; sua orientação permanece exemplar: fazer tudo o que Ele disser. O sinal da água transformada em vinho manifesta a abundância messiânica e aponta para a nova aliança. A alegria humana não é desprezada por Deus: é visitada e elevada pela presença de Cristo.", sources: "CIC 1613; 2618; 486"),
  BiblicalCommentary(bookId: "jhn", chapter: 3, startVerse: 1, endVerse: 21, title: "Nicodemos e o novo nascimento", body: "Nicodemos chega de noite, imagem de uma fé ainda em busca de luz. Jesus ensina que entrar no Reino exige nascer da água e do Espírito: a vida nova não é conquista moral isolada, mas dom recebido no Batismo e vivido na fé. O amor de Deus pelo mundo se revela no envio do Filho, não para condenar, mas para salvar.", sources: "CIC 456; 458; 1213–1216; 1262"),
  BiblicalCommentary(bookId: "jhn", chapter: 4, startVerse: 5, endVerse: 26, title: "A samaritana e a água viva", body: "Jesus atravessa barreiras religiosas e sociais para dialogar com uma mulher samaritana. A água viva aponta para o dom de Deus e para a vida no Espírito, que sacia uma sede mais profunda do que qualquer necessidade imediata. O encontro não humilha a mulher: conduz à verdade, desperta sua missão e faz dela testemunha entre os seus.", sources: "CIC 2560–2565; 728; 1999"),
  BiblicalCommentary(bookId: "jhn", chapter: 6, startVerse: 51, endVerse: 58, title: "O pão vivo descido do céu", body: "Jesus não oferece apenas um ensinamento sobre o pão: declara que dará sua própria carne pela vida do mundo. A linguagem do discurso conduz à fé na presença real e no dom sacrificial de Cristo, que a Igreja celebra na Eucaristia. A comunhão não é consumo privado; une o fiel ao Senhor que se entrega e forma um só Corpo.", sources: "CIC 1336; 1373–1381; 1391–1396"),
  BiblicalCommentary(bookId: "jhn", chapter: 10, startVerse: 11, endVerse: 18, title: "O bom Pastor", body: "Jesus é o Pastor que conhece as ovelhas e entrega a vida por elas. Seu cuidado não é domínio: é amor que protege, reúne e se sacrifica. A imagem também define a responsabilidade dos pastores na Igreja, chamados a servir à maneira de Cristo, sem tratar o rebanho como propriedade própria.", sources: "CIC 754; 764; 1551; 1566"),
  BiblicalCommentary(bookId: "jhn", chapter: 11, startVerse: 17, endVerse: 27, title: "Jesus, ressurreição e vida", body: "Diante da morte de Lázaro, Jesus não oferece uma explicação abstrata: aproxima-se do sofrimento e revela sua identidade como Ressurreição e Vida. Marta faz uma profissão de fé que ultrapassa a esperança de um consolo futuro: ela reconhece o Senhor presente. A promessa cristã não nega o luto, mas afirma que a morte não terá a última palavra.", sources: "CIC 994; 1002–1004; 1681"),
  BiblicalCommentary(bookId: "jhn", chapter: 13, startVerse: 1, endVerse: 15, title: "O lava-pés e o serviço", body: "Sabendo que sua hora chegou, Jesus realiza o gesto reservado ao servo e revela o sentido de sua autoridade. Pedro precisa deixar-se lavar antes de compreender que a comunhão com Cristo é recebida como dom. O mandamento novo não é uma ideia abstrata: seguir Jesus significa reproduzir, nas relações concretas, seu amor humilde e serviçal.", sources: "CIC 1823; 520; 609; 2407"),
  BiblicalCommentary(bookId: "jhn", chapter: 20, startVerse: 19, endVerse: 29, title: "Tomé e a fé no Ressuscitado", body: "Jesus encontra os discípulos no medo, oferece a paz e comunica o Espírito para a missão e o perdão. Tomé não é descartado por sua dificuldade: Cristo vem ao seu encontro e o conduz à profissão de fé. A bem-aventurança final dirige-se também a nós, que cremos pelo testemunho apostólico recebido na Igreja.", sources: "CIC 645; 659; 730; 976; Dei Verbum 7"),

  // Pentateuco e livros históricos/deuterocanônicos.
  BiblicalCommentary(bookId: "gen", chapter: 1, startVerse: 1, endVerse: 31, title: "A criação e a bondade do mundo", body: "O primeiro relato de Gênesis proclama que o universo não é fruto de rivalidade entre divindades nem realidade divina em si: tudo recebe o ser do único Criador. A repetição de que a criação é boa fundamenta a dignidade do mundo material e a responsabilidade humana. A imagem de Deus não autoriza exploração ilimitada; confia ao homem e à mulher uma missão de cuidado e governo responsável.", sources: "CIC 279–301; 355–373; Santo Agostinho, De Genesi ad litteram, livro I; Dei Verbum 12"),
  BiblicalCommentary(bookId: "gen", chapter: 3, startVerse: 1, endVerse: 24, title: "A queda e a promessa de redenção", body: "A narrativa mostra o pecado como desconfiança da bondade de Deus e tentativa de decidir autonomamente o bem e o mal. A ruptura atinge a relação com Deus, consigo mesmo, com o próximo e com a criação. Mesmo no juízo, Deus procura o ser humano e não abandona sua obra; a tradição cristã lê a promessa de vitória sobre o mal à luz de Cristo, sem reduzir o texto a uma previsão isolada.", sources: "CIC 396–421; 410–412"),
  BiblicalCommentary(bookId: "gen", chapter: 12, startVerse: 1, endVerse: 9, title: "A vocação de Abraão", body: "A história da aliança começa com um chamado e uma promessa. Abraão é convidado a deixar suas seguranças e confiar numa palavra que abre futuro. A eleição não é privilégio fechado: em Abraão serão abençoadas todas as famílias da terra. A fé bíblica aparece como resposta livre à iniciativa de Deus e como caminho vivido na história.", sources: "CIC 59–61; 145–147; Dei Verbum 3"),
  BiblicalCommentary(bookId: "exo", chapter: 3, startVerse: 1, endVerse: 15, title: "O nome de Deus e a libertação", body: "Na sarça ardente, Deus revela que vê a opressão e escuta o clamor do povo. A revelação do nome não é uma fórmula para controlar o divino; expressa a presença fiel daquele que envia Moisés e acompanha a libertação. A missão nasce da compaixão de Deus e exige que o mensageiro aceite ser instrumento de uma ação que o ultrapassa.", sources: "CIC 203–213; 2575–2577; Orígenes, Homilias sobre o Êxodo, homilia 2"),
  BiblicalCommentary(bookId: "exo", chapter: 12, startVerse: 1, endVerse: 14, title: "A Páscoa e a memória da libertação", body: "A Páscoa de Israel faz memória da libertação do Egito e reúne a família em torno de uma história recebida e transmitida. O sangue, a refeição e a noite da saída pertencem ao contexto concreto da antiga aliança. A Igreja reconhece nessa memória a raiz da Páscoa de Cristo, sem apagar o sentido original da celebração judaica.", sources: "CIC 1363–1367; 1093–1095"),
  BiblicalCommentary(bookId: "tob", chapter: 4, startVerse: 5, endVerse: 11, title: "A esmola e a justiça", body: "Os conselhos de Tobit unem oração, fidelidade e cuidado concreto do próximo. A esmola não é compra de favores divinos: é partilha que reconhece a dignidade de quem sofre e combate a indiferença. A narrativa ensina que a piedade verdadeira não separa culto, justiça e misericórdia.", sources: "CIC 1434; 2447; 2462"),
  BiblicalCommentary(bookId: "jdt", chapter: 8, startVerse: 1, endVerse: 8, title: "A coragem prudente de Judite", body: "Judite é apresentada como mulher que combina luto, disciplina, oração e prudência. Sua força não nasce de autossuficiência, mas da confiança no Senhor. O livro tem forma narrativa e teológica, não de crônica militar moderna; sua mensagem destaca a fidelidade de Deus e a responsabilidade do povo diante da ameaça.", sources: "CIC 2582–2584; 1806"),
  BiblicalCommentary(bookId: "psa", chapter: 22, startVerse: 1, endVerse: 19, title: "O salmo do justo sofredor", body: "O salmo começa com um grito de abandono e percorre a experiência de alguém cercado por sofrimento e zombaria. A oração não censura a pessoa por lamentar: leva a dor para diante de Deus. Os Evangelhos colocam palavras do salmo nos lábios de Jesus na cruz; a leitura cristã reconhece a Paixão de Cristo sem retirar do salmo sua voz original de súplica de Israel.", sources: "CIC 2587–2589; 2605; 2662; Santo Agostinho, Enarrationes in Psalmos, salmo 21 (numeração latina)"),
  BiblicalCommentary(bookId: "psa", chapter: 51, startVerse: 1, endVerse: 19, title: "Misericórdia e coração contrito", body: "O salmista não tenta justificar o pecado nem se refugia em desculpas. Pede que Deus crie nele um coração puro, porque a conversão profunda é dom da graça. O sacrifício agradável ao Senhor é o coração quebrantado, que se abre ao perdão e à mudança concreta. A tradição cristã reza este salmo especialmente na penitência e na Liturgia das Horas.", sources: "CIC 1430–1433; 1451–1454; Santo Agostinho, Enarrationes in Psalmos, salmo 50 (numeração latina)"),
  BiblicalCommentary(bookId: "isa", chapter: 52, startVerse: 13, endVerse: 15, title: "O Servo do Senhor", body: "O quarto cântico do Servo descreve uma figura humilhada que carrega sofrimentos alheios e é finalmente exaltada por Deus. No contexto de Isaías, o poema fala à esperança de Israel e à missão do Servo. A Igreja lê sua plenitude à luz da Paixão de Jesus, mas não transforma o texto em prova isolada: considera o conjunto das Escrituras e o testemunho apostólico.", sources: "CIC 601; 608; 713; Dei Verbum 16"),
  BiblicalCommentary(bookId: "dan", chapter: 7, startVerse: 9, endVerse: 14, title: "O Filho do Homem e o Reino", body: "A visão contrasta os impérios representados por animais com a figura humana que recebe de Deus domínio e reino. A linguagem apocalíptica denuncia poderes bestiais e anuncia que a história pertence ao Altíssimo. Jesus utiliza o título Filho do Homem para revelar sua identidade e sua missão; a Igreja lê a passagem à luz de sua paixão, ressurreição e glorificação.", sources: "CIC 440; 664; 668–671"),
  BiblicalCommentary(bookId: "2ma", chapter: 12, startVerse: 38, endVerse: 46, title: "A oração pelos falecidos", body: "O relato de Judas Macabeu apresenta uma oferta em favor dos mortos, motivada pela esperança na ressurreição. O texto pertence ao contexto judaico do século II a.C. e testemunha uma prática de oração que a tradição católica reconhece como fundamento bíblico para sufrágios pelos falecidos. A oração não substitui a obra de Cristo; confia na misericórdia que purifica e salva.", sources: "CIC 958; 1030–1032; 1689"),
  // Cartas apostólicas e Apocalipse.
  BiblicalCommentary(bookId: "rom", chapter: 5, startVerse: 1, endVerse: 11, title: "Justificados pela fé, reconciliados em Cristo", body: "Paulo apresenta a justificação como entrada na paz com Deus por Jesus Cristo. A esperança cristã não depende de ausência de sofrimento: a tribulação pode formar perseverança quando a pessoa permanece na graça. O amor de Deus foi derramado pelo Espírito e demonstrado na morte de Cristo por nós, quando ainda éramos pecadores.", sources: "CIC 1987–1995; 1996–2005"),
  BiblicalCommentary(bookId: "rom", chapter: 8, startVerse: 18, endVerse: 30, title: "A criação geme e espera a redenção", body: "A esperança cristã abrange a pessoa inteira e também a criação, que aguarda ser libertada da corrupção. O sofrimento presente é real, mas não tem o peso definitivo da glória prometida. O Espírito vem em auxílio da fraqueza humana e ensina a rezar mesmo quando faltam palavras.", sources: "CIC 1042–1050; 2736–2737; Laudato Si' 2"),
  BiblicalCommentary(bookId: "1co", chapter: 11, startVerse: 23, endVerse: 29, title: "A Ceia do Senhor e o discernimento do Corpo", body: "Paulo transmite uma tradição recebida sobre a instituição da Eucaristia e corrige uma comunidade em que diferenças sociais feriam a comunhão. Discernir o Corpo implica reconhecer a presença de Cristo no sacramento e respeitar os irmãos que formam seu Corpo eclesial. A celebração exige conversão, unidade e caridade.", sources: "CIC 1322–1419; Santo Ambrósio, De Sacramentis, IV; Ecclesia de Eucharistia 20"),
  BiblicalCommentary(bookId: "1co", chapter: 13, startVerse: 1, endVerse: 13, title: "A caridade, caminho superior", body: "Paulo não despreza os carismas, mas afirma que todos perdem o sentido quando não são animados pela caridade. O amor descrito no hino é paciente, verdadeiro e perseverante; não se alegra com a injustiça. A caridade é maior que fé e esperança porque permanece como comunhão plena com Deus.", sources: "CIC 1822–1829; São João Crisóstomo, Homilias sobre a Primeira Carta aos Coríntios, homilia 32; 1844"),
  BiblicalCommentary(bookId: "jas", chapter: 2, startVerse: 14, endVerse: 26, title: "A fé que se torna obra", body: "Tiago combate uma fé reduzida a palavras sem transformação da vida. Suas obras não são moeda para comprar a graça; são o fruto visível de uma confiança que se entrega a Deus e serve ao próximo. A leitura católica mantém juntas a primazia da graça e a cooperação livre que a graça torna possível.", sources: "CIC 1814–1816; 1996–2005; 2008"),
  BiblicalCommentary(bookId: "1pe", chapter: 2, startVerse: 4, endVerse: 10, title: "Pedras vivas e povo sacerdotal", body: "Cristo é a pedra viva rejeitada pelos homens e escolhida por Deus; os batizados são reunidos como pedras vivas numa casa espiritual. A dignidade sacerdotal do povo não elimina o ministério ordenado, mas exprime a vocação comum de oferecer a vida como culto espiritual e anunciar as obras do Senhor.", sources: "CIC 781–786; 1268; Lumen Gentium 10–11"),
  BiblicalCommentary(bookId: "rev", chapter: 21, startVerse: 1, endVerse: 7, title: "A nova criação e a Jerusalém celeste", body: "A visão final não descreve fuga da criação, mas sua renovação: Deus habita com seu povo e enxuga toda lágrima. A morte, o luto e a dor não têm lugar na consumação do Reino. A esperança cristã é comunhão com Deus e redenção da pessoa inteira, não dissolução da humanidade numa realidade sem corpo.", sources: "CIC 1042–1050; Santo Agostinho, A Cidade de Deus, livro XX; 1023–1029"),

  BiblicalCommentary(bookId: "lev", chapter: 19, startVerse: 1, endVerse: 18, title: "A santidade que se torna justiça", body: "A convocação 'sede santos' não separa culto e vida social. O texto liga a santidade ao respeito pelos pais, à justiça nos julgamentos, ao cuidado dos pobres, à honestidade e ao amor ao próximo. A santidade bíblica não é fuga do mundo: é pertença a Deus que transforma a maneira de tratar cada pessoa.", sources: "CIC 2012–2016; 2258; 2443–2449"),
  BiblicalCommentary(bookId: "deu", chapter: 6, startVerse: 4, endVerse: 9, title: "O Shemá: amar a Deus com todo o coração", body: "A profissão de fé de Israel proclama a unicidade do Senhor e chama a uma adesão que envolve coração, alma e forças. A Palavra deve ser guardada e transmitida na vida familiar e cotidiana. Jesus retoma este mandamento como o primeiro e maior, mostrando que a fé não se limita a momentos de culto.", sources: "CIC 201; 2083; 2196; 2575"),
  BiblicalCommentary(bookId: "jos", chapter: 24, startVerse: 14, endVerse: 28, title: "Escolhei hoje a quem quereis servir", body: "Josué recorda as obras de Deus antes de convidar o povo a renovar a aliança. A escolha não é uma preferência isolada, mas compromisso que envolve abandonar os ídolos e ordenar a vida ao Senhor. A memória da salvação precede a resposta: Israel escolhe porque foi primeiro escolhido e libertado.", sources: "CIC 205; 2084–2086"),
  BiblicalCommentary(bookId: "jdg", chapter: 6, startVerse: 11, endVerse: 24, title: "Gedeão e o chamado em meio ao medo", body: "Gedeão se percebe pequeno e incapaz, mas Deus o chama e promete estar com ele. O sinal não serve para transformar a fé em técnica de controle; revela a paciência divina com a fragilidade humana. A vocação nasce da presença do Senhor e se orienta à libertação do povo.", sources: "CIC 2575–2577; 1816"),
  BiblicalCommentary(bookId: "rut", chapter: 1, startVerse: 6, endVerse: 18, title: "Rute: fidelidade que acolhe", body: "A decisão de Rute de acompanhar Noemi nasce de uma lealdade concreta, que atravessa fronteiras familiares e religiosas. A narrativa reconhece a estrangeira como parte da história de Israel e mostra a providência atuando através de gestos discretos. A fidelidade não aparece como discurso, mas como presença, cuidado e compromisso.", sources: "CIC 839; 1934–1938"),
  BiblicalCommentary(bookId: "1sa", chapter: 3, startVerse: 1, endVerse: 21, title: "Fala, Senhor, teu servo escuta", body: "Samuel aprende a reconhecer a voz de Deus com a ajuda de Eli. A vocação profética exige escuta, disponibilidade e coragem para transmitir uma palavra difícil. O texto também mostra a importância da formação espiritual: discernir o chamado não é sempre imediato e pode amadurecer dentro de uma comunidade.", sources: "CIC 2581; 2590"),
  BiblicalCommentary(bookId: "2sa", chapter: 7, startVerse: 8, endVerse: 16, title: "A promessa feita à casa de Davi", body: "Davi deseja construir uma casa para Deus, mas o Senhor promete estabelecer a casa de Davi. A iniciativa é divina: a estabilidade da promessa não depende da grandeza do rei. A tradição bíblica desenvolve essa esperança messiânica, que a Igreja reconhece cumprida em Jesus, Filho de Davi e Rei cujo Reino não terá fim.", sources: "CIC 439; 709; 762"),
  BiblicalCommentary(bookId: "1ki", chapter: 18, startVerse: 20, endVerse: 40, title: "Elias e a fidelidade ao Senhor", body: "O confronto no Carmelo denuncia a tentativa de servir ao Senhor e aos ídolos ao mesmo tempo. Elias chama o povo à decisão e mostra que a fé bíblica exige integridade. A cena deve ser lida no contexto profético antigo, sem ser usada como autorização para violência religiosa; seu núcleo é a exclusividade de Deus e a rejeição da idolatria.", sources: "CIC 2112–2114; 2581–2584"),
  BiblicalCommentary(bookId: "neh", chapter: 8, startVerse: 1, endVerse: 12, title: "A Palavra reunindo o povo", body: "A leitura pública da Lei transforma a assembleia numa comunidade que escuta e compreende. Os levitas explicam o sentido do texto, mostrando que a Palavra precisa ser proclamada e interpretada. A alegria do Senhor torna-se força para a comunidade: escuta, compreensão, conversão e celebração caminham juntas.", sources: "CIC 109–119; 131–133; Dei Verbum 21–25"),
  BiblicalCommentary(bookId: "wis", chapter: 3, startVerse: 1, endVerse: 9, title: "As almas dos justos estão nas mãos de Deus", body: "O texto oferece esperança diante da morte e da injustiça: o sofrimento dos justos não é sinal de abandono, e sua vida está guardada por Deus. A linguagem sapiencial do livro afirma que a fidelidade tem horizonte maior do que a experiência imediata. A Igreja lê esta passagem em relação à esperança na vida eterna e à comunhão com Deus.", sources: "CIC 1023–1029; 1681–1690"),
  BiblicalCommentary(bookId: "sir", chapter: 2, startVerse: 1, endVerse: 18, title: "Preparar o coração para a provação", body: "Ben Sirac aconselha quem deseja servir ao Senhor a preparar-se para a provação. A perseverança não significa procurar sofrimento, mas permanecer fiel quando a vida se torna difícil. O autor convida a confiar na misericórdia de Deus, que não abandona quem se volta para Ele.", sources: "CIC 1816; 1830–1832; 2849"),
  BiblicalCommentary(bookId: "jer", chapter: 31, startVerse: 31, endVerse: 34, title: "A nova aliança escrita no coração", body: "Jeremias anuncia uma aliança que não se limita a repetir exteriormente a antiga: a Lei será inscrita no coração e o povo conhecerá o Senhor. A promessa não significa desprezo pela aliança anterior, mas sua renovação interior. Jesus associa o cálice da Última Ceia à nova aliança, e a Igreja lê esta promessa à luz de sua entrega pascal.", sources: "CIC 1965–1974; 610; 611; Dei Verbum 16"),
  BiblicalCommentary(bookId: "eze", chapter: 36, startVerse: 22, endVerse: 28, title: "Um coração novo e um espírito novo", body: "A restauração não nasce do mérito de Israel, mas da fidelidade de Deus ao seu nome. O Senhor promete purificar, dar um coração novo e colocar seu Espírito no povo. A promessa ilumina a doutrina cristã sobre a graça e a ação do Espírito, sem ignorar a situação histórica dos exilados a quem Ezequiel se dirige.", sources: "CIC 715; 720; 1965; 1999"),
  BiblicalCommentary(bookId: "hos", chapter: 11, startVerse: 1, endVerse: 11, title: "O amor de Deus que não abandona", body: "Oseias compara Israel a um filho amado e recorda que Deus o conduziu desde o Egito. A infidelidade do povo é real, mas o coração de Deus não se reduz à lógica da vingança. A misericórdia, porém, não chama o mal de bem: procura reconduzir o filho à vida e à comunhão.", sources: "CIC 210–211; 218–221; 604"),
  BiblicalCommentary(bookId: "mic", chapter: 6, startVerse: 6, endVerse: 8, title: "O que o Senhor pede de ti", body: "Miqueias rejeita a ideia de que ofertas cada vez maiores possam substituir uma vida justa. O Senhor pede prática da justiça, amor fiel e humildade diante dele. O culto permanece importante, mas não pode encobrir exploração, orgulho ou indiferença.", sources: "CIC 1430; 1807; 2447; Evangelii Gaudium 37"),
  BiblicalCommentary(bookId: "jon", chapter: 4, startVerse: 1, endVerse: 11, title: "A misericórdia de Deus e o limite do profeta", body: "Jonas se irrita porque Deus perdoa Nínive. A planta que cresce e seca expõe a desproporção do profeta: ele sofre pela perda de uma sombra, mas não se compadece de uma cidade inteira. A pergunta final permanece aberta ao leitor e convida a abandonar uma visão estreita da misericórdia divina.", sources: "CIC 588; 604–605; 2822–2827"),
  BiblicalCommentary(bookId: "zec", chapter: 9, startVerse: 9, endVerse: 10, title: "O rei humilde que vem em paz", body: "O rei anunciado não chega montado num cavalo de guerra, mas num jumento, sinal de humildade e paz. Os Evangelhos relacionam esta passagem à entrada de Jesus em Jerusalém. O Reino de Deus não se impõe pela lógica da violência: manifesta-se no Messias que entrega a própria vida.", sources: "CIC 559; 570; 550"),
  BiblicalCommentary(bookId: "mal", chapter: 3, startVerse: 1, endVerse: 5, title: "O mensageiro e a purificação", body: "Malaquias anuncia um mensageiro que prepara o caminho e o próprio Senhor que vem purificar seu povo. A imagem do fogo e do sabão descreve uma purificação exigente, não uma condenação arbitrária. A tradição cristã reconhece na missão de João Batista a preparação imediata para a vinda de Cristo.", sources: "CIC 522; 535; 696; 717"),
  BiblicalCommentary(bookId: "act", chapter: 2, startVerse: 1, endVerse: 13, title: "Pentecostes e o nascimento missionário da Igreja", body: "O Espírito Santo reúne e capacita a comunidade, fazendo com que pessoas de diferentes povos escutem o anúncio em suas próprias línguas. Pentecostes não apaga as diferenças: inaugura uma comunhão capaz de atravessá-las. A Igreja nasce publicamente para a missão e depende continuamente do Espírito para testemunhar Cristo.", sources: "CIC 731–741; São João Crisóstomo, Homilias sobre os Atos dos Apóstolos, homilia 4; Lumen Gentium 4"),
  BiblicalCommentary(bookId: "act", chapter: 15, startVerse: 1, endVerse: 35, title: "O discernimento apostólico em Jerusalém", body: "A comunidade enfrenta uma questão que afeta a unidade da missão: os gentios precisam assumir a circuncisão e toda a Lei ritual? Os apóstolos e presbíteros escutam testemunhos, discutem à luz da ação de Deus e comunicam uma decisão comum. O episódio torna-se referência para o discernimento conciliar e para a relação entre tradição, missão e comunhão.", sources: "CIC 813–822; 849–856; Dei Verbum 10"),
  BiblicalCommentary(bookId: "eph", chapter: 2, startVerse: 11, endVerse: 22, title: "Cristo derruba o muro de separação", body: "A cruz reconcilia judeus e gentios e cria uma humanidade reconciliada em Cristo. A unidade não nasce de apagar a história de Israel, mas de receber a paz que Cristo realiza e que reúne os povos. A imagem da construção mostra a Igreja como edifício cuja pedra angular é o próprio Senhor.", sources: "CIC 781–786; 845; 850; Lumen Gentium 1; 9"),
  BiblicalCommentary(bookId: "heb", chapter: 4, startVerse: 14, endVerse: 16, title: "Cristo, sumo sacerdote compassivo", body: "Jesus é o sumo sacerdote que atravessou os céus e, ao mesmo tempo, conhece a fraqueza humana por tê-la assumido sem pecado. Por isso, o cristão pode aproximar-se com confiança do trono da graça. A confiança não nasce da autossuficiência, mas da mediação de Cristo e de sua misericórdia.", sources: "CIC 1544–1545; 2604; 2778"),

  BiblicalCommentary(bookId: "1ma", chapter: 2, startVerse: 15, endVerse: 28, title: "Matatias e a fidelidade à aliança", body: "A recusa de Matatias em participar de um culto imposto por Antíoco nasce da convicção de que a aliança não pode ser abandonada por medo. A narrativa recorda a perseguição religiosa do século II a.C. e a resistência de famílias que desejavam permanecer fiéis à Lei. O texto deve ser lido em seu contexto histórico, sem transformar uma revolta antiga em modelo automático de violência política.", sources: "1Mac 2; Catecismo da Igreja Católica, 2104–2109; Dignitatis Humanae 2–4"),
  BiblicalCommentary(bookId: "bar", chapter: 3, startVerse: 9, endVerse: 38, title: "A Sabedoria e a Lei", body: "Baruc pergunta onde se encontra a sabedoria e responde apontando para a Lei dada por Deus a Israel. O poema liga sabedoria, aliança e vida: conhecer o caminho de Deus não é acumular informação, mas acolher uma orientação que conduz à justiça. Na leitura cristã, a Sabedoria é contemplada à luz de Cristo, Palavra eterna de Deus, sem apagar a história de Israel.", sources: "CIC 205; 709; 121–123; Dei Verbum 2"),
  BiblicalCommentary(bookId: "lam", chapter: 3, startVerse: 19, endVerse: 33, title: "A esperança no meio das ruínas", body: "O poeta não nega a devastação nem tenta explicar a dor com frases fáceis. No centro do lamento, recorda que as misericórdias do Senhor não se esgotam e que sua fidelidade se renova. A esperança nasce no interior da dor e permite esperar sem fingir que a ferida desapareceu. A liturgia cristã reza este texto na Semana Santa.", sources: "CIC 146; 2090; 2734–2737; Lamentações 3"),
  BiblicalCommentary(bookId: "pro", chapter: 8, startVerse: 22, endVerse: 36, title: "A Sabedoria junto do Criador", body: "A Sabedoria é personificada como presença que acompanha a obra criadora e convida os seres humanos a encontrarem o caminho da vida. No sentido literário, o poema celebra a ordem e a bondade do projeto de Deus. A tradição cristã viu nessa linguagem uma preparação para contemplar o Verbo eterno, mas a leitura deve respeitar primeiro a poesia sapiencial de Israel.", sources: "CIC 295; 299; 291; Santo Atanásio, Contra os Arianos, II"),
  BiblicalCommentary(bookId: "ecc", chapter: 3, startVerse: 1, endVerse: 15, title: "Há um tempo para cada coisa", body: "A sequência dos tempos mostra que a vida humana está sujeita a limites que não controlamos. O poema não recomenda passividade: convida a reconhecer o tempo, receber com gratidão os bens cotidianos e abandonar a pretensão de dominar a totalidade. A fé cristã acolhe essa lucidez e a abre à esperança de que Deus conduz a história para além da morte.", sources: "CIC 302–314; Gaudium et Spes 18; 39"),
  BiblicalCommentary(bookId: "sng", chapter: 8, startVerse: 6, endVerse: 7, title: "A força do amor", body: "O poema compara o amor à morte em sua força e afirma que muitas águas não conseguem apagá-lo. O sentido literal celebra a profundidade e a fidelidade do amor humano. A tradição espiritual cristã também lê o Cântico como imagem do amor de Deus por seu povo e de Cristo pela Igreja, sem desprezar a bondade da linguagem esponsal.", sources: "CIC 1604; 1611; 1643; Familiaris Consortio 11"),
  BiblicalCommentary(bookId: "amo", chapter: 5, startVerse: 21, endVerse: 24, title: "O culto não substitui a justiça", body: "Amós denuncia uma religiosidade que multiplica festas e sacrifícios enquanto tolera exploração. Deus não rejeita o culto em si; rejeita a separação entre celebração e vida justa. O profeta exige que a justiça corra como água abundante e que a comunidade traduza a aliança em relações honestas e cuidado dos pobres.", sources: "CIC 1430; 1807; 2443–2449; Evangelii Gaudium 37"),
  BiblicalCommentary(bookId: "hab", chapter: 2, startVerse: 1, endVerse: 5, title: "O justo viverá pela fé", body: "Habacuque espera pela resposta de Deus diante da violência e da arrogância dos impérios. A visão exige paciência: a palavra recebida não se cumpre segundo o ritmo de quem espera. A afirmação de que o justo viverá pela fé será retomada por Paulo e se tornará fundamental para a reflexão cristã sobre a confiança na graça.", sources: "CIC 1814–1816; Rm 1,17; Gl 3,11; Hb 10,37–39"),
  BiblicalCommentary(bookId: "zep", chapter: 3, startVerse: 14, endVerse: 20, title: "O Senhor está no meio de ti", body: "Depois dos oráculos de juízo, Sofonias anuncia a restauração e convida Sião à alegria. Deus não é apresentado como espectador distante: está no meio do povo e renova seu amor. A esperança bíblica não nasce de otimismo superficial, mas da presença fiel do Senhor que reúne os dispersos e transforma a vergonha em louvor.", sources: "CIC 30; 277; 2816; 2795"),
  BiblicalCommentary(bookId: "hag", chapter: 2, startVerse: 1, endVerse: 9, title: "A glória futura do Templo", body: "A comunidade que retorna do exílio encontra um Templo modesto em comparação com a memória do antigo santuário. Ageu não permite que o desânimo determine o futuro: a presença de Deus continua sendo a verdadeira glória. Na leitura cristã, a promessa é contemplada no mistério de Cristo e na presença de Deus que reúne seu povo.", sources: "CIC 583; 586; 797; 1179–1181"),
  BiblicalCommentary(bookId: "php", chapter: 2, startVerse: 5, endVerse: 11, title: "O esvaziamento e a exaltação de Cristo", body: "O hino apresenta Cristo que, sem deixar de ser Deus, assume a condição de servo e se humilha até a morte de cruz. A exaltação não apaga a humanidade assumida; manifesta que o Crucificado é o Senhor. A Igreja reza este texto na liturgia e reconhece nele a forma do amor cristão: humildade, obediência e serviço.", sources: "CIC 461–463; 598; 609; São Gregório de Nazianzo, Carta 101"),
  BiblicalCommentary(bookId: "col", chapter: 1, startVerse: 15, endVerse: 23, title: "Cristo, imagem do Deus invisível", body: "O hino proclama a primazia de Cristo sobre a criação e sobre a Igreja. Tudo foi criado nele, por ele e para ele; nele a plenitude de Deus habita corporalmente. A reconciliação acontece pelo sangue da cruz, de modo que a fé cristã não separa criação e redenção nem apresenta Jesus como um ser intermediário entre Deus e o mundo.", sources: "CIC 291; 299; 504; 605; 668"),
  BiblicalCommentary(bookId: "2th", chapter: 2, startVerse: 1, endVerse: 17, title: "A esperança não é especulação sobre datas", body: "A comunidade estava perturbada por rumores sobre a chegada do Dia do Senhor. A carta chama à serenidade e à perseverança, não ao cálculo de cronologias apocalípticas. O cristão permanece firme na tradição apostólica e espera que Cristo conduza a história ao seu cumprimento, sem transformar sinais difíceis em previsões sensacionalistas.", sources: "CIC 673–677; 840; 1040"),
  BiblicalCommentary(bookId: "1ti", chapter: 3, startVerse: 1, endVerse: 16, title: "A responsabilidade dos ministros", body: "Os critérios para bispos e diáconos dão atenção ao caráter, à sobriedade, à capacidade de ensinar e à maneira de cuidar da própria casa. O ministério não é privilégio de status: requer maturidade humana e serviço. A Igreja é chamada a ser casa de Deus e coluna da verdade, sustentando a fé recebida dos apóstolos.", sources: "CIC 1554–1571; Lumen Gentium 20; 28"),
  BiblicalCommentary(bookId: "2pe", chapter: 3, startVerse: 8, endVerse: 18, title: "A paciência de Deus e a esperança", body: "A aparente demora da vinda do Senhor é interpretada como paciência que oferece tempo para a conversão. O texto não autoriza marcar datas: convida a viver em santidade enquanto se espera a nova criação. A esperança cristã é ativa, porque deseja ser encontrada em paz e crescer na graça e no conhecimento de Cristo.", sources: "CIC 1042–1050; 673–677; 2Pd 3"),
  BiblicalCommentary(bookId: "1jn", chapter: 4, startVerse: 7, endVerse: 21, title: "Deus é amor", body: "João não define o amor como sentimento abstrato: contempla a iniciativa de Deus, que enviou o Filho para que tenhamos vida. O amor fraterno é resposta à graça recebida e critério de autenticidade da comunhão. Não é possível afirmar que se ama a Deus invisível enquanto se despreza o irmão visível.", sources: "CIC 218–221; 733; 1822–1829; Deus Caritas Est 1"),
  BiblicalCommentary(bookId: "2jn", chapter: 1, startVerse: 4, endVerse: 11, title: "Verdade e caridade", body: "A carta reúne dois elementos que não podem ser separados: viver na verdade e amar os irmãos. A hospitalidade cristã não exige abandonar o discernimento sobre a doutrina anunciada. A caridade não é indiferença à verdade; a fidelidade à verdade, por sua vez, deve ser exercida sem dureza e sem orgulho.", sources: "CIC 2464–2470; 1822–1829"),
  BiblicalCommentary(bookId: "3jn", chapter: 1, startVerse: 5, endVerse: 12, title: "Hospitalidade que participa da missão", body: "Gaio é elogiado porque acolhe os missionários e os ajuda a continuar o caminho. A carta também critica Diótrefes, que transforma a liderança em busca de primazia. A comunidade participa da missão ao sustentar quem anuncia o Evangelho; a autoridade eclesial deve servir à comunhão e não à autopromoção.", sources: "CIC 857; 863; 900; 1569"),
  BiblicalCommentary(bookId: "jud", chapter: 1, startVerse: 20, endVerse: 23, title: "Edificar-se na fé e exercer misericórdia", body: "Judas orienta a comunidade a permanecer na fé, rezar no Espírito Santo e esperar a misericórdia de Jesus Cristo. A exortação combina firmeza doutrinal e cuidado com quem vacila. O discernimento não autoriza desprezo: o cristão procura resgatar o irmão com prudência e misericórdia.", sources: "CIC 1816; 1822–1829; 2088"),
  BiblicalCommentary(bookId: "ezr", chapter: 7, startVerse: 6, endVerse: 10, title: "Esdras prepara o coração para a Lei", body: "A missão de Esdras é descrita em três movimentos: estudar a Lei do Senhor, praticá-la e ensiná-la. A sequência recorda que a formação bíblica não deve separar conhecimento, vida e transmissão. O mestre da Palavra é primeiro discípulo e precisa permitir que a Escritura forme sua própria conduta.", sources: "CIC 131–133; 2653; Dei Verbum 25"),
  BiblicalCommentary(bookId: "2ch", chapter: 7, startVerse: 11, endVerse: 22, title: "O Templo, a oração e a conversão", body: "A resposta divina à dedicação do Templo associa a oração à conversão e à fidelidade. O santuário não funciona como proteção mágica: o povo precisa abandonar a injustiça e retornar ao Senhor. A promessa de escuta deve ser lida junto às advertências do texto e à história posterior de Judá.", sources: "CIC 2580; 2581; 2628"),
  BiblicalCommentary(bookId: "2ki", chapter: 5, startVerse: 1, endVerse: 19, title: "Naamã: humildade e graça para o estrangeiro", body: "Naamã, comandante sírio, recebe a cura por meio de uma palavra simples do profeta Eliseu. A resistência inicial ao gesto humilde revela como o orgulho pode impedir alguém de acolher um dom. A cura conduz ao reconhecimento do Deus de Israel e mostra que a misericórdia divina alcança também o estrangeiro.", sources: "CIC 543; 586; 2610; Lc 4,27"),
  BiblicalCommentary(
    bookId: "gen", chapter: 15, startVerse: 1, endVerse: 6,
    title: "Abraão crê na promessa",
    body: "Diante da demora, Abraão apresenta a Deus sua inquietação; a promessa não o impede de falar com sinceridade. O Senhor o conduz para fora e lhe confia uma palavra que ultrapassa o que ele pode calcular. A fé de Abraão não é otimismo nem mérito que obriga Deus: é confiança na fidelidade daquele que promete. Paulo retomará esta passagem para explicar a justificação pela fé.",
    sources: "Gn 15,1-6; Rm 4,1-5; CIC 145-147; 1819",
  ),
  BiblicalCommentary(
    bookId: "gen", chapter: 22, startVerse: 1, endVerse: 18,
    title: "A prova de Abraão e o Deus que provê",
    body: "O relato é uma prova extrema da confiança de Abraão, mas seu desfecho é decisivo: Deus interrompe a morte de Isaac e oferece um substituto. A narrativa não legitima sacrifícios humanos; mostra que o Senhor não quer a morte do filho e que a promessa permanece sustentada por Ele. A tradição cristã lê o episódio à luz da entrega do Filho, distinguindo a provação de Abraão da oferta livre e salvadora de Cristo.",
    sources: "Gn 22,1-18; Hb 11,17-19; Rm 8,32; CIC 2572; 603",
  ),
  BiblicalCommentary(
    bookId: "gen", chapter: 32, startVerse: 23, endVerse: 33,
    title: "Jacó luta e persevera na oração",
    body: "Na noite anterior ao encontro com Esaú, Jacó luta com uma figura misteriosa e sai ferido, mas abençoado. O texto não transforma a oração em técnica para vencer Deus: revela uma relação na qual a pessoa se agarra à promessa mesmo atravessando medo e fragilidade. A tradição da Igreja vê nessa luta uma imagem da oração perseverante, que aceita ser transformada.",
    sources: "Gn 32,23-33; Os 12,4-5; CIC 2573; 2592",
  ),
  BiblicalCommentary(
    bookId: "exo", chapter: 14, startVerse: 10, endVerse: 31,
    title: "A travessia do mar e a libertação",
    body: "Israel se vê encurralado entre o exército egípcio e o mar. A passagem não exalta a força militar do povo: apresenta a libertação como iniciativa de Deus e começo de uma existência nova, livre da servidão. A leitura cristã reconhece na travessia uma figura do Batismo, sem apagar sua memória própria como acontecimento fundador de Israel.",
    sources: "Ex 14,10-31; 1Cor 10,1-2; CIC 1221; 1093-1094",
  ),
  BiblicalCommentary(
    bookId: "exo", chapter: 20, startVerse: 1, endVerse: 17,
    title: "Os mandamentos dentro da aliança",
    body: "O Decálogo começa recordando a libertação: antes de ordenar, Deus se apresenta como aquele que tirou Israel da escravidão. Os mandamentos não são preço para conquistar o amor divino, mas orientação para viver como povo livre e fiel. Sua ordem protege a relação com Deus, a vida, a família, a verdade e os bens do próximo; Jesus os leva à plenitude do amor.",
    sources: "Ex 20,1-17; Mt 5,17-48; CIC 2056-2063; 2067-2072",
  ),
  BiblicalCommentary(
    bookId: "exo", chapter: 34, startVerse: 4, endVerse: 9,
    title: "Deus revela seu nome como misericórdia",
    body: "Depois da infidelidade do bezerro de ouro, Moisés sobe novamente ao monte e escuta a revelação do Senhor misericordioso e compassivo, lento para a ira e rico em amor fiel. A misericórdia não significa chamar o mal de bem: Deus perdoa e, ao mesmo tempo, chama o povo a renovar a aliança. A oração de Moisés responde a essa revelação pedindo a presença de Deus no caminho do povo.",
    sources: "Ex 34,4-9; CIC 210-211; 2577; 2840",
  ),
  BiblicalCommentary(
    bookId: "lev", chapter: 16, startVerse: 29, endVerse: 34,
    title: "O Dia da Expiação e a purificação do povo",
    body: "O rito anual do Dia da Expiação expressa a necessidade de reconciliação de todo o povo e não apenas de correção individual. Os sacrifícios antigos pertencem à pedagogia da aliança e apontam para a necessidade de uma purificação que não se repete indefinidamente. A Carta aos Hebreus relê esse horizonte à luz de Cristo, que oferece a si mesmo uma vez por todas.",
    sources: "Lv 16,29-34; Hb 9,11-14; 10,1-14; CIC 613-614; 1367",
  ),
  BiblicalCommentary(
    bookId: "lev", chapter: 25, startVerse: 8, endVerse: 17,
    title: "O jubileu e a justiça na terra",
    body: "O jubileu recorda que a terra pertence ao Senhor e que a posse humana não pode ser tratada como poder absoluto. A restauração das relações econômicas e familiares impede que a dívida e a pobreza destruam para sempre a vida de alguém. A proclamação de libertação feita por Jesus em Nazaré retoma esse horizonte profético e o conduz à sua plenitude.",
    sources: "Lv 25,8-17; Lc 4,16-21; CIC 2446-2449; 2402-2406",
  ),
  BiblicalCommentary(
    bookId: "num", chapter: 6, startVerse: 22, endVerse: 27,
    title: "A bênção sacerdotal",
    body: "A bênção não é fórmula mágica: é pedido para que o próprio Senhor volte seu rosto para o povo, o guarde e lhe conceda paz. O sacerdote pronuncia a bênção, mas a origem do dom é Deus. A oração cristã conserva essa estrutura de louvor e súplica, reconhecendo que toda bênção procede do Pai e é acolhida com gratidão.",
    sources: "Nm 6,22-27; Sl 67; CIC 2626-2627; 2645",
  ),
  BiblicalCommentary(
    bookId: "num", chapter: 21, startVerse: 4, endVerse: 9,
    title: "A serpente de bronze e o olhar que salva",
    body: "No deserto, o povo reconhece sua revolta e pede intercessão. O sinal erguido por Moisés torna-se ocasião para que os feridos olhem com confiança para aquilo que Deus ordenou. Jesus aplica a imagem à sua própria elevação na cruz: a cura definitiva vem do Filho entregue por amor, não do objeto considerado em si mesmo.",
    sources: "Nm 21,4-9; Jo 3,14-15; CIC 617; 2130",
  ),
  BiblicalCommentary(
    bookId: "deu", chapter: 8, startVerse: 1, endVerse: 10,
    title: "O maná e a memória da dependência",
    body: "Moisés pede que Israel recorde o deserto para não atribuir a própria prosperidade apenas à força humana. O maná ensinou o povo a receber o alimento cotidiano e a depender da palavra de Deus. A tradição cristã reconhece nesse alimento uma figura que prepara a compreensão do pão da vida, sem confundir o maná do Êxodo com a Eucaristia.",
    sources: "Dt 8,1-10; Ex 16; Jo 6,31-35; CIC 1334; 2835",
  ),
  BiblicalCommentary(
    bookId: "deu", chapter: 30, startVerse: 11, endVerse: 20,
    title: "A Palavra próxima e a escolha da vida",
    body: "A aliança não apresenta a Palavra como realidade inacessível: ela está próxima para ser acolhida e vivida. A escolha entre vida e morte envolve amar o Senhor, escutar sua voz e permanecer fiel. A liberdade humana é real e responsável, mas encontra seu horizonte na relação com Deus, que chama seu povo à vida.",
    sources: "Dt 30,11-20; Rm 10,6-10; CIC 1730-1733; 2052-2055",
  ),
  BiblicalCommentary(
    bookId: "psa", chapter: 23, startVerse: 1, endVerse: 6,
    title: "O Senhor é o pastor",
    body: "A imagem do pastor reúne cuidado, direção e proteção. O salmista não promete uma vida sem vales escuros; confessa que não atravessa a escuridão sozinho. A tradição cristã reconhece em Cristo o Bom Pastor e reza este salmo tanto na confiança cotidiana quanto diante da morte, sem reduzir a fé a uma promessa de conforto material.",
    sources: "Sl 23,1-6; Jo 10,11-16; CIC 754; 2585-2589",
  ),
  BiblicalCommentary(
    bookId: "psa", chapter: 110, startVerse: 1, endVerse: 4,
    title: "O rei e sacerdote segundo a ordem de Melquisedec",
    body: "O salmo une imagens de realeza e sacerdócio numa figura que a tradição bíblica posterior relê à luz do Messias. A Carta aos Hebreus aplica a Cristo a linguagem do sacerdócio segundo a ordem de Melquisedec, destacando que sua mediação não depende da sucessão levítica. A leitura cristã nasce do conjunto das Escrituras, não de uma interpretação isolada da poesia real.",
    sources: "Sl 110,1-4; Hb 5,5-10; 7,1-28; CIC 1544-1545",
  ),
  BiblicalCommentary(
    bookId: "psa", chapter: 130, startVerse: 1, endVerse: 8,
    title: "Das profundezas nasce a esperança",
    body: "O orante clama desde a profundidade do sofrimento e do pecado, mas sua espera não é desespero. Ele reconhece que, se Deus considerasse apenas as faltas, ninguém poderia permanecer de pé; por isso, confia no perdão do Senhor. A imagem da vigília ensina uma esperança paciente, que aguarda a misericórdia mais do que a solução imediata de todos os problemas.",
    sources: "Sl 130,1-8; CIC 2631; 2587-2589; 2838-2845",
  ),
  BiblicalCommentary(
    bookId: "job", chapter: 1, startVerse: 20, endVerse: 22,
    title: "Jó lamenta sem abandonar Deus",
    body: "Jó reage à perda com gestos de luto e palavras de adoração. O texto não ensina que o sofrimento seja bom nem que a pessoa deva esconder a dor para demonstrar fé. A integridade de Jó consiste em não transformar a tragédia numa acusação simplista contra Deus, embora o livro inteiro preserve perguntas duras que não recebem respostas fáceis.",
    sources: "Jó 1,20-22; CIC 309-314; 272",
  ),
  BiblicalCommentary(
    bookId: "job", chapter: 19, startVerse: 23, endVerse: 27,
    title: "A esperança de Jó diante da morte",
    body: "No centro de uma experiência extrema de abandono, Jó deseja que sua defesa permaneça registrada e expressa a esperança de que seu vindicador vive. O sentido exato da linguagem é debatido na história da interpretação e não deve ser reduzido a uma definição completa da ressurreição cristã. A Igreja pode, contudo, escutar aqui uma sede de justiça e de vida que encontra sua resposta plena na Ressurreição de Cristo.",
    sources: "Jó 19,23-27; 1Cor 15,20-23; CIC 988-1001",
  ),
  BiblicalCommentary(
    bookId: "pro", chapter: 3, startVerse: 1, endVerse: 12,
    title: "Confiar no Senhor e aceitar sua correção",
    body: "O provérbio contrapõe a confiança em Deus à pretensão de fazer da própria inteligência a medida absoluta de tudo. Isso não despreza a razão: convida a usá-la com humildade e retidão. A imagem da correção paterna não autoriza violência ou abuso; no contexto sapiencial, fala da formação que orienta o caminho para a vida.",
    sources: "Pr 3,1-12; CIC 302-314; 1806; 1835",
  ),
  BiblicalCommentary(
    bookId: "pro", chapter: 31, startVerse: 10, endVerse: 31,
    title: "A mulher de valor e a sabedoria cotidiana",
    body: "O poema final dos Provérbios celebra uma mulher cuja sabedoria aparece em trabalho, iniciativa econômica, cuidado da casa, generosidade com os pobres e palavra sensata. O texto não deve ser usado para impor um único modelo social ou diminuir a dignidade feminina. A virtude que o poema louva é uma vida inteira ordenada pelo temor do Senhor e traduzida em ações concretas.",
    sources: "Pr 31,10-31; CIC 1803-1804; 2206-2211; 2447",
  ),
  BiblicalCommentary(
    bookId: "ecc", chapter: 12, startVerse: 1, endVerse: 8,
    title: "Lembrar o Criador antes do declínio",
    body: "O poema descreve poeticamente a velhice e a aproximação da morte. Não é um desprezo pelo corpo ou pela vida presente; é um convite a reconhecer a fragilidade humana e a não adiar a busca de sentido. A sabedoria bíblica conduz o leitor a lembrar o Criador enquanto há tempo e a reconhecer que a existência não se sustenta por si mesma.",
    sources: "Ecl 12,1-8; CIC 1007; 1021-1022; 1817",
  ),
  BiblicalCommentary(
    bookId: "wis", chapter: 7, startVerse: 22, endVerse: 30,
    title: "A sabedoria que ilumina a criação",
    body: "A Sabedoria é personificada como realidade pura, luminosa e próxima da ação criadora de Deus. O poema usa linguagem elevada para dizer que a verdadeira sabedoria não nasce da esperteza humana, mas participa do dom divino. A leitura cristã pode relacionar essa linguagem ao testemunho do Novo Testamento sobre Cristo como Sabedoria de Deus, sem apagar o gênero poético e a voz própria do livro.",
    sources: "Sb 7,22-30; 1Cor 1,24.30; Cl 1,15-17; CIC 295-301",
  ),
  BiblicalCommentary(
    bookId: "wis", chapter: 9, startVerse: 1, endVerse: 18,
    title: "A oração para receber a sabedoria",
    body: "Salomão reconhece que governar e discernir exigem um dom que ultrapassa a capacidade humana. A oração não substitui a responsabilidade nem a busca da verdade; pede a luz necessária para agir com justiça. O texto ensina que a sabedoria é recebida e cultivada diante de Deus, especialmente quando as decisões afetam a vida de outras pessoas.",
    sources: "Sb 9,1-18; 1Rs 3,5-12; CIC 1830-1832; 2707",
  ),
  BiblicalCommentary(
    bookId: "sir", chapter: 24, startVerse: 1, endVerse: 12,
    title: "A Sabedoria faz morada no meio do povo",
    body: "A Sabedoria é apresentada como dom que procede de Deus e procura um lugar onde habitar. O capítulo prossegue relacionando sua presença à aliança e à Lei dada a Israel; por isso, não se deve separar o poema da história concreta do povo. A tradição cristã reconhece nessa linguagem uma preparação para contemplar o Verbo que veio habitar entre nós.",
    sources: "Eclo 24,1-12.23; Jo 1,14; CIC 121-123; 140",
  ),
  BiblicalCommentary(
    bookId: "sir", chapter: 34, startVerse: 18, endVerse: 22,
    title: "O culto não pode encobrir a injustiça",
    body: "O Eclesiástico denuncia a oferta religiosa que nasce de exploração ou retém o necessário de quem trabalha. A oração e o sacrifício não tornam aceitável uma injustiça praticada contra o pobre. O texto converge com a crítica profética a um culto separado da misericórdia e com o ensinamento cristão de que a conversão envolve reparar o mal possível.",
    sources: "Eclo 34,18-22; Am 5,21-24; CIC 2100; 2443-2449",
  ),
  BiblicalCommentary(
    bookId: "isa", chapter: 7, startVerse: 10, endVerse: 14,
    title: "O sinal de Emanuel",
    body: "Isaías fala a Acaz num momento de ameaça política e convida o rei a confiar no Senhor em vez de organizar a segurança apenas por alianças humanas. O sinal tem primeiro um lugar na crise histórica de Judá; a leitura cristã, acolhida por Mateus, reconhece nele uma profundidade messiânica que se manifesta no nascimento de Jesus. A interpretação considera tanto o contexto antigo quanto a unidade da Escritura.",
    sources: "Is 7,10-14; Mt 1,22-23; CIC 522; 497; 712",
  ),
  BiblicalCommentary(
    bookId: "isa", chapter: 9, startVerse: 1, endVerse: 6,
    title: "A luz e o nascimento do rei da paz",
    body: "O profeta anuncia luz para um povo que vive sob opressão e apresenta a esperança de um governo marcado por justiça e paz. O poema usa a linguagem da realeza davídica e ultrapassa a expectativa de simples estabilidade política. A liturgia cristã lê sua promessa à luz de Jesus, sem esquecer a esperança histórica de libertação que o texto comunicou a Israel.",
    sources: "Is 9,1-6; Lc 1,32-33; CIC 436-439; 522",
  ),
  BiblicalCommentary(
    bookId: "isa", chapter: 55, startVerse: 1, endVerse: 11,
    title: "A Palavra que não volta vazia",
    body: "O convite à água, ao alimento e à aliança mostra que a vida recebida de Deus não pode ser comprada como mercadoria. O profeta chama o povo a retornar ao Senhor, cuja misericórdia supera os cálculos humanos. A imagem da chuva que fecunda a terra ensina que a Palavra realiza uma obra eficaz: ela convoca, sustenta e transforma a vida.",
    sources: "Is 55,1-11; CIC 133; 2653; Dei Verbum 21",
  ),
  BiblicalCommentary(
    bookId: "jer", chapter: 1, startVerse: 4, endVerse: 10,
    title: "Jeremias é chamado antes de nascer",
    body: "A vocação de Jeremias começa na iniciativa de Deus e não numa autoconfiança do profeta. Jeremias apresenta sua juventude como limite, mas recebe a promessa de que o Senhor estará com ele e colocará suas palavras em sua boca. O chamado profético envolve consolo e denúncia, construção e destruição: anunciar a Palavra exige fidelidade mesmo quando ela contraria interesses poderosos.",
    sources: "Jr 1,4-10; CIC 2584; 2587; 2035",
  ),
  BiblicalCommentary(
    bookId: "jer", chapter: 18, startVerse: 1, endVerse: 11,
    title: "O oleiro e a responsabilidade do povo",
    body: "A imagem do oleiro revela a liberdade soberana de Deus para formar e corrigir seu povo. Jeremias, porém, não apresenta o futuro como destino mecânico: a própria passagem chama Judá e as nações à conversão. A providência divina não elimina a responsabilidade humana; ela abre uma possibilidade real de recomeço quando o povo abandona o mal.",
    sources: "Jr 18,1-11; CIC 302-314; 1730-1733",
  ),
  BiblicalCommentary(
    bookId: "eze", chapter: 18, startVerse: 21, endVerse: 32,
    title: "Deus chama o pecador à conversão",
    body: "Ezequiel rejeita a ideia de que o destino moral de uma pessoa esteja fechado pelo passado da família. O profeta insiste na responsabilidade e na possibilidade de conversão: Deus não se compraz na morte do pecador, mas deseja que ele viva. A passagem não banaliza o pecado; convida a uma mudança real de conduta e a confiar na misericórdia que chama à vida.",
    sources: "Ez 18,21-32; CIC 1730-1733; 1846-1848; 1993",
  ),
  BiblicalCommentary(
    bookId: "eze", chapter: 37, startVerse: 1, endVerse: 14,
    title: "Os ossos secos e a esperança de restauração",
    body: "A visão responde ao desânimo de Israel no exílio: aquilo que parece um povo morto pode receber novamente o sopro de Deus. O sentido imediato é a restauração de Israel, e não uma descrição anatômica da ressurreição individual. A fé cristã pode perceber uma ressonância com a esperança pascal, mas deve respeitar primeiro a promessa feita ao povo na situação histórica do profeta.",
    sources: "Ez 37,1-14; Rm 8,11; CIC 988-1001; 1218",
  ),
  BiblicalCommentary(
    bookId: "eze", chapter: 47, startVerse: 1, endVerse: 12,
    title: "A água que sai do Templo e dá vida",
    body: "A água que brota do santuário cresce e transforma lugares estéreis, até alcançar o mar e fazer florescer vida. A visão proclama que a presença de Deus não é estéril: ela restaura o que estava ferido e torna fecunda a terra. A tradição cristã aproxima essa imagem da água viva oferecida por Jesus e da vida que procede do Cordeiro, sem reduzir o símbolo a uma única aplicação sacramental.",
    sources: "Ez 47,1-12; Jo 7,37-39; Ap 22,1-2; CIC 1218; 1223",
  ),
  BiblicalCommentary(
    bookId: "joe", chapter: 2, startVerse: 12, endVerse: 18,
    title: "Voltar ao Senhor de todo o coração",
    body: "O profeta convoca a uma conversão interior que não se contenta com sinais exteriores de luto. Rasgar o coração significa abandonar a duplicidade e retornar ao Deus compassivo. A convocação envolve toda a comunidade: a penitência não é somente um projeto individual, mas uma resposta eclesial à misericórdia que reúne o povo.",
    sources: "Jl 2,12-18; CIC 1430-1434; 2043",
  ),
  BiblicalCommentary(
    bookId: "hos", chapter: 6, startVerse: 1, endVerse: 6,
    title: "Misericórdia antes de sacrifícios vazios",
    body: "O chamado ao retorno convive com uma crítica: o amor de Israel é descrito como nuvem passageira, sem perseverança. Deus deseja uma aliança vivida em fidelidade e misericórdia, não um rito que encubra a injustiça. Jesus retoma essa palavra para corrigir uma religiosidade que julga o próximo sem reconhecer a necessidade de misericórdia.",
    sources: "Os 6,1-6; Mt 9,13; 12,7; CIC 2100; 1430",
  ),
  BiblicalCommentary(
    bookId: "mic", chapter: 5, startVerse: 1, endVerse: 4,
    title: "Belém e o pastor que traz a paz",
    body: "Miqueias contrapõe a pequenez de Belém à esperança de um governante ligado à antiga promessa davídica. O texto oferece esperança a um povo ameaçado e descreve um pastor cuja força vem do Senhor e cujo governo alcança a paz. Mateus retoma Belém ao narrar o nascimento de Jesus, identificando nele o cumprimento messiânico da promessa.",
    sources: "Mq 5,1-4; Mt 2,5-6; CIC 437; 486",
  ),
  BiblicalCommentary(
    bookId: "zec", chapter: 12, startVerse: 10, endVerse: 14,
    title: "Olhar para aquele que foi traspassado",
    body: "O oráculo descreve um tempo de luto e súplica, no qual o povo olha para aquele que foi traspassado. O texto não deve ser retirado de seu contexto profético e comunitário; o Evangelho de João o retoma ao narrar o lado aberto de Jesus na cruz. A leitura cristã contempla nesse sinal o amor levado até o fim e a fonte da qual nasce a conversão.",
    sources: "Zc 12,10-14; Jo 19,34-37; Ap 1,7; CIC 598; 601",
  ),
  BiblicalCommentary(
    bookId: "mal", chapter: 3, startVerse: 19, endVerse: 24,
    title: "O Dia do Senhor e o mensageiro que prepara o caminho",
    body: "O profeta encerra sua mensagem com a imagem do Dia do Senhor e com a promessa de um mensageiro semelhante a Elias. O texto chama à fidelidade e à reconciliação entre gerações, não à especulação sobre datas do fim. Os Evangelhos reconhecem em João Batista a missão de preparar o povo para a chegada do Senhor.",
    sources: "Ml 3,19-24; Lc 1,16-17; Mt 11,13-14; CIC 523; 719",
  ),
  BiblicalCommentary(
    bookId: "1ch", chapter: 17, startVerse: 7, endVerse: 14,
    title: "A promessa à casa de Davi",
    body: "Crônicas retoma a promessa feita a Davi e a insere na memória espiritual de Israel após o exílio. A esperança não depende da força pessoal do rei: Deus promete sustentar a casa e manter sua aliança. A leitura cristã reconhece a preparação para o Messias, o Filho de Davi, cuja realeza não se limita a uma dinastia política.",
    sources: "1Cr 17,7-14; 2Sm 7,8-16; Lc 1,32-33; CIC 439; 706",
  ),
  BiblicalCommentary(
    bookId: "est", chapter: 4, startVerse: 12, endVerse: 17,
    title: "Ester assume o risco pelo seu povo",
    body: "Mardoqueu recorda a Ester que sua posição envolve responsabilidade, e ela decide interceder mesmo diante do perigo. O jejum coletivo prepara sua ação e expressa que a coragem não nasce de autossuficiência. Na forma hebraica do livro, o nome de Deus não é pronunciado explicitamente; a tradição católica também preserva acréscimos gregos com orações expressas, que tornam visível a dimensão religiosa da narrativa.",
    sources: "Est 4,12-17; Est 14,1-19 (acréscimo grego); CIC 303-305; 2635",
  ),
  BiblicalCommentary(
    bookId: "oba", chapter: 1, startVerse: 15, endVerse: 21,
    title: "A justiça de Deus e a restauração de Sião",
    body: "Abdias denuncia a violência de Edom contra Judá e anuncia que a arrogância das nações não terá a última palavra. A linguagem do Dia do Senhor proclama responsabilidade histórica e esperança para um povo ferido. A leitura cristã amplia esse horizonte para a realeza de Deus, sem transformar a profecia em autorização para vingança humana.",
    sources: "Ab 1,15-21; Rm 12,17-21; CIC 2816-2821; 2302-2303",
  ),
  BiblicalCommentary(
    bookId: "nah", chapter: 1, startVerse: 2, endVerse: 8,
    title: "A justiça do Senhor é refúgio para os oprimidos",
    body: "Naum anuncia que a violência de Nínive não permanecerá impune. A linguagem forte do poema proclama que Deus não é indiferente à opressão, mas também o apresenta como refúgio para quem nele confia. O texto pede leitura atenta ao contexto de um povo ameaçado e não deve ser usado para justificar ódio ou revanche pessoal.",
    sources: "Na 1,2-8; Sl 9,8-13; CIC 211; 309-314; 2302-2303",
  ),
  BiblicalCommentary(
    bookId: "2co", chapter: 5, startVerse: 14, endVerse: 21,
    title: "A reconciliação recebida e confiada à Igreja",
    body: "Paulo afirma que o amor de Cristo, manifestado em sua morte por todos, muda a maneira de olhar a própria vida e as outras pessoas. A nova criação não é apenas uma mudança de comportamento: nasce da comunhão com Cristo. Quem recebeu a reconciliação torna-se chamado a trabalhar por ela, sem se apresentar como autor da graça que anuncia.",
    sources: "2Cor 5,14-21; Rm 5,10-11; CIC 605; 981; 1993",
  ),
  BiblicalCommentary(
    bookId: "gal", chapter: 5, startVerse: 13, endVerse: 26,
    title: "A liberdade que se torna serviço e fruto do Espírito",
    body: "A liberdade cristã não é licença para o egoísmo: Paulo a descreve como capacidade de servir uns aos outros pela caridade. O contraste entre obras da carne e fruto do Espírito mostra que a vida nova transforma desejos, relações e escolhas. A virtude não é conquista isolada; é cooperação com a graça e docilidade ao Espírito Santo.",
    sources: "Gl 5,13-26; Rm 8,1-14; CIC 1731-1733; 1830-1832",
  ),
  BiblicalCommentary(
    bookId: "1th", chapter: 4, startVerse: 13, endVerse: 18,
    title: "A esperança cristã diante da morte",
    body: "Paulo não pede que a comunidade ignore o luto, mas que não chore sem esperança. A razão da consolação é a Ressurreição de Jesus: os que morreram unidos a Cristo também pertencem à promessa de Deus. As imagens da vinda do Senhor exprimem a certeza do encontro definitivo; não devem ser convertidas em cálculos de calendário.",
    sources: "1Ts 4,13-18; 1Cor 15,20-23; CIC 988-1001; 1020",
  ),
  BiblicalCommentary(
    bookId: "2ti", chapter: 3, startVerse: 14, endVerse: 17,
    title: "A Escritura instrui para a salvação",
    body: "Timóteo é convidado a permanecer no ensinamento recebido e a reconhecer a função da Escritura na formação para a vida em Deus. O texto afirma sua inspiração e utilidade para ensinar, corrigir e educar na justiça. A Igreja lê esta passagem junto de Dei Verbum: a Bíblia é Palavra de Deus em linguagem humana e deve ser interpretada considerando intenção, gênero literário e unidade do conjunto.",
    sources: "2Tm 3,14-17; CIC 101-104; Dei Verbum 11-12; 24",
  ),
  BiblicalCommentary(
    bookId: "tit", chapter: 2, startVerse: 11, endVerse: 14,
    title: "A graça educa para uma vida nova",
    body: "A graça de Deus não apenas perdoa o passado: ela educa o cristão a renunciar ao mal e viver com justiça, piedade e sobriedade. A esperança da manifestação de Cristo dá direção ao presente e impede que a moral se transforme em simples esforço para merecer o amor divino. As boas obras são fruto da redenção e resposta agradecida à iniciativa de Deus.",
    sources: "Tt 2,11-14; Ef 2,8-10; CIC 1996-2001; 2010",
  ),
  BiblicalCommentary(
    bookId: "phm", chapter: 1, startVerse: 8, endVerse: 21,
    title: "Onésimo: acolher o irmão em Cristo",
    body: "Paulo não trata Onésimo como simples propriedade ou instrumento de interesse; pede que Filemon o acolha como irmão amado. A carta não apresenta um tratado completo sobre a transformação das estruturas sociais, mas introduz uma exigência decisiva: a comunhão em Cristo altera a maneira de reconhecer e tratar outra pessoa. A autoridade apostólica aparece como apelo à liberdade e à caridade, não como coerção.",
    sources: "Fm 1,8-21; Gl 3,28; CIC 1939-1942; 2414",
  ),


  BiblicalCommentary(
    bookId: "gen",
    chapter: 9,
    startVerse: 8,
    endVerse: 17,
    title: "A aliança com Noé e a preservação da criação",
    body: "Depois do dilúvio, Deus estabelece uma aliança não apenas com Noé e seus descendentes, mas com os seres vivos e com a própria terra. O arco nas nuvens funciona como sinal de uma promessa de fidelidade: a violência humana não anula a decisão divina de sustentar a criação. A passagem não apresenta a humanidade como proprietária absoluta do mundo, mas como parte de uma ordem recebida de Deus e chamada a respeitar a vida.",
    sources: "Gn 9,8-17; CIC 56-58; 71; 2415-2418"
  ),
  BiblicalCommentary(
    bookId: "exo",
    chapter: 19,
    startVerse: 3,
    endVerse: 8,
    title: "Israel é chamado a viver a aliança",
    body: "No Sinai, a libertação do Egito conduz a uma relação de aliança. Deus recorda o que fez e convida Israel a escutar sua voz e guardar a aliança. A expressão povo de propriedade, reino de sacerdotes e nação santa descreve uma vocação: o povo deve pertencer ao Senhor e testemunhar sua santidade entre as nações. A eleição não é privilégio para desprezar os outros, mas responsabilidade recebida gratuitamente.",
    sources: "Ex 19,3-8; Dt 7,6-8; CIC 62-64; 204-205"
  ),
  BiblicalCommentary(
    bookId: "deu",
    chapter: 18,
    startVerse: 15,
    endVerse: 22,
    title: "O profeta suscitado por Deus",
    body: "Moisés anuncia que Deus continuará conduzindo seu povo por meio de profetas, que deverão falar em seu nome e permanecer fiéis à aliança. Israel não deve procurar orientação em práticas de adivinhação, mas discernir se a palavra anunciada procede realmente do Senhor. A leitura cristã reconhece em Jesus o profeta definitivo prometido, aplicação feita no anúncio apostólico; isso não apaga o contexto original, no qual se ensina também a responsabilidade de avaliar os falsos profetas.",
    sources: "Dt 18,15-22; At 3,22-23; CIC 64; 522"
  ),
  BiblicalCommentary(
    bookId: "rut",
    chapter: 2,
    startVerse: 8,
    endVerse: 13,
    title: "A dignidade da estrangeira e a generosidade de Booz",
    body: "Booz protege Rute, uma mulher estrangeira e vulnerável, e permite que ela recolha espigas com segurança. Sua atitude dá rosto concreto às normas da Lei que reservavam parte da colheita aos pobres e aos estrangeiros. Rute, por sua vez, responde com humildade e fidelidade. A narrativa mostra que a justiça da aliança não se limita a palavras religiosas: ela aparece no modo como o trabalhador, o proprietário e a comunidade tratam quem está em situação frágil.",
    sources: "Rt 2,8-13; Lv 19,9-10; Dt 24,19-22; CIC 1939-1942"
  ),
  BiblicalCommentary(
    bookId: "1sa",
    chapter: 16,
    startVerse: 1,
    endVerse: 13,
    title: "Deus olha o coração e unge Davi",
    body: "Samuel aprende que a escolha de Deus não segue os critérios humanos de aparência, idade ou posição. Davi, o mais novo dos filhos de Jessé, é ungido para uma missão que não nasce de sua própria importância, mas da iniciativa divina. A passagem não transforma o episódio numa promessa de sucesso político para qualquer pessoa: ela revela a liberdade de Deus e convida a comunidade a não confundir prestígio exterior com fidelidade.",
    sources: "1Sm 16,1-13; 1Cor 1,26-29; Sl 78,70-72"
  ),
  BiblicalCommentary(
    bookId: "1ki",
    chapter: 19,
    startVerse: 9,
    endVerse: 18,
    title: "Elias encontra o Senhor no Horeb",
    body: "Elias chega ao Horeb exausto e desanimado. Deus não o abandona: escuta sua queixa, manifesta-se de modo inesperado e o envia novamente à missão. O relato não ensina que Deus só fala por meio de experiências silenciosas, mas mostra que sua presença não pode ser reduzida a fenômenos espetaculares. O profeta também descobre que não está sozinho: há um resto fiel que permanece no meio do povo.",
    sources: "1Rs 19,9-18; CIC 2583"
  ),
  BiblicalCommentary(
    bookId: "tob",
    chapter: 12,
    startVerse: 6,
    endVerse: 15,
    title: "A ação de graças e o ministério dos anjos",
    body: "Rafael convida Tobias e sua família a bendizer a Deus e revela que a oração e a esmola devem brotar de uma vida voltada para o Senhor. O anjo não recebe culto: sua missão é servir ao desígnio divino e conduzir os seres humanos à ação de graças. A passagem apresenta a providência de Deus agindo de modo discreto e recorda que a caridade não é moeda para comprar favores, mas expressão de uma fé viva.",
    sources: "Tb 12,6-15; CIC 328-336; 2447"
  ),
  BiblicalCommentary(
    bookId: "1ma",
    chapter: 4,
    startVerse: 36,
    endVerse: 59,
    title: "A dedicação do Templo e a memória da fidelidade",
    body: "Depois da profanação do santuário, Judas Macabeu e seus companheiros purificam o altar e restauram o culto. A celebração anual da dedicação preserva a memória da resistência religiosa e da alegria de voltar a adorar a Deus segundo a aliança. O Evangelho de João ainda menciona a festa da Dedicação, mostrando que essa memória fazia parte do ambiente religioso em que Jesus ensinou.",
    sources: "1Mc 4,36-59; Jo 10,22-23"
  ),
  BiblicalCommentary(
    bookId: "bar",
    chapter: 4,
    startVerse: 1,
    endVerse: 4,
    title: "A Sabedoria identificada com a Lei",
    body: "Baruc identifica a Sabedoria com o livro dos mandamentos de Deus. A passagem não reduz a sabedoria a uma coleção de regras: apresenta a Lei como caminho de vida, recebido de Deus para orientar o povo. A verdadeira sabedoria exige escuta e prática; não basta admirar a revelação ou possuir o texto sagrado. Na leitura cristã, a pedagogia da Lei prepara o povo para a plenitude que se manifesta em Cristo.",
    sources: "Br 4,1-4; Dt 4,5-8; Gl 3,23-25; CIC 1961-1964"
  ),
  BiblicalCommentary(
    bookId: "psa",
    chapter: 42,
    startVerse: 2,
    endVerse: 12,
    title: "A sede de Deus no meio da aflição",
    body: "O salmista expressa sua sede de Deus com a imagem da corça que procura água. A oração não esconde a tristeza nem finge que a esperança já está plenamente realizada: o fiel recorda a comunhão vivida, reconhece a dor presente e volta a interrogar a própria alma. O refrão convida a esperar em Deus mesmo quando os sentimentos ainda não acompanham a confiança. A oração bíblica acolhe a verdade da aflição sem entregar a última palavra ao desespero.",
    sources: "Sl 42,2-12; CIC 2560-2561; 2585-2589"
  ),
  BiblicalCommentary(
    bookId: "isa",
    chapter: 53,
    startVerse: 1,
    endVerse: 12,
    title: "O Servo sofredor e a entrega de Cristo",
    body: "O cântico descreve um servo desprezado que carrega as dores de muitos e permanece fiel em meio à violência. A identidade do servo no contexto de Isaías é objeto de estudo e não deve ser simplificada sem atenção ao livro. A tradição cristã, porém, lê esta passagem à luz da Paixão: os Evangelhos e os escritos apostólicos reconhecem em Jesus aquele que entrega a própria vida pela salvação. O sofrimento não é celebrado por si mesmo; o centro é a fidelidade e a entrega redentora do Servo.",
    sources: "Is 52,13–53,12; Mt 8,17; At 8,32-35; 1Pe 2,22-25; CIC 601; 608; 713"
  ),
  BiblicalCommentary(
    bookId: "mic",
    chapter: 7,
    startVerse: 18,
    endVerse: 20,
    title: "O Deus que perdoa e permanece fiel",
    body: "Miqueias encerra sua mensagem contemplando um Deus cuja misericórdia é maior que o pecado do povo. O perdão não declara o mal irrelevante nem elimina a responsabilidade pela conversão; manifesta a fidelidade de Deus à aliança e abre um futuro para quem retorna ao Senhor. A imagem de lançar os pecados nas profundezas do mar proclama que a culpa não precisa definir para sempre a história de quem recebe a misericórdia.",
    sources: "Mq 7,18-20; Ex 34,6-7; CIC 210-211; 1846-1848"
  ),
  BiblicalCommentary(
    bookId: "mat",
    chapter: 6,
    startVerse: 25,
    endVerse: 34,
    title: "A providência e a liberdade diante da ansiedade",
    body: "Jesus ensina os discípulos a confiar no cuidado do Pai, usando as aves e os lírios como sinais da providência. Ele não condena o trabalho, o planejamento ou a responsabilidade pela família; combate a preocupação que transforma os bens e o futuro em senhores da vida. Buscar primeiro o Reino significa ordenar as escolhas à justiça de Deus e trabalhar sem fazer da segurança material o fundamento último da existência.",
    sources: "Mt 6,25-34; Lc 12,22-31; CIC 302-314; 305"
  ),
  BiblicalCommentary(
    bookId: "mrk",
    chapter: 12,
    startVerse: 28,
    endVerse: 34,
    title: "O amor a Deus e ao próximo como centro da Lei",
    body: "Jesus une o mandamento do amor a Deus, retirado do Shemá de Israel, ao amor ao próximo. Não são dois caminhos concorrentes: a entrega a Deus precisa tornar-se caridade concreta, e a caridade encontra sua fonte na relação com Ele. O escriba percebe que esse amor vale mais do que sacrifícios isolados, e Jesus reconhece que ele está perto do Reino. A passagem não despreza o culto, mas exige que ele seja expressão de uma vida unificada pelo amor.",
    sources: "Mc 12,28-34; Dt 6,4-5; Lv 19,18; CIC 2055; 1822-1829"
  ),
  BiblicalCommentary(
    bookId: "luk",
    chapter: 18,
    startVerse: 9,
    endVerse: 14,
    title: "O fariseu e o publicano: a oração humilde",
    body: "Na parábola, o fariseu transforma a oração numa comparação que o coloca acima dos outros; o publicano reconhece sua necessidade de misericórdia. Jesus não condena a prática da Lei nem a gratidão, mas a autossuficiência que usa a religião para desprezar o próximo. O publicano volta para casa justificado porque se apresenta diante de Deus sem reivindicar méritos. A humildade não compra a graça: dispõe o coração para recebê-la.",
    sources: "Lc 18,9-14; CIC 2559; 2613"
  ),
  BiblicalCommentary(
    bookId: "jhn",
    chapter: 14,
    startVerse: 1,
    endVerse: 11,
    title: "Cristo, o caminho para o Pai",
    body: "Jesus dirige palavras de confiança aos discípulos diante da proximidade de sua paixão. A promessa de preparar lugar não deve ser reduzida a uma descrição física do céu: anuncia a comunhão definitiva com Deus. Quando afirma ser o caminho, a verdade e a vida, Jesus não oferece apenas um ensinamento entre outros; revela que o acesso ao Pai acontece nele. Conhecer o Filho é entrar na relação com o Pai que ele veio manifestar.",
    sources: "Jo 14,1-11; Jo 1,18; CIC 459; 1698"
  ),
  BiblicalCommentary(
    bookId: "act",
    chapter: 10,
    startVerse: 34,
    endVerse: 48,
    title: "Cornélio e a abertura do Evangelho aos povos",
    body: "Ao entrar na casa de Cornélio, Pedro reconhece que Deus não faz acepção de pessoas e que o Evangelho é destinado a todos os povos. O dom do Espírito confirma a iniciativa divina antes mesmo de os presentes serem batizados com água. A Igreja compreende que a entrada dos gentios não exige que eles primeiro se tornem judeus; todos são chamados a acolher Cristo e a integrar-se no único povo reunido por Deus.",
    sources: "At 10,34-48; At 15,7-11; CIC 761-762; 1226"
  ),
  BiblicalCommentary(
    bookId: "rom",
    chapter: 6,
    startVerse: 3,
    endVerse: 11,
    title: "Batizados na morte e na vida de Cristo",
    body: "Paulo apresenta o Batismo como participação real no mistério pascal: o cristão é unido à morte de Cristo para viver uma vida nova com Ele. A imagem de morrer para o pecado não significa que a pessoa batizada se torne incapaz de pecar; significa que o pecado já não deve exercer o domínio que tinha antes. A graça inaugura uma existência nova, que precisa ser vivida diariamente em comunhão com o Ressuscitado.",
    sources: "Rm 6,3-11; Cl 2,12; CIC 537; 1227; 1262-1266"
  ),
  BiblicalCommentary(
    bookId: "1co",
    chapter: 15,
    startVerse: 12,
    endVerse: 28,
    title: "A Ressurreição de Cristo e a esperança dos mortos",
    body: "Paulo afirma que a fé cristã perde seu fundamento se os mortos não ressuscitam, pois a Ressurreição de Jesus é o início da vitória definitiva sobre a morte. Cristo é chamado primícias: sua vida ressuscitada inaugura aquilo que Deus realizará também nos que lhe pertencem. A esperança não se limita à sobrevivência de uma ideia ou de uma memória; inclui a redenção da pessoa inteira e a renovação da criação sob o senhorio de Cristo.",
    sources: "1Cor 15,12-28; CIC 638-655; 988-1004"
  ),
  BiblicalCommentary(
    bookId: "2co",
    chapter: 8,
    startVerse: 1,
    endVerse: 15,
    title: "A generosidade que nasce da comunhão",
    body: "Paulo apresenta a generosidade das comunidades da Macedônia e recorda a entrega de Cristo como fundamento da partilha. A contribuição não deve nascer de coerção nem servir para exibir superioridade espiritual: é resposta livre à graça e busca de uma justa atenção às necessidades. A igualdade evocada pelo apóstolo não é imposição abstrata, mas solidariedade concreta, na qual a abundância de uns pode socorrer a necessidade de outros.",
    sources: "2Cor 8,1-15; Ex 16,18; CIC 1939-1942; 2447"
  ),
  BiblicalCommentary(
    bookId: "eph",
    chapter: 5,
    startVerse: 21,
    endVerse: 33,
    title: "O matrimônio à luz da entrega de Cristo",
    body: "A passagem começa com o chamado à submissão recíproca no temor de Cristo e apresenta o matrimônio como sinal da união entre Cristo e a Igreja. A comparação não legitima domínio, violência ou superioridade de um cônjuge: o critério dado aos maridos é o amor de Cristo, que se entrega para servir e santificar. A leitura cristã do texto precisa manter unido o contexto antigo, a dignidade igual dos esposos e a novidade do amor sacrificial anunciado pelo Evangelho.",
    sources: "Ef 5,21-33; CIC 1602; 1616-1617; 1642"
  ),
  BiblicalCommentary(
    bookId: "heb",
    chapter: 11,
    startVerse: 1,
    endVerse: 16,
    title: "A fé como confiança na promessa",
    body: "A carta recorda Abel, Noé, Abraão e Sara como testemunhas de uma fé que orienta a vida para a promessa de Deus. Eles não controlam o futuro nem recebem tudo o que esperavam durante a peregrinação terrena; caminham sustentados pela fidelidade daquele que chamou. A fé bíblica não é simples otimismo nem abandono da razão: é adesão a Deus, que dá fundamento à esperança e conduz o povo para a pátria definitiva.",
    sources: "Hb 11,1-16; Gn 12; 15; 22; CIC 146-149; 1814-1816"
  ),
  BiblicalCommentary(
    bookId: "jas",
    chapter: 1,
    startVerse: 2,
    endVerse: 18,
    title: "A provação, a sabedoria e o dom de Deus",
    body: "Tiago convida os cristãos a perseverar nas provações, porque a fé amadurecida produz constância. Isso não significa chamar o mal de bem ou afirmar que Deus seduz alguém ao pecado: o próprio texto distingue a provação da tentação que nasce do desejo desordenado. Quem precisa de sabedoria deve pedi-la a Deus, fonte de todo dom bom, sem atribuir a Ele a origem do mal.",
    sources: "Tg 1,2-18; CIC 2847"
  ),
  BiblicalCommentary(
    bookId: "1pe",
    chapter: 3,
    startVerse: 8,
    endVerse: 17,
    title: "Dar razão da esperança com mansidão",
    body: "Pedro pede que a comunidade não responda ao mal com vingança, mas procure a paz e conserve uma consciência reta. O cristão deve estar preparado para explicar a esperança que o sustenta, porém com mansidão e respeito. O testemunho não é licença para humilhar quem pensa diferente: a verdade do Evangelho deve aparecer também no modo como é anunciada, especialmente em situações de sofrimento.",
    sources: "1Pe 3,8-17; CIC 2471-2474; 1822-1829"
  ),
  BiblicalCommentary(
    bookId: "php",
    chapter: 4,
    startVerse: 4,
    endVerse: 9,
    title: "A oração, a gratidão e a paz de Deus",
    body: "Paulo convida a comunidade à alegria no Senhor e a apresentar suas necessidades a Deus com oração e ação de graças. A paz prometida não significa ausência automática de sofrimento nem substitui o cuidado necessário diante das dificuldades; é a guarda interior que nasce da confiança em Deus. O apóstolo une oração e vida moral ao recomendar que os fiéis alimentem a mente com o que é verdadeiro, justo e digno de louvor.",
    sources: "Fl 4,4-9; CIC 2637-2638; 2644"
  ),
  BiblicalCommentary(
    bookId: "rev",
    chapter: 5,
    startVerse: 1,
    endVerse: 14,
    title: "O Cordeiro imolado é digno de abrir o livro",
    body: "A visão apresenta o Cordeiro que foi imolado como aquele que pode abrir o livro e conduzir a história ao seu cumprimento. O poder de Cristo não se manifesta pela violência, mas pela entrega de sua vida. Os cânticos celestes descrevem a adoração da criação e dos redimidos; suas imagens pertencem à linguagem simbólica do Apocalipse e convidam a Igreja a reconhecer que sua liturgia participa da adoração do céu.",
    sources: "Ap 5,1-14; CIC 1137-1139; 2642"
  ),


  // Expansão v1.8.0: 30 novas perícopes em diversos livros do cânone.
  BiblicalCommentary(
    bookId: "gen",
    chapter: 18,
    startVerse: 16,
    endVerse: 33,
    title: "Abraão intercede pela cidade",
    body: "Abraão não trata a justiça de Deus como força arbitrária: pergunta se o justo será confundido com o culpado e suplica pelos habitantes da cidade. A narrativa ensina a oração de intercessão, que apresenta a Deus as necessidades de outras pessoas sem abandonar a confiança em sua justiça. A misericórdia não elimina o juízo; revela que Deus não deseja a perdição do pecador.",
    sources: "Gn 18,16-33; CIC 2570; 2634-2636",
  ),
  BiblicalCommentary(
    bookId: "exo",
    chapter: 33,
    startVerse: 12,
    endVerse: 23,
    title: "Moisés pede conhecer os caminhos do Senhor",
    body: "Depois da infidelidade do povo, Moisés não pede apenas uma solução imediata: deseja conhecer os caminhos de Deus e permanecer acompanhado por sua presença. A amizade com o Senhor cresce na oração perseverante, na escuta e na confiança. A glória divina não pode ser possuída nem reduzida a uma imagem; Deus se dá a conhecer livremente e conduz seu povo com misericórdia.",
    sources: "Ex 33,12-23; CIC 203-209; 2575-2577",
  ),
  BiblicalCommentary(
    bookId: "deu",
    chapter: 10,
    startVerse: 12,
    endVerse: 22,
    title: "Amar a Deus e acolher o estrangeiro",
    body: "O temor do Senhor, o amor e a observância dos mandamentos aparecem unidos. A aliança não produz uma religião fechada em si mesma: o próprio Deus ama o estrangeiro e ordena que Israel faça o mesmo. A memória de ter sido estrangeiro no Egito torna-se fundamento de uma ética concreta de acolhida, justiça e gratidão.",
    sources: "Dt 10,12-22; CIC 2052-2055; 1931; 2443-2449",
  ),
  BiblicalCommentary(
    bookId: "job",
    chapter: 38,
    startVerse: 1,
    endVerse: 18,
    title: "O Criador e os limites do olhar humano",
    body: "A resposta de Deus a Jó não oferece uma fórmula simples para explicar cada sofrimento. Ela amplia o horizonte do homem, mostrando a grandeza e a ordem da criação, diante das quais a inteligência humana permanece limitada. A fé não chama o mal de bem nem proíbe o lamento; convida a reconhecer que a providência ultrapassa o que conseguimos compreender em uma situação particular.",
    sources: "Jó 38,1-18; CIC 295-301; 309-314",
  ),
  BiblicalCommentary(
    bookId: "psa",
    chapter: 27,
    startVerse: 1,
    endVerse: 14,
    title: "Esperar no Senhor em meio ao medo",
    body: "O salmista não afirma que a vida do fiel estará livre de ameaças. Ele confessa que Deus é luz, salvação e abrigo mesmo quando surgem adversários e angústias. A oração passa da confiança ao pedido e termina numa exortação à perseverança: esperar no Senhor é permanecer voltado para Ele enquanto a resposta ainda não chegou.",
    sources: "Sl 27,1-14; CIC 2579; 2628",
  ),
  BiblicalCommentary(
    bookId: "pro",
    chapter: 4,
    startVerse: 20,
    endVerse: 27,
    title: "Guardar o coração e vigiar o caminho",
    body: "A sabedoria bíblica não fica restrita ao pensamento: alcança o coração, a palavra, o olhar e os passos. Guardar o coração significa vigiar aquilo que orienta os desejos e as decisões. O texto convida a uma coerência cotidiana, na qual a prudência examina o caminho e evita que a pessoa se afaste daquilo que reconheceu como bom.",
    sources: "Pr 4,20-27; CIC 1803-1809; 1806",
  ),
  BiblicalCommentary(
    bookId: "sir",
    chapter: 15,
    startVerse: 14,
    endVerse: 20,
    title: "Liberdade e responsabilidade diante do bem",
    body: "O autor sagrado afirma a dignidade da liberdade humana: a pessoa pode escolher e responde moralmente por seus atos. Isso não significa que todas as escolhas sejam igualmente boas, mas que a fidelidade não é automática nem forçada. A graça de Deus ilumina e fortalece a liberdade, enquanto a sabedoria ensina a escolher a vida.",
    sources: "Eclo 15,14-20; CIC 1730-1742",
  ),
  BiblicalCommentary(
    bookId: "wis",
    chapter: 11,
    startVerse: 21,
    endVerse: 26,
    title: "A misericórdia que sustenta a criação",
    body: "O texto contempla a criação como obra de Deus, que não despreza aquilo que fez. A paciência divina oferece ao pecador tempo para a conversão: o Senhor corrige sem deixar de amar e sustenta a existência de todas as criaturas. A misericórdia não é indiferença diante do mal; é a ação paciente que chama a criatura de volta à vida.",
    sources: "Sb 11,21-26; CIC 295; 299; 311-314",
  ),
  BiblicalCommentary(
    bookId: "tob",
    chapter: 8,
    startVerse: 4,
    endVerse: 9,
    title: "A oração dos esposos",
    body: "Tobias e Sara começam a vida conjugal recorrendo juntos à oração. Eles reconhecem que o matrimônio não deve ser reduzido ao desejo ou ao interesse: é vocação vivida diante de Deus, com fidelidade e responsabilidade. A passagem apresenta a oração comum como fundamento para que o amor dos esposos amadureça em aliança, entrega e abertura à vida.",
    sources: "Tb 8,4-9; CIC 1601; 1611; 1622; 2360-2365",
  ),
  BiblicalCommentary(
    bookId: "2ma",
    chapter: 7,
    startVerse: 1,
    endVerse: 42,
    title: "A esperança na ressurreição dos mortos",
    body: "O testemunho dos irmãos perseguidos revela uma esperança que não depende da preservação imediata da vida terrena. A fidelidade a Deus permanece mesmo diante da violência, porque a morte não tem a palavra definitiva. A passagem pertence à preparação bíblica da fé na ressurreição, que alcança sua plena revelação na Ressurreição de Jesus Cristo.",
    sources: "2Mc 7,1-42; CIC 988-1001; 1030",
  ),
  BiblicalCommentary(
    bookId: "isa",
    chapter: 6,
    startVerse: 1,
    endVerse: 8,
    title: "Santo, Santo, Santo: a vocação do profeta",
    body: "Isaías contempla a santidade de Deus, reconhece a própria condição limitada e recebe purificação antes de ser enviado. A iniciativa da missão pertence ao Senhor: o profeta não se apresenta como dono da palavra, mas como alguém que foi chamado e preparado. A resposta final expressa disponibilidade para servir, mesmo sem conhecer antecipadamente todas as dificuldades do caminho.",
    sources: "Is 6,1-8; CIC 1137-1139; 2584",
  ),
  BiblicalCommentary(
    bookId: "jer",
    chapter: 20,
    startVerse: 7,
    endVerse: 13,
    title: "A Palavra que arde no coração",
    body: "Jeremias expressa com franqueza o peso de sua missão. A perseguição e o escárnio ferem o profeta, mas a Palavra recebida não se torna indiferente: permanece nele como fogo que não consegue apagar. A passagem mostra que a oração bíblica comporta lamento, conflito e confiança, sem transformar a dor em desespero nem esconder a realidade.",
    sources: "Jr 20,7-13; CIC 2584",
  ),
  BiblicalCommentary(
    bookId: "eze",
    chapter: 34,
    startVerse: 1,
    endVerse: 16,
    title: "O próprio Deus será o pastor",
    body: "O profeta denuncia os pastores que se servem do rebanho em vez de cuidar dele. Em contraste, Deus promete procurar a ovelha perdida, fortalecer a fraca e conduzir o povo com justiça. A imagem prepara a compreensão de Cristo, Bom Pastor, e recorda que toda autoridade pastoral na Igreja deve ser serviço recebido e exercido em favor do povo de Deus.",
    sources: "Ez 34,1-16; CIC 754; 1551",
  ),
  BiblicalCommentary(
    bookId: "dan",
    chapter: 3,
    startVerse: 24,
    endVerse: 90,
    title: "Louvor no meio da fornalha",
    body: "Os jovens permanecem fiéis mesmo quando a obediência a Deus parece colocá-los em perigo. No interior da provação, sua oração transforma-se em louvor: toda a criação é convocada a bendizer o Senhor. A passagem ensina que a adoração não depende de circunstâncias favoráveis e que a fidelidade pode testemunhar a liberdade diante do poder injusto.",
    sources: "Dn 3,24-90; CIC 2639-2643",
  ),
  BiblicalCommentary(
    bookId: "jon",
    chapter: 3,
    startVerse: 1,
    endVerse: 10,
    title: "Nínive escuta o chamado à conversão",
    body: "A cidade responde à advertência de Jonas com jejum, humildade e mudança de conduta. O sinal decisivo da conversão não é apenas o gesto exterior, mas o abandono da violência e do mau caminho. A narrativa revela um Deus disposto a perdoar e mostra que sua misericórdia ultrapassa as fronteiras do povo que recebeu primeiro a mensagem.",
    sources: "Jn 3,1-10; CIC 545; 1430-1433",
  ),
  BiblicalCommentary(
    bookId: "mic",
    chapter: 4,
    startVerse: 1,
    endVerse: 5,
    title: "A paz que nasce da Palavra do Senhor",
    body: "A visão de Miqueias descreve povos que sobem para aprender os caminhos de Deus e deixam de preparar instrumentos de guerra. A paz bíblica não é apenas ausência de conflito: nasce da justiça, da reconciliação e de uma vida ordenada pela verdade. A promessa aponta para o Reino de Deus, no qual as nações são chamadas à comunhão.",
    sources: "Mq 4,1-5; CIC 2304-2305",
  ),
  BiblicalCommentary(
    bookId: "zec",
    chapter: 4,
    startVerse: 1,
    endVerse: 10,
    title: "Não pela força, mas pelo Espírito",
    body: "A visão do candelabro encoraja o povo diante da reconstrução e de tarefas que parecem maiores do que suas forças. A obra de Deus não depende somente da capacidade humana ou do poder político: exige docilidade ao Espírito e fidelidade perseverante. O texto não dispensa o trabalho; purifica a pretensão de realizá-lo como se tudo dependesse apenas dos próprios recursos.",
    sources: "Zc 4,1-10; CIC 688; 741",
  ),
  BiblicalCommentary(
    bookId: "mal",
    chapter: 1,
    startVerse: 6,
    endVerse: 14,
    title: "A oferta pura e a adoração verdadeira",
    body: "Malaquias denuncia um culto oferecido sem reverência e sem a integridade devida a Deus. A crítica profética não despreza os sinais litúrgicos: exige que a oferta corresponda a um coração que reconhece a grandeza do Senhor. A tradição cristã lê a promessa de uma oferta pura entre as nações também à luz da Eucaristia, sacrifício de Cristo confiado à Igreja.",
    sources: "Ml 1,6-14; CIC 1330; 1367",
  ),
  BiblicalCommentary(
    bookId: "act",
    chapter: 9,
    startVerse: 1,
    endVerse: 19,
    title: "Saulo é alcançado por Cristo",
    body: "A conversão de Saulo começa por uma iniciativa de Cristo ressuscitado, que o interpela e o conduz a uma nova relação com a Igreja que ele perseguia. Ananias participa desse chamado ao acolhê-lo como irmão. A graça não apaga a história, mas transforma a direção da vida e incorpora o convertido à missão apostólica.",
    sources: "At 9,1-19; CIC 442; 1987",
  ),
  BiblicalCommentary(
    bookId: "rom",
    chapter: 12,
    startVerse: 1,
    endVerse: 21,
    title: "A vida inteira como culto espiritual",
    body: "Paulo apresenta a existência cristã como resposta concreta à misericórdia de Deus. O culto não se limita a um momento separado da vida: envolve o corpo, a inteligência, os dons e as relações. A renovação da mente permite discernir o bem e vencer o mal com o bem, sem reproduzir a lógica de vingança do mundo.",
    sources: "Rm 12,1-21; CIC 901; 2044; 1966",
  ),
  BiblicalCommentary(
    bookId: "1co",
    chapter: 12,
    startVerse: 12,
    endVerse: 27,
    title: "Muitos membros, um só Corpo",
    body: "A diversidade dos membros não ameaça a unidade da Igreja; é justamente o que torna possível a vida de um corpo. Nenhum membro pode declarar-se dispensável, nem imaginar que basta a si mesmo. O Batismo incorpora os fiéis a Cristo e cria uma comunhão na qual dons e responsabilidades são colocados a serviço de todos.",
    sources: "1Cor 12,12-27; CIC 790-791; 806",
  ),
  BiblicalCommentary(
    bookId: "2co",
    chapter: 12,
    startVerse: 7,
    endVerse: 10,
    title: "A graça de Cristo basta na fraqueza",
    body: "Paulo não apresenta a fraqueza como algo desejável em si, nem nega o sofrimento que procura superar. Ele descobre que a graça de Cristo pode sustentá-lo quando seus recursos se mostram insuficientes. A força cristã não é autossuficiência: é confiança naquele que age na fragilidade humana e não abandona quem sofre.",
    sources: "2Cor 12,7-10; CIC 268; 1508; 2015",
  ),
  BiblicalCommentary(
    bookId: "gal",
    chapter: 3,
    startVerse: 23,
    endVerse: 29,
    title: "Revestidos de Cristo pelo Batismo",
    body: "Paulo anuncia que, em Cristo, as antigas divisões não determinam mais a dignidade dos batizados. A unidade não apaga diferenças pessoais ou culturais, mas impede que elas sejam usadas para negar a pertença comum ao Senhor. Pelo Batismo, os cristãos recebem uma vida nova e tornam-se herdeiros da promessa feita a Abraão.",
    sources: "Gl 3,23-29; CIC 782; 1265-1270",
  ),
  BiblicalCommentary(
    bookId: "eph",
    chapter: 4,
    startVerse: 1,
    endVerse: 16,
    title: "Unidade da Igreja e diversidade dos dons",
    body: "A unidade cristã é dom recebido e tarefa a cultivar com humildade, mansidão, paciência e caridade. Cristo concede ministérios e dons para edificar o Corpo, não para criar prestígio individual. A maturidade eclesial aparece quando os membros crescem juntos na verdade e no amor, sem confundir comunhão com uniformidade.",
    sources: "Ef 4,1-16; CIC 814; 2003",
  ),
  BiblicalCommentary(
    bookId: "php",
    chapter: 3,
    startVerse: 7,
    endVerse: 16,
    title: "Conhecer Cristo e prosseguir para a meta",
    body: "Paulo relativiza os títulos de que antes se orgulhava porque encontrou em Cristo um bem maior. Conhecer o Senhor não é acumular uma ideia religiosa, mas participar de sua vida, inclusive do caminho pascal de morte e ressurreição. A perfeição cristã não é presumida como conquista concluída: é uma caminhada perseverante, sustentada pela graça.",
    sources: "Fl 3,7-16; CIC 1694; 2015",
  ),
  BiblicalCommentary(
    bookId: "col",
    chapter: 3,
    startVerse: 1,
    endVerse: 17,
    title: "Revestir-se do homem novo",
    body: "A vida ressuscitada com Cristo transforma a maneira de pensar, falar e agir. Paulo não propõe fuga das responsabilidades terrenas, mas uma nova orientação para elas: abandonar a mentira, a ira destrutiva e a maldade, revestindo-se de compaixão, perdão e caridade. A paz de Cristo deve governar as relações e a Palavra deve habitar a comunidade.",
    sources: "Cl 3,1-17; CIC 1691-1698; 1822",
  ),
  BiblicalCommentary(
    bookId: "heb",
    chapter: 12,
    startVerse: 1,
    endVerse: 13,
    title: "Perseverar na corrida da fé",
    body: "A imagem da corrida convida a deixar tudo o que impede o seguimento de Cristo e a manter os olhos fixos nele. A disciplina descrita pelo autor não significa que toda dor seja punição individual; ela apresenta a perseverança como parte da formação dos filhos de Deus. O discípulo aprende a caminhar com esperança, sem transformar o sofrimento em finalidade.",
    sources: "Hb 12,1-13; CIC 618; 2015",
  ),
  BiblicalCommentary(
    bookId: "jas",
    chapter: 5,
    startVerse: 7,
    endVerse: 20,
    title: "Paciência, oração e cuidado fraterno",
    body: "Tiago une a espera paciente à oração em todas as circunstâncias: alegria, sofrimento, enfermidade e necessidade de reconciliação. A fé não isola o cristão, mas o insere numa comunidade que acompanha, intercede e procura reconduzir quem se afastou. A perseverança é sustentada pela esperança no Senhor e se expressa em caridade concreta.",
    sources: "Tg 5,7-20; CIC 1434; 2634-2636",
  ),
  BiblicalCommentary(
    bookId: "1pe",
    chapter: 5,
    startVerse: 6,
    endVerse: 11,
    title: "Humildade e vigilância na provação",
    body: "A humildade cristã consiste em confiar a própria vida a Deus sem abandonar a responsabilidade de vigiar. A imagem do adversário recorda que a vida espiritual envolve combate, mas o medo não deve governar o discípulo: a resistência acontece na fé e na comunhão com os irmãos. O Deus que chama à glória em Cristo também fortalece e restaura.",
    sources: "1Pd 5,6-11; CIC 2725; 2849",
  ),
  BiblicalCommentary(
    bookId: "rev",
    chapter: 12,
    startVerse: 1,
    endVerse: 17,
    title: "A mulher e o dragão: a vitória de Deus",
    body: "A visão apresenta o conflito entre o projeto de Deus e as forças que procuram destruir a vida e a fidelidade. A mulher possui uma dimensão ligada ao povo de Deus e à Igreja; a tradição também reconhece nela uma figura mariana, sem reduzir todo o símbolo a uma única interpretação. O centro da esperança é a vitória de Cristo, pela qual a comunidade permanece fiel mesmo em meio à perseguição.",
    sources: "Ap 12,1-17; CIC 411; 972; Lumen Gentium 63-65",
  ),

  // Expansão v1.10.0 — novas perícopes do Antigo Testamento.
  BiblicalCommentary(bookId: "gen", chapter: 24, startVerse: 1, endVerse: 27,
    title: "A providência de Deus e o encontro de Rebeca",
    body: "A narrativa acompanha uma busca conduzida pela oração, pela prudência e pela hospitalidade. O servo não trata a providência como desculpa para deixar de agir: parte, observa os sinais, pede discernimento e reconhece a generosidade de Rebeca. A passagem ensina a unir confiança em Deus, responsabilidade nas escolhas e atenção concreta ao próximo.",
    sources: "Gn 24,1-27; CIC 302-308; 2566-2567"),
  BiblicalCommentary(bookId: "exo", chapter: 16, startVerse: 1, endVerse: 15,
    title: "O maná e a confiança de cada dia",
    body: "No deserto, Israel aprende que a vida depende de um dom recebido diariamente. A tentativa de acumular por medo contrasta com a confiança na palavra do Senhor. O maná também prepara a linguagem bíblica do pão descido do céu: a memória cristã reconhece nessa provisão uma figura que alcança plenitude em Cristo, alimento para a vida eterna.",
    sources: "Ex 16,1-15; CIC 1094; 1333"),
  BiblicalCommentary(bookId: "num", chapter: 14, startVerse: 1, endVerse: 10,
    title: "O medo que esquece as promessas",
    body: "Diante das dificuldades, o povo interpreta o futuro apenas pela ameaça e deseja voltar à antiga escravidão. Josué e Caleb recordam que a confiança não nasce da negação dos obstáculos, mas da fidelidade de Deus. A passagem convida a não transformar o medo em critério absoluto e a perseverar na fé mesmo quando o caminho parece humanamente desproporcional.",
    sources: "Nm 14,1-10; CIC 1816; 2570-2572"),
  BiblicalCommentary(bookId: "deu", chapter: 4, startVerse: 1, endVerse: 8,
    title: "A sabedoria de um povo que escuta",
    body: "Moisés apresenta a fidelidade à aliança como caminho de vida e como testemunho diante das nações. A Lei não é um privilégio para exibir superioridade, mas uma sabedoria recebida para ordenar a existência segundo a justiça de Deus. A proximidade do Senhor e a retidão de seus mandamentos deveriam tornar Israel sinal de uma sabedoria que conduz à vida.",
    sources: "Dt 4,1-8; CIC 1961-1964; 2056"),
  BiblicalCommentary(bookId: "1sa", chapter: 17, startVerse: 32, endVerse: 50,
    title: "Davi enfrenta Golias confiando no Senhor",
    body: "Davi não interpreta a batalha como demonstração de força pessoal. Sua confiança está no Deus que libertou Israel e permanece fiel à aliança. O relato não promete que todo fiel vencerá imediatamente qualquer adversidade; mostra que a coragem bíblica nasce da confiança no Senhor e rejeita a arrogância de quem atribui a vitória apenas aos próprios recursos.",
    sources: "1Sm 17,32-50; CIC 2579; 2586"),
  BiblicalCommentary(bookId: "1ki", chapter: 3, startVerse: 5, endVerse: 14,
    title: "Salomão pede um coração que saiba escutar",
    body: "Convidado a pedir o que deseja, Salomão não escolhe riqueza ou poder, mas discernimento para governar com justiça. A sabedoria bíblica não é mero acúmulo de informação: é capacidade de escutar, julgar retamente e servir ao povo confiado por Deus. A oração ensina a ordenar os pedidos pelo bem recebido como missão.",
    sources: "1Rs 3,5-14; CIC 1831; 2579"),
  BiblicalCommentary(bookId: "psa", chapter: 46, startVerse: 1, endVerse: 12,
    title: "Deus é refúgio em meio à instabilidade",
    body: "O salmo proclama que a segurança última de Israel não depende da estabilidade das cidades, das montanhas ou dos poderes humanos. Mesmo quando a criação parece desmoronar, Deus permanece presente no meio de seu povo. A oração não ignora o perigo: converte o medo em confiança e convida a reconhecer a soberania do Senhor sobre a história.",
    sources: "Sl 46,1-12; CIC 2627; 2639-2643"),
  BiblicalCommentary(bookId: "pro", chapter: 9, startVerse: 1, endVerse: 6,
    title: "A Sabedoria prepara a mesa",
    body: "A Sabedoria é apresentada como anfitriã que prepara a casa e chama os simples a abandonar a insensatez para viver. O convite exige uma decisão: acolher a instrução e caminhar no entendimento. Na leitura cristã, a imagem da mesa da Sabedoria pode ser contemplada em relação ao convite de Cristo à comunhão, sem apagar o sentido próprio do poema sapiencial.",
    sources: "Pr 9,1-6; Jo 6,35; CIC 546; 1094"),
  BiblicalCommentary(bookId: "isa", chapter: 40, startVerse: 1, endVerse: 11,
    title: "Consolai o meu povo",
    body: "A palavra profética anuncia que o tempo da consolação chegou por iniciativa de Deus. A grandeza do Senhor não o torna distante: ele vem como pastor, reúne os cordeiros e conduz com cuidado os que estão frágeis. O anúncio prepara a missão de João Batista e ajuda a Igreja a reconhecer em Cristo a visita de Deus que salva e reúne seu povo.",
    sources: "Is 40,1-11; CIC 711; 717; 754"),
  BiblicalCommentary(bookId: "dan", chapter: 6, startVerse: 11, endVerse: 24,
    title: "Daniel permanece fiel na provação",
    body: "Daniel não abandona a oração quando ela se torna motivo de perseguição. Sua fidelidade não é provocação nem confiança mágica em sua própria resistência: é perseverança diante de uma ordem injusta, com a vida entregue a Deus. O livramento manifesta que o poder dos governantes não é absoluto e que a esperança do justo permanece no Senhor.",
    sources: "Dn 6,11-24; CIC 2584; 2849"),

  // Expansão v1.10.0 — novas perícopes do Novo Testamento.
  BiblicalCommentary(bookId: "mat", chapter: 18, startVerse: 21, endVerse: 35,
    title: "Perdoar como quem foi perdoado",
    body: "A parábola do servo impiedoso liga o perdão recebido de Deus ao perdão oferecido ao irmão. A misericórdia não torna o mal indiferente nem elimina a necessidade de conversão; impede, porém, que a pessoa permaneça prisioneira da vingança. Quem reconhece a própria dívida diante de Deus é chamado a abandonar a dureza e a buscar a reconciliação.",
    sources: "Mt 18,21-35; CIC 982; 2840-2845"),
  BiblicalCommentary(bookId: "mrk", chapter: 10, startVerse: 46, endVerse: 52,
    title: "Bartimeu: a fé que volta a enxergar",
    body: "Bartimeu reconhece em Jesus o Filho de Davi e insiste em pedir misericórdia apesar das tentativas de silenciá-lo. Curado, ele não transforma o dom recebido em ponto de chegada: passa a seguir Jesus pelo caminho. A narrativa une oração perseverante, fé na pessoa de Cristo e discipulado concreto.",
    sources: "Mc 10,46-52; CIC 2616; 2667"),
  BiblicalCommentary(bookId: "luk", chapter: 19, startVerse: 1, endVerse: 10,
    title: "Zaqueu: a salvação entra em casa",
    body: "Jesus toma a iniciativa de chamar Zaqueu e hospedar-se com ele, antes que a mudança de vida esteja concluída. O encontro, porém, produz frutos verificáveis: partilha, reparação e abandono da exploração. A passagem mostra que a misericórdia precede e torna possível a conversão, enquanto a justiça restaurada manifesta a autenticidade da resposta.",
    sources: "Lc 19,1-10; CIC 1443-1445; 1451; 2412"),
  BiblicalCommentary(bookId: "jhn", chapter: 15, startVerse: 1, endVerse: 17,
    title: "A videira e os ramos: permanecer em Cristo",
    body: "A imagem da videira ensina que a fecundidade cristã depende da união vital com Cristo. Permanecer nele não é passividade: significa acolher sua palavra, guardar seus mandamentos e amar como ele amou. Os frutos não são conquista isolada do ramo, mas resultado da vida recebida e cultivada em comunhão com o Senhor.",
    sources: "Jo 15,1-17; CIC 755; 1822; 2074"),
  BiblicalCommentary(bookId: "act", chapter: 4, startVerse: 32, endVerse: 37,
    title: "Um só coração e uma só alma",
    body: "A comunhão da primeira comunidade aparece na unidade da fé, no testemunho da Ressurreição e na atenção concreta às necessidades dos irmãos. A partilha não é apresentada como simples programa econômico, mas como fruto da caridade e da liberdade de quem reconhece os bens como dons. A Igreja é chamada a traduzir a comunhão sacramental em solidariedade real.",
    sources: "At 4,32-37; CIC 949-953; 952"),
  BiblicalCommentary(bookId: "rom", chapter: 8, startVerse: 31, endVerse: 39,
    title: "Nada poderá nos separar do amor de Cristo",
    body: "Paulo não promete uma vida sem tribulações: enumera justamente perigos, perseguições e sofrimentos. Sua certeza é mais profunda do que a ausência de dificuldades: em Cristo, o amor de Deus permanece fiel e nenhuma criatura tem poder para romper essa comunhão. A esperança cristã nasce da vitória pascal e sustenta a perseverança.",
    sources: "Rm 8,31-39; CIC 1822; 2015"),
  BiblicalCommentary(bookId: "1co", chapter: 11, startVerse: 17, endVerse: 22,
    title: "A assembleia eucarística não pode excluir os pobres",
    body: "Paulo denuncia uma comunidade que se reúne para a Ceia, mas reproduz divisões e humilhações sociais. A celebração perde sua coerência quando os membros desprezam os irmãos, sobretudo os que nada têm. A Eucaristia exige discernimento e comunhão: o Corpo de Cristo recebido no altar não pode ser separado do cuidado com os membros de seu Corpo.",
    sources: "1Cor 11,17-22; CIC 1385; 1396; 2179"),
  BiblicalCommentary(bookId: "eph", chapter: 6, startVerse: 10, endVerse: 20,
    title: "A armadura de Deus e o combate espiritual",
    body: "Paulo descreve a vida cristã como combate que exige verdade, justiça, fé, esperança e oração perseverante. O adversário não é o próximo: o texto impede que a linguagem da batalha espiritual seja transformada em hostilidade contra pessoas. A força vem do Senhor e se manifesta na firmeza da caridade e na fidelidade ao Evangelho.",
    sources: "Ef 6,10-20; CIC 409; 162; 2849"),
  BiblicalCommentary(bookId: "heb", chapter: 10, startVerse: 19, endVerse: 25,
    title: "Aproximar-se de Deus e perseverar em comunidade",
    body: "A confiança cristã nasce do acesso aberto por Jesus e precisa ser acompanhada pela fidelidade à esperança. O autor une a oração, a profissão pública da fé e a responsabilidade mútua: ninguém amadurece isolado, e a assembleia não deve ser abandonada. A proximidade de Deus conduz ao estímulo recíproco na caridade e nas boas obras.",
    sources: "Hb 10,19-25; CIC 1137; 1324; 2040"),
  BiblicalCommentary(bookId: "rev", chapter: 7, startVerse: 9, endVerse: 17,
    title: "A multidão diante do Cordeiro",
    body: "A visão reúne uma multidão de todas as nações diante do trono e do Cordeiro. A salvação não é obra de uma elite isolada: Deus conduz seu povo à liturgia celeste, onde a vitória pertence ao Cordeiro que foi imolado. A promessa de que ele será o pastor e enxugará toda lágrima sustenta a esperança da Igreja peregrina.",
    sources: "Ap 7,9-17; CIC 954; 1023; 1137-1139"),


  // v1.17.0 — segunda camada de comentários para 25 livros com cobertura mínima.
  BiblicalCommentary(
    bookId: '1ch', chapter: 29, startVerse: 10, endVerse: 19,
    title: 'Tudo vem de Deus: generosidade e liberdade',
    body: '''
Na oração de Davi, a preparação para o templo não é apresentada como conquista autônoma do rei ou do povo. Davi reconhece que a grandeza, a riqueza e a força pertencem a Deus e que até a oferta generosa procede de bens recebidos. A pergunta “quem sou eu?” conduz à humildade, não ao desprezo de si: o ser humano é administrador, não proprietário absoluto. A passagem ajuda a compreender a destinação universal dos bens e a responsabilidade de colocá-los a serviço do bem comum. A generosidade cristã nasce da gratidão e não da busca de prestígio.
''',
    sources: '1Cr 29,10-19; CIC 2402-2406; 2637',
  ),
  BiblicalCommentary(
    bookId: '1jn', chapter: 4, startVerse: 7, endVerse: 12,
    title: 'Amar porque Deus nos amou primeiro',
    body: '''
João não começa a falar do amor a partir de uma exigência abstrata: recorda que a iniciativa pertence a Deus. O Pai enviou o Filho para que tivéssemos vida; por isso, a caridade não é simples simpatia nem recompensa por qualidades do outro. É participação no amor recebido. O apóstolo também une a relação com Deus ao vínculo concreto entre irmãos: dizer que se conhece o Senhor enquanto se recusa o próximo contradiz o próprio Evangelho. A comunidade torna visível algo do Deus que não vemos quando aprende a amar com a medida de Cristo.
''',
    sources: '1Jo 4,7-12; CIC 733-736; 1822-1829; Deus caritas est 1-2',
  ),
  BiblicalCommentary(
    bookId: '1th', chapter: 5, startVerse: 12, endVerse: 24,
    title: 'Uma comunidade vigilante, paciente e fiel',
    body: '''
Paulo descreve a espera cristã não como passividade, mas como uma forma concreta de vida comunitária. Reconhecer quem trabalha pelo bem da Igreja, corrigir sem humilhar, sustentar os desanimados e ter paciência com todos são atitudes ligadas à esperança na vinda do Senhor. A recomendação de examinar tudo e conservar o que é bom impede tanto a credulidade quanto o desprezo automático dos dons espirituais. No final, a confiança repousa na fidelidade de Deus: a santidade é resposta humana real, mas é o próprio Senhor quem conduz sua obra até o fim.
''',
    sources: '1Ts 5,12-24; CIC 1808; 1817-1821; 2013-2015',
  ),
  BiblicalCommentary(
    bookId: '1ti', chapter: 3, startVerse: 14, endVerse: 16,
    title: 'A Igreja a serviço da verdade recebida',
    body: '''
A imagem da casa de Deus descreve uma comunidade reunida em torno da fé apostólica. Chamar a Igreja de coluna e sustentáculo da verdade não significa que ela invente a Revelação ou seja sua proprietária: sua missão é guardar, confessar e anunciar fielmente aquilo que recebeu de Cristo por meio dos apóstolos. O breve hino cristológico que encerra a passagem concentra o olhar no mistério de Jesus, manifestado na carne e anunciado entre as nações. A autoridade eclesial encontra seu sentido nesse serviço à verdade viva, que é o próprio Cristo.
''',
    sources: '1Tm 3,14-16; CIC 84-87; 171; Dei Verbum 10',
  ),
  BiblicalCommentary(
    bookId: '2ch', chapter: 20, startVerse: 1, endVerse: 22,
    title: 'A oração de Josafá diante do perigo',
    body: '''
Diante de uma ameaça que o ultrapassa, Josafá reúne o povo e começa reconhecendo a soberania de Deus e a própria incapacidade de encontrar sozinho uma saída. A oração não substitui a ação: organiza a comunidade, recorda as promessas recebidas e a dispõe a escutar. A procissão que louva o Senhor antes de conhecer o desfecho expressa confiança, não uma técnica para obrigar Deus a conceder vitória. A passagem ensina que a intercessão cristã apresenta necessidades reais, procura discernir a vontade divina e deixa o resultado nas mãos do Senhor.
''',
    sources: '2Cr 20,1-22; CIC 2098; 2634-2636',
  ),
  BiblicalCommentary(
    bookId: '2jn', chapter: 1, startVerse: 4, endVerse: 11,
    title: 'A verdade e a caridade caminham juntas',
    body: '''
A carta reúne dois deveres que nunca devem ser separados: permanecer na verdade sobre Jesus Cristo e viver o mandamento do amor. O contexto também explica a advertência sobre acolher mestres que negavam a verdadeira encarnação do Senhor; não se trata de licença para hostilizar pessoas, mas de discernimento diante de um ensinamento que altera o coração da fé apostólica. A hospitalidade cristã é generosa, porém não transforma qualquer mensagem em Evangelho. A caridade protege a comunhão, e a verdade impede que essa comunhão perca sua referência a Cristo.
''',
    sources: '2Jo 1,4-11; CIC 2465-2470; 1822-1829',
  ),
  BiblicalCommentary(
    bookId: '2ki', chapter: 5, startVerse: 1, endVerse: 15,
    title: 'Naamã: a graça alcança também o estrangeiro',
    body: '''
Naamã ocupa posição elevada, mas não consegue vencer a doença por seus próprios recursos. O caminho da cura começa com o testemunho humilde de uma jovem israelita e passa por uma palavra profética simples, que o comandante inicialmente considera pequena demais. Ao aceitar lavar-se no Jordão, Naamã abandona a expectativa de controlar a ação de Deus. A narrativa mostra que a misericórdia do Senhor não está confinada às fronteiras de Israel e que a fé pede humildade para acolher o dom. Jesus recordará esse episódio ao falar da liberdade da missão profética.
''',
    sources: '2Rs 5,1-15; Lc 4,27; CIC 543; 2610',
  ),
  BiblicalCommentary(
    bookId: '2pe', chapter: 1, startVerse: 16, endVerse: 21,
    title: 'O testemunho apostólico e a palavra profética',
    body: '''
O autor rejeita a ideia de que o anúncio cristão seja uma fábula engenhosamente inventada: ele recorda o testemunho dos apóstolos e a manifestação da glória de Cristo. A experiência da Transfiguração confirma a esperança e ilumina a palavra profética recebida por Israel. A passagem convida a ler a Escritura com reverência e atenção, sem isolá-la de sua unidade, da Tradição viva e da fé da Igreja. A inspiração divina não apaga a participação dos autores humanos; Deus age por meio deles, com suas capacidades e linguagem.
''',
    sources: '2Pd 1,16-21; CIC 105-108; 112-114; Dei Verbum 11-12',
  ),
  BiblicalCommentary(
    bookId: '2sa', chapter: 12, startVerse: 1, endVerse: 13,
    title: 'Natã confronta Davi: a verdade que conduz ao arrependimento',
    body: '''
A parábola da cordeira permite que Davi reconheça a injustiça antes de perceber que a história fala de seus próprios atos. Natã não encobre o abuso de poder do rei nem transforma sua posição em justificativa. Quando Davi admite que pecou contra o Senhor, começa o caminho da conversão. O texto não ensina que o arrependimento apague automaticamente todas as consequências do mal; mostra que a verdade precisa ser nomeada e que a misericórdia abre a possibilidade de retorno. A autoridade, longe de dispensar a responsabilidade moral, torna-a ainda mais séria.
''',
    sources: '2Sm 12,1-13; CIC 1441-1442; 1451-1453',
  ),
  BiblicalCommentary(
    bookId: '2th', chapter: 3, startVerse: 6, endVerse: 13,
    title: 'Trabalhar com dignidade e não se cansar do bem',
    body: '''
Paulo corrige alguns membros que deixaram de assumir suas responsabilidades e perturbavam a vida da comunidade. Ele apresenta o próprio trabalho como exemplo de dedicação e pede que cada um procure viver com serenidade. A passagem não autoriza desprezar quem está desempregado, doente, incapacitado ou realiza trabalho doméstico e de cuidado; seu alvo é a recusa voluntária da responsabilidade, não a vulnerabilidade. O apóstolo encerra com uma exortação positiva: a comunidade não deve se cansar de fazer o bem. O trabalho participa da dignidade humana quando serve à vida e aos outros.
''',
    sources: '2Ts 3,6-13; CIC 2427-2428; Laborem exercens 6',
  ),
  BiblicalCommentary(
    bookId: '2ti', chapter: 1, startVerse: 6, endVerse: 14,
    title: 'Reavivar o dom e guardar o Evangelho',
    body: '''
A exortação a reavivar o dom recebido não é um convite à autoconfiança, mas à fidelidade sustentada pelo Espírito. Paulo associa coragem, caridade e domínio de si: a ousadia cristã não é agressividade, e a firmeza não dispensa a mansidão. O discípulo é chamado a não se envergonhar do testemunho de Cristo, mesmo quando isso traz sofrimento, e a guardar o depósito da fé com a ajuda do Espírito Santo. A transmissão apostólica exige memória, perseverança e responsabilidade; não basta conservar palavras se a vida deixa de ser moldada pelo Evangelho.
''',
    sources: '2Tm 1,6-14; CIC 84-87; 1816; Dei Verbum 10',
  ),
  BiblicalCommentary(
    bookId: 'amo', chapter: 7, startVerse: 10, endVerse: 17,
    title: 'Amós e a liberdade da palavra profética',
    body: '''
Amazias tenta afastar Amós de Betel e apresenta sua profecia como ameaça ao poder do reino. Amós responde que não fala por promoção, herança profissional ou conveniência política: foi chamado pelo Senhor enquanto exercia seu trabalho. O episódio recorda que a palavra profética julga também as estruturas que desejam domesticá-la. Isso não transforma toda discordância pessoal em profecia nem elimina o discernimento eclesial; mostra que a fidelidade a Deus pode exigir denunciar injustiças mesmo quando elas são protegidas por interesses poderosos.
''',
    sources: 'Am 7,10-17; CIC 2581-2584; Dei Verbum 3; Pontifícia Comissão Bíblica, A Bíblia e a moral 35-36',
  ),
  BiblicalCommentary(
    bookId: 'est', chapter: 4, startVerse: 13, endVerse: 17,
    title: 'Ester: coragem responsável em favor do povo',
    body: '''
Mardoqueu recorda a Ester que o privilégio de estar no palácio não a isenta da responsabilidade diante do sofrimento de seu povo. A decisão de apresentar-se ao rei envolve risco real; por isso, o jejum e a união da comunidade acompanham a coragem da rainha. O texto não apresenta a providência como substituição da liberdade humana: Ester precisa discernir e agir. Na leitura católica, a história integra o testemunho bíblico de mulheres que sustentaram a esperança de Israel. A confiança em Deus pode tornar-se decisão concreta em defesa dos vulneráveis.
''',
    sources: 'Est 4,13-17; CIC 64; 1808; 2634-2636',
  ),
  BiblicalCommentary(
    bookId: 'ezr', chapter: 3, startVerse: 10, endVerse: 13,
    title: 'O templo reconstruído: alegria e memória',
    body: '''
Quando os alicerces do templo são colocados, a assembleia canta e dá graças porque o Senhor é bom e sua misericórdia permanece. Os mais velhos, que conheceram o templo anterior, choram; os mais jovens celebram. A narrativa não força essas emoções a se anularem: a restauração reúne gratidão, memória da perda e esperança. A vida litúrgica do povo volta a ganhar forma, mas não por esquecimento da história. A passagem ajuda a compreender como a oração comunitária transmite a fé e integra gerações diferentes na mesma aliança.
''',
    sources: 'Esd 3,10-13; CIC 1093-1095; 120-123; Dei Verbum 14-15',
  ),
  BiblicalCommentary(
    bookId: 'hab', chapter: 2, startVerse: 1, endVerse: 4,
    title: 'O justo viverá pela fé',
    body: '''
Habacuque permanece atento à resposta de Deus diante da violência que vê ao redor. A visão tem um tempo próprio, e o profeta é chamado a esperar sem abandonar a fidelidade. A frase “o justo viverá pela fé” não promete uma vida sem provações nem recomenda resignação diante da injustiça; afirma que a confiança em Deus sustenta a pessoa quando a história parece contradizer a promessa. São Paulo retomará essa palavra ao explicar a justificação pela fé. A esperança cristã persevera porque se apoia na fidelidade de Deus, não no controle dos acontecimentos.
''',
    sources: 'Hab 2,1-4; Rm 1,17; Gl 3,11; CIC 1814-1816; São João Paulo II, Homilia de 7 de outubro de 2001',
  ),
  BiblicalCommentary(
    bookId: 'hag', chapter: 1, startVerse: 2, endVerse: 11,
    title: 'Reordenar as prioridades diante de Deus',
    body: '''
O povo retornou do exílio, mas a reconstrução do templo permanece abandonada enquanto cada um cuida de seus próprios interesses. Ageu denuncia a incoerência entre a memória da aliança e as prioridades escolhidas. O texto não deve ser usado para afirmar que toda dificuldade material seja castigo ou que uma obra religiosa tenha preferência automática sobre a dignidade das pessoas. Seu apelo é espiritual: a relação com Deus não pode ser empurrada indefinidamente para depois. A comunidade precisa ordenar seus projetos à luz da aliança e recuperar uma vida de culto e responsabilidade comum.
''',
    sources: 'Ag 1,2-11; CIC 2098; 2100; 1093-1095',
  ),
  BiblicalCommentary(
    bookId: 'jdg', chapter: 4, startVerse: 4, endVerse: 10,
    title: 'Débora e Baraque: coragem e cooperação',
    body: '''
Débora exerce a missão de juíza e profetisa num período de opressão. Ela transmite a palavra recebida e chama Baraque a assumir sua responsabilidade; ele, por sua vez, pede que ela o acompanhe. O episódio não reduz a libertação a um herói isolado: a missão envolve dons diferentes, coragem e obediência à palavra de Deus. A presença de Débora também integra o testemunho bíblico de mulheres por meio das quais o Senhor sustentou a esperança de Israel. A narrativa deve ser lida em seu contexto histórico, sem transformar a violência do período dos juízes em modelo para a vida cristã.
''',
    sources: 'Jz 4,4-10; CIC 64; 1808',
  ),
  BiblicalCommentary(
    bookId: 'jos', chapter: 24, startVerse: 14, endVerse: 24,
    title: 'Escolhei hoje a quem servireis',
    body: '''
Na renovação da aliança em Siquém, Josué primeiro recorda as ações de Deus na história do povo e depois apresenta a decisão que a resposta exige. A escolha de servir ao Senhor não surge do nada: é resposta à libertação e à fidelidade já recebidas. O povo não é chamado a uma adesão meramente verbal, mas a abandonar os ídolos e ordenar a vida segundo a aliança. A passagem ensina que a fé envolve liberdade e compromisso; a graça precede a resposta, mas não torna a decisão humana dispensável.
''',
    sources: 'Js 24,14-24; CIC 2083-2086; 1961-1964; Dei Verbum 14-16',
  ),
  BiblicalCommentary(
    bookId: 'lam', chapter: 3, startVerse: 19, endVerse: 26,
    title: 'Esperar na misericórdia em meio à dor',
    body: '''
O autor não esconde a amargura nem tenta explicar rapidamente a ruína de Jerusalém. A memória da aflição permanece, mas é confrontada com outra memória: a misericórdia do Senhor não se esgota e sua fidelidade se renova. A esperança nasce no interior do lamento, não pela negação do sofrimento. Por isso, este texto pode ser rezado por quem atravessa perdas e perguntas sem resposta. Esperar em Deus não significa deixar de procurar justiça ou auxílio; significa não permitir que a dor seja a última palavra sobre a história.
''',
    sources: 'Lm 3,19-26; CIC 1817-1821; 2734-2737',
  ),
  BiblicalCommentary(
    bookId: 'neh', chapter: 2, startVerse: 11, endVerse: 20,
    title: 'Discernir, organizar e reconstruir em comunidade',
    body: '''
Neemias chega a Jerusalém, observa os muros antes de anunciar seu plano e depois convoca o povo para uma obra comum. A oração e a ação aparecem unidas: ele reconhece a mão de Deus, avalia a situação concreta e mobiliza os moradores diante das dificuldades. A oposição e o escárnio não fazem desaparecer a responsabilidade de reconstruir. A imagem dos muros pertence à história específica de Jerusalém e não deve ser transformada em justificativa para excluir pessoas. O centro do episódio é a cooperação perseverante de uma comunidade que procura recuperar sua vida depois da devastação.
''',
    sources: 'Ne 2,11-20; CIC 1882-1883; 1939-1942; 1808',
  ),
  BiblicalCommentary(
    bookId: 'oba', chapter: 1, startVerse: 10, endVerse: 15,
    title: 'Não explorar a calamidade do irmão',
    body: '''
Obadias denuncia a conduta de Edom diante da queda de Jerusalém: em vez de agir com solidariedade, os edomitas aproveitaram a desgraça do povo aparentado. A acusação não é dirigida a uma etnia de todos os tempos, mas a uma potência histórica e a suas decisões concretas. O profeta rejeita a alegria diante da ruína alheia, a violência e o aproveitamento da vulnerabilidade. A justiça de Deus alcança também os povos e suas relações. A leitura cristã reconhece aqui um apelo permanente à fraternidade e à proteção de quem sofre.
''',
    sources: 'Ab 1,10-15; CIC 1939-1942; 2443-2449; Pontifícia Comissão Bíblica, A Bíblia e a moral 35-36',
  ),
  BiblicalCommentary(
    bookId: 'phm', chapter: 1, startVerse: 4, endVerse: 7,
    title: 'Uma fé que refrigera o coração dos irmãos',
    body: '''
Antes de apresentar seu pedido a Filemon, Paulo agradece pela fé e pelo amor que reconhece nele. A caridade de Filemon não fica restrita a um sentimento interior: ela fortalece a comunidade e anima os irmãos. Esse começo prepara a questão de Onésimo, mostrando que o apóstolo deseja uma decisão nascida da liberdade e da comunhão, não de uma obediência apenas exterior. A autoridade apostólica procura despertar o melhor que já existe na fé do destinatário. A vida cristã amadurece quando a fé se torna acolhida, serviço e consolo concreto.
''',
    sources: 'Fm 1,4-7; CIC 1822-1829; 953; Deus caritas est 1-2',
  ),
  BiblicalCommentary(
    bookId: 'sng', chapter: 2, startVerse: 8, endVerse: 14,
    title: 'A beleza do amor humano e do encontro',
    body: '''
A poesia descreve a aproximação dos amados com imagens de primavera, voz, presença e desejo. A linguagem bíblica não trata o amor humano e o corpo como realidades desprezíveis: reconhece sua beleza dentro da criação. A tradição cristã também leu o Cântico como imagem do amor de Deus por seu povo, mas essa leitura espiritual não precisa apagar o sentido humano do poema. As duas dimensões devem ser acolhidas sem confusão. O texto convida a perceber o amor como dom que pede delicadeza, fidelidade e respeito pela pessoa amada.
''',
    sources: 'Ct 2,8-14; CIC 1604; 1611; Deus caritas est 2-8',
  ),
  BiblicalCommentary(
    bookId: 'tit', chapter: 3, startVerse: 3, endVerse: 8,
    title: 'Salvos pela misericórdia, renovados pelo Espírito',
    body: '''
Paulo recorda que a salvação não nasce de obras pelas quais alguém pudesse apresentar uma dívida a Deus. Sua origem é a misericórdia do Pai, comunicada pelo Espírito e ligada ao banho do novo nascimento. A graça não torna as boas obras desnecessárias: ela transforma a pessoa e a capacita a viver de modo fecundo. Por isso, a passagem termina insistindo na prática do bem. O agir cristão não compra a salvação; manifesta a vida nova recebida. O Batismo é dom e começo de uma existência renovada, chamada a produzir frutos de caridade.
''',
    sources: 'Tt 3,3-8; CIC 1213-1216; 1996-2001',
  ),
  BiblicalCommentary(
    bookId: 'zep', chapter: 3, startVerse: 14, endVerse: 17,
    title: 'O Senhor está no meio de ti',
    body: '''
Depois de denunciar a infidelidade e anunciar a purificação, Sofonias convoca Sião à alegria: o Senhor está no meio do povo e é capaz de renovar sua vida. A esperança não depende de ignorar a injustiça nem de imaginar que tudo já esteja resolvido. Ela nasce da presença fiel de Deus, que reúne os humildes e afasta o medo. O profeta apresenta um Deus que não se limita a observar de longe: salva, alegra-se com seu povo e o renova em seu amor. A promessa sustenta a confiança da comunidade peregrina.
''',
    sources: 'Sf 3,14-17; CIC 64; 716; 736',
  ),

];

/// Retorna notas que intersectam o intervalo efetivamente aberto.
List<BiblicalCommentary> biblicalCommentariesFor(
  String bookId,
  int chapter, {
  int? startVerse,
  int? endVerse,
}) {
  return List.unmodifiable(biblicalCommentaries.where((note) {
    if (note.bookId != bookId || note.chapter != chapter) return false;
    if (startVerse != null && note.endVerse < startVerse) return false;
    if (endVerse != null && note.startVerse > endVerse) return false;
    return true;
  }).toList());
}
