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

      Lesson(id: 'm-historia-imperio', title: 'Da perseguição à liberdade: a Igreja no século IV', minutes: 22, cover: 'assets/images/capa-igreja.webp',
        body: [
          "O início do século IV foi marcado pela Grande Perseguição iniciada sob Diocleciano em 303. Medidas imperiais procuraram restringir o culto cristão e destruir locais de reunião, embora sua aplicação variasse entre regiões e governantes. Em 311, Galério publicou uma medida de tolerância; em 313, Constantino e Licínio acordaram uma política mais ampla de liberdade religiosa e restituição de bens.",
          "A liberdade pública alterou a vida eclesial: igrejas puderam ser construídas, bispos dialogaram com autoridades e concílios receberam apoio imperial. Essa proximidade trouxe oportunidades e riscos, pois a proteção do Estado também podia favorecer interferências políticas na vida da Igreja.",
          "O cristianismo não se tornou religião oficial em 313. O acordo de Milão é associado à liberdade de culto; a adoção do cristianismo niceno como religião oficial imperial ocorreu sob Teodósio I, especialmente com o edito de Tessalônica de 380. Distinguir tolerância, favorecimento e religião oficial é indispensável para compreender o século IV.",
          "A nova situação não eliminou conflitos doutrinais nem garantiu uma Igreja sem problemas. A controvérsia ariana, as disputas sobre a autoridade episcopal e a relação entre imperadores e bispos mostram como a liberdade pública exigiu novo discernimento eclesial."
        ],
        quotes: [Quote(text: "O meu Reino não é deste mundo.", reference: "Jo 18,36"), Quote(text: "Eusébio de Cesareia, História Eclesiástica, livros VIII-X", reference: "Fonte histórica antiga")],
        questions: ["Qual a diferença entre tolerância religiosa e adoção de uma religião oficial?", "Que oportunidades e riscos surgiram com a liberdade pública?", "Como distinguir missão espiritual e poder político?"]),
      Lesson(id: 'm-historia-primado', title: 'Roma, sucessão apostólica e o ministério de Pedro', minutes: 23, cover: 'assets/images/capa-igreja.webp',
        body: [
          "A memória apostólica de Roma está ligada ao testemunho de Pedro e Paulo e à importância da comunidade cristã da capital imperial. A carta de Clemente aos coríntios, no fim do século I, mostra uma intervenção romana numa crise de liderança, embora a linguagem e a extensão da autoridade ainda fossem compreendidas de modo diferente das formulações posteriores.",
          "Inácio de Antioquia, Irineu de Lião e outros autores antigos testemunham a importância da Igreja de Roma na preservação da fé apostólica. Irineu recorre à sucessão dos bispos romanos como referência contra doutrinas que considerava incompatíveis com a tradição recebida. Esses testemunhos precisam ser lidos no contexto das estruturas eclesiais antigas.",
          "O primado romano desenvolveu-se historicamente por meio da memória de Pedro, da posição de Roma, da comunhão entre bispos e de decisões doutrinais e pastorais. A Igreja Católica reconhece no bispo de Roma o sucessor de Pedro e princípio visível de unidade; a história mostra como essa convicção foi explicitada em diferentes épocas.",
          "É necessário distinguir o núcleo teológico da doutrina, as formas históricas de exercício e as controvérsias políticas que acompanharam certas épocas. Não se deve projetar automaticamente todas as práticas posteriores sobre os primeiros séculos, nem ignorar a continuidade da consciência eclesial sobre o papel de Roma."
        ],
        quotes: [Quote(text: "Tu és Pedro, e sobre esta pedra edificarei a minha Igreja.", reference: "Mt 16,18-19"), Quote(text: "Inácio de Antioquia, Aos Romanos, prólogo", reference: "Fonte patrística"), Quote(text: "Lumen Gentium, 18-23", reference: "Concílio Vaticano II")],
        questions: ["Que testemunhos antigos ajudam a compreender a importância de Roma?", "Por que distinguir desenvolvimento histórico e núcleo doutrinal?", "Como o primado deve servir à unidade?"]),
      Lesson(id: 'm-historia-oriente', title: 'As Igrejas do Oriente e a separação entre Oriente e Ocidente', minutes: 24, cover: 'assets/images/capa-comunidade.webp',
        body: [
          "O cristianismo antigo desenvolveu-se em centros como Jerusalém, Antioquia, Alexandria, Roma e Constantinopla. Cada região formou tradições litúrgicas, linguísticas e teológicas próprias. Essa diversidade não significava automaticamente divisão: as Igrejas professavam a fé apostólica e reconheciam a importância dos concílios.",
          "As controvérsias cristológicas dos séculos V e VI contribuíram para separações entre a tradição calcedoniana e Igrejas que não receberam Calcedônia. Mais tarde, tensões entre Roma e Constantinopla foram alimentadas por diferenças culturais, políticas, litúrgicas e pela compreensão do primado.",
          "O ano de 1054 tornou-se marco simbólico do cisma entre Oriente e Ocidente, mas não resume sozinho o processo. A separação foi longa e complexa. O saque de Constantinopla por cruzados ocidentais em 1204 agravou a memória de hostilidade e dificultou a restauração da comunhão.",
          "As Igrejas ortodoxas e as Igrejas católicas orientais preservam riquezas litúrgicas e teológicas próprias. As Igrejas católicas orientais estão em plena comunhão com Roma e mantêm ritos e disciplinas diferentes da tradição latina. O Oriente cristão não é uma realidade uniforme."
        ],
        quotes: [Quote(text: "Que todos sejam um.", reference: "Jo 17,21"), Quote(text: "Unitatis Redintegratio, 14-18", reference: "Concílio Vaticano II"), Quote(text: "Orientalium Ecclesiarum, 1-6", reference: "Concílio Vaticano II")],
        questions: ["Quais fatores contribuíram para as tensões entre Oriente e Ocidente?", "Por que 1054 é um marco simbólico, e não a explicação completa?", "Que riquezas das tradições orientais contribuem para a Igreja universal?"]),
      Lesson(id: 'm-historia-missoes-medievais', title: 'Missões, povos e culturas na Alta Idade Média', minutes: 22, cover: 'assets/images/capa-comunidade.webp',
        body: [
          "A evangelização da Europa medieval foi um processo prolongado, realizado por missionários, monges, bispos, famílias e comunidades locais. A missão entre os anglo-saxões, a tradição cristã irlandesa, a evangelização dos povos germânicos e a missão entre os eslavos ocorreram em contextos diferentes e não podem ser reduzidas a uma única estratégia.",
          "Cirilo e Metódio, no século IX, são lembrados por sua missão entre os povos eslavos e pelo trabalho de tradução e adaptação litúrgica. O uso de línguas locais mostrou que a fé podia ser anunciada sem eliminar a identidade cultural dos povos. A obra enfrentou conflitos jurisdicionais e resistências ligadas ao uso litúrgico do vernáculo.",
          "O monaquismo desempenhou papel importante na formação de comunidades de oração, ensino e assistência. Mosteiros conservaram manuscritos, organizaram escolas, acolheram viajantes e desenvolveram práticas agrícolas. Essa contribuição não significa que todos os processos de cristianização tenham sido pacíficos ou livres de interesses políticos.",
          "Em alguns contextos, governantes associaram a conversão à consolidação do poder. A história missionária precisa reconhecer tanto a ação evangelizadora quanto as ambiguidades da relação entre fé e autoridade política. A missão cristã é chamada a respeitar a liberdade, anunciar Cristo e cultivar a caridade."
        ],
        quotes: [Quote(text: "Ide pelo mundo inteiro e anunciai o Evangelho.", reference: "Mc 16,15"), Quote(text: "Ad Gentes, 11-18", reference: "Concílio Vaticano II"), Quote(text: "Regra de São Bento, prólogo", reference: "Fonte monástica")],
        questions: ["Como a tradução litúrgica contribuiu para a evangelização?", "Que serviços culturais foram prestados pelos mosteiros?", "Como distinguir evangelização, coerção política e adaptação cultural?"]),
      Lesson(id: 'm-historia-cruzadas', title: 'Cruzadas, peregrinações e relações entre religiões', minutes: 24, cover: 'assets/images/capa-igreja.webp',
        body: [
          "As cruzadas surgiram em contexto de peregrinação, conflitos no Mediterrâneo, pedidos de ajuda do Império Bizantino e espiritualidade penitencial medieval. Em 1095, Urbano II convocou uma expedição em Clermont, com objetivos ligados à proteção dos cristãos orientais e ao acesso aos lugares santos. A resposta reuniu motivações religiosas, políticas, sociais e pessoais muito diversas.",
          "O ideal de peregrinação e penitência foi frequentemente misturado a ambições territoriais, violência e rivalidades. As campanhas tiveram consequências profundas para populações cristãs, muçulmanas e judaicas. A história não deve justificar massacres nem reduzir todos os participantes a uma motivação única.",
          "O saque de Constantinopla por cruzados ocidentais em 1204 foi especialmente danoso para a relação entre cristãos latinos e orientais. O episódio mostra que uma expedição convocada em nome de objetivos religiosos podia desviar-se gravemente de sua finalidade e produzir injustiças contra outros cristãos.",
          "O estudo das cruzadas precisa considerar fontes e contextos distintos: papas, cronistas, peregrinos, governantes e populações locais deixaram testemunhos diferentes. A Igreja contemporânea reconhece a necessidade de purificação da memória e diálogo respeitoso com outras religiões, sem ocultar fatos nem transformar a história em acusação simplista."
        ],
        quotes: [Quote(text: "Bem-aventurados os que promovem a paz.", reference: "Mt 5,9"), Quote(text: "Nostra Aetate, 3-4", reference: "Concílio Vaticano II"), Quote(text: "Fratelli Tutti, 256-262", reference: "Papa Francisco")],
        questions: ["Quais motivações religiosas e políticas atuaram nas cruzadas?", "Por que 1204 agravou a separação entre cristãos?", "Como reconhecer erros históricos e promover reconciliação?"]),
      Lesson(id: 'm-historia-trento', title: 'O Concílio de Trento e a reforma católica', minutes: 24, cover: 'assets/images/capa-igreja.webp',
        body: [
          "O Concílio de Trento reuniu-se em várias etapas entre 1545 e 1563, em meio às rupturas da Reforma protestante e à necessidade de renovação interna. Tratou de questões sobre Escritura e Tradição, pecado original, justificação, sacramentos, Eucaristia e Ordem. Suas decisões procuraram responder a controvérsias e esclarecer a fé católica.",
          "Trento reafirmou a importância da Escritura e da Tradição apostólica, definiu o cânon bíblico recebido pela Igreja e esclareceu a doutrina da justificação como obra da graça, na qual a liberdade humana coopera porque é movida por Deus. O Concílio também afirmou a presença real de Cristo na Eucaristia e a sacramentalidade da Ordem e do Matrimônio.",
          "A reforma disciplinar incluiu medidas sobre residência episcopal, formação do clero, seminários, pregação e disciplina eclesiástica. Essas decisões procuraram corrigir abusos, elevar a qualidade pastoral e fortalecer a formação doutrinal. A renovação católica envolveu também novas ordens religiosas, santos, catequese e impulso missionário.",
          "O período posterior a Trento não foi uniforme. A recepção das decisões variou entre regiões, e a renovação espiritual coexistiu com disputas políticas e conflitos confessionais. O estudo deve distinguir definições conciliares, reformas disciplinares e acontecimentos políticos."
        ],
        quotes: [Quote(text: "A fé, se não tiver obras, está completamente morta.", reference: "Tg 2,17"), Quote(text: "Concílio de Trento, Decreto sobre a Justificação", reference: "Sessão VI (1547)"), Quote(text: "Concílio de Trento, Decreto sobre a Eucaristia", reference: "Sessão XIII (1551)")],
        questions: ["Quais temas doutrinais foram esclarecidos em Trento?", "Como as reformas disciplinares responderam a problemas reais?", "Por que distinguir doutrina, disciplina e contexto político?"]),
      Lesson(id: 'm-historia-missoes-modernas', title: 'Missões modernas, povos indígenas e inculturação', minutes: 23, cover: 'assets/images/capa-comunidade.webp',
        body: [
          "A expansão marítima europeia dos séculos XV e XVI abriu novas rotas de contato entre continentes. Missionários católicos chegaram às Américas, à África e à Ásia em contextos marcados por comércio, colonização, rivalidades imperiais e conflitos. A ação missionária não pode ser separada desses contextos, mas também não pode ser reduzida a eles: houve experiências de defesa dos povos, produção cultural, educação e criação de comunidades locais.",
          "Na América, missionários aprenderam línguas indígenas, produziram catecismos e gramáticas e fundaram instituições educativas. Também houve colaboração de agentes eclesiásticos com estruturas coloniais e casos de violência, imposição cultural e exploração. A história exige examinar protagonistas, documentos e políticas específicas, evitando idealização e condenação indiferenciada.",
          "Na Ásia, missionários como Francisco Xavier anunciaram o Evangelho em territórios com tradições religiosas e filosóficas complexas. A adaptação cultural tornou-se central: como apresentar Cristo sem exigir que os povos abandonassem elementos legítimos de sua cultura? As controvérsias sobre os ritos chineses e malabares revelam tensões entre inculturação, unidade litúrgica e autoridade eclesial.",
          "A missão católica amadureceu na compreensão de que o Evangelho deve ser anunciado com respeito à liberdade religiosa, à dignidade humana e às culturas. O Vaticano II aprofundou a missão como testemunho, diálogo, serviço e plantação de Igrejas locais, sem reduzir a evangelização à imposição de costumes europeus."
        ],
        quotes: [Quote(text: "A Igreja peregrina é por sua natureza missionária.", reference: "Ad Gentes, 2"), Quote(text: "Sublimis Deus", reference: "Paulo III (1537)"), Quote(text: "Redemptoris Missio, 52-54", reference: "São João Paulo II")],
        questions: ["Como distinguir evangelização e imposição cultural?", "Que fontes ajudam a avaliar a atuação missionária nas Américas e na Ásia?", "O que significa inculturação e quais são seus limites?"]),
      Lesson(id: 'm-historia-social', title: 'Doutrina social, guerras e totalitarismos', minutes: 24, cover: 'assets/images/capa-comunidade.webp',
        body: [
          "A industrialização transformou o trabalho, a organização urbana e as relações econômicas. Jornadas excessivas, exploração infantil, insegurança e concentração de riqueza levaram a Igreja a refletir sobre a questão operária. Em 1891, Leão XIII publicou Rerum Novarum, defendendo a dignidade do trabalhador, o direito de associação, o salário justo, a propriedade e a responsabilidade do Estado e dos empregadores.",
          "O Magistério social desenvolveu-se em documentos posteriores: Quadragesimo Anno aprofundou a organização econômica e a subsidiariedade; Mater et Magistra e Pacem in Terris trataram de desenvolvimento e direitos; Gaudium et Spes abordou a Igreja no mundo; documentos posteriores examinaram trabalho, globalização, paz e cuidado da criação.",
          "No século XX, guerras mundiais, nazismo, fascismo, comunismo estatal e perseguições ideológicas desafiaram a Igreja em diferentes países. Houve cristãos que resistiram, protegeram perseguidos e denunciaram injustiças; houve também omissões, ambiguidades e falhas de autoridades e comunidades. A análise histórica deve considerar documentos, decisões e contextos sem apagar a complexidade.",
          "A doutrina social católica não propõe um partido nem um modelo econômico fechado. Oferece princípios de dignidade da pessoa, bem comum, solidariedade, subsidiariedade, destino universal dos bens e participação. Esses princípios orientam o discernimento moral diante de situações concretas e exigem compromisso com os pobres e com a justiça."
        ],
        quotes: [Quote(text: "O desenvolvimento é o novo nome da paz.", reference: "Populorum Progressio, 87"), Quote(text: "Rerum Novarum", reference: "Leão XIII (1891)"), Quote(text: "Pacem in Terris", reference: "São João XXIII (1963)")],
        questions: ["Quais problemas sociais motivaram Rerum Novarum?", "Como solidariedade e subsidiariedade se complementam?", "Como estudar a atuação da Igreja diante dos totalitarismos com rigor documental?"]),
      Lesson(id: 'm-historia-vaticano-documentos', title: 'Vaticano II: leitura guiada dos documentos', minutes: 24, cover: 'assets/images/capa-amanhecer.webp',
        body: [
          "O Concílio Vaticano II reuniu-se entre 1962 e 1965 e promulgou dezesseis documentos: quatro constituições, nove decretos e três declarações. A leitura não deve começar por slogans, mas pelos textos promulgados, considerados segundo seu gênero, seus destinatários e a continuidade com a Tradição viva da Igreja.",
          "Sacrosanctum Concilium trata da liturgia; Lumen Gentium apresenta o mistério da Igreja, o Povo de Deus, a hierarquia, os leigos e a vocação universal à santidade; Dei Verbum desenvolve a doutrina sobre a Revelação e sua transmissão; Gaudium et Spes aborda a Igreja no mundo contemporâneo. Essas quatro constituições formam o eixo principal do Concílio.",
          "Os decretos desenvolvem temas como missão, ecumenismo, ministério e formação sacerdotal, apostolado dos leigos, vida religiosa, bispos, presbíteros e meios de comunicação. As declarações tratam da educação cristã, das religiões não cristãs e da liberdade religiosa. Cada texto precisa ser estudado em seu próprio contexto e linguagem.",
          "A recepção do Concílio ocorreu em situações nacionais e culturais diversas. Mudanças litúrgicas, catequéticas e disciplinares posteriores não podem ser atribuídas automaticamente a uma frase conciliar isolada. A interpretação católica procura ler os documentos integralmente, à luz da Escritura, da Tradição e do Magistério posterior."
        ],
        quotes: [Quote(text: "Cristo é a luz dos povos.", reference: "Lumen Gentium, 1"), Quote(text: "A Sagrada Tradição e a Sagrada Escritura constituem um só sagrado depósito da Palavra de Deus.", reference: "Dei Verbum, 10"), Quote(text: "Gaudium et Spes, 1", reference: "Concílio Vaticano II")],
        questions: ["Quais são as quatro constituições do Vaticano II?", "Como distinguir constituições, decretos e declarações?", "Por que ler integralmente os documentos é indispensável?"]),
    ],
  ),
];
