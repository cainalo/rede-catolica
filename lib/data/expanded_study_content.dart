import '../models/models.dart';

/// Módulos de formação aprofundada, separados do índice inicial para
/// manter a organização editorial por grandes áreas.
const List<StudyTrack> expandedStudyModules = [
  StudyTrack(
    id: 'm-sacramentos',
    title: 'Os sete sacramentos',
    description: 'A vida sacramental da Igreja: sinais eficazes da graça de Cristo, organizados segundo a iniciação cristã, a cura e o serviço da comunhão.',
    cover: 'assets/images/capa-velas.webp',
    lessons: [
      Lesson(id: 'm-sacramentos-batismo', title: 'Batismo: nascer da água e do Espírito', minutes: 13, cover: 'assets/images/capa-velas.webp',
        body: [
          "O Batismo é a porta de entrada para a vida cristã e o fundamento da comunhão sacramental. Instituído por Cristo, é celebrado com água e com a invocação do Pai, do Filho e do Espírito Santo. Não é somente uma declaração pública de fé: nele Deus perdoa os pecados, comunica a vida nova e incorpora o batizado ao Corpo de Cristo.",
          "A Igreja batiza crianças porque a graça é dom gratuito e não depende de uma conquista intelectual prévia. Os pais e padrinhos assumem o compromisso de educá-las na fé, enquanto a comunidade acolhe o novo membro. Adultos recebem preparação catequética e professam pessoalmente a fé antes do sacramento.",
          "O caráter batismal é indelével, por isso o Batismo é recebido uma única vez. A vida batismal, porém, precisa crescer: renovar as promessas, participar da Eucaristia, lutar contra o pecado, praticar a caridade e testemunhar o Evangelho são modos concretos de viver aquilo que Deus iniciou no sacramento."
        ],
        quotes: [Quote(text: "Ide, pois, e fazei discípulos de todos os povos, batizando-os em nome do Pai e do Filho e do Espírito Santo.", reference: "Mt 28,19"), Quote(text: "Todos nós fomos batizados num só Espírito para formar um só corpo.", reference: "1Cor 12,13"), Quote(text: "Catecismo da Igreja Católica, 1213–1284", reference: "CIC 1213–1284")],
        questions: ["O que significa viver diariamente a identidade recebida no Batismo?", "Como a comunidade ajuda alguém a amadurecer na fé?", "Quais promessas batismais preciso renovar concretamente?"]),
      Lesson(id: 'm-sacramentos-confirmacao', title: 'Confirmação: dom e missão do Espírito', minutes: 12, cover: 'assets/images/capa-igreja.webp',
        body: [
          "A Confirmação aperfeiçoa a graça batismal e fortalece o vínculo com a Igreja. O sacramento comunica de modo especial o dom do Espírito Santo, para que o cristão testemunhe Cristo com palavras e obras e participe com maior responsabilidade da missão eclesial.",
          "Nos Atos dos Apóstolos, os apóstolos impõem as mãos sobre os batizados para que recebam o Espírito Santo. A tradição da Igreja reconheceu nesse gesto uma raiz bíblica do sacramento. Na celebração latina, o bispo ou ministro delegado unge a fronte com o santo crisma e pronuncia a fórmula sacramental.",
          "A Confirmação não é uma formatura nem um prêmio por comportamento perfeito. É dom de Deus e compromisso missionário. Seus frutos devem aparecer na coragem de professar a fé, na unidade com a Igreja, no discernimento dos carismas e no serviço ao próximo."
        ],
        quotes: [Quote(text: "Recebereis a força do Espírito Santo, que virá sobre vós, e sereis minhas testemunhas.", reference: "At 1,8"), Quote(text: "Recebei o selo do Espírito Santo, o dom de Deus.", reference: "Rito da Confirmação; cf. Ef 1,13"), Quote(text: "Catecismo da Igreja Católica, 1285–1321", reference: "CIC 1285–1321")],
        questions: ["Que forma de testemunho cristão o Espírito me pede hoje?", "Como posso discernir e colocar meus dons a serviço?", "Por que a Confirmação está ligada à missão e à comunhão eclesial?"]),
      Lesson(id: 'm-sacramentos-eucaristia', title: 'Eucaristia: fonte e ápice da vida cristã', minutes: 15, cover: 'assets/images/capa-palavra.webp',
        body: [
          "Na Última Ceia, Jesus tomou o pão e o cálice, deu graças e os entregou aos discípulos como seu Corpo e Sangue. Mandou que a Igreja celebrasse esse memorial. A Eucaristia é o próprio Cristo presente e oferecido sacramentalmente; não é uma lembrança vazia nem uma repetição da cruz.",
          "Na oração eucarística, a Igreja dá graças ao Pai, invoca o Espírito Santo e recorda sacramentalmente a Páscoa do Filho. Pela consagração, a substância do pão e do vinho torna-se o Corpo e o Sangue de Cristo, permanecendo as aparências sensíveis. Essa conversão é chamada transubstanciação.",
          "A comunhão une o fiel a Cristo e fortalece a unidade da Igreja. Por isso, a participação exige fé, preparação e disposição de viver em caridade. A adoração eucarística nasce da mesma fé na presença real e deve conduzir de volta à celebração litúrgica e ao serviço concreto."
        ],
        quotes: [Quote(text: "Isto é o meu corpo, que é dado por vós; fazei isto em memória de mim.", reference: "Lc 22,19"), Quote(text: "O cálice de bênção que abençoamos não é comunhão com o sangue de Cristo?", reference: "1Cor 10,16"), Quote(text: "Catecismo da Igreja Católica, 1322–1419", reference: "CIC 1322–1419")],
        questions: ["O que significa participar da Missa como ação de toda a Igreja?", "Por que a presença real conduz à adoração e à caridade?", "Como preparar o coração para a Comunhão?"]),
      Lesson(id: 'm-sacramentos-reconciliacao', title: 'Penitência: reconciliação e retorno ao Pai', minutes: 13, cover: 'assets/images/capa-amanhecer.webp',
        body: [
          "O sacramento da Penitência é o caminho ordinário de reconciliação com Deus e com a Igreja para o cristão que caiu em pecado depois do Batismo. Cristo ressuscitado confiou aos apóstolos o ministério do perdão, e a Igreja o exerce por meio do sacerdote, que age em nome de Cristo.",
          "A celebração inclui contrição, confissão dos pecados, propósito de emenda, absolvição e satisfação. A contrição é dor pelo pecado e rejeição do mal cometido; a confissão manifesta com sinceridade aquilo que pesa na consciência; a satisfação procura reparar, na medida possível, o dano causado.",
          "O sacramento não é tribunal de humilhação, mas encontro com a misericórdia que restaura. A absolvição não torna o pecado irrelevante: liberta para uma vida nova e responsável. A penitência recebida deve ser cumprida, e a reconciliação inspira também gestos concretos de reparação e mudança."
        ],
        quotes: [Quote(text: "Recebei o Espírito Santo. A quem perdoardes os pecados, serão perdoados.", reference: "Jo 20,22-23"), Quote(text: "Haverá alegria no céu por um só pecador que se converte.", reference: "Lc 15,7"), Quote(text: "Catecismo da Igreja Católica, 1422–1498", reference: "CIC 1422–1498")],
        questions: ["Por que a contrição precisa incluir um propósito real de mudança?", "Que reparação pode acompanhar meu arrependimento?", "Como a experiência do perdão pode tornar-me mais misericordioso?"]),
      Lesson(id: 'm-sacramentos-uncao', title: 'Unção dos Enfermos: Cristo junto ao sofrimento', minutes: 11, cover: 'assets/images/capa-velas.webp',
        body: [
          "A Unção dos Enfermos é destinada aos fiéis que começam a estar em perigo por doença grave ou velhice. Não é apenas para os últimos instantes de vida e não deve ser confundida com um anúncio de morte iminente. É sacramento de fortalecimento, paz e união com Cristo no sofrimento.",
          "A Carta de Tiago recomenda que o enfermo chame os presbíteros da Igreja para que orem sobre ele e o unjam em nome do Senhor. O rito inclui oração da Igreja e unção com óleo abençoado. Quando possível, a celebração pode ser acompanhada da Penitência e da Eucaristia.",
          "O sacramento pode conceder perdão dos pecados quando o enfermo não pôde confessar, alívio espiritual e, se for para a salvação, até mesmo recuperação da saúde. A cura física não é prometida automaticamente. O essencial é que a pessoa seja confiada à misericórdia de Deus e unida à Páscoa de Cristo."
        ],
        quotes: [Quote(text: "Está alguém enfermo? Chame os presbíteros da Igreja, e estes façam oração sobre ele, ungindo-o com óleo em nome do Senhor.", reference: "Tg 5,14"), Quote(text: "Catecismo da Igreja Católica, 1499–1532", reference: "CIC 1499–1532")],
        questions: ["Por que a Unção não deve ser adiada até os últimos minutos?", "Como a comunidade pode acompanhar quem sofre?", "O que significa unir o sofrimento ao de Cristo?"]),
      Lesson(id: 'm-sacramentos-ordem', title: 'Ordem: serviço apostólico e pastoral', minutes: 12, cover: 'assets/images/capa-igreja.webp',
        body: [
          "O sacramento da Ordem configura alguns fiéis a Cristo para servir a Igreja como bispos, presbíteros e diáconos. Não é promoção social nem poder para benefício próprio: é consagração para o serviço da Palavra, da liturgia, da caridade e da unidade do povo de Deus.",
          "O Novo Testamento testemunha a imposição das mãos e a oração para confiar ministérios. Na sucessão apostólica, os bispos recebem a plenitude do sacramento; os presbíteros cooperam com eles no ministério sacerdotal; os diáconos são ordenados para o serviço, especialmente da liturgia, da Palavra e da caridade.",
          "O ministério ordenado existe para edificar o sacerdócio comum dos batizados, não para substituí-lo. A Igreja discerne vocações, forma candidatos e confere a Ordem por meio da imposição das mãos e da oração consecratória. O celibato latino é disciplina eclesiástica venerável, distinta da natureza essencial do sacramento."
        ],
        quotes: [Quote(text: "Fazei isto em memória de mim.", reference: "Lc 22,19"), Quote(text: "Apascentai o rebanho de Deus que vos foi confiado.", reference: "1Pd 5,2"), Quote(text: "Catecismo da Igreja Católica, 1536–1600", reference: "CIC 1536–1600")],
        questions: ["Como o ministério ordenado deve manifestar o serviço de Cristo?", "Por que a vocação sacerdotal exige formação e discernimento?", "Como os leigos participam da missão comum da Igreja?"]),
      Lesson(id: 'm-sacramentos-matrimonio', title: 'Matrimônio: aliança e vocação familiar', minutes: 12, cover: 'assets/images/capa-comunidade.webp',
        body: [
          "O Matrimônio é a aliança pela qual homem e mulher constituem entre si uma comunhão de toda a vida, ordenada ao bem dos cônjuges e à geração e educação dos filhos. Entre batizados, Cristo elevou essa união à dignidade de sacramento, sinal de sua aliança fiel com a Igreja.",
          "O consentimento livre dos esposos é o elemento humano indispensável: ninguém pode ser obrigado a casar. A fidelidade, a unidade, a abertura à vida e o compromisso de cuidado mútuo pertencem à verdade do matrimônio. A graça sacramental acompanha os cônjuges na alegria, nas dificuldades, no perdão e na educação dos filhos.",
          "A família cristã é chamada a ser Igreja doméstica, lugar de oração, transmissão da fé, hospitalidade e serviço. A indissolubilidade não é desprezo das situações de sofrimento; é o reconhecimento da seriedade da aliança e do dom de Cristo, que sustenta o amor. A Igreja acompanha os casais e procura proteger a dignidade de todos os envolvidos."
        ],
        quotes: [Quote(text: "O que Deus uniu, o homem não separe.", reference: "Mc 10,9"), Quote(text: "Maridos, amai vossas mulheres, como Cristo amou a Igreja.", reference: "Ef 5,25"), Quote(text: "Catecismo da Igreja Católica, 1601–1666", reference: "CIC 1601–1666")],
        questions: ["Como a fidelidade se torna concreta no cotidiano?", "Por que o consentimento livre é essencial ao matrimônio?", "De que modo a família pode transmitir a fé por seu testemunho?"]),
    ],
  ),
  StudyTrack(
    id: 'm-historia',
    title: 'História da Igreja',
    description: 'Da comunidade apostólica à Igreja contemporânea: expansão missionária, concílios, santos, reformas, conflitos e contribuição para a cultura.',
    cover: 'assets/images/capa-igreja.webp',
    lessons: [
      Lesson(id: 'm-historia-apostolica', title: 'Pentecostes e a Igreja apostólica', minutes: 13, cover: 'assets/images/capa-amanhecer.webp',
        body: [
          "A Igreja nasce da missão de Cristo e se manifesta publicamente em Pentecostes, quando o Espírito Santo fortalece os apóstolos para anunciar a Ressurreição. A comunidade de Jerusalém persevera na doutrina apostólica, na comunhão, na fração do pão e nas orações. A expansão para além do mundo judaico acontece por ação missionária e discernimento apostólico.",
          "Os Atos dos Apóstolos mostram conflitos concretos: a assistência às viúvas, a admissão dos gentios, a relação com a Lei mosaica e a necessidade de preservar a unidade. O chamado Concílio de Jerusalém é um marco de discernimento eclesial: a missão universal não exige que os convertidos gentios assumam toda a legislação ritual judaica.",
          "As primeiras comunidades se organizam em torno da pregação, do Batismo, da Eucaristia e do cuidado pastoral. A sucessão dos ministérios e a transmissão da fé apostólica se tornam fundamentais à medida que a Igreja cresce em cidades e regiões diferentes."
        ],
        quotes: [Quote(text: "Eram perseverantes no ensinamento dos apóstolos, na comunhão fraterna, na fração do pão e nas orações.", reference: "At 2,42"), Quote(text: "Pareceu bem ao Espírito Santo e a nós...", reference: "At 15,28"), Quote(text: "Catecismo da Igreja Católica, 751–769", reference: "CIC 751–769")],
        questions: ["Que elementos da comunidade apostólica permanecem essenciais hoje?", "Como a Igreja discerniu a missão aos povos?", "Por que a unidade exige oração, diálogo e decisão comum?"]),
      Lesson(id: 'm-historia-perseguicoes', title: 'Perseguições, mártires e testemunho', minutes: 12, cover: 'assets/images/capa-velas.webp',
        body: [
          "Nos primeiros séculos, os cristãos viveram períodos de hostilidade e perseguição em diferentes regiões do Império Romano. As situações variaram conforme o imperador, a cidade e o contexto político; não houve uma perseguição única e contínua durante todo o período. A recusa de cultuar os deuses cívicos e o imperador podia ser interpretada como ameaça à ordem religiosa e social.",
          "Os mártires testemunharam a fidelidade a Cristo até a morte. Seus relatos, inscrições e memórias litúrgicas ajudaram a formar a identidade das comunidades. A veneração dos mártires não substitui a adoração devida somente a Deus; reconhece a obra da graça em pessoas que deram testemunho extremo da fé.",
          "A Igreja também desenvolveu formas de disciplina e cuidado dos que haviam renunciado à fé sob pressão. A questão dos lapsi mostrou a necessidade de unir a verdade sobre a gravidade da apostasia à misericórdia e à possibilidade de reconciliação. A história antiga revela uma Igreja que precisou discernir pastoralmente em meio a provações reais."
        ],
        quotes: [Quote(text: "Sê fiel até à morte, e eu te darei a coroa da vida.", reference: "Ap 2,10"), Quote(text: "Se nos perseguiram a mim, também vos perseguirão.", reference: "Jo 15,20"), Quote(text: "Lumen Gentium, 42", reference: "Lumen Gentium 42")],
        questions: ["O que distingue martírio cristão de violência religiosa?", "Como a Igreja uniu penitência e misericórdia ao acolher os lapsi?", "Que formas de testemunho fiel são exigidas hoje?"]),
      Lesson(id: 'm-historia-concilios', title: 'Os primeiros concílios e a linguagem da fé', minutes: 14, cover: 'assets/images/capa-igreja.webp',
        body: [
          "Quando a Igreja deixou de ser perseguida pelo Estado e ganhou liberdade pública, surgiram também novos desafios teológicos. Os concílios ecumênicos reuniram bispos para discernir questões que afetavam a confissão da fé apostólica. Eles não inventaram outro Cristo: procuraram expressar com precisão aquilo que a Igreja recebeu e celebra.",
          "Niceia, em 325, confessou que o Filho é consubstancial ao Pai, rejeitando a ideia de que fosse uma criatura. Constantinopla, em 381, reafirmou a divindade do Espírito Santo. Éfeso, em 431, protegeu a verdade da unidade pessoal de Cristo ao confessar Maria como Mãe de Deus; Calcedônia, em 451, professou o único Cristo em duas naturezas, divina e humana.",
          "A linguagem filosófica foi usada para servir à fé, não para substituir a Escritura. A história dos concílios mostra debates difíceis, decisões que exigiram recepção e o esforço da Igreja para conservar simultaneamente a divindade e a humanidade de Jesus e a unidade do Deus trino."
        ],
        quotes: [Quote(text: "A Palavra era Deus.", reference: "Jo 1,1"), Quote(text: "Nele habita corporalmente toda a plenitude da divindade.", reference: "Cl 2,9"), Quote(text: "Catecismo da Igreja Católica, 464–469; 242–248", reference: "CIC 464–469; 242–248")],
        questions: ["Por que foi necessário usar termos como consubstancial?", "Como os concílios servem à transmissão da fé apostólica?", "Qual a importância de confessar Jesus verdadeiro Deus e verdadeiro homem?"]),
      Lesson(id: 'm-historia-padres', title: 'Padres da Igreja, monges e evangelização', minutes: 13, cover: 'assets/images/capa-palavra.webp',
        body: [
          "Os Padres da Igreja foram pastores e mestres dos primeiros séculos cuja doutrina e santidade tiveram influência decisiva na transmissão da fé. Entre eles estão Inácio de Antioquia, Irineu de Lião, Atanásio, Basílio, Gregório de Nazianzo, Ambrósio, Jerônimo, Agostinho e muitos outros. Eles interpretaram a Escritura, defenderam a fé e responderam às questões de seu tempo.",
          "A vida monástica surgiu em formas eremíticas e comunitárias, no Oriente e no Ocidente. Monges e monjas buscaram a conversão do coração, a oração, o trabalho e a vida fraterna. A Regra de São Bento tornou-se uma referência duradoura para o monaquismo ocidental e para a organização de comunidades de oração e serviço.",
          "A evangelização da Europa e de outras regiões ocorreu por missionários, monges, bispos e comunidades locais. O processo foi diverso e por vezes ligado a poderes políticos; por isso, deve ser estudado com atenção tanto à ação evangelizadora quanto às ambiguidades históricas. A contribuição cristã para a liturgia, a educação, a assistência e a cultura foi real, sem tornar cada agente histórico imune a críticas."
        ],
        quotes: [Quote(text: "A palavra de Cristo habite em vós com toda a sua riqueza.", reference: "Cl 3,16"), Quote(text: "Combati o bom combate, terminei a corrida, guardei a fé.", reference: "2Tm 4,7"), Quote(text: "Dei Verbum, 23", reference: "Dei Verbum 23")],
        questions: ["Como os Padres uniram estudo da Escritura e cuidado pastoral?", "Que valores monásticos ainda podem fecundar a vida cristã?", "Como estudar a evangelização sem idealizar nem desqualificar os agentes históricos?"]),
      Lesson(id: 'm-historia-medieval', title: 'A Igreja medieval: mosteiros, universidades e reforma', minutes: 14, cover: 'assets/images/capa-comunidade.webp',
        body: [
          "A Idade Média não foi um bloco uniforme nem um período sem pensamento. Em séculos e regiões diferentes, mosteiros conservaram e copiaram manuscritos, comunidades desenvolveram formas de assistência, e escolas catedralícias contribuíram para o nascimento das universidades. A teologia escolástica buscou articular fé e razão, tendo entre seus mestres Anselmo, Boaventura e Tomás de Aquino.",
          "A Igreja medieval também esteve profundamente ligada às estruturas políticas de seu tempo. Papas, bispos, reis e imperadores disputaram jurisdição e influência; houve conflitos, abusos e reformas. Movimentos de renovação monástica e pastoral procuraram combater simonia, corrupção do clero e fragilidade da disciplina eclesiástica.",
          "A arte, a arquitetura, a música, a liturgia, a filosofia e a assistência aos pobres foram profundamente marcadas pelo cristianismo. Estudar essa herança exige reconhecer a riqueza espiritual e cultural, mas também analisar criticamente as relações entre poder temporal e autoridade eclesiástica."
        ],
        quotes: [Quote(text: "A fé procura compreender.", reference: "Santo Anselmo, Proslogion, prólogo"), Quote(text: "A graça não destrói a natureza, mas a aperfeiçoa.", reference: "Princípio escolástico, associado à tradição tomista"), Quote(text: "Fides et Ratio, 43–44", reference: "Fides et Ratio 43–44")],
        questions: ["Como mosteiros e universidades contribuíram para a cultura europeia?", "Por que a reforma da Igreja foi necessária em diferentes épocas?", "Como distinguir a missão espiritual da Igreja de sua associação ao poder político?"]),
      Lesson(id: 'm-historia-reformas', title: 'Cismas, Reforma e Concílio de Trento', minutes: 14, cover: 'assets/images/capa-igreja.webp',
        body: [
          "A ruptura entre Oriente e Ocidente foi resultado de um longo processo de tensões culturais, políticas, litúrgicas e teológicas. O ano de 1054 tornou-se um marco simbólico, mas a separação amadureceu ao longo de séculos e teve episódios posteriores que aprofundaram a distância. A Igreja Católica continua buscando a restauração da plena comunhão com as Igrejas orientais.",
          "No século XVI, a Reforma protestante surgiu num contexto de crise e pedidos de renovação. Houve controvérsias doutrinais sobre autoridade, sacramentos, justificação e vida eclesial, além de abusos e escândalos que exigiam correção. A resposta católica incluiu o Concílio de Trento, reformas disciplinares, renovação da formação clerical, catequese e novas expressões de santidade e missão.",
          "A história católica desse período não deve reduzir todos os reformadores a caricaturas nem esconder os problemas que pediam reforma. É preciso distinguir a doutrina da Igreja das falhas de seus membros e reconhecer que a renovação foi espiritual, teológica, litúrgica e institucional. A fidelidade à tradição pode caminhar com correção de abusos e aprofundamento."
        ],
        quotes: [Quote(text: "Que todos sejam um, como tu, Pai, estás em mim e eu em ti.", reference: "Jo 17,21"), Quote(text: "A verdade vos libertará.", reference: "Jo 8,32"), Quote(text: "Unitatis Redintegratio, 1–4", reference: "Unitatis Redintegratio 1–4")],
        questions: ["Quais fatores históricos contribuíram para a separação entre Oriente e Ocidente?", "Como distinguir reforma legítima, abuso e ruptura doutrinal?", "Por que o diálogo ecumênico exige verdade e caridade?"]),
      Lesson(id: 'm-historia-contemporanea', title: 'A Igreja contemporânea e o Concílio Vaticano II', minutes: 15, cover: 'assets/images/capa-amanhecer.webp',
        body: [
          "Nos séculos XIX e XX, a Igreja enfrentou revoluções políticas, industrialização, secularização, guerras mundiais, ideologias totalitárias e transformações culturais profundas. O Magistério desenvolveu a doutrina social, defendeu a dignidade humana e refletiu sobre liberdade religiosa, trabalho, família, paz e justiça.",
          "O Concílio Vaticano II, celebrado entre 1962 e 1965, não fundou outra Igreja nem revogou o depósito da fé. Foi um concílio pastoral e doutrinal que aprofundou a compreensão da Igreja como Povo de Deus, renovou a reflexão sobre a liturgia, a Revelação, a missão, o ecumenismo e o diálogo com o mundo contemporâneo.",
          "A recepção do Concílio foi um processo histórico complexo, com frutos, debates e interpretações divergentes. A leitura católica precisa considerar os textos promulgados e sua continuidade com a Tradição, sem transformar o Concílio em ruptura absoluta nem ignorar os desafios pastorais e doutrinais posteriores."
        ],
        quotes: [Quote(text: "A alegria e a esperança, a tristeza e a angústia dos homens de hoje são também a alegria e a esperança, a tristeza e a angústia dos discípulos de Cristo.", reference: "Gaudium et Spes, 1"), Quote(text: "Cristo é a luz dos povos.", reference: "Lumen Gentium, 1"), Quote(text: "Catecismo da Igreja Católica, 11–12", reference: "CIC 11–12")],
        questions: ["Quais questões modernas exigiram desenvolvimento da doutrina social?", "O que o Vaticano II afirma sobre a Igreja e sua missão?", "Como ler os documentos conciliares em continuidade com a Tradição?"]),
    ],
  ),
];
