import 'study_topics.dart';

/// Camada editorial de cada oração: contexto histórico, chave espiritual,
/// textos bíblicos navegáveis, temas catequéticos e arte de fundo.
class PrayerEditorialInfo {
  const PrayerEditorialInfo({
    required this.origin,
    required this.reflection,
    required this.references,
    required this.topicIds,
    required this.fallbackAsset,
    this.artworkUrl,
    this.artworkCaption,
  });

  final String origin;
  final String reflection;
  final List<TopicBibleReference> references;
  final List<String> topicIds;
  final String fallbackAsset;
  final String? artworkUrl;
  final String? artworkCaption;
}

const Map<String, PrayerEditorialInfo> prayerEditorial = {
  'pai-nosso': PrayerEditorialInfo(
    origin: 'Ensinada pelo próprio Jesus aos discípulos, a oração aparece no Sermão da Montanha e também numa instrução de Jesus aos seus discípulos. Desde os primeiros séculos, ocupa lugar central na catequese e na liturgia cristãs.',
    reflection: 'O Pai-Nosso reúne louvor, desejo do Reino, confiança na providência, pedido de perdão e libertação do mal. Não é apenas uma fórmula: educa o coração para viver como filho e irmão.',
    references: [
      TopicBibleReference(label: 'Mt 6,9-13', bookId: 'mat', chapter: 6, startVerse: 9, endVerse: 13),
      TopicBibleReference(label: 'Lc 11,1-4', bookId: 'luk', chapter: 11, startVerse: 1, endVerse: 4),
      TopicBibleReference(label: 'Rm 8,14-17', bookId: 'rom', chapter: 8, startVerse: 14, endVerse: 17),
    ],
    topicIds: ['oracao','igreja','misericordia','reino-de-deus'],
    artworkUrl: 'https://garynealhansen.com/wp-content/uploads/2020/01/Bloch-SermonOnTheMount.jpg',
    artworkCaption: 'O Sermão da Montanha · Carl Bloch',
    fallbackAsset: 'assets/images/capa-palavra.webp',
  ),
  'ave-maria': PrayerEditorialInfo(
    origin: 'A primeira parte reúne a saudação do anjo Gabriel e a bênção de Isabel, preservadas no Evangelho de Lucas. A súplica “Santa Maria” desenvolveu-se na oração da Igreja ao longo dos séculos e recebeu sua forma tradicional na Idade Média.',
    reflection: 'A Ave-Maria contempla a graça de Deus em Maria e pede sua intercessão. A oração permanece inteiramente orientada a Jesus, o fruto bendito do seu ventre.',
    references: [
      TopicBibleReference(label: 'Lc 1,26-38', bookId: 'luk', chapter: 1, startVerse: 26, endVerse: 38),
      TopicBibleReference(label: 'Lc 1,39-45', bookId: 'luk', chapter: 1, startVerse: 39, endVerse: 45),
      TopicBibleReference(label: 'Jo 2,1-11', bookId: 'jhn', chapter: 2, startVerse: 1, endVerse: 11),
    ],
    topicIds: ['maria','encarnacao','oracao','igreja'],
    artworkUrl: 'https://commons.wikimedia.org/wiki/Special:FilePath/La_Anunciaci%C3%B3n,_de_Fra_Angelico.jpg',
    artworkCaption: 'A Anunciação · Fra Angelico',
    fallbackAsset: 'assets/images/capa-oracao.webp',
  ),
  'gloria': PrayerEditorialInfo(
    origin: 'A doxologia “Glória ao Pai” nasceu da oração trinitária da Igreja antiga. A sua forma latina, Gloria Patri, aparece na tradição litúrgica e monástica como conclusão de salmos e cânticos.',
    reflection: 'A oração devolve a Deus o louvor por tudo o que recebemos. Ao nomear Pai, Filho e Espírito Santo, resume a fé trinitária e orienta toda a oração cristã para a glória de Deus.',
    references: [
      TopicBibleReference(label: 'Mt 28,19', bookId: 'mat', chapter: 28, startVerse: 18, endVerse: 20),
      TopicBibleReference(label: '2Cor 13,13', bookId: '2co', chapter: 13, startVerse: 11, endVerse: 13),
      TopicBibleReference(label: 'Ef 1,3-14', bookId: 'eph', chapter: 1, startVerse: 3, endVerse: 14),
    ],
    topicIds: ['santissima-trindade','fe','oracao','igreja'],
    artworkUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/1d/Andrey_Rublev_-_%D0%A1%D0%B2._%D0%A2%D1%80%D0%BE%D0%B8%D1%86%D0%B0_-_Google_Art_Project.jpg/1200px-Andrey_Rublev_-_%D0%A1%D0%B2._%D0%A2%D1%80%D0%BE%D0%B8%D1%86%D0%B0_-_Google_Art_Project.jpg',
    artworkCaption: 'A Santíssima Trindade · Andrei Rublev',
    fallbackAsset: 'assets/images/capa-igreja.webp',
  ),
  'credo': PrayerEditorialInfo(
    origin: 'O Símbolo dos Apóstolos tem raízes nas fórmulas batismais da Igreja de Roma. Sua redação foi sendo transmitida e consolidada no uso catequético e litúrgico dos primeiros séculos.',
    reflection: 'Ao rezar o Credo, o fiel não apresenta uma opinião isolada: professa com a Igreja a fé recebida dos apóstolos. Cada artigo conduz à história da salvação e à esperança da vida eterna.',
    references: [
      TopicBibleReference(label: '1Cor 15,1-8', bookId: '1co', chapter: 15, startVerse: 1, endVerse: 8),
      TopicBibleReference(label: 'Mt 28,16-20', bookId: 'mat', chapter: 28, startVerse: 16, endVerse: 20),
      TopicBibleReference(label: 'Ef 4,1-6', bookId: 'eph', chapter: 4, startVerse: 1, endVerse: 6),
    ],
    topicIds: ['fe','igreja','ressurreicao','salvacao','santissima-trindade'],
    artworkUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/1d/Andrey_Rublev_-_%D0%A1%D0%B2._%D0%A2%D1%80%D0%BE%D0%B8%D1%86%D0%B0_-_Google_Art_Project.jpg/1200px-Andrey_Rublev_-_%D0%A1%D0%B2._%D0%A2%D1%80%D0%BE%D0%B8%D1%86%D0%B0_-_Google_Art_Project.jpg',
    artworkCaption: 'A Santíssima Trindade · Andrei Rublev',
    fallbackAsset: 'assets/images/capa-igreja.webp',
  ),
  'credo-niceno': PrayerEditorialInfo(
    origin: 'A profissão de fé tem sua forma recebida dos Concílios de Niceia (325) e Constantinopla (381), reunidos para confessar a fé apostólica diante das controvérsias sobre a identidade de Cristo e a divindade do Espírito Santo.',
    reflection: 'A expressão “consubstancial ao Pai” protege a confissão de que o Filho é verdadeiramente Deus. O texto conduz da criação à encarnação, à Páscoa, ao Espírito Santo e à esperança da ressurreição.',
    references: [
      TopicBibleReference(label: 'Jo 1,1-18', bookId: 'jhn', chapter: 1, startVerse: 1, endVerse: 18),
      TopicBibleReference(label: 'Cl 1,15-20', bookId: 'col', chapter: 1, startVerse: 15, endVerse: 20),
      TopicBibleReference(label: 'Jo 15,26-27', bookId: 'jhn', chapter: 15, startVerse: 26, endVerse: 27),
      TopicBibleReference(label: '1Cor 15,20-28', bookId: '1co', chapter: 15, startVerse: 20, endVerse: 28),
    ],
    topicIds: ['fe','santissima-trindade','encarnacao','espirito-santo','ressurreicao'],
    artworkUrl: 'https://upload.wikimedia.org/wikipedia/commons/thumb/1/1d/Andrey_Rublev_-_%D0%A1%D0%B2._%D0%A2%D1%80%D0%BE%D0%B8%D1%86%D0%B0_-_Google_Art_Project.jpg/1200px-Andrey_Rublev_-_%D0%A1%D0%B2._%D0%A2%D1%80%D0%BE%D0%B8%D1%86%D0%B0_-_Google_Art_Project.jpg',
    artworkCaption: 'A Santíssima Trindade · Andrei Rublev',
    fallbackAsset: 'assets/images/capa-igreja.webp',
  ),
  'salve-rainha': PrayerEditorialInfo(
    origin: 'A Salve-Rainha é uma antífona mariana medieval, tradicionalmente associada à oração monástica e, mais tarde, ao encerramento do Rosário. Sua autoria foi atribuída a diferentes autores ao longo da história.',
    reflection: 'A oração nasce da experiência humana da fragilidade e da esperança. Maria é invocada como Mãe de misericórdia, mas o pedido final aponta para Cristo: “mostrai-nos Jesus”.',
    references: [
      TopicBibleReference(label: 'Lc 1,46-55', bookId: 'luk', chapter: 1, startVerse: 46, endVerse: 55),
      TopicBibleReference(label: 'Jo 19,25-27', bookId: 'jhn', chapter: 19, startVerse: 25, endVerse: 27),
      TopicBibleReference(label: 'Ap 12,1-6', bookId: 'rev', chapter: 12, startVerse: 1, endVerse: 6),
    ],
    topicIds: ['maria','misericordia','esperanca','oracao'],
    artworkUrl: 'https://upload.wikimedia.org/wikipedia/commons/3/36/The_Coronation_of_the_Virgin_MET_DT11343.jpg',
    artworkCaption: 'A Coroação da Virgem · Annibale Carracci',
    fallbackAsset: 'assets/images/capa-oracao.webp',
  ),
  'ato-contricao': PrayerEditorialInfo(
    origin: 'O ato de contrição é uma fórmula devocional usada na preparação e na celebração do sacramento da Penitência. Existem diferentes versões aprovadas e difundidas na tradição catequética, sempre expressando arrependimento e propósito de conversão.',
    reflection: 'A contrição cristã não é mero medo da punição. É dor por ter pecado e, sobretudo, por ter ferido a comunhão com Deus, acompanhada do desejo sincero de recomeçar com a graça.',
    references: [
      TopicBibleReference(label: 'Sl 51,3-12', bookId: 'psa', chapter: 51, startVerse: 3, endVerse: 12),
      TopicBibleReference(label: 'Lc 15,11-32', bookId: 'luk', chapter: 15, startVerse: 11, endVerse: 32),
      TopicBibleReference(label: '1Jo 1,8-9', bookId: '1jn', chapter: 1, startVerse: 8, endVerse: 9),
    ],
    topicIds: ['pecado','misericordia','graca','misericordia'],
    artworkUrl: 'https://www.catholicharboroffaithandmorals.com/Prayer%20Sufferings%20of%20Jesus_2022.jpg',
    artworkCaption: 'Cristo no Horto das Oliveiras · pintura devocional',
    fallbackAsset: 'assets/images/capa-velas.webp',
  ),
  'anjo-guarda': PrayerEditorialInfo(
    origin: 'A confiança na proteção dos anjos está enraizada na Sagrada Escritura e na tradição cristã. A oração popular ao Anjo da Guarda ganhou forma catequética própria e tornou-se especialmente difundida na devoção familiar.',
    reflection: 'A oração recorda que a providência de Deus acompanha a vida humana. A devoção aos anjos não substitui a confiança em Deus: é uma maneira de reconhecer o seu cuidado e pedir ajuda para caminhar no bem.',
    references: [
      TopicBibleReference(label: 'Sl 91,9-12', bookId: 'psa', chapter: 91, startVerse: 9, endVerse: 12),
      TopicBibleReference(label: 'Mt 18,10', bookId: 'mat', chapter: 18, startVerse: 10, endVerse: 10),
      TopicBibleReference(label: 'Hb 1,13-14', bookId: 'heb', chapter: 1, startVerse: 13, endVerse: 14),
    ],
    topicIds: ['providencia','oracao','fe','santidade'],
    artworkUrl: 'https://upload.wikimedia.org/wikipedia/commons/0/00/Accademia_-_Archangel_Raphael_and_Tobit_by_Titian.jpg',
    artworkCaption: 'O Arcanjo Rafael e Tobias · Ticiano',
    fallbackAsset: 'assets/images/capa-amanhecer.webp',
  ),
  'vinde-espirito': PrayerEditorialInfo(
    origin: 'A invocação “Vinde, Espírito Santo” é uma oração litúrgica tradicional, ligada à celebração de Pentecostes, à preparação para os sacramentos e ao pedido de discernimento antes de decisões importantes.',
    reflection: 'A oração pede que o Espírito transforme o interior da pessoa: ilumine a inteligência, inflame a caridade e renove a criação. O pedido não é por entusiasmo passageiro, mas por uma vida conduzida por Deus.',
    references: [
      TopicBibleReference(label: 'At 2,1-11', bookId: 'act', chapter: 2, startVerse: 1, endVerse: 11),
      TopicBibleReference(label: 'Rm 8,14-27', bookId: 'rom', chapter: 8, startVerse: 14, endVerse: 27),
      TopicBibleReference(label: 'Jo 14,15-17', bookId: 'jhn', chapter: 14, startVerse: 15, endVerse: 17),
    ],
    topicIds: ['espirito-santo','graca','discernimento','oracao'],
    artworkUrl: 'https://static.wixstatic.com/media/f3e4ed_8892532d215d4e0abe180c10c14fb3d2~mv2.jpg/v1/fill/w_1200%2Ch_1100%2Cal_c/f3e4ed_8892532d215d4e0abe180c10c14fb3d2~mv2.jpg',
    artworkCaption: 'Pentecostes · pintura clássica',
    fallbackAsset: 'assets/images/capa-velas.webp',
  ),
  'angelus': PrayerEditorialInfo(
    origin: 'O Angelus desenvolveu-se a partir de práticas medievais de oração mariana e do toque dos sinos. A forma atual reúne três versículos sobre a Encarnação, cada um acompanhado de uma Ave-Maria e de uma oração conclusiva.',
    reflection: 'Ao recordar a Anunciação, o Angelus ajuda a interromper o ritmo do dia para contemplar o mistério da Encarnação. A resposta de Maria — “faça-se” — torna-se escola de escuta e disponibilidade.',
    references: [
      TopicBibleReference(label: 'Lc 1,26-38', bookId: 'luk', chapter: 1, startVerse: 26, endVerse: 38),
      TopicBibleReference(label: 'Jo 1,14', bookId: 'jhn', chapter: 1, startVerse: 14, endVerse: 14),
      TopicBibleReference(label: 'Gl 4,4-7', bookId: 'gal', chapter: 4, startVerse: 4, endVerse: 7),
    ],
    topicIds: ['maria','encarnacao','oracao','graca'],
    artworkUrl: 'https://commons.wikimedia.org/wiki/Special:FilePath/La_Anunciaci%C3%B3n,_de_Fra_Angelico.jpg',
    artworkCaption: 'A Anunciação · Fra Angelico',
    fallbackAsset: 'assets/images/capa-oracao.webp',
  ),
  'magnificat': PrayerEditorialInfo(
    origin: 'O Magnificat é o cântico colocado por Lucas nos lábios de Maria durante a visita a Isabel. Suas imagens retomam a oração de Ana e a esperança bíblica de que Deus ergue os humildes e permanece fiel à sua promessa.',
    reflection: 'Maria louva a Deus não por conquistas próprias, mas porque o Senhor olhou para sua humildade e realizou nela suas promessas. O cântico une gratidão, justiça e esperança para os pequenos.',
    references: [
      TopicBibleReference(label: 'Lc 1,39-56', bookId: 'luk', chapter: 1, startVerse: 39, endVerse: 56),
      TopicBibleReference(label: '1Sm 2,1-10', bookId: '1sa', chapter: 2, startVerse: 1, endVerse: 10),
    ],
    topicIds: ['maria','fe','esperanca','misericordia','alianca'],
    artworkUrl: 'https://substackcdn.com/image/fetch/%24s_%21PG0K%21%2Cf_auto%2Cq_auto%3Agood%2Cfl_progressive%3Asteep/https%3A/substack-post-media.s3.amazonaws.com/public/images/b64aa8ca-2571-4dc8-a8af-acfe28bddb06_1166x1199.jpeg',
    artworkCaption: 'A Visitação · Mariotto Albertinelli',
    fallbackAsset: 'assets/images/capa-oracao.webp',
  ),
  'benedictus': PrayerEditorialInfo(
    origin: 'O Benedictus é o cântico de Zacarias, pai de João Batista, narrado no primeiro capítulo do Evangelho de Lucas. Na Liturgia das Horas, é o cântico evangélico próprio das Laudes, a oração da manhã.',
    reflection: 'Zacarias reconhece que Deus visitou e redimiu o seu povo. A imagem do Sol nascente anuncia Cristo como luz que visita os que vivem nas trevas e guia os passos no caminho da paz.',
    references: [
      TopicBibleReference(label: 'Lc 1,57-80', bookId: 'luk', chapter: 1, startVerse: 57, endVerse: 80),
      TopicBibleReference(label: 'Ml 3,1-4', bookId: 'mal', chapter: 3, startVerse: 1, endVerse: 4),
      TopicBibleReference(label: 'Is 9,1-6', bookId: 'isa', chapter: 9, startVerse: 1, endVerse: 6),
    ],
    topicIds: ['fe','alianca','salvacao','esperanca','oracao'],
    artworkUrl: 'https://uploads8.wikiart.org/00387/images/hendrik-heerschop/h0046-l16824766.jpg!Large.jpg',
    artworkCaption: 'Zacarias escreve o nome de João Batista · Hendrik Heerschop',
    fallbackAsset: 'assets/images/capa-amanhecer.webp',
  ),
  'nunc-dimittis': PrayerEditorialInfo(
    origin: 'O Nunc Dimittis é o cântico de Simeão ao receber o Menino Jesus no Templo, conforme o Evangelho de Lucas. Tornou-se o cântico evangélico das Completas, a oração noturna da Liturgia das Horas.',
    reflection: 'Simeão pode partir em paz porque seus olhos contemplaram a salvação preparada por Deus para todos os povos. A oração ensina a terminar o dia confiando a vida ao Senhor.',
    references: [
      TopicBibleReference(label: 'Lc 2,22-35', bookId: 'luk', chapter: 2, startVerse: 22, endVerse: 35),
      TopicBibleReference(label: 'Is 42,5-7', bookId: 'isa', chapter: 42, startVerse: 5, endVerse: 7),
    ],
    topicIds: ['salvacao','esperanca','oracao','encarnacao'],
    artworkUrl: 'https://upload.wikimedia.org/wikipedia/commons/8/8d/Rembrandt_Simeon_and_Anna_in_the_Temple%40Kunsthalle_Hamburg.jpg',
    artworkCaption: 'Simeão e Ana no Templo · Rembrandt',
    fallbackAsset: 'assets/images/capa-amanhecer.webp',
  ),
  'veni-creator': PrayerEditorialInfo(
    origin: 'O Veni Creator Spiritus é um hino latino atribuído tradicionalmente a Rábano Mauro, composto no século IX. É usado especialmente em Pentecostes, ordenações, consagrações e momentos solenes de invocação do Espírito Santo.',
    reflection: 'O hino chama o Espírito de Criador, Consolador, fogo e unção. Pede luz para a inteligência, amor para o coração, força diante do mal e comunhão com o Pai e o Filho.',
    references: [
      TopicBibleReference(label: 'Gn 1,1-5', bookId: 'gen', chapter: 1, startVerse: 1, endVerse: 5),
      TopicBibleReference(label: 'Jo 14,16-17', bookId: 'jhn', chapter: 14, startVerse: 16, endVerse: 17),
      TopicBibleReference(label: 'At 2,1-11', bookId: 'act', chapter: 2, startVerse: 1, endVerse: 11),
    ],
    topicIds: ['espirito-santo','criacao','oracao','santissima-trindade'],
    artworkUrl: 'https://static.wixstatic.com/media/f3e4ed_8892532d215d4e0abe180c10c14fb3d2~mv2.jpg/v1/fill/w_1200%2Ch_1100%2Cal_c/f3e4ed_8892532d215d4e0abe180c10c14fb3d2~mv2.jpg',
    artworkCaption: 'Pentecostes · pintura clássica',
    fallbackAsset: 'assets/images/capa-velas.webp',
  ),
  'anima-christi': PrayerEditorialInfo(
    origin: 'A Anima Christi é uma oração medieval, conhecida desde o século XIV e difundida de modo especial pela espiritualidade inaciana. Santo Inácio de Loyola a recomenda nos Exercícios Espirituais como oração de entrega e união com Cristo.',
    reflection: 'Cada invocação contempla uma dimensão da Paixão e da presença de Jesus: sua alma, corpo, sangue, água e chagas. É uma oração de comunhão, confiança e perseverança.',
    references: [
      TopicBibleReference(label: 'Jo 19,31-37', bookId: 'jhn', chapter: 19, startVerse: 31, endVerse: 37),
      TopicBibleReference(label: 'Jo 6,51-58', bookId: 'jhn', chapter: 6, startVerse: 51, endVerse: 58),
      TopicBibleReference(label: 'Lc 23,33-46', bookId: 'luk', chapter: 23, startVerse: 33, endVerse: 46),
    ],
    topicIds: ['eucaristia','salvacao','oracao','misericordia'],
    artworkUrl: 'https://www.catholicharboroffaithandmorals.com/Prayer%20Sufferings%20of%20Jesus_2022.jpg',
    artworkCaption: 'Cristo no Horto das Oliveiras · pintura devocional',
    fallbackAsset: 'assets/images/capa-velas.webp',
  ),
  'memorare': PrayerEditorialInfo(
    origin: 'O Memorare tornou-se conhecido na tradição ocidental medieval e foi amplamente difundido por São Bernardo de Claraval, embora a atribuição direta de sua composição a ele não seja historicamente segura. Sua forma atual é uma súplica confiante à Mãe de Deus.',
    reflection: 'A confiança expressa no Memorare não transforma Maria em fonte autônoma da graça: pede sua intercessão maternal e conduz o fiel a Cristo, Verbo encarnado.',
    references: [
      TopicBibleReference(label: 'Lc 1,26-38', bookId: 'luk', chapter: 1, startVerse: 26, endVerse: 38),
      TopicBibleReference(label: 'Jo 2,1-11', bookId: 'jhn', chapter: 2, startVerse: 1, endVerse: 11),
      TopicBibleReference(label: 'Jo 19,25-27', bookId: 'jhn', chapter: 19, startVerse: 25, endVerse: 27),
    ],
    topicIds: ['maria','oracao','misericordia','fe'],
    artworkUrl: 'https://upload.wikimedia.org/wikipedia/commons/3/36/The_Coronation_of_the_Virgin_MET_DT11343.jpg',
    artworkCaption: 'A Coroação da Virgem · Annibale Carracci',
    fallbackAsset: 'assets/images/capa-oracao.webp',
  ),
  'oracao-fatima': PrayerEditorialInfo(
    origin: 'A breve oração “Ó meu Jesus” está ligada à mensagem de Fátima e à oração ensinada, segundo o testemunho dos pastorinhos, durante as aparições de 1917. É tradicionalmente rezada ao final de cada dezena do Rosário.',
    reflection: 'A súplica pede misericórdia para os pecadores e recorda a responsabilidade de interceder por todos. Sua prática está ligada à oração do Rosário e à conversão do coração.',
    references: [
      TopicBibleReference(label: 'Lc 23,33-43', bookId: 'luk', chapter: 23, startVerse: 33, endVerse: 43),
      TopicBibleReference(label: '1Tm 2,1-6', bookId: '1ti', chapter: 2, startVerse: 1, endVerse: 6),
      TopicBibleReference(label: 'Jo 3,16-17', bookId: 'jhn', chapter: 3, startVerse: 16, endVerse: 17),
    ],
    topicIds: ['misericordia','salvacao','oracao','pecado','maria'],
    artworkUrl: 'https://commons.wikimedia.org/wiki/Special:FilePath/Murillo,_Bartolom%C3%A9_Est%C3%A9ban_-_The_Madonna_of_the_Rosary_-_Google_Art_Project.jpg',
    artworkCaption: 'Nossa Senhora do Rosário · Bartolomé Esteban Murillo',
    fallbackAsset: 'assets/images/capa-oracao.webp',
  ),
  'sub-tuum-praesidium': PrayerEditorialInfo(
    origin: 'O Sub tuum praesidium é um dos mais antigos testemunhos conhecidos de invocação cristã à Mãe de Deus. Seu texto grego é preservado em um papiro antigo e a oração atravessou diferentes tradições litúrgicas do Oriente e do Ocidente.',
    reflection: 'A comunidade cristã recorre a Maria em meio às necessidades, pedindo proteção e auxílio. A oração testemunha uma devoção mariana antiga, sempre situada dentro da fé em Cristo.',
    references: [
      TopicBibleReference(label: 'Lc 1,42-45', bookId: 'luk', chapter: 1, startVerse: 42, endVerse: 45),
      TopicBibleReference(label: 'Jo 19,25-27', bookId: 'jhn', chapter: 19, startVerse: 25, endVerse: 27),
      TopicBibleReference(label: 'Ap 12,1-6', bookId: 'rev', chapter: 12, startVerse: 1, endVerse: 6),
    ],
    topicIds: ['maria','igreja','oracao','esperanca'],
    artworkUrl: 'https://upload.wikimedia.org/wikipedia/commons/3/36/The_Coronation_of_the_Virgin_MET_DT11343.jpg',
    artworkCaption: 'A Coroação da Virgem · Annibale Carracci',
    fallbackAsset: 'assets/images/capa-oracao.webp',
  ),
  'sao-miguel-arcanjo': PrayerEditorialInfo(
    origin: 'A oração a São Miguel foi difundida pelo Papa Leão XIII no contexto das preces rezadas após a Missa baixa a partir de 1886. Essas preces leoninas deixaram de ser obrigatórias na forma ordinária da Missa após a reforma litúrgica, mas a devoção permanece legítima.',
    reflection: 'A oração pede proteção espiritual e recorda a realidade do combate contra o mal. A vitória pertence a Deus; a invocação do arcanjo expressa confiança na ação divina e na fidelidade dos anjos.',
    references: [
      TopicBibleReference(label: 'Ap 12,7-12', bookId: 'rev', chapter: 12, startVerse: 7, endVerse: 12),
      TopicBibleReference(label: 'Jd 1,8-10', bookId: 'jud', chapter: 1, startVerse: 8, endVerse: 10),
      TopicBibleReference(label: 'Dn 10,12-14', bookId: 'dan', chapter: 10, startVerse: 12, endVerse: 14),
    ],
    topicIds: ['igreja','oracao','fe','salvacao'],
    artworkUrl: 'https://www.romaculta.com/assets/Uploads/guido-reni-michael-full.jpg',
    artworkCaption: 'São Miguel vence o mal · Guido Reni',
    fallbackAsset: 'assets/images/capa-igreja.webp',
  ),
  'regina-caeli': PrayerEditorialInfo(
    origin: 'O Regina Caeli é uma antiga antífona mariana pascal. A tradição litúrgica a reza no Tempo Pascal no lugar do Angelus, celebrando a Ressurreição de Cristo e a alegria de Maria.',
    reflection: 'A antífona une a alegria pascal da Igreja à alegria de Maria. O centro não é uma lembrança genérica, mas a proclamação: Cristo ressuscitou verdadeiramente.',
    references: [
      TopicBibleReference(label: 'Lc 24,1-12', bookId: 'luk', chapter: 24, startVerse: 1, endVerse: 12),
      TopicBibleReference(label: '1Cor 15,12-22', bookId: '1co', chapter: 15, startVerse: 12, endVerse: 22),
      TopicBibleReference(label: 'Jo 20,1-18', bookId: 'jhn', chapter: 20, startVerse: 1, endVerse: 18),
    ],
    topicIds: ['ressurreicao','maria','esperanca','fe'],
    artworkUrl: 'https://upload.wikimedia.org/wikipedia/commons/3/36/The_Coronation_of_the_Virgin_MET_DT11343.jpg',
    artworkCaption: 'A Coroação da Virgem · Annibale Carracci',
    fallbackAsset: 'assets/images/capa-amanhecer.webp',
  ),
};

PrayerEditorialInfo prayerEditorialFor(String prayerId) =>
    prayerEditorial[prayerId] ??
    const PrayerEditorialInfo(
      origin: 'Esta oração pertence à tradição de oração da Igreja e foi transmitida para alimentar a fé, a esperança e a caridade.',
      reflection: 'Reze com atenção, acolhendo as palavras e relacionando-as com a Palavra de Deus e a vida cristã.',
      references: [],
      topicIds: ['oracao'],
      fallbackAsset: 'assets/images/capa-oracao.webp',
    );
