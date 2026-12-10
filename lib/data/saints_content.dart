import '../models/models.dart';

/// Vida dos santos: 32 santos dos mais conhecidos, de várias épocas —
/// Apóstolos, mártires, Padres e Doutores da Igreja, fundadores e
/// santos brasileiros. Cada biografia traz fatos verificáveis;
/// detalhes incertos foram omitidos. As imagens são retratos
/// gerados em estilo clássico, guardados em `assets/images/santos/`.
///
/// A estrutura é extensível: basta acrescentar novos [Saint] à lista.
const List<Saint> saints = [
  Saint(
    id: 'pedro',
    name: 'São Pedro',
    feastMonth: 6,
    feastDay: 29,
    category: 'Apóstolo',
    years: 'c. 1 – 67',
    bio: [

          'Simão, pescador de Betsaida, irmão de André, foi chamado por Jesus às margens do lago da Galileia e recebeu o nome de Pedro, a pedra sobre a qual Cristo edificaria a sua Igreja (Mt 16,18). Foi o primeiro a confessar Jesus como o Cristo, o Filho do Deus vivo, e também o que, na noite da Paixão, o negou três vezes — e três vezes o Senhor o confirmou no amor (Jo 21,15-17).',

          'Depois de Pentecostes, Pedro pregou com ousadia em Jerusalém e presidiu a comunidade nascente. Segundo a tradição, morreu mártir em Roma, sob o imperador Nero, crucificado de cabeça para baixo, por não se julgar digno de morrer como o Mestre. Seu túmulo, sob a Basílica de São Pedro, no Vaticano, é lugar de peregrinação há quase dois mil anos. É o primeiro Papa e padroeiro da Igreja.',

    ],
    image: 'assets/images/santos/pedro.webp',
  ),
  Saint(
    id: 'paulo',
    name: 'São Paulo',
    feastMonth: 6,
    feastDay: 29,
    category: 'Apóstolo',
    years: 'c. 5 – 67',
    bio: [

          'Saulo de Tarso, fariseu zeloso, perseguia os cristãos até que, no caminho de Damasco, o Ressuscitado o derrubou do cavalo e lhe perguntou: "Saulo, Saulo, por que me persegues?" (At 9,4). Batizado por Ananias, tornou-se o Apóstolo das nações.',

          'Em três grandes viagens missionárias, Paulo anunciou o Evangelho por toda a bacia do Mediterrâneo e escreveu cartas que formam o coração do Novo Testamento: Romanos, Coríntios, Gálatas, Filipenses. Preso em Roma, foi decapitado por volta do ano 67, no mesmo período do martírio de Pedro. A Igreja celebra os dois apóstolos juntos no dia 29 de junho.',

    ],
    image: 'assets/images/santos/paulo.webp',
  ),
  Saint(
    id: 'joao',
    name: 'São João Evangelista',
    feastMonth: 12,
    feastDay: 27,
    category: 'Apóstolo',
    years: 'c. 6 – 100',
    bio: [

          'João, filho de Zebedeu e irmão de Tiago, era pescador quando Jesus o chamou. A tradição o chama "o discípulo amado": reclinou a cabeça sobre o peito do Senhor na Última Ceia e foi o único apóstolo que permaneceu ao pé da cruz, recebendo Maria como mãe (Jo 19,26-27).',

          'A ele a Igreja atribui o quarto Evangelho, três cartas e o Apocalipse. Viveu seus últimos anos em Éfeso, cuidando da Mãe de Jesus, e morreu já idoso, por volta do ano 100 — o único apóstolo a não morrer mártir. Seu Evangelho, com o prólogo "No princípio era o Verbo" (Jo 1,1), é uma das páginas mais altas da fé cristã.',

    ],
    image: 'assets/images/santos/joao.webp',
  ),
  Saint(
    id: 'tiago-maior',
    name: 'São Tiago Maior',
    feastMonth: 7,
    feastDay: 25,
    category: 'Apóstolo',
    years: 'séc. I',
    bio: [

          'Tiago, filho de Zebedeu e irmão de João, foi um dos três apóstolos presentes na Transfiguração e na agonia do Getsêmani. Jesus chamou os dois irmãos de "filhos do trovão", pelo temperamento ardente.',

          'Foi o primeiro apóstolo a dar a vida por Cristo: Herodes Agripa I mandou decapitá-lo em Jerusalém por volta do ano 44 (At 12,2). Segundo a tradição, seus restos foram levados para a Galícia, na Espanha, onde se ergueu a catedral de Santiago de Compostela — destino do Caminho de Santiago, percorrido por milhões de peregrinos.',

    ],
    image: 'assets/images/santos/tiago-maior.webp',
  ),
  Saint(
    id: 'andre',
    name: 'Santo André',
    feastMonth: 11,
    feastDay: 30,
    category: 'Apóstolo',
    years: 'séc. I',
    bio: [

          'André, irmão de Pedro, era discípulo de João Batista quando ouviu: "Eis o Cordeiro de Deus" (Jo 1,36). Foi o primeiro a seguir Jesus e logo levou a Ele o irmão Simão. No Evangelho, é André quem apresenta o menino dos cinco pães e dois peixes (Jo 6,8-9).',

          'Segundo a tradição, André anunciou o Evangelho na Grécia e foi crucificado em Patras numa cruz em forma de X, que leva o seu nome. É padroeiro da Escócia, da Rússia e da Grécia, e sua festa, em 30 de novembro, abre o tempo do Advento.',

    ],
    image: 'assets/images/santos/andre.webp',
  ),
  Saint(
    id: 'mateus',
    name: 'São Mateus',
    feastMonth: 9,
    feastDay: 21,
    category: 'Apóstolo',
    years: 'séc. I',
    bio: [

          'Mateus, também chamado Levi, era cobrador de impostos em Cafarnaum quando Jesus passou e lhe disse: "Segue-me" (Mt 9,9). Ele deixou tudo, levantou-se e o seguiu — e deu um banquete em sua casa, para o escândalo dos fariseus.',

          'A tradição antiga atribui a Mateus o primeiro Evangelho, escrito para mostrar aos judeus que Jesus é o Messias prometido, cumprindo as Escrituras. Depois de Pentecostes, teria anunciado o Evangelho no Oriente e morrido mártir. É padroeiro dos cobradores de impostos, dos banqueiros e dos contadores.',

    ],
    image: 'assets/images/santos/mateus.webp',
  ),
  Saint(
    id: 'tome',
    name: 'São Tomé',
    feastMonth: 7,
    feastDay: 3,
    category: 'Apóstolo',
    years: 'séc. I',
    bio: [

          'Tomé ficou conhecido pela dúvida: ausente quando o Ressuscitado apareceu aos discípulos, disse que só acreditaria se visse e tocasse as chagas. Oito dias depois, diante de Jesus, professou a maior confissão de fé do Evangelho: "Meu Senhor e meu Deus!" (Jo 20,28).',

          'Segundo a tradição, Tomé levou o Evangelho até a Índia, onde fundou comunidades cristãs que existem até hoje — os cristãos de São Tomé, no Malabar — e ali morreu mártir. É padroeiro da Índia e dos arquitetos.',

    ],
    image: 'assets/images/santos/tome.webp',
  ),
  Saint(
    id: 'judas-tadeu',
    name: 'São Judas Tadeu',
    feastMonth: 10,
    feastDay: 28,
    category: 'Apóstolo',
    years: 'séc. I',
    bio: [

          'Judas Tadeu, chamado "Tadeu" para distingui-lo de Judas Iscariotes, foi um dos Doze. Na Última Ceia, perguntou ao Senhor por que Ele se manifestaria aos discípulos e não ao mundo (Jo 14,22). A ele é atribuída a breve Carta de Judas, no Novo Testamento.',

          'Segundo a tradição, evangelizou a Pérsia com Simão, o Zelote, e ali os dois morreram mártires — por isso a Igreja os celebra juntos, em 28 de outubro. É invocado como padroeiro das causas impossíveis e desesperadas.',

    ],
    image: 'assets/images/santos/judas-tadeu.webp',
  ),
  Saint(
    id: 'jose',
    name: 'São José',
    feastMonth: 3,
    feastDay: 19,
    category: 'Esposo de Maria',
    years: 'séc. I a.C. – séc. I',
    bio: [

          'José, da casa de Davi, era carpinteiro em Nazaré e estava noivo de Maria quando o anjo lhe revelou que o filho gerado nela era obra do Espírito Santo (Mt 1,20). Homem justo e silencioso — o Evangelho não registra uma só palavra sua —, José acolheu Maria, deu nome ao Menino, protegeu a família na fuga para o Egito e sustentou Jesus com o trabalho de suas mãos.',

          'Pio IX o proclamou padroeiro da Igreja universal em 1870. São José é modelo dos pais de família, dos trabalhadores e dos que morrem bem: a tradição o apresenta morrendo assistido por Jesus e Maria. Sua festa é 19 de março; em 1º de maio, a Igreja celebra São José Operário.',

    ],
    image: 'assets/images/santos/jose.webp',
  ),
  Saint(
    id: 'joao-batista',
    name: 'São João Batista',
    feastMonth: 6,
    feastDay: 24,
    category: 'Precursor',
    years: 'séc. I a.C. – c. 30',
    bio: [

          'Filho de Zacarias e Isabel, João nasceu seis meses antes de Jesus e foi o Precursor anunciado pelos profetas. No deserto da Judeia, vestindo pele de camelo e alimentando-se de gafanhotos e mel silvestre, pregava: "Arrependei-vos, porque o Reino dos céus está próximo" (Mt 3,2). Batizou multidões no Jordão e, ao ver Jesus, apontou: "Eis o Cordeiro de Deus, que tira o pecado do mundo" (Jo 1,29).',

          'Denunciou o adultério de Herodes Antipas e foi preso e decapitado — martírio lembrado em 29 de agosto. A Igreja celebra seu nascimento, em 24 de junho, porque ele já nasceu santificado, e o chama o maior dos nascidos de mulher (Mt 11,11).',

    ],
    image: 'assets/images/santos/joao-batista.webp',
  ),
  Saint(
    id: 'maria-madalena',
    name: 'Santa Maria Madalena',
    feastMonth: 7,
    feastDay: 22,
    category: 'Discípula',
    years: 'séc. I',
    bio: [

          'Maria Madalena, de Magdala, foi liberta por Jesus de sete demônios (Lc 8,2) e tornou-se uma de suas discípulas mais fiéis, servindo-o com seus bens. Permaneceu ao pé da cruz quando quase todos fugiram e, na manhã da Páscoa, foi a primeira a ver o túmulo vazio e a encontrar o Ressuscitado, que a chamou pelo nome (Jo 20,16).',

          'Jesus a enviou aos apóstolos com o anúncio: "Eu vi o Senhor". Por isso a tradição a chama "apóstola dos apóstolos". Em 2016, o Papa Francisco elevou sua memória à categoria de festa, no mesmo nível dos apóstolos.',

    ],
    image: 'assets/images/santos/maria-madalena.webp',
  ),
  Saint(
    id: 'estevao',
    name: 'Santo Estêvão',
    feastMonth: 12,
    feastDay: 26,
    category: 'Mártir',
    years: 'séc. I',
    bio: [

          'Estêvão foi um dos sete diáconos escolhidos para servir às mesas e à pregação (At 6,5). "Cheio de graça e de poder", realizava sinais e prodígios, e ninguém podia resistir à sabedoria com que falava. Acusado de blasfêmia, defendeu-se diante do Sinédrio com um longo discurso sobre a história da salvação — e, vendo o céu aberto, exclamou ver "o Filho do Homem em pé à direita de Deus" (At 7,56).',

          'Foi apedrejado fora da cidade, rezando como o Mestre: "Senhor Jesus, recebe o meu espírito" e "Senhor, não lhes imputes este pecado". Entre os que assistiam estava Saulo, o futuro São Paulo. Estêvão é o protomártir, o primeiro a dar a vida por Cristo, celebrado no dia seguinte ao Natal.',

    ],
    image: 'assets/images/santos/estevao.webp',
  ),
  Saint(
    id: 'lourenco',
    name: 'São Lourenço',
    feastMonth: 8,
    feastDay: 10,
    category: 'Mártir',
    years: 'c. 225 – 258',
    bio: [

          'Lourenço era um dos sete diáconos de Roma, encarregado dos bens da Igreja e da assistência aos pobres. Quando o imperador Valeriano ordenou a perseguição, o prefeito exigiu que entregasse os tesouros da Igreja. Lourenço pediu três dias, reuniu os pobres, os doentes e os órfãos e apresentou-os ao prefeito, dizendo: "Eis os tesouros da Igreja".',

          'Foi condenado a morrer sobre uma grelha em brasa, em 10 de agosto de 258. A tradição conta que, no meio do suplício, disse com serenidade: "Já estou assado deste lado; virai-me e comei". É um dos mártires mais venerados de Roma e padroeiro dos diáconos e dos cozinheiros.',

    ],
    image: 'assets/images/santos/lourenco.webp',
  ),
  Saint(
    id: 'ines',
    name: 'Santa Inês',
    feastMonth: 1,
    feastDay: 21,
    category: 'Mártir',
    years: 'c. 291 – 304',
    bio: [

          'Inês era uma jovem romana de família nobre que, ainda adolescente, consagrara sua virgindade a Cristo. Recusou os pedidos de casamento, dizendo que já tinha um Esposo, e foi denunciada como cristã durante a perseguição de Diocleciano.',

          'A tradição conta que foi condenada ao martírio com cerca de treze anos, por volta do ano 304, e morreu firme na fé. Seu nome, que significa "cordeiro" em latim e "pura" em grego, ficou ligado à inocência e à coragem. É padroeira das jovens e das virgens, e sua festa é celebrada com a bênção dos cordeirinhos cuja lã faz os pálios dos arcebispos.',

    ],
    image: 'assets/images/santos/ines.webp',
  ),
  Saint(
    id: 'sebastiao',
    name: 'São Sebastião',
    feastMonth: 1,
    feastDay: 20,
    category: 'Mártir',
    years: 'c. 256 – 288',
    bio: [

          'Sebastião, nascido em Narbona e criado em Milão, era oficial da guarda do imperador Diocleciano e, em segredo, cristão. Aproveitava sua posição para visitar os cristãos presos, confortá-los e convertê-los. Denunciado, foi condenado a morrer crivado de flechas — imagem que se tornou uma das mais famosas da arte cristã.',

          'Sobreviveu às flechas e, recuperado, apresentou-se de novo ao imperador para repreendê-lo; foi então espancado até a morte, por volta do ano 288. É padroeiro dos soldados, dos atletas e contra as epidemias, e um dos santos mais populares do Brasil.',

    ],
    image: 'assets/images/santos/sebastiao.webp',
  ),
  Saint(
    id: 'agostinho',
    name: 'Santo Agostinho',
    feastMonth: 8,
    feastDay: 28,
    category: 'Doutor da Igreja',
    years: '354 – 430',
    bio: [

          'Agostinho nasceu em Tagaste, no norte da África, filho de Mônica, cristã fervorosa, e de Patrício, pagão. Jovem brilhante e inquieto, viveu anos longe da fé, buscando a verdade entre os maniqueus e a filosofia. Em Milão, ouviu as pregações de Santo Ambrósio e, no jardim, ao ouvir uma voz de criança — "Toma e lê" —, abriu as cartas de São Paulo e converteu-se. Foi batizado por Ambrósio em 387.',

          'Bispo de Hipona por 35 anos, Agostinho escreveu as Confissões, uma das maiores obras da literatura cristã, e A Cidade de Deus. É um dos maiores Doutores da Igreja e padroeiro dos que buscam a verdade. Sua festa é 28 de agosto, um dia depois da de sua mãe, Santa Mônica.',

    ],
    image: 'assets/images/santos/agostinho.webp',
  ),
  Saint(
    id: 'jeronimo',
    name: 'São Jerônimo',
    feastMonth: 9,
    feastDay: 30,
    category: 'Doutor da Igreja',
    years: 'c. 347 – 420',
    bio: [

          'Jerônimo, nascido na Dalmácia, foi um dos homens mais eruditos de seu tempo. Depois de estudar em Roma, retirou-se para o deserto da Síria e, mais tarde, fixou-se em Belém, onde passou os últimos 35 anos de vida estudando as Escrituras.',

          'Sua obra maior foi a Vulgata, a tradução da Bíblia para o latim a partir do hebraico e do grego, que serviu à Igreja por mais de mil anos. Dizia: "Ignorar as Escrituras é ignorar a Cristo". Temperamento forte e polemista, era também de uma humildade profunda diante da Palavra. É padroeiro dos estudiosos da Bíblia, dos tradutores e dos bibliotecários.',

    ],
    image: 'assets/images/santos/jeronimo.webp',
  ),
  Saint(
    id: 'tomas-aquino',
    name: 'São Tomás de Aquino',
    feastMonth: 1,
    feastDay: 28,
    category: 'Doutor da Igreja',
    years: '1225 – 1274',
    bio: [

          'Tomás nasceu numa família nobre do sul da Itália e, contra a vontade da família, entrou para a Ordem dos Dominicanos. Estudou em Paris com Santo Alberto Magno e tornou-se o maior teólogo da Idade Média.',

          'Sua obra-prima, a Suma Teológica, organizou toda a fé cristã num sistema de rara clareza, unindo a filosofia de Aristóteles à revelação. Perto do fim da vida, após uma experiência mística, disse que tudo o que escrevera lhe parecia palha diante do que vira. Morreu a caminho do Concílio de Lyon, em 1274. É o Doutor Angélico, padroeiro das escolas católicas e dos estudantes.',

    ],
    image: 'assets/images/santos/tomas-aquino.webp',
  ),
  Saint(
    id: 'francisco-assis',
    name: 'São Francisco de Assis',
    feastMonth: 10,
    feastDay: 4,
    category: 'Fundador',
    years: '1181 – 1226',
    bio: [

          'Francisco, filho de um rico comerciante de Assis, viveu uma juventude de festas e sonhos de glória militar até que, diante do crucifixo de São Damião, ouviu: "Francisco, vai e repara a minha Igreja". Renunciou à riqueza, abraçou a pobreza e começou a viver o Evangelho ao pé da letra.',

          'Fundou a Ordem dos Frades Menores, pregou a paz, compôs o Cântico das Criaturas e, em 1224, no monte Alverne, recebeu os estigmas da Paixão. Morreu em 1226, cantando, e foi canonizado dois anos depois. É o santo mais amado da Igreja, padroeiro da Itália e da ecologia, e sua festa é celebrada no mundo inteiro.',

    ],
    image: 'assets/images/santos/francisco-assis.webp',
  ),
  Saint(
    id: 'clara',
    name: 'Santa Clara',
    feastMonth: 8,
    feastDay: 11,
    category: 'Fundadora',
    years: '1193 – 1253',
    bio: [

          'Clara, de família nobre de Assis, ouviu Francisco pregar e decidiu segui-lo. Na noite do Domingo de Ramos de 1212, fugiu de casa e, na Porciúncula, recebeu o hábito e cortou os cabelos. Fundou a Ordem das Clarissas, vivendo em pobreza radical e oração contemplativa no mosteiro de São Damião.',

          'A tradição conta que, certa vez, diante de um ataque de soldados à cidade, Clara saiu com o ostensório e o exército recuou. Morreu em 1253, depois de quarenta anos de vida monástica, e foi canonizada dois anos depois. É padroeira da televisão, por sua devoção à Eucaristia.',

    ],
    image: 'assets/images/santos/clara.webp',
  ),
  Saint(
    id: 'antonio',
    name: 'Santo Antônio de Pádua',
    feastMonth: 6,
    feastDay: 13,
    category: 'Doutor da Igreja',
    years: '1195 – 1231',
    bio: [

          'Fernando de Bulhões nasceu em Lisboa e entrou para os agostinianos, mas, tocado pelo martírio de franciscanos no Marrocos, tornou-se frade menor e tomou o nome de Antônio. Destinado às missões, um naufrágio o levou à Itália, onde se revelou um pregador extraordinário.',

          'São Francisco o encarregou de ensinar teologia aos frades, e seus sermões, de clareza e ardor raros, converteram multidões. Morreu em Pádua, em 1231, com apenas 36 anos, e foi canonizado no ano seguinte. É Doutor da Igreja, padroeiro de Portugal e do Brasil, e o santo mais invocado para encontrar coisas perdidas — e, na devoção popular, um bom casamento.',

    ],
    image: 'assets/images/santos/antonio.webp',
  ),
  Saint(
    id: 'bento',
    name: 'São Bento',
    feastMonth: 7,
    feastDay: 11,
    category: 'Fundador',
    years: 'c. 480 – 547',
    bio: [

          'Bento nasceu em Núrsia, na Itália, e estudou em Roma, mas, decepcionado com a vida da cidade, retirou-se para uma gruta em Subiaco, onde viveu três anos como eremita. Discípulos se reuniram ao seu redor e, em 529, fundou o mosteiro de Monte Cassino.',

          'Ali escreveu a Regra, um equilíbrio admirável de oração, trabalho e leitura — "ora et labora" — que se tornou a base do monaquismo ocidental e ajudou a preservar a cultura e a fé na Europa após a queda do Império Romano. Morreu em 547, e sua irmã gêmea, Santa Escolástica, é celebrada em 10 de fevereiro. Bento é padroeiro da Europa.',

    ],
    image: 'assets/images/santos/bento.webp',
  ),
  Saint(
    id: 'teresa-avila',
    name: 'Santa Teresa de Ávila',
    feastMonth: 10,
    feastDay: 15,
    category: 'Doutora da Igreja',
    years: '1515 – 1582',
    bio: [

          'Teresa de Cepeda y Ahumada nasceu em Ávila, na Espanha, e entrou para o Carmelo aos 20 anos. Depois de anos de oração morna, uma experiência diante de uma imagem de Cristo sofredor transformou sua vida. Empreendeu a reforma da Ordem, fundando conventos de clausura austera, apesar de resistências e perseguições.',

          'Escreveu obras-primas da mística, como O Castelo Interior e o Caminho de Perfeição, e fundou 17 mosteiros. Morreu em Alba de Tormes, em 1582, dizendo: "Morro filha da Igreja". Foi a primeira mulher proclamada Doutora da Igreja, em 1970. Seu lema: "Nada te perturbe, nada te espante; tudo passa, Deus não muda".',

    ],
    image: 'assets/images/santos/teresa-avila.webp',
  ),
  Saint(
    id: 'teresinha',
    name: 'Santa Teresinha do Menino Jesus',
    feastMonth: 10,
    feastDay: 1,
    category: 'Doutora da Igreja',
    years: '1873 – 1897',
    bio: [

          'Teresa Martin nasceu em Alençon, na França, e entrou no Carmelo de Lisieux aos 15 anos. Não realizou grandes obras nem sofreu martírio: sua santidade foi a "pequena via" — fazer as coisas mais simples com imenso amor, como uma criança confiante nos braços do Pai.',

          'Morreu de tuberculose aos 24 anos, deixando a autobiografia História de uma Alma, que correu o mundo. Prometeu passar o céu fazendo bem na terra e derramando uma "chuva de rosas". Foi canonizada em 1925 e proclamada Doutora da Igreja em 1997, a mais jovem a receber o título. É padroeira das missões, com São Francisco Xavier.',

    ],
    image: 'assets/images/santos/teresinha.webp',
  ),
  Saint(
    id: 'padre-pio',
    name: 'São Padre Pio',
    feastMonth: 9,
    feastDay: 23,
    category: 'Confessor',
    years: '1887 – 1968',
    bio: [

          'Francesco Forgione nasceu em Pietrelcina, no sul da Itália, e tornou-se frade capuchinho com o nome de Pio. Em 1918, recebeu os estigmas — as chagas de Cristo nas mãos, nos pés e no lado —, que carregou por cinquenta anos. Viveu no convento de San Giovanni Rotondo, onde passava horas no confessionário e celebrava a Missa com profunda devoção.',

          'Sofreu incompreensões e investigações, que suportou em silêncio e obediência. Fundou o hospital Casa Sollievo della Sofferenza, "Casa do Alívio do Sofrimento". Morreu em 1968 e foi canonizado em 2002, por João Paulo II, diante de uma multidão imensa.',

    ],
    image: 'assets/images/santos/padre-pio.webp',
  ),
  Saint(
    id: 'joao-paulo-ii',
    name: 'São João Paulo II',
    feastMonth: 10,
    feastDay: 22,
    category: 'Papa',
    years: '1920 – 2005',
    bio: [

          'Karol Wojtyła nasceu em Wadowice, na Polônia, e perdeu a mãe, o irmão e o pai ainda jovem. Trabalhou numa pedreira durante a ocupação nazista, estudou em seminário clandestino e foi ordenado padre em 1946. Arcebispo de Cracóvia e cardeal, foi eleito Papa em 1978, o primeiro não italiano em mais de quatro séculos.',

          'Seu pontificado de 26 anos atravessou a queda do comunismo, criou as Jornadas Mundiais da Juventude, escreveu a encíclica sobre a misericórdia e pediu perdão pelos erros dos filhos da Igreja. Atingido por um atentado em 1981, perdoou o agressor. Morreu em 2005, e a multidão na Praça de São Pedro gritava "Santo subito!". Foi canonizado em 2014.',

    ],
    image: 'assets/images/santos/joao-paulo-ii.webp',
  ),
  Saint(
    id: 'dulce',
    name: 'Santa Dulce dos Pobres',
    feastMonth: 8,
    feastDay: 13,
    category: 'Religiosa',
    years: '1914 – 1992',
    bio: [

          'Maria Rita de Sousa Brito nasceu em Salvador, na Bahia, e desde jovem dedicava-se aos pobres. Entrou para as Irmãs Imaculadas Conceição da Mãe de Deus como Irmã Dulce e começou a acolher doentes e moradores de rua — primeiro no galinheiro do convento, depois em prédios ocupados.',

          'Fundou as Obras Sociais Irmã Dulce, hoje um dos maiores complexos de saúde filantrópicos do Brasil, que atende milhares de pessoas gratuitamente. Conhecida como o "Anjo Bom da Bahia", foi beatificada em 2011 e canonizada pelo Papa Francisco em 2019 — a primeira santa nascida no Brasil. Sua festa é 13 de agosto.',

    ],
    image: 'assets/images/santos/dulce.webp',
  ),
  Saint(
    id: 'anchieta',
    name: 'São José de Anchieta',
    feastMonth: 6,
    feastDay: 9,
    category: 'Missionário',
    years: '1534 – 1597',
    bio: [

          'José de Anchieta nasceu nas Ilhas Canárias e, aos 19 anos, veio para o Brasil como jesuíta, na segunda expedição da Companhia de Jesus. Viveu entre os índios, aprendeu o tupi e escreveu a primeira gramática dessa língua, além de catecismos, peças de teatro e poesias.',

          'Em 1554, participou da fundação da aldeia de São Paulo de Piratininga, origem da cidade de São Paulo. Foi o "Apóstolo do Brasil": catequizou, defendeu os índios, fundou aldeias e colégios, e compôs em tupi o poema à Virgem Maria. Morreu em 1597, no Espírito Santo, e foi canonizado em 2014.',

    ],
    image: 'assets/images/santos/anchieta.webp',
  ),
  Saint(
    id: 'paulina',
    name: 'Santa Paulina',
    feastMonth: 7,
    feastDay: 9,
    category: 'Fundadora',
    years: '1865 – 1942',
    bio: [

          'Amábile Lucia Visintainer nasceu na Itália e emigrou com a família para Santa Catarina, no Brasil. Aos 25 anos, com uma amiga, começou a cuidar de uma mulher doente e abandonada; assim nasceu, em 1890, a Congregação das Irmãzinhas da Imaculada Conceição, a primeira fundada no Brasil.',

          'Madre Paulina dedicou a vida aos pobres, aos doentes e às crianças, abrindo escolas e hospitais pelo país. Morreu em 1942 e foi canonizada em 2002, por João Paulo II — a primeira santa canonizada que viveu no Brasil. Seu santuário fica em Nova Trento (SC).',

    ],
    image: 'assets/images/santos/paulina.webp',
  ),
  Saint(
    id: 'frei-galvao',
    name: 'São Frei Galvão',
    feastMonth: 10,
    feastDay: 25,
    category: 'Religioso',
    years: '1739 – 1822',
    bio: [

          'Antônio de Sant\'Anna Galvão nasceu em Guaratinguetá (SP), filho de família rica, e tornou-se franciscano. Foi o construtor do Mosteiro da Luz, em São Paulo, onde viveu com as irmãs concepcionistas que ajudou a fundar.',

          'Ficou conhecido pelas "pílulas de Frei Galvão": pedacinhos de papel com uma oração à Virgem Maria, enrolados, que ele entregava aos doentes e que, segundo a devoção popular, operavam curas. Morreu em 1822 e foi canonizado em 2007, por Bento XVI — o primeiro santo nascido no Brasil.',

    ],
    image: 'assets/images/santos/frei-galvao.webp',
  ),
  Saint(
    id: 'monica',
    name: 'Santa Mônica',
    feastMonth: 8,
    feastDay: 27,
    category: 'Mãe',
    years: '331 – 387',
    bio: [

          'Mônica nasceu em Tagaste, no norte da África, casou-se com Patrício, homem de temperamento difícil, e foi mãe de Agostinho. Durante anos, rezou e chorou pela conversão do filho, que vivia longe da fé. Um bispo lhe disse as palavras que a confortaram: "É impossível que se perca o filho de tantas lágrimas".',

          'Em 386, Agostinho converteu-se e foi batizado; no ano seguinte, Mônica morreu em Óstia, a caminho da África, dizendo ao filho que nada mais a prendia a este mundo. Agostinho contou sua vida nas Confissões e a chamou de santa. É padroeira das mães que rezam pelos filhos.',

    ],
    image: 'assets/images/santos/monica.webp',
  ),
  Saint(
    id: 'inacio',
    name: 'Santo Inácio de Loyola',
    feastMonth: 7,
    feastDay: 31,
    category: 'Fundador',
    years: '1491 – 1556',
    bio: [

          'Inácio de Loyola, fidalgo basco e soldado, foi ferido por uma bala de canhão no cerco de Pamplona, em 1521. Durante a longa convalescença, sem romances de cavalaria para ler, leu a vida de Cristo e dos santos — e percebeu que os pensamentos de Deus lhe deixavam uma alegria duradoura, diferente das vaidades do mundo.',

          'Converteu-se, peregrinou a Jerusalém e, em Paris, reuniu os primeiros companheiros com quem fundou a Companhia de Jesus, em 1540. Escreveu os Exercícios Espirituais, um método de oração que formou gerações. Os jesuítas se espalharam pelo mundo, fundando escolas e missões — inclusive no Brasil, com Anchieta e Nóbrega.',

    ],
    image: 'assets/images/santos/inacio.webp',
  ),
];
