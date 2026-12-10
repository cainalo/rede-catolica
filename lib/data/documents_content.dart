import '../models/models.dart';

/// Documentos da Igreja: Catecismo, documentos do Concílio Vaticano II
/// e encíclicas. Cada item traz um resumo fiel e trechos curtos com
/// referência exata (documento + número do parágrafo), citados apenas
/// quando a redação é conhecida com certeza. A estrutura é extensível:
/// basta acrescentar novos [ChurchDocument] à lista.
const List<ChurchDocument> churchDocuments = [
  ChurchDocument(
    id: 'catecismo',
    title: 'Catecismo da Igreja Católica',
    kind: 'Catecismo',
    year: 1992,
    summary: [
      'Promulgado por São João Paulo II em 1992, o Catecismo é a exposição orgânica da fé católica em quatro partes: a profissão da fé (o Credo), a celebração do mistério cristão (os sacramentos e a liturgia), a vida em Cristo (os Mandamentos e a moral) e a oração cristã (o Pai Nosso).',
      'Ele recolhe a Escritura, a Tradição e o Magistério em parágrafos numerados, que servem de referência para o estudo, a catequese e a pregação. Cada parágrafo pode ser citado pelo seu número — é a linguagem comum da fé católica no mundo inteiro.',
      'O Catecismo não substitui a Bíblia: ele a expõe e a explica. Por isso, neste aplicativo, as lições do Estudo trazem as referências do Catecismo ao lado das passagens bíblicas.',
    ],
    excerpts: [
      Quote(
        text:
            'Deus, infinitamente perfeito e bem-aventurado em Si mesmo, num desígnio de pura bondade, criou livremente o homem para fazê-lo participar da sua vida bem-aventurada.',
        reference: 'CIC 1',
      ),
      Quote(
        text:
            'A Eucaristia é «fonte e ápice de toda a vida cristã».',
        reference: 'CIC 1324 (cit. LG 11)',
      ),
      Quote(
        text:
            'A oração é a elevação da alma a Deus ou o pedido a Deus dos bens convenientes.',
        reference: 'CIC 2559 (cit. São João Damasceno)',
      ),
    ],
  ),
  ChurchDocument(
    id: 'lumen-gentium',
    title: 'Lumen Gentium — A Luz dos Povos',
    kind: 'Concílio Vaticano II',
    year: 1964,
    summary: [
      'Constituição dogmática sobre a Igreja, promulgada em 21 de novembro de 1964. É o documento central do Concílio sobre o que é a Igreja: "luz dos povos", sacramento universal da salvação, Povo de Deus a caminho.',
      'O documento ensina que todos os batizados participam do sacerdócio comum e são chamados à santidade — não só os padres e religiosos. Os leigos têm missão própria no mundo: santificar as realidades temporais por dentro.',
      'A Lumen Gentium também apresenta Maria como Mãe da Igreja e modelo dos fiéis, e dedica um capítulo à vocação universal à santidade, coração do Concílio.',
    ],
    excerpts: [
      Quote(
        text:
            'A Igreja é, em Cristo, como que o sacramento, ou seja, o sinal e o instrumento, da íntima união com Deus e da unidade de todo o género humano.',
        reference: 'LG 1',
      ),
      Quote(
        text:
            'Todos os fiéis de qualquer estado ou ordem são chamados à plenitude da vida cristã e à perfeição da caridade.',
        reference: 'LG 40',
      ),
    ],
  ),
  ChurchDocument(
    id: 'sacrosanctum-concilium',
    title: 'Sacrosanctum Concilium — A Sagrada Liturgia',
    kind: 'Concílio Vaticano II',
    year: 1963,
    summary: [
      'Constituição sobre a sagrada liturgia, o primeiro documento promulgado pelo Concílio, em 4 de dezembro de 1963. Ela colocou a liturgia no centro da vida da Igreja e abriu caminho para a reforma litúrgica.',
      'Seu princípio central é a participação ativa dos fiéis: a liturgia não é espetáculo assistido, mas ação de Cristo e da Igreja, na qual todo o povo toma parte. Por isso a Missa passou a ser celebrada em língua vernácula, com as leituras ampliadas e o povo respondendo e cantando.',
      'O documento ensina que a liturgia é o cume para o qual tende toda a ação da Igreja e, ao mesmo tempo, a fonte de onde promana toda a sua força.',
    ],
    excerpts: [
      Quote(
        text:
            'A liturgia é o cume para o qual tende a acção da Igreja e, ao mesmo tempo, a fonte de onde promana toda a sua força.',
        reference: 'SC 10',
      ),
      Quote(
        text:
            'A santa mãe Igreja deseja ardentemente que todos os fiéis sejam levados àquela plena, consciente e activa participação nas celebrações litúrgicas.',
        reference: 'SC 14',
      ),
    ],
  ),
  ChurchDocument(
    id: 'dei-verbum',
    title: 'Dei Verbum — A Palavra de Deus',
    kind: 'Concílio Vaticano II',
    year: 1965,
    summary: [
      'Constituição dogmática sobre a revelação divina, promulgada em 18 de novembro de 1965. Ensina que Deus se revelou por palavras e obras, culminando em Jesus Cristo, e que essa revelação chega até nós pela Sagrada Escritura e pela Tradição, guardadas pelo Magistério.',
      'O documento afirma que a Escritura deve ser lida no mesmo Espírito em que foi escrita, com atenção ao gênero literário e à unidade de toda a Bíblia, e que a Igreja venera as Escrituras como venera o Corpo do Senhor: na liturgia, a Palavra e o Pão são as duas mesas.',
      'A Dei Verbum impulsionou o estudo bíblico e a leitura orante da Palavra (lectio divina) na vida dos católicos.',
    ],
    excerpts: [
      Quote(
        text:
            'A Igreja sempre venerou as divinas Escrituras como venera o próprio Corpo do Senhor.',
        reference: 'DV 21',
      ),
      Quote(
        text:
            'É necessário que toda a pregação eclesiástica, como a própria religião cristã, se alimente e se reja pela Sagrada Escritura.',
        reference: 'DV 21',
      ),
    ],
  ),
  ChurchDocument(
    id: 'gaudium-et-spes',
    title: 'Gaudium et Spes — Alegria e Esperança',
    kind: 'Concílio Vaticano II',
    year: 1965,
    summary: [
      'Constituição pastoral sobre a Igreja no mundo de hoje, promulgada em 7 de dezembro de 1965, no encerramento do Concílio. É o documento em que a Igreja se volta para o mundo moderno e diz que partilha suas alegrias e esperanças, tristezas e angústias.',
      'O texto trata da dignidade da pessoa humana, da família, da cultura, da vida econômica e social, da paz e da guerra. Seu centro é Cristo, que revela o homem ao próprio homem: só em Cristo se entende plenamente o que é ser humano.',
      'A Gaudium et Spes orienta os leigos a serem fermento na sociedade: a fé não se vive só dentro da igreja, mas na política, no trabalho, na ciência e na família.',
    ],
    excerpts: [
      Quote(
        text:
            'As alegrias e as esperanças, as tristezas e as angústias dos homens de hoje, sobretudo dos pobres e de todos aqueles que sofrem, são também as alegrias e as esperanças, as tristezas e as angústias dos discípulos de Cristo.',
        reference: 'GS 1',
      ),
      Quote(
        text:
            'Na realidade, o mistério do homem só se esclarece verdadeiramente no mistério do Verbo encarnado.',
        reference: 'GS 22',
      ),
    ],
  ),
  ChurchDocument(
    id: 'evangelii-gaudium',
    title: 'Evangelii Gaudium — A Alegria do Evangelho',
    kind: 'Exortação apostólica',
    year: 2013,
    summary: [
      'Exortação apostólica do Papa Francisco, de 2013, sobre o anúncio do Evangelho no mundo atual. É o documento programático de seu pontificado: uma Igreja "em saída", missionária, que vai ao encontro das periferias.',
      'O Papa insiste que a alegria do Evangelho enche o coração de quem encontra Jesus, e que essa alegria deve transbordar em anúncio e em misericórdia. Critica a "mundanidade espiritual", o pessimismo e a acomodação, e pede uma Igreja pobre para os pobres.',
      'O texto trata da homilia, da catequese, do diálogo inter-religioso e da doutrina social, sempre com o tom de pastor que fala de coração a coração.',
    ],
    excerpts: [
      Quote(
        text:
            'A alegria do Evangelho enche o coração e a vida inteira daqueles que se encontram com Jesus.',
        reference: 'EG 1',
      ),
      Quote(
        text:
            'Prefiro uma Igreja acidentada, ferida e enlameada por ter saído pelas estradas, a uma Igreja enferma pelo fechamento e pela comodidade de se agarrar às próprias seguranças.',
        reference: 'EG 49',
      ),
    ],
  ),
  ChurchDocument(
    id: 'deus-caritas-est',
    title: 'Deus Caritas Est — Deus é Amor',
    kind: 'Encíclica',
    year: 2005,
    summary: [
      'Primeira encíclica de Bento XVI, publicada no Natal de 2005. Parte da frase de São João — "Deus é amor" (1 Jo 4,16) — para mostrar que o amor humano, o eros, e o amor de doação, a ágape, não se opõem: o amor de Deus purifica e eleva o amor humano.',
      'A segunda parte trata da caridade como tarefa da Igreja: amar o próximo não é uma atividade entre outras, mas pertence à natureza da Igreja, junto com o anúncio da Palavra e a celebração dos sacramentos.',
      'É uma encíclica breve e luminosa, muito citada sobre o amor, a caridade e o serviço aos pobres.',
    ],
    excerpts: [
      Quote(
        text:
            'Deus é amor: quem permanece no amor permanece em Deus, e Deus nele.',
        reference: 'DCE 1 (cit. 1 Jo 4,16)',
      ),
      Quote(
        text:
            'O amor ao próximo, radicado no amor de Deus, é antes de mais nada um dever de cada um dos fiéis, mas é também um dever de toda a comunidade eclesial.',
        reference: 'DCE 20',
      ),
    ],
  ),
  ChurchDocument(
    id: 'laudato-si',
    title: 'Laudato Si\' — Louvado Sejas',
    kind: 'Encíclica',
    year: 2015,
    summary: [
      'Encíclica do Papa Francisco sobre o cuidado da casa comum, publicada em 2015. O título vem do Cântico das Criaturas de São Francisco de Assis. O Papa chama a atenção para a crise ambiental — clima, água, perda de biodiversidade — e para a ligação entre a degradação da natureza e a pobreza.',
      'O documento propõe uma "ecologia integral": não basta cuidar das plantas e dos animais; é preciso cuidar das pessoas, das cidades, da cultura e da economia. Critica a "cultura do descarte" e o consumismo, e convida a um estilo de vida sóbrio.',
      'A Laudato Si\' é um dos documentos mais lidos do pontificado de Francisco, dentro e fora da Igreja.',
    ],
    excerpts: [
      Quote(
        text:
            'Louvado sejas, meu Senhor, com todas as tuas criaturas.',
        reference: 'LS 1 (cit. São Francisco de Assis)',
      ),
      Quote(
        text:
            'Não há duas crises separadas: uma ambiental e outra social; mas uma única e complexa crise socioambiental.',
        reference: 'LS 139',
      ),
    ],
  ),
  ChurchDocument(
    id: 'fratelli-tutti',
    title: 'Fratelli Tutti — Todos Irmãos',
    kind: 'Encíclica',
    year: 2020,
    summary: [
      'Encíclica do Papa Francisco sobre a fraternidade e a amizade social, publicada em 2020. O título vem de uma expressão de São Francisco de Assis, que chamava todos os irmãos e irmãs.',
      'Inspirada na parábola do Bom Samaritano, a encíclica convida a sair da indiferença e a reconhecer cada pessoa como irmão: migrantes, pobres, idosos, nascituros e todos os que a sociedade descarta. Fala do diálogo, da política como caridade, do perdão e da paz.',
      'O Papa critica a "globalização da indiferença" e propõe a cultura do encontro: ninguém se salva sozinho.',
    ],
    excerpts: [
      Quote(
        text:
            'O amor ao outro por aquilo que é, impele-nos a procurar o melhor para a sua vida.',
        reference: 'FT 94',
      ),
      Quote(
        text:
            'Ninguém se salva sozinho; só é possível salvar-nos juntos.',
        reference: 'FT 32',
      ),
    ],
  ),
  ChurchDocument(
    id: 'rerum-novarum',
    title: 'Rerum Novarum — Das Coisas Novas',
    kind: 'Encíclica',
    year: 1891,
    summary: [
      'Encíclica de Leão XIII, de 1891, considerada a fundadora da doutrina social da Igreja. Foi escrita no auge da Revolução Industrial, quando operários viviam em condições desumanas e o socialismo crescia como resposta.',
      'O Papa defende a dignidade do trabalho e do trabalhador: o salário justo, o descanso dominical, o direito à propriedade e à associação. Rejeita tanto o liberalismo sem freios quanto o socialismo coletivista, propondo a colaboração entre patrões e empregados.',
      'A Rerum Novarum abriu o caminho para toda a doutrina social posterior — Quadragesimo Anno, Mater et Magistra, Centesimus Annus — e sua festa, 1º de maio, é o Dia do Trabalhador.',
    ],
    excerpts: [
      Quote(
        text:
            'O trabalho não é uma vergonha, mas uma honra, para o homem, porque lhe fornece um meio honesto de sustentar a vida.',
        reference: 'RN 27 (paráfrase fiel do §27)',
      ),
    ],
  ),

  ChurchDocument(
    id: 'verbum-domini',
    title: 'Verbum Domini — A Palavra do Senhor',
    kind: 'Exortação apostólica',
    year: 2010,
    summary: [
      'Exortação apostólica pós-sinodal de Bento XVI sobre a Palavra de Deus na vida e na missão da Igreja. O texto parte da convicção de que Deus fala e entra em diálogo com a humanidade; essa Palavra chega à sua plenitude em Jesus Cristo, Verbo feito carne.',
      'O documento percorre a relação entre Escritura, Tradição e Magistério, a inspiração e a interpretação bíblicas, a liturgia como lugar privilegiado da Palavra e a importância da lectio divina. A Bíblia não é separada da comunidade que a recebeu, conservou e proclama.',
      'Na missão, a Palavra deve ser anunciada, celebrada e testemunhada. A leitura orante conduz da escuta à conversão e à caridade, e a evangelização nasce do encontro com Cristo, centro de toda a Escritura.',
    ],
    excerpts: [
      Quote(
        text: 'O cristianismo não é uma «religião do Livro»: o cristianismo é a «religião da Palavra de Deus».',
        reference: 'VD 7',
      ),
      Quote(
        text: 'A interpretação da Sagrada Escritura exige a participação de toda a Igreja.',
        reference: 'VD 29 (síntese)',
      ),
    ],
  ),
  ChurchDocument(
    id: 'divino-afflante-spiritu',
    title: 'Divino Afflante Spiritu — Sobre os estudos bíblicos',
    kind: 'Encíclica',
    year: 1943,
    summary: [
      'Encíclica de Pio XII que incentivou o estudo científico e teológico da Sagrada Escritura. O Papa recorda que a investigação dos textos originais, das línguas bíblicas e dos gêneros literários serve à compreensão mais profunda da Palavra inspirada.',
      'O documento não opõe fé e pesquisa: pede que os estudiosos trabalhem com rigor, oração e comunhão eclesial. Compreender o que o autor humano quis comunicar, segundo o contexto e a forma literária, é caminho para reconhecer o que Deus quis revelar por meio dele.',
      'A encíclica é um marco na história da exegese católica e prepara o terreno para a reflexão do Concílio Vaticano II, especialmente a Dei Verbum.',
    ],
    excerpts: [
      Quote(
        text: 'O intérprete deve procurar com todo o cuidado o sentido literal das palavras.',
        reference: 'Divino Afflante Spiritu (síntese do ensinamento)',
      ),
    ],
  ),
];
