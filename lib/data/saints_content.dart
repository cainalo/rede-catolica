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
      "A trajetória de Pedro reúne chamado, fragilidade, perdão e missão. Jesus não apaga sua queda: transforma-a em ocasião de conversão e lhe confia o cuidado dos irmãos (Lc 22,31-32; Jo 21,15-19). Por isso, a tradição cristã contempla nele o apóstolo restaurado pela misericórdia e chamado a servir à unidade da Igreja."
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
      "A conversão de Paulo mostra que a graça pode reorientar uma vida inteira. Suas cartas insistem que a salvação é dom de Cristo e que a comunidade, apesar da diversidade de dons e origens, forma um só corpo (1Cor 12,12-27). Sua missão permanece ligada ao anúncio de Cristo crucificado e ressuscitado (1Cor 15,1-11)."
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
      "O Evangelho atribuído a João convida o leitor a reconhecer em Jesus o Verbo eterno feito carne e a permanecer no amor recebido de Deus (Jo 1,1-18; 1Jo 4,7-12). A memória do discípulo amado torna-se chamado a testemunhar a fé com fidelidade, contemplação e caridade."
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
      "A presença de Tiago nos momentos decisivos da vida de Jesus ensina que proximidade com o Mestre não é busca de prestígio. Quando os discípulos discutem os primeiros lugares, Cristo apresenta o serviço e a entrega como medida da verdadeira grandeza (Mc 10,35-45). Seu testemunho recorda o custo do discipulado."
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
      "André aparece como alguém que conduz outras pessoas até Jesus: primeiro seu irmão Simão e, depois, o menino que traz os pães e os peixes (Jo 1,40-42; 6,8-9). Seu exemplo é simples e missionário: encontrar Cristo e ajudar outros a encontrá-lo, sem ocupar o centro da cena."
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
      "O chamado de Mateus está unido à misericórdia de Jesus, que se aproxima de quem era desprezado e declara ter vindo chamar pecadores (Mt 9,9-13). A tradição do Evangelho que leva seu nome apresenta Jesus como cumprimento das promessas de Israel e termina com o envio missionário a todos os povos (Mt 28,16-20)."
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
      "A profissão de fé de Tomé conduz ao objetivo declarado do quarto Evangelho: levar o leitor a crer que Jesus é o Cristo, o Filho de Deus, e a encontrar nele a vida (Jo 20,29-31). A narrativa não ridiculariza a pergunta do apóstolo; mostra como o encontro com o Ressuscitado a transforma em confissão de fé."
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
      "A breve Carta de Judas exorta os cristãos a permanecerem firmes na fé recebida e, ao mesmo tempo, a tratarem com misericórdia os que vacilam (Jd 1,20-23). Esse equilíbrio entre fidelidade e compaixão ajuda a compreender o testemunho atribuído ao apóstolo e sua presença na memória devocional da Igreja."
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
      "A Escritura apresenta José como homem justo que escuta a palavra de Deus e a transforma em ação. Ele acolhe Maria, protege o Menino e atravessa com a família a experiência do exílio (Mt 1,18-25; 2,13-15.19-23). Seu silêncio evangélico não é passividade, mas obediência concreta e cuidado responsável."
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
      "João Batista define sua missão como testemunho, não como protagonismo: é necessário que Cristo cresça e que ele diminua (Jo 1,19-34; 3,27-30). Sua pregação chama à conversão e prepara o povo para reconhecer Jesus. A Igreja o contempla como modelo de coragem profética e humildade diante do Senhor."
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
      "O encontro de Maria Madalena com o Ressuscitado é pessoal e missionário: Jesus a chama pelo nome, e ela recebe a tarefa de anunciar aos discípulos aquilo que viu (Jo 20,11-18). Seu testemunho lembra que a Páscoa não é apenas uma notícia a conservar, mas uma verdade que transforma a vida e é comunicada à comunidade."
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
      "O relato do martírio de Estêvão aproxima seu testemunho do próprio Cristo: ele entrega o espírito a Jesus e pede perdão por seus perseguidores (At 7,54-60). A Igreja reconhece nele que o martírio cristão não é vingança nem ódio, mas fidelidade ao Evangelho sustentada pelo Espírito Santo."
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
      "A tradição sobre Lourenço concentra-se na relação entre a riqueza da Igreja e o serviço aos necessitados. A imagem dos pobres como tesouro expressa uma convicção evangélica: Cristo se deixa encontrar nos pequenos, nos famintos, nos enfermos e nos esquecidos (Mt 25,31-46). Seu testemunho inspira uma caridade concreta e corajosa."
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
      "A memória de Inês associa juventude, consagração e firmeza diante da perseguição. A Escritura apresenta a fidelidade a Cristo como uma entrega que não depende da idade nem da posição social (Ap 14,4; 1Cor 7,32-35). Sua veneração recorda que a dignidade da pessoa e a liberdade da consciência merecem respeito."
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
      "A história transmitida sobre Sebastião é memória de uma fé que não se reduz a convicções privadas: ela se expressa no cuidado dos perseguidos e na coragem de testemunhar. O Evangelho pede que os discípulos não cedam ao medo quando precisam confessar Cristo (Mt 10,26-33). Essa coragem deve permanecer unida à caridade."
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
      "As Confissões mostram uma busca que atravessa desejos desordenados, perguntas intelectuais e o encontro com a graça. A experiência de Agostinho ajuda a ler a parábola do filho que retorna ao pai como imagem da conversão e da misericórdia (Lc 15,11-32). Sua obra convida a unir inteligência, humildade e oração."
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
      "A dedicação de Jerônimo às línguas e aos textos bíblicos recorda que a leitura da Escritura exige estudo, contexto e oração. A própria Escritura afirma que é inspirada por Deus e útil para ensinar e formar na justiça (2Tm 3,14-17). Seu legado inspira a Igreja a aproximar-se da Palavra com rigor e reverência."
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
      "Tomás procurou mostrar que a fé não teme a investigação racional, porque toda verdade tem sua origem em Deus. Ao mesmo tempo, a teologia permanece diante do mistério de Cristo, sabedoria e poder de Deus (1Cor 1,18-25). Seu trabalho é um convite ao estudo paciente, sem transformar o mistério cristão em mero exercício intelectual."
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
      "A pobreza de Francisco nasce do desejo de seguir Jesus de modo concreto: confiar no Pai, aproximar-se dos pequenos e construir a paz. As bem-aventuranças e o chamado a amar os inimigos iluminam esse caminho (Mt 5,1-12.43-48). Seu cuidado com a criação brota da fraternidade com todas as criaturas."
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
      "A vida contemplativa de Clara não é fuga das necessidades do mundo, mas concentração em Cristo. O Evangelho apresenta Maria de Betânia escutando a palavra do Senhor como imagem da prioridade da oração (Lc 10,38-42). Sua forma de pobreza e comunhão fraterna testemunha que a liberdade cristã pode florescer na simplicidade."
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
      "A pregação de Antônio estava profundamente ligada à Escritura e à formação cristã. São Paulo recorda que a fé nasce da escuta da mensagem de Cristo e que alguém precisa anunciá-la (Rm 10,14-17). Seu legado une estudo, clareza doutrinal e proximidade com o povo, sobretudo com quem procura orientação."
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
      "A Regra de Bento organiza a vida comum em torno da oração, da escuta, do trabalho e da hospitalidade. Ela procura traduzir em ritmo cotidiano o mandamento de amar a Deus e ao próximo, acolhendo cada pessoa com respeito (Rm 12,9-13). Sua influência recorda que a santidade também se constrói na perseverança das tarefas simples."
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
      "Teresa descreve a oração como relação de amizade com Aquele que sabemos que nos ama. Essa imagem se aproxima do convite de Jesus a permanecer nele como o ramo permanece na videira (Jo 15,1-11). Sua experiência ensina que a vida interior não se mede por fenômenos extraordinários, mas pelo crescimento da caridade e da humildade."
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
      "A pequena via de Teresinha encontra sua chave na confiança filial e na disposição de receber o Reino com simplicidade (Mt 18,1-4). Ela não despreza os grandes desafios: propõe vivê-los por meio de pequenos atos de amor, oferecidos com fidelidade. Sua espiritualidade recorda que a santidade é vocação de todos."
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
      "A dedicação de Padre Pio à confissão, à Eucaristia e aos doentes expressa uma espiritualidade centrada em Cristo e no cuidado das pessoas concretas. São Paulo convida a carregar os fardos uns dos outros e a completar assim a lei de Cristo (Gl 6,2). Seu testemunho também pede discernimento e fidelidade à vida sacramental."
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
      "O magistério de João Paulo II colocou no centro a dignidade de cada pessoa, a misericórdia e a vocação universal à santidade. O encontro de Jesus com Pedro, que lhe confia o cuidado do rebanho, ilumina o serviço pastoral (Jo 21,15-19). Sua vida também recorda que a fé deve dialogar com a história e a cultura."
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
      "A caridade de Dulce torna visível o chamado de Jesus a reconhecê-lo nos famintos, doentes, estrangeiros e desamparados (Mt 25,31-46). Seu testemunho mostra que a compaixão pode transformar-se em instituições e cuidado duradouro, sem perder a proximidade com cada pessoa atendida."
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
      "A missão de Anchieta recorda que anunciar o Evangelho exige aprender a língua, a cultura e a realidade das pessoas às quais se dirige. A missão cristã é envio para testemunhar Cristo e formar discípulos entre todos os povos (Mt 28,16-20). Seu legado deve ser lido com atenção ao trabalho missionário e ao contexto histórico em que ocorreu."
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
      "O serviço de Paulina aos doentes, pobres e crianças concretiza a forma de amor ensinada por Jesus: não um sentimento abstrato, mas cuidado oferecido a quem precisa. A comunidade cristã é chamada a carregar as fraquezas uns dos outros e a fazer o bem de modo perseverante (Gl 6,2.9-10)."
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
      "A vida de Frei Galvão associa serviço pastoral, vida franciscana e devoção mariana. A verdadeira veneração de Maria conduz ao seguimento de Cristo e à escuta de sua palavra, como nas bodas de Caná (Jo 2,1-11). A devoção popular ligada às pílulas deve ser compreendida no contexto da fé e da confiança na intercessão, sem substituir cuidados médicos."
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
      "A perseverança de Mônica na oração por Agostinho é uma imagem da esperança que não abandona as pessoas. A parábola da viúva persistente ensina a rezar sem desanimar (Lc 18,1-8). Seu testemunho não promete resultados imediatos: recorda que o amor acompanha, intercede e confia a Deus o caminho de cada filho."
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
      "A experiência de Inácio deu origem a um método de oração e discernimento que procura reconhecer os movimentos interiores e escolher aquilo que conduz a Deus. São Paulo convida a renovar a mente para discernir a vontade divina (Rm 12,1-2). Seus Exercícios Espirituais ajudam a unir oração, liberdade interior e decisão apostólica."
    ],
    image: 'assets/images/santos/inacio.webp',
  ),
];
