import '../models/models.dart';

/// Estudo completo da Rede Católica.
///
/// Oito módulos sobre o Caminho Neocatecumenal e a fé católica, com texto
/// completo, citações com referência real e perguntas de reflexão.
/// O progresso (lições concluídas e favoritas) é salvo localmente.
///
/// As informações históricas seguem o que é publicamente documentado
/// sobre o Caminho: origem em 1964 em Madri, reconhecimento por
/// João Paulo II em 1990, Estatutos definitivos em 2008 e chegada
/// ao Brasil em 1974. As citações bíblicas e do Catecismo usam
/// referências reais e verificáveis.
const List<StudyTrack> studyModules = [
  StudyTrack(
    id: 'm-caminho',
    title: 'O Caminho Neocatecumenal',
    description:
        'O que é, para quem é e por que nasceu este itinerário de fé dentro da Igreja Católica.',
    cover: 'assets/images/capa-amanhecer.webp',
    lessons: [
      Lesson(
        id: 'm-caminho-l1',
        title: 'O que é o Caminho',
        minutes: 12,
        cover: 'assets/images/capa-amanhecer.webp',
        body: [
          'O Caminho Neocatecumenal é um itinerário de iniciação cristã para adultos já batizados, vivido em pequenas comunidades dentro da paróquia. Ele não é um movimento à parte da Igreja: é um caminho de redescoberta do Batismo, aprovado pela Igreja, que ajuda o cristão a viver a fé de forma adulta e consciente.',
          'A palavra "neocatecumenal" vem de "neocatecúmeno": aquele que está sendo novamente catequizado, isto é, formado na fé como os catecúmenos dos primeiros séculos eram preparados para o Batismo. A diferença é que, aqui, quem faz o caminho já foi batizado — muitas vezes ainda criança — e agora redescobre o que recebeu.',
          'Os Estatutos do Caminho, aprovados definitivamente em 2008, definem-no como "um itinerário de formação católica, válido para a sociedade e para os tempos de hoje". O caminho se vive em comunidade, com três pilares: a Palavra de Deus, a Liturgia e a Comunidade.',
          'Na prática, a vida da comunidade gira em torno de encontros semanais: a celebração da Palavra, a Eucaristia do sábado à noite e a convivência mensal. Não é um curso que se assiste de fora: é uma caminhada que se faz junto, passo a passo, durante anos.',
        ],
        quotes: [
          Quote(
            text:
                'O Caminho Neocatecumenal é um itinerário de formação católica, válido para a sociedade e para os tempos de hoje.',
            reference: 'Estatutos do Caminho Neocatecumenal, art. 1 (2008)',
          ),
          Quote(
            text:
                'Não ardia o nosso coração quando ele nos falava pelo caminho e nos explicava as Escrituras?',
            reference: 'Lc 24,32',
          ),
        ],
        questions: [
          'O que significa, para mim, "redescobrir o Batismo"?',
          'Em que momento da minha vida a fé deixou de ser só costume e virou escolha?',
          'O que eu espero de uma caminhada feita em comunidade?',
        ],
      ),
      Lesson(
        id: 'm-caminho-l2',
        title: 'Para quem é este caminho',
        minutes: 10,
        cover: 'assets/images/capa-comunidade.webp',
        body: [
          'O Caminho é para adultos batizados que desejam aprofundar a fé. Muitos chegam depois de anos afastados da Igreja; outros nunca se afastaram, mas sentem que a fé ficou na infância e querem amadurecê-la. Há também quem chegue sem nunca ter vivido a fé de perto e descubra, no anúncio, um sentido novo para a vida.',
          'Não é preciso "estar pronto" para começar. O ponto de partida é uma série de catequeses abertas a todos — as chamadas catequeses querigmáticas — em que se anuncia o essencial da fé: Deus te ama, Cristo morreu e ressuscitou por ti, e há uma vida nova possível.',
          'O caminho não promete uma vida sem dificuldades. O que ele oferece é uma forma concreta de viver a fé no meio das dificuldades: com a Palavra, com a Eucaristia e com irmãos que caminham junto.',
          'Quem entra numa comunidade assume um compromisso sério, mas gradual: ninguém é obrigado a nada de um dia para o outro. A caminhada respeita o ritmo de cada um, e cada etapa é discernida em comunidade e com a Igreja.',
        ],
        quotes: [
          Quote(
            text: 'Eis que estou à porta e bato.',
            reference: 'Ap 3,20',
          ),
          Quote(
            text:
                'Deus, infinitamente perfeito e bem-aventurado em si mesmo, num desígnio de pura bondade, criou livremente o homem para torná-lo participante de sua vida bem-aventurada.',
            reference: 'CIC 1',
          ),
        ],
        questions: [
          'O que me trouxe até aqui? O que estou buscando?',
          'Existe alguma área da minha vida em que a fé ainda não entrou?',
          'O que me impede, hoje, de dar um passo a mais na fé?',
        ],
      ),
      Lesson(
        id: 'm-caminho-l3',
        title: 'Um itinerário, não um curso',
        minutes: 10,
        cover: 'assets/images/capa-amanhecer.webp',
        body: [
          'Um curso tem começo, meio e fim, e se mede por conteúdos aprendidos. Um itinerário é diferente: mede-se por uma vida que vai mudando. No Caminho, o que se aprende é vivido — na família, no trabalho, nas relações — e o que se vive é levado de volta para a comunidade.',
          'Por isso as etapas do caminho duram anos. Não há pressa: a fé amadurece como uma planta, com estações. Há tempos de entusiasmo e tempos de deserto, e os dois fazem parte do caminho.',
          'A referência é o catecumenato da Igreja antiga, quando os adultos eram preparados para o Batismo durante um longo tempo de escuta, oração e mudança de vida. O Caminho retoma essa sabedoria antiga para os batizados de hoje.',
          'No fim do itinerário, na Vigília Pascal, a comunidade renova solenemente as promessas do Batismo. Mas o caminho não termina ali: a comunidade continua vivendo, celebrando e evangelizando — porque a fé, quando é viva, sempre se torna missão.',
        ],
        quotes: [
          Quote(
            text:
                'O desejo de Deus está inscrito no coração do homem, porque o homem foi criado por Deus e para Deus.',
            reference: 'CIC 27',
          ),
        ],
        questions: [
          'Que diferença faz pensar a fé como caminho e não como curso?',
          'Em que "estação" da fé eu me encontro hoje?',
          'O que mudou em mim desde que comecei a caminhar?',
        ],
      ),
    ],
  ),
  StudyTrack(
    id: 'm-historia',
    title: 'História e origem',
    description:
        'De 1964 em Madri até o mundo inteiro: como nasceu o Caminho e como a Igreja o reconheceu.',
    cover: 'assets/images/capa-igreja.webp',
    lessons: [
      Lesson(
        id: 'm-historia-l1',
        title: '1964: o início em Madri',
        minutes: 12,
        cover: 'assets/images/capa-igreja.webp',
        body: [
          'Em 1964, em Palomeras Altas, um bairro pobre de Madri, o pintor Kiko Argüello foi viver entre os mais pobres, depois de uma profunda experiência de fé. Ali, junto com Carmen Hernández, missionária que havia estudado teologia, começou a anunciar o Evangelho aos moradores do bairro.',
          'O anúncio era simples e direto: o querigma, o anúncio de que Deus ama cada pessoa e de que Cristo ressuscitou. Aos poucos, formou-se uma pequena comunidade de pessoas que, ouvindo a Palavra, começavam a mudar de vida.',
          'Kiko e Carmen não tinham um plano pronto. O que nasceu em Palomeras foi fruto da vida: celebrar a Palavra, partir o pão e viver como irmãos. Essa experiência, nascida entre os últimos, tornou-se o embrião do Caminho Neocatecumenal.',
          'O contexto era o do Concílio Vaticano II, recém-encerrado, que chamava a Igreja a redescobrir o catecumenato e a renovar a iniciação cristã. O que acontecia em Palomeras respondia, sem que ninguém tivesse planejado, a esse chamado do Concílio.',
        ],
        quotes: [
          Quote(
            text:
                'A fé vem da pregação, e a pregação é o anúncio da palavra de Cristo.',
            reference: 'Rm 10,17',
          ),
        ],
        questions: [
          'Por que Deus escolheu começar algo tão grande entre os mais pobres?',
          'O que o bairro de Palomeras ensina sobre onde Deus age hoje?',
          'Onde, na minha cidade, estão os "últimos" de hoje?',
        ],
      ),
      Lesson(
        id: 'm-historia-l2',
        title: 'De Madri a Roma e ao mundo',
        minutes: 12,
        cover: 'assets/images/capa-igreja.webp',
        body: [
          'A experiência de Madri começou a se espalhar. Em 1968, Kiko e Carmen foram para Roma, onde nasceu a primeira comunidade fora da Espanha, na paróquia dos Mártires Canadenses. A partir dali, o Caminho chegou a outros países da Europa e, depois, aos cinco continentes.',
          'O crescimento não foi organizado por uma campanha: foram as próprias comunidades que, vivendo o caminho, começaram a evangelizar outras paróquias. Famílias inteiras se colocavam à disposição para ir aonde a Igreja pedisse.',
          'Ao Brasil, o Caminho chegou em 1974. Desde então, comunidades nasceram em muitas dioceses do país, em paróquias urbanas e do interior, com o mesmo formato: pequenas comunidades, celebração da Palavra, Eucaristia e vida fraterna.',
          'Hoje o Caminho está presente em mais de uma centena de países, com dezenas de milhares de comunidades. Também nasceram dele os seminários missionários Redemptoris Mater, para a formação de padres para a missão, e muitas famílias em missão pelo mundo.',
        ],
        quotes: [
          Quote(
            text:
                'Ide, pois, e ensinai a todas as nações, batizando-as em nome do Pai, e do Filho, e do Espírito Santo.',
            reference: 'Mt 28,19',
          ),
        ],
        questions: [
          'O que faz uma experiência nascida num bairro pobre se espalhar pelo mundo?',
          'Como a minha comunidade pode evangelizar sem "fazer propaganda"?',
          'O que significa, hoje, ser missionário onde eu vivo?',
        ],
      ),
      Lesson(
        id: 'm-historia-l3',
        title: 'O reconhecimento da Igreja',
        minutes: 14,
        cover: 'assets/images/capa-velas.webp',
        body: [
          'Em 1990, o Papa João Paulo II reconheceu oficialmente o Caminho Neocatecumenal como um itinerário de formação católica, válido para a sociedade e para os tempos de hoje, por meio da carta "Ogniqualvolta". Foi um marco: a Igreja confirmava que aquele caminho nascido em Madri era um bem para ela.',
          'Depois vieram os Estatutos: aprovados ad experimentum em 2002 e, em definitivo, em 2008, na Solenidade de Pentecostes, pelo Pontifício Conselho para os Leigos. Os Estatutos descrevem a natureza do Caminho, suas etapas e sua relação com a paróquia e o bispo.',
          'Os Papas que se seguiram confirmaram esse reconhecimento. Bento XVI e Francisco encontraram-se diversas vezes com as comunidades e enviaram famílias em missão, sublinhando que o Caminho é um instrumento de nova evangelização.',
          'Esse reconhecimento importa porque guarda o essencial: o Caminho não é um grupo paralelo à Igreja. Ele vive dentro da paróquia, sob a autoridade do bispo e do pároco, e seu critério é sempre a comunhão com a Igreja.',
        ],
        quotes: [
          Quote(
            text:
                'Reconheço o Caminho Neocatecumenal como um itinerário de formação católica, válido para a sociedade e para os tempos de hoje.',
            reference: 'João Paulo II, carta "Ogniqualvolta" (1990)',
          ),
        ],
        questions: [
          'Por que o reconhecimento da Igreja é importante para um caminho de fé?',
          'O que significa viver a fé "dentro" da paróquia, e não à parte dela?',
          'Como a minha comunidade expressa a comunhão com o bispo e o pároco?',
        ],
      ),
    ],
  ),
  StudyTrack(
    id: 'm-tripe',
    title: 'O tripé: Palavra, Liturgia e Comunidade',
    description:
        'Os três pilares que sustentam a vida do Caminho — e como eles se equilibram.',
    cover: 'assets/images/capa-comunidade.webp',
    lessons: [
      Lesson(
        id: 'm-tripe-l1',
        title: 'Os três pilares',
        minutes: 12,
        cover: 'assets/images/capa-comunidade.webp',
        body: [
          'A vida do Caminho se apoia em três pilares: a Palavra de Deus, a Liturgia e a Comunidade. Eles não são três atividades separadas, mas três dimensões de uma só vida de fé, que se alimentam mutuamente.',
          'A Palavra é o fundamento: Deus fala, e a comunidade escuta. Na celebração semanal da Palavra, a Escritura é proclamada e meditada, e cada irmão partilha o que a Palavra fez em sua vida naquela semana.',
          'A Liturgia é o centro: sobretudo a Eucaristia, celebrada na noite de sábado como vigília do domingo, e a Vigília Pascal, o coração do ano litúrgico. É na liturgia que a fé se torna celebração e ação de graças.',
          'A Comunidade é o lugar onde tudo acontece: irmãos que se conhecem pelo nome, que se ajudam, que se corrigem com caridade e que caminham juntos. Sem comunidade, a Palavra ficaria só na cabeça e a liturgia, só no rito.',
        ],
        quotes: [
          Quote(
            text:
                'Eram perseverantes no ensino dos apóstolos, na comunhão fraterna, no partir do pão e nas orações.',
            reference: 'At 2,42',
          ),
          Quote(
            text:
                'Onde dois ou três estiverem reunidos em meu nome, aí estou eu no meio deles.',
            reference: 'Mt 18,20',
          ),
        ],
        questions: [
          'Qual dos três pilares é mais forte na minha vida? Qual é o mais frágil?',
          'O que acontece com a fé quando falta um dos três?',
          'Como a Palavra que escuto no sábado aparece na minha semana?',
        ],
      ),
      Lesson(
        id: 'm-tripe-l2',
        title: 'A Palavra que se faz vida',
        minutes: 11,
        cover: 'assets/images/capa-palavra.webp',
        body: [
          'No Caminho, a Palavra não é estudada apenas como texto: ela é celebrada. Na celebração da Palavra, depois da proclamação das leituras, os irmãos partilham livremente o que Deus lhes disse por meio daquela Palavra — um fato da semana, uma luta, uma graça.',
          'Essa partilha tem uma regra de ouro: fala-se da própria vida à luz da Palavra, e não da vida dos outros. Ninguém corrige nem julga a partilha do irmão; escuta-se em silêncio, como quem escuta o próprio Deus falando.',
          'Com o tempo, essa escuta muda o olhar. A pessoa começa a ler os acontecimentos da semana — uma doença, um conflito no trabalho, uma alegria inesperada — como lugares onde Deus está agindo.',
          'É por isso que se diz que, no Caminho, a Bíblia deixa de ser um livro na estante e vira um espelho: nela, cada um se reconhece, e nela encontra a palavra certa para o momento que vive.',
        ],
        quotes: [
          Quote(
            text: 'A palavra de Deus é viva e eficaz.',
            reference: 'Hb 4,12',
          ),
          Quote(
            text:
                'Lâmpada para os meus pés é a tua palavra, e luz para o meu caminho.',
            reference: 'Sl 119,105',
          ),
        ],
        questions: [
          'Qual palavra da Escritura me acompanha nestes dias?',
          'Consigo reconhecer Deus agindo nos fatos da minha semana?',
          'O que me impede de partilhar com sinceridade na comunidade?',
        ],
      ),
      Lesson(
        id: 'm-tripe-l3',
        title: 'Comunidade: família de famílias',
        minutes: 11,
        cover: 'assets/images/capa-comunidade.webp',
        body: [
          'A comunidade do Caminho é formada por famílias e pessoas de idades e histórias diferentes, reunidas numa mesma paróquia. Com o tempo, ela se torna uma "família de famílias": conhece-se as alegrias e as cruzes de cada um.',
          'A vida em comunidade tem momentos fortes: a celebração semanal, a convivência mensal — um dia inteiro de partilha, oração e vida fraterna — e os escrutínios, celebrações em que a comunidade discerne, com a Igreja, a passagem para a etapa seguinte.',
          'Viver em comunidade não é fácil: há diferenças de temperamento, opiniões e ritmos. Mas é justamente aí que a fé amadurece: aprender a amar o irmão concreto, com seus defeitos, é aprender a amar como Cristo amou.',
          'A comunidade também é missionária: ela existe para evangelizar. Seja acolhendo quem chega às catequeses, seja enviando famílias em missão, a comunidade não vive para si mesma.',
        ],
        quotes: [
          Quote(
            text: 'Dou-vos um mandamento novo: amai-vos uns aos outros.',
            reference: 'Jo 13,34',
          ),
          Quote(
            text:
                'Nisto reconhecerão todos que sois meus discípulos: se vos amardes uns aos outros.',
            reference: 'Jo 13,35',
          ),
        ],
        questions: [
          'Quem, na minha comunidade, Deus me chama a amar mais concretamente?',
          'Como reajo quando um irmão me corrige ou pensa diferente de mim?',
          'A minha comunidade é um lugar acolhedor para quem chega de fora?',
        ],
      ),
    ],
  ),
  StudyTrack(
    id: 'm-etapas',
    title: 'As etapas do itinerário',
    description:
        'Pré-catecumenato, catecumenato, escrutínios, eleição e Vigília Pascal: o mapa da caminhada.',
    cover: 'assets/images/capa-velas.webp',
    lessons: [
      Lesson(
        id: 'm-etapas-l1',
        title: 'O pré-catecumenato: o anúncio',
        minutes: 13,
        cover: 'assets/images/capa-velas.webp',
        body: [
          'Tudo começa com as catequeses querigmáticas: uma série de encontros abertos, geralmente quinze, em que se anuncia o essencial da fé cristã — o amor de Deus, o pecado, a salvação em Cristo, a vida nova do Espírito.',
          'Quem participa das catequeses não assume compromisso nenhum: apenas escuta. No fim, quem desejar pode pedir para formar uma comunidade e iniciar o caminho. É um passo livre, sem pressão.',
          'O pré-catecumenato é o tempo do primeiro anúncio e da primeira conversão. Nele, a pessoa descobre que a fé não é uma ideia, mas um encontro: com Cristo ressuscitado, que muda a vida.',
          'Essa fase termina com a celebração da passagem para o catecumenato, discernida com a comunidade e o pároco. A partir daí, a comunidade começa formalmente o itinerário.',
        ],
        quotes: [
          Quote(
            text:
                'Sai da tua terra, da tua parentela e da casa de teu pai, e vai para a terra que eu te mostrarei.',
            reference: 'Gn 12,1',
          ),
        ],
        questions: [
          'O que mais me marcou no anúncio do querigma?',
          'O que significa "sair da minha terra" hoje?',
          'Estou disposto a dar o próximo passo, ou ainda preciso escutar mais?',
        ],
      ),
      Lesson(
        id: 'm-etapas-l2',
        title: 'O catecumenato e os escrutínios',
        minutes: 14,
        cover: 'assets/images/capa-velas.webp',
        body: [
          'O catecumenato é a fase longa do itinerário, dividida em três etapas. Cada etapa é um tempo de formação — na Palavra, na liturgia e na vida em comunidade — e termina com uma celebração chamada escrutínio.',
          'O escrutínio não é um exame nem um julgamento. É uma celebração com a Igreja, em que a comunidade apresenta diante de Deus o caminho feito, reconhece as resistências e pede a graça de continuar. É um momento de verdade e de misericórdia.',
          'As três etapas são lidas à luz do Êxodo, a grande história da libertação de Israel: a saída do Egito, a travessia do deserto e a chegada à Terra Prometida. Como Israel, a comunidade aprende que Deus liberta, sustenta e conduz — e que o deserto também faz parte do caminho.',
          'Entre uma etapa e outra, a vida continua: trabalho, família, lutas. O itinerário não tira a pessoa da vida; ele a ensina a viver a vida com Deus, no meio de tudo.',
        ],
        quotes: [
          Quote(
            text:
                'Conhecereis a verdade, e a verdade vos libertará.',
            reference: 'Jo 8,32',
          ),
          Quote(
            text: 'O Senhor é o meu pastor, nada me faltará.',
            reference: 'Sl 23,1',
          ),
        ],
        questions: [
          'Em que "deserto" Deus está me conduzindo agora?',
          'O que preciso deixar para trás para continuar caminhando?',
          'Consigo ver os escrutínios como graça, e não como cobrança?',
        ],
      ),
      Lesson(
        id: 'm-etapas-l3',
        title: 'Eleição e Vigília Pascal',
        minutes: 13,
        cover: 'assets/images/capa-amanhecer.webp',
        body: [
          'Depois das três etapas, a comunidade vive a eleição: a Igreja reconhece publicamente que aqueles irmãos estão prontos para renovar as promessas do Batismo. É um momento solene, celebrado com o bispo ou o pároco.',
          'A preparação final acontece na Quaresma, tempo de oração e penitência, até chegar à Vigília Pascal — a noite mais importante do ano para os cristãos, em que se celebra a Ressurreição de Cristo.',
          'Na Vigília, vestidos de branco, os irmãos renovam as promessas batismais: renunciam ao mal e professam a fé. É a noite em que o caminho se completa como itinerário de iniciação: o batizado redescobre, como adulto, o que recebeu um dia.',
          'Depois da Vigília, a comunidade não se dissolve: entra numa fase de formação permanente e de missão. O caminho continua — agora como testemunho: quem foi evangelizado, evangeliza.',
        ],
        quotes: [
          Quote(
            text:
                'Assim será a palavra que sair da minha boca: não voltará a mim sem efeito.',
            reference: 'Is 55,11',
          ),
        ],
        questions: [
          'O que significa renovar as promessas do Batismo como adulto?',
          'Como quero viver a próxima Vigília Pascal?',
          'De que forma a minha vida já é um testemunho para os outros?',
        ],
      ),
    ],
  ),
  StudyTrack(
    id: 'm-palavra',
    title: 'A Palavra',
    description:
        'Como ouvir, meditar e viver a Escritura no dia a dia da comunidade.',
    cover: 'assets/images/capa-palavra.webp',
    lessons: [
      Lesson(
        id: 'm-palavra-l1',
        title: 'O que é a celebração da Palavra',
        minutes: 12,
        cover: 'assets/images/capa-palavra.webp',
        body: [
          'Toda semana a comunidade se reúne para a celebração da Palavra: proclama-se um texto da Escritura, faz-se um momento de silêncio e, depois, cada irmão partilha o que a Palavra disse à sua vida naquela semana.',
          'A celebração tem uma estrutura simples e antiga: a aclamação, a proclamação, o silêncio, a partilha e a oração. Não há pregação longa: a Palavra é anunciada e depois ressoa na vida dos irmãos.',
          'O centro é a convicção de que Deus fala hoje, por meio da Escritura, a cada pessoa. A mesma Palavra pode dizer coisas diferentes a irmãos diferentes — e é na partilha que a comunidade descobre a riqueza do que Deus está fazendo.',
          'Participar da celebração da Palavra exige uma atitude: vir com o coração aberto, ter escutado a Palavra durante a semana e trazer a própria vida — com suas alegrias e suas feridas — diante de Deus.',
        ],
        quotes: [
          Quote(
            text: 'No princípio era o Verbo, e o Verbo estava junto de Deus.',
            reference: 'Jo 1,1',
          ),
          Quote(
            text: 'Toda a Escritura é inspirada por Deus.',
            reference: '2Tm 3,16',
          ),
        ],
        questions: [
          'Tenho lido a Palavra durante a semana, ou só a escuto no sábado?',
          'Qual foi a última vez que uma palavra da Bíblia me falou diretamente?',
          'O que me impede de partilhar com mais liberdade?',
        ],
      ),
      Lesson(
        id: 'm-palavra-l2',
        title: 'A leitura orante da Bíblia',
        minutes: 15,
        cover: 'assets/images/capa-palavra.webp',
        body: [
          'Ler a Bíblia como oração tem um nome antigo: lectio divina, a leitura divina. Não é um estudo acadêmico, embora o estudo ajude; é um encontro: ler devagar, escutar, responder e descansar em Deus.',
          'A tradição resume a lectio em quatro passos: ler (lectio) — o que diz o texto?; meditar (meditatio) — o que Deus me diz por meio dele?; rezar (oratio) — o que respondo a Deus?; contemplar (contemplatio) — descansar na presença de Deus.',
          'Não é preciso muito tempo: dez ou quinze minutos por dia bastam para começar. O importante é a constância e um lugar tranquilo. Uma boa prática é ler o Evangelho do dia ou um salmo, sempre com um caderno por perto para anotar o que tocar o coração.',
          'Com o tempo, a leitura orante cria uma familiaridade com a Palavra: os textos começam a vir à mente nos momentos certos — numa dificuldade, numa decisão, numa alegria — como uma voz amiga que acompanha o dia.',
        ],
        quotes: [
          Quote(
            text:
                'As palavras que vos disse são espírito e vida.',
            reference: 'Jo 6,63',
          ),
        ],
        questions: [
          'Tenho um momento diário para a Palavra? Quando e onde?',
          'Qual passo da lectio é mais difícil para mim: ler, meditar, rezar ou contemplar?',
          'Que texto da Bíblia eu gostaria de rezar nesta semana?',
        ],
      ),
      Lesson(
        id: 'm-palavra-l3',
        title: 'Abraão: o pai da fé',
        minutes: 18,
        cover: 'assets/images/capa-amanhecer.webp',
        body: [
          'Abraão é uma das figuras mais meditadas no Caminho, porque sua história é a história de todo aquele que crê: Deus o chama a sair da sua terra, ele parte sem saber para onde vai, e, na caminhada, aprende a confiar.',
          'A fé de Abraão não é uma certeza tranquila: é uma confiança em meio à incerteza. Ele espera um filho quando já não há esperança humana; ele oferece o que mais ama e descobre que Deus provê. Por isso a Carta aos Hebreus o chama de pai de todos os que creem.',
          'No Caminho, a história de Abraão é lida como espelho: cada irmão é chamado a "sair" — das seguranças, dos ídolos, da vida velha — e a caminhar na confiança de que Deus cumpre suas promessas.',
          'A lição de Abraão é que a fé não se mede pelo que se sente, mas pelo que se faz: crer é pôr-se a caminho, mesmo sem ver o fim da estrada.',
        ],
        quotes: [
          Quote(
            text:
                'Pela fé, Abraão, chamado por Deus, obedeceu, partindo para o lugar que devia receber em herança, sem saber para onde ia.',
            reference: 'Hb 11,8',
          ),
        ],
        questions: [
          'De que "terra" Deus está me chamando a sair agora?',
          'Consigo confiar quando não vejo o fim do caminho?',
          'Qual promessa de Deus sustenta a minha caminhada hoje?',
        ],
      ),
      Lesson(
        id: 'm-palavra-l4',
        title: 'Os Salmos na oração',
        minutes: 14,
        cover: 'assets/images/capa-oracao.webp',
        body: [
          'Os Salmos são o livro de oração da Bíblia e da Igreja: cento e cinquenta poemas que ensinam a rezar em todas as situações — na alegria, na dor, no medo, na gratidão, no arrependimento.',
          'Rezar com os salmos é emprestar as palavras de quem já rezou antes de nós. Quando não sabemos o que dizer a Deus, o salmo diz por nós. É por isso que a Liturgia das Horas — a oração oficial da Igreja — é feita quase toda de salmos.',
          'No Caminho, os salmos acompanham a celebração da Palavra e a oração pessoal. Aprender a rezá-los é aprender a linguagem da oração: louvar, suplicar, agradecer e confiar, sem esconder de Deus nem a raiva nem a tristeza.',
          'Um bom começo é escolher um salmo por semana e rezá-lo todos os dias, devagar, deixando que uma frase dele acompanhe o dia inteiro.',
        ],
        quotes: [
          Quote(
            text:
                'O Senhor é o meu pastor, nada me faltará.',
            reference: 'Sl 23,1',
          ),
        ],
        questions: [
          'Qual salmo expressa melhor o que estou vivendo agora?',
          'Consigo ser sincero com Deus também na tristeza e na raiva?',
          'Que frase da Escritura eu poderia levar comigo nesta semana?',
        ],
      ),
    ],
  ),
  StudyTrack(
    id: 'm-liturgia',
    title: 'Liturgia',
    description:
        'A Eucaristia, os sacramentos e o ano litúrgico explicados passo a passo.',
    cover: 'assets/images/capa-igreja.webp',
    lessons: [
      Lesson(
        id: 'm-liturgia-l1',
        title: 'A missa, parte por parte',
        minutes: 16,
        cover: 'assets/images/capa-igreja.webp',
        body: [
          'A missa tem duas grandes partes: a Liturgia da Palavra e a Liturgia Eucarística. Na primeira, Deus fala: ouvem-se as leituras, o salmo, o Evangelho e a homilia. Na segunda, a Igreja responde: oferece o pão e o vinho, que se tornam o Corpo e o Sangue de Cristo, e comunga.',
          'Antes de tudo, há os ritos iniciais: o sinal da cruz, o ato penitencial e o Glória. Eles preparam o coração: reconhecemos quem somos diante de Deus e pedimos perdão para escutar e celebrar bem.',
          'O centro da missa é a Oração Eucarística, em que o padre, em nome de Cristo, consagra o pão e o vinho. É o momento mais sagrado: o sacrifício de Cristo na cruz se torna presente no altar, e a Igreja se une a ele em ação de graças.',
          'A missa termina com o envio: "Ide em paz". Não é um fim, é um começo: quem comungou é enviado a viver, na semana, o que celebrou — a ser pão partido para os outros.',
        ],
        quotes: [
          Quote(
            text:
                'A Eucaristia é a fonte e o cume de toda a vida cristã.',
            reference: 'CIC 1324',
          ),
          Quote(
            text:
                'A Liturgia é o cume para o qual tende a ação da Igreja e, ao mesmo tempo, a fonte donde emana toda a sua força.',
            reference: 'Sacrosanctum Concilium, 10',
          ),
        ],
        questions: [
          'Em que parte da missa eu mais me distraio? Por quê?',
          'O que significa, para mim, comungar?',
          'Como levo a missa de domingo para a minha semana?',
        ],
      ),
      Lesson(
        id: 'm-liturgia-l2',
        title: 'Os sacramentos da iniciação',
        minutes: 20,
        cover: 'assets/images/capa-velas.webp',
        body: [
          'Batismo, Crisma e Eucaristia são os três sacramentos da iniciação cristã: eles introduzem a pessoa na vida de Cristo e da Igreja. O Batismo nos faz filhos de Deus; a Crisma nos dá a força do Espírito Santo; a Eucaristia nos alimenta com o próprio Cristo.',
          'No Batismo, a pessoa é mergulhada na morte e na ressurreição de Cristo: morre o homem velho e nasce o homem novo. É o fundamento de toda a vida cristã — e é justamente esse fundamento que o Caminho ajuda a redescobrir.',
          'Na Crisma, o Espírito Santo é dado em plenitude, como no Pentecostes, para que o cristão seja testemunha. É o sacramento da maturidade cristã: quem é crismado assume a fé como sua e a anuncia.',
          'A Eucaristia é o sacramento que se repete: semana após semana, o cristão se alimenta do Corpo de Cristo para viver como Cristo. Por isso ela está no centro da vida da comunidade.',
        ],
        quotes: [
          Quote(
            text:
                'Os três sacramentos da iniciação cristã — Batismo, Confirmação e Eucaristia — constituem uma unidade.',
            reference: 'CIC 1212',
          ),
        ],
        questions: [
          'O que o meu Batismo significa para a minha vida de hoje?',
          'Como vivo a força do Espírito recebida na Crisma?',
          'A Eucaristia dominical é o centro da minha semana?',
        ],
      ),
      Lesson(
        id: 'm-liturgia-l3',
        title: 'O ano litúrgico',
        minutes: 14,
        cover: 'assets/images/capa-igreja.webp',
        body: [
          'A Igreja vive o tempo de um jeito próprio: o ano litúrgico. Ele começa no Advento, tempo de espera e esperança; passa pelo Natal, pela Quaresma, pela Páscoa — o centro de tudo — e pelo Tempo Comum, até a festa de Cristo Rei.',
          'Cada tempo tem uma cor, um clima e uma pedagogia. O Advento ensina a esperar; a Quaresma, a converter-se; a Páscoa, a viver como ressuscitado; o Tempo Comum, a crescer no dia a dia. Viver o ano litúrgico é deixar que o tempo, com seus ritmos, forme a fé.',
          'As festas dos santos pontuam o ano como exemplos vivos: cada santo mostra um jeito concreto de viver o Evangelho. Celebrar um santo é lembrar que a santidade é possível — e é para nós.',
          'A comunidade do Caminho vive intensamente esse calendário: a Vigília Pascal é o seu coração, e as festas do ano são celebradas em comunidade, com a Palavra e a Eucaristia.',
        ],
        quotes: [
          Quote(
            text:
                'A santa mãe Igreja considera seu dever celebrar, em determinados dias do ano, a obra salvífica de seu divino Esposo.',
            reference: 'Sacrosanctum Concilium, 102',
          ),
        ],
        questions: [
          'Em que tempo litúrgico estamos? O que ele me pede?',
          'Qual santo me inspira mais neste momento da vida?',
          'Como posso viver melhor o próximo tempo forte da Igreja?',
        ],
      ),
      Lesson(
        id: 'm-liturgia-l4',
        title: 'A Vigília Pascal',
        minutes: 18,
        cover: 'assets/images/capa-velas.webp',
        body: [
          'A Vigília Pascal, na noite do Sábado Santo, é a celebração mais importante do ano: nela a Igreja celebra a Ressurreição de Cristo, a vitória da vida sobre a morte. É a "mãe de todas as vigílias".',
          'A celebração tem quatro partes: a bênção do fogo novo e do círio pascal, a Liturgia da Palavra com as grandes leituras da história da salvação, a Liturgia Batismal — com a bênção da água e a renovação das promessas — e a Liturgia Eucarística.',
          'Para as comunidades do Caminho, a Vigília tem um sentido especial: é nela que se renova solenemente o Batismo no fim do itinerário. Depois de anos de caminho, os irmãos professam de novo a fé, de velas acesas, diante da Igreja.',
          'Viver bem a Vigília é viver bem a Páscoa: entrar na noite com Cristo, atravessar a morte com ele e sair, com ele, para a vida nova. É a noite que ilumina todas as outras noites do ano.',
        ],
        quotes: [
          Quote(
            text:
                'Esta é a noite em que Cristo, rompendo os laços da morte, ressuscitou vitorioso.',
            reference: 'Exsultet (Precônio Pascal)',
          ),
        ],
        questions: [
          'O que a Ressurreição muda na minha vida concreta?',
          'Como me preparo para viver bem a próxima Vigília Pascal?',
          'Que "morte" Deus me chama a atravessar com Cristo?',
        ],
      ),
    ],
  ),
  StudyTrack(
    id: 'm-comunidade',
    title: 'Vida em comunidade',
    description:
        'A fraternidade vivida na prática: convivência, correção fraterna e missão.',
    cover: 'assets/images/capa-comunidade.webp',
    lessons: [
      Lesson(
        id: 'm-comunidade-l1',
        title: 'A comunidade dos primeiros cristãos',
        minutes: 15,
        cover: 'assets/images/capa-comunidade.webp',
        body: [
          'O livro dos Atos dos Apóstolos descreve a primeira comunidade cristã com uma frase que virou modelo para a Igreja de todos os tempos: eram perseverantes no ensino dos apóstolos, na comunhão fraterna, no partir do pão e nas orações.',
          'Aquela comunidade não era perfeita — os Atos mostram também conflitos e dificuldades. Mas havia algo que impressionava os de fora: "Vede como eles se amam". O amor fraterno era o sinal de que Cristo estava vivo no meio deles.',
          'O Caminho busca viver esse modelo: uma comunidade pequena, onde todos se conhecem, partilham a Palavra e o pão, e se ajudam nas necessidades materiais e espirituais.',
          'A referência aos primeiros cristãos não é nostalgia: é um critério. Sempre que a comunidade esfria, ela volta a Atos 2 e pergunta: estamos vivendo como eles viviam?',
        ],
        quotes: [
          Quote(
            text:
                'Eram perseverantes no ensino dos apóstolos, na comunhão fraterna, no partir do pão e nas orações.',
            reference: 'At 2,42',
          ),
          Quote(
            text:
                'Vede como eles se amam.',
            reference: 'Tertuliano, Apologético, 39 (sobre os primeiros cristãos)',
          ),
        ],
        questions: [
          'O que os de fora veem quando olham para a minha comunidade?',
          'Em que a nossa comunidade se parece com a de Atos 2? Em que difere?',
          'Como posso contribuir mais para a vida fraterna?',
        ],
      ),
      Lesson(
        id: 'm-comunidade-l2',
        title: 'A correção fraterna',
        minutes: 13,
        cover: 'assets/images/capa-comunidade.webp',
        body: [
          'Viver junto revela os defeitos de cada um — inclusive os nossos. Por isso a vida em comunidade inclui a correção fraterna: dizer ao irmão, com caridade e em particular, aquilo que ele precisa ouvir para crescer.',
          'O Evangelho dá a regra: "Se teu irmão pecar contra ti, vai e corrige-o, a sós, entre ti e ele". A correção não é julgamento nem fofoca: é um ato de amor, feito a sós, com mansidão, e só depois, se necessário, com a comunidade.',
          'Receber correção também é um caminho: exige humildade para escutar sem se defender e discernir se há verdade naquilo que o irmão diz. Quem nunca aceita ser corrigido não cresce.',
          'Na prática da comunidade, a correção acontece nas convivências e nos escrutínios, sempre com a ajuda dos catequistas e do presbítero. O objetivo nunca é humilhar: é ajudar o irmão a voltar ao caminho.',
        ],
        quotes: [
          Quote(
            text:
                'Se teu irmão pecar contra ti, vai e corrige-o, a sós, entre ti e ele.',
            reference: 'Mt 18,15',
          ),
        ],
        questions: [
          'Consigo receber uma correção sem me fechar?',
          'Há alguém a quem devo uma palavra de correção fraterna?',
          'Como distinguir correção de julgamento?',
        ],
      ),
      Lesson(
        id: 'm-comunidade-l3',
        title: 'A família na comunidade',
        minutes: 12,
        cover: 'assets/images/capa-comunidade.webp',
        body: [
          'No Caminho, a família é o primeiro lugar da fé: é em casa que os filhos aprendem a rezar, a perdoar e a amar. A Igreja chama a família de "Igreja doméstica", uma pequena igreja onde Cristo está presente.',
          'A comunidade apoia as famílias: nas dificuldades do casamento, na educação dos filhos, nas crises financeiras e nas doenças. Ninguém carrega a cruz sozinho quando há irmãos por perto.',
          'Os filhos crescem vendo os pais celebrarem, partilharem e servirem. Essa transmissão da fé no dia a dia vale mais do que mil discursos: as crianças aprendem a fé vendo-a vivida.',
          'Também os que vivem sozinhos — solteiros, viúvos, separados — encontram na comunidade uma família. A comunidade é o lugar onde ninguém é estranho por muito tempo.',
        ],
        quotes: [
          Quote(
            text:
                'A família cristã é como uma Igreja doméstica.',
            reference: 'Lumen Gentium, 11',
          ),
        ],
        questions: [
          'Como a fé é vivida na minha casa, no dia a dia?',
          'O que meus filhos (ou as pessoas ao meu redor) aprendem vendo a minha fé?',
          'Quem, na minha comunidade, precisa de apoio neste momento?',
        ],
      ),
    ],
  ),
  StudyTrack(
    id: 'm-oracao',
    title: 'Oração e missão',
    description:
        'A oração pessoal, o terço, a Liturgia das Horas e o envio missionário.',
    cover: 'assets/images/capa-oracao.webp',
    lessons: [
      Lesson(
        id: 'm-oracao-l1',
        title: 'O que é rezar',
        minutes: 12,
        cover: 'assets/images/capa-oracao.webp',
        body: [
          'Rezar é falar com Deus — e, sobretudo, deixar Deus falar conosco. O Catecismo resume: a oração é a elevação da alma a Deus, ou o pedido a Deus dos bens convenientes. É relação, não técnica.',
          'Há muitas formas de oração: a oração vocal (com palavras, como o Pai-Nosso e o terço), a meditação (refletir sobre a Palavra) e a contemplação (descansar em silêncio diante de Deus). Todas são boas; cada pessoa encontra a sua.',
          'A oração precisa de fidelidade mais do que de sentimento. Há dias em que rezar é consolador e dias em que é árido. Os santos ensinam que a fidelidade na aridez vale tanto quanto o consolo — às vezes, mais.',
          'Um bom começo é simples: um horário fixo, um lugar tranquilo, a Palavra do dia e o Pai-Nosso. Dez minutos fiéis valem mais do que uma hora de vez em quando.',
        ],
        quotes: [
          Quote(
            text:
                'A oração é a elevação da alma a Deus ou o pedido a Deus dos bens convenientes.',
            reference: 'CIC 2559',
          ),
          Quote(
            text: 'Orai sem cessar.',
            reference: '1Ts 5,17',
          ),
        ],
        questions: [
          'Quando e onde eu rezo? Tenho um horário e um lugar?',
          'O que mais me distrai na oração? Como lidar com isso?',
          'Rezo mais pedindo ou mais agradecendo e escutando?',
        ],
      ),
      Lesson(
        id: 'm-oracao-l2',
        title: 'O terço e a Liturgia das Horas',
        minutes: 14,
        cover: 'assets/images/capa-oracao.webp',
        body: [
          'O terço é uma das orações mais queridas do povo católico: com as contas, meditam-se os mistérios da vida de Cristo — gozosos, luminosos, dolorosos e gloriosos — com Maria, que guardava todas as coisas no coração.',
          'Rezar o terço não é repetir palavras vazias: é deixar que a repetição acalme o coração e abra espaço para contemplar Cristo. Muitos irmãos rezam o terço no caminho do trabalho, em família ou antes de dormir.',
          'A Liturgia das Horas é a oração oficial da Igreja, rezada ao longo do dia: Laudes (de manhã), as horas menores, Vésperas (à tarde) e Completas (à noite). Ela é feita sobretudo de salmos e leituras da Escritura.',
          'As Laudes, a oração da manhã, são especialmente queridas nas comunidades: começar o dia louvando a Deus muda o tom de tudo o que vem depois.',
        ],
        quotes: [
          Quote(
            text:
                'Maria guardava todas essas coisas, meditando-as no coração.',
            reference: 'Lc 2,19',
          ),
        ],
        questions: [
          'Qual mistério do terço mais fala ao meu coração hoje?',
          'Já experimentei rezar as Laudes ou as Vésperas?',
          'Como seria o meu dia se começasse com dez minutos de oração?',
        ],
      ),
      Lesson(
        id: 'm-oracao-l3',
        title: 'Enviados em missão',
        minutes: 14,
        cover: 'assets/images/capa-amanhecer.webp',
        body: [
          'Quem encontra Cristo não consegue guardá-lo só para si: a fé se torna missão. A missão começa em casa — no testemunho da vida — e se estende à paróquia, ao bairro e, para alguns, aos confins da terra.',
          'No Caminho, a missão tem rostos concretos: as catequeses abertas aos afastados, as visitas às famílias, o anúncio nas praças e, para as famílias que se dispõem, a missão ad gentes em outros países.',
          'Também há os seminários missionários Redemptoris Mater, nascidos do Caminho, que formam padres para servir onde a Igreja mais precisa — muitos deles em terras de missão.',
          'Mas a missão mais importante é a de todos os dias: ser cristão no trabalho, na escola, na vizinhança. Como dizia São Francisco, "pregai o Evangelho sempre; se necessário, usas palavras". O testemunho vem primeiro.',
        ],
        quotes: [
          Quote(
            text:
                'Ide por todo o mundo e pregai o Evangelho a toda criatura.',
            reference: 'Mc 16,15',
          ),
          Quote(
            text:
                'Deus é amor.',
            reference: '1Jo 4,8',
          ),
        ],
        questions: [
          'Quem, ao meu redor, precisa ouvir falar de Cristo por meio da minha vida?',
          'O que me impede de anunciar a fé com mais ousadia?',
          'Como posso servir concretamente a minha paróquia nesta semana?',
        ],
      ),
    ],
  ),
];
