import '../models/models.dart';

/// Estudo da Rede Católica.
///
/// Quatro módulos com texto completo, citações com referência real e
/// perguntas de reflexão. O progresso (lições concluídas e favoritas)
/// é salvo localmente.
///
/// O Caminho Neocatecumenal, que era o foco do aplicativo, agora é um
/// dos módulos do Estudo, ao lado do Credo, dos Mandamentos e de Maria.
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
        'Um dos itinerários de fé da Igreja: o que é, sua história, seus pilares e suas etapas. O Caminho é um módulo do Estudo — o aplicativo agora é católico geral.',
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
    ],
  ),
  StudyTrack(
    id: 'm-credo',
    title: 'O Credo e os Sacramentos',
    description:
        'A fé professada no Credo e celebrada nos sete sacramentos da Igreja.',
    cover: 'assets/images/capa-igreja.webp',
    lessons: [
      Lesson(
        id: 'm-credo-l1',
        title: 'O Credo: a fé da Igreja em poucas palavras',
        minutes: 13,
        cover: 'assets/images/capa-igreja.webp',
        body: [
          'O Credo é o resumo da fé cristã: em poucas frases, ele diz quem é Deus, quem é Jesus Cristo e o que a Igreja crê sobre a salvação. Rezá-lo é professar a fé junto com toda a Igreja, de todos os tempos e lugares.',
          'O Símbolo dos Apóstolos, o Credo mais antigo, nasceu da preparação dos catecúmenos para o Batismo na Igreja antiga: antes de serem batizados, eles professavam a fé pergunta por pergunta. Até hoje, na Vigília Pascal, a Igreja renova o Batismo com as mesmas perguntas.',
          'O Credo não é uma lista de ideias para concordar com a cabeça: é uma confissão de confiança. Quando dizemos "creio", estamos dizendo "eu me apoio, eu confio, eu entrego a minha vida a este Deus". A fé é, antes de tudo, uma relação.',
          'Há também o Símbolo Niceno-Constantinopolitano, mais longo, professado na missa aos domingos e solenidades. Os dois dizem a mesma fé: um Deus em três Pessoas, Jesus Cristo verdadeiro Deus e verdadeiro homem, morto e ressuscitado, e a Igreja, a comunhão dos santos e a vida eterna.',
        ],
        quotes: [
          Quote(
            text:
                'Se confessares com a tua boca que Jesus é o Senhor e creres no teu coração que Deus o ressuscitou dos mortos, serás salvo.',
            reference: 'Rm 10,9',
          ),
          Quote(
            text:
                'A fé é a certeza daquilo que se espera e a prova das realidades que não se veem.',
            reference: 'Hb 11,1',
          ),
        ],
        questions: [
          'O que significa, para mim, dizer "creio" — e não apenas "acho"?',
          'Qual artigo do Credo é mais difícil para mim? Por quê?',
          'Como a minha vida mostra aquilo que professo no Credo?',
        ],
      ),
      Lesson(
        id: 'm-credo-l2',
        title: 'Os sete sacramentos',
        minutes: 15,
        cover: 'assets/images/capa-velas.webp',
        body: [
          'A Igreja celebra sete sacramentos: Batismo, Crisma e Eucaristia, que iniciam na vida cristã; Penitência e Unção dos Enfermos, que curam; Ordem e Matrimônio, que colocam a vida a serviço da comunhão e da missão.',
          'Os sacramentos não são símbolos vazios: são sinais eficazes da graça, instituídos por Cristo e confiados à Igreja. Isto é, neles Deus age de verdade — perdoa, cura, fortalece, une — por meio de gestos simples: água, óleo, pão, vinho, palavras.',
          'Os sacramentos da iniciação cristã já foram vistos no módulo de Liturgia: o Batismo nos faz filhos de Deus, a Crisma nos dá a força do Espírito e a Eucaristia nos alimenta com o próprio Cristo. Eles formam uma unidade: quem é batizado é chamado à Crisma e à Eucaristia.',
          'Viver dos sacramentos é viver da graça de Deus, e não das próprias forças. A vida cristã não é um esforço solitário de ser bom: é uma vida sustentada pelos sacramentos, pela Palavra e pela oração.',
        ],
        quotes: [
          Quote(
            text:
                'Os sacramentos são sinais eficazes da graça, instituídos por Cristo e confiados à Igreja.',
            reference: 'CIC 1131',
          ),
          Quote(
            text:
                'Os três sacramentos da iniciação cristã — Batismo, Confirmação e Eucaristia — constituem uma unidade.',
            reference: 'CIC 1212',
          ),
        ],
        questions: [
          'Quais sacramentos já recebi? O que cada um deles significa na minha vida?',
          'Vivo os sacramentos como encontros com Deus ou como costumes?',
          'Como posso me preparar melhor para a próxima Eucaristia?',
        ],
      ),
      Lesson(
        id: 'm-credo-l3',
        title: 'Penitência e Unção dos Enfermos',
        minutes: 14,
        cover: 'assets/images/capa-velas.webp',
        body: [
          'A Penitência — a confissão — é o sacramento da cura e do recomeço. Nela, o cristão confessa os seus pecados ao sacerdote, recebe o perdão de Deus e recomeça. Jesus deu esse poder à Igreja na noite da Ressurreição, dizendo aos apóstolos: "A quem perdoardes os pecados, eles lhes serão perdoados".',
          'Confessar-se exige humildade e coragem: dizer os pecados pelo nome, sem desculpas. Mas quem se confessa com sinceridade experimenta uma paz que nenhum esforço próprio dá: a certeza de ser perdoado por Deus.',
          'A Unção dos Enfermos é o sacramento para quem está doente ou em idade avançada: o sacerdote unge o enfermo com óleo, rezando pela sua cura e pelo seu conforto. Não é um sacramento só para a hora da morte — é para todo doente que precisa da força de Deus.',
          'Os dois sacramentos lembram uma verdade central da fé: Deus não abandona quem cai nem quem sofre. Ele se aproxima, perdoa e cura — e a Igreja é o lugar onde esse encontro acontece.',
        ],
        quotes: [
          Quote(
            text:
                'A quem perdoardes os pecados, eles lhes serão perdoados.',
            reference: 'Jo 20,23',
          ),
          Quote(
            text:
                'Se confessarmos os nossos pecados, ele é fiel e justo para nos perdoar os pecados.',
            reference: '1Jo 1,9',
          ),
        ],
        questions: [
          'Quando foi a minha última confissão? O que me impede de me confessar com mais frequência?',
          'Consigo pedir perdão com sinceridade, sem me justificar?',
          'Como acompanho os doentes e idosos da minha comunidade?',
        ],
      ),
      Lesson(
        id: 'm-credo-l4',
        title: 'Ordem e Matrimônio',
        minutes: 13,
        cover: 'assets/images/capa-igreja.webp',
        body: [
          'A Ordem e o Matrimônio são os sacramentos do serviço: neles, Deus consagra pessoas para uma missão na Igreja e no mundo. O padre é ordenado para servir a comunidade como pastor; os esposos se casam para formar uma família e santificar-se no amor conjugal.',
          'Na Ordem, o sacerdote recebe o poder de celebrar a Eucaristia, perdoar os pecados e guiar o povo de Deus. O sacerdócio não é um privilégio: é um serviço, vivido no celibato e na entrega à Igreja.',
          'No Matrimônio, os esposos se tornam sinal do amor de Cristo pela Igreja: um amor fiel, fecundo e para sempre. O casamento cristão não é só um contrato entre duas pessoas, mas uma aliança diante de Deus, aberta à vida.',
          'Os dois sacramentos mostram que a vocação cristã sempre tem um rosto concreto: uns são chamados ao sacerdócio ou à vida consagrada, outros ao casamento e à família. Em todos os casos, a pergunta é a mesma: como Deus quer que eu o sirva?',
        ],
        quotes: [
          Quote(
            text:
                'O homem deixará seu pai e sua mãe e se unirá à sua mulher, e os dois serão uma só carne.',
            reference: 'Gn 2,24',
          ),
          Quote(
            text:
                'A família cristã é como uma Igreja doméstica.',
            reference: 'Lumen Gentium, 11',
          ),
        ],
        questions: [
          'Qual é a minha vocação — e como estou respondendo a ela?',
          'Como rezo pelas vocações sacerdotais e pelas famílias?',
          'O que a minha vocação pede de mim nesta fase da vida?',
        ],
      ),
    ],
  ),
  StudyTrack(
    id: 'm-mandamentos',
    title: 'Os Mandamentos e a vida moral',
    description:
        'Os Dez Mandamentos, o mandamento do amor e a vida moral do cristão.',
    cover: 'assets/images/capa-palavra.webp',
    lessons: [
      Lesson(
        id: 'm-mandamentos-l1',
        title: 'Os Dez Mandamentos',
        minutes: 14,
        cover: 'assets/images/capa-palavra.webp',
        body: [
          'Os Dez Mandamentos foram dados por Deus a Moisés no monte Sinai, como o caminho da aliança: "Eu sou o Senhor, teu Deus, que te tirei da terra do Egito". Eles não são imposições arbitrárias, mas as condições da liberdade — o mapa para viver como filho de Deus.',
          'Os três primeiros mandamentos dizem respeito a Deus: não ter outros deuses, não tomar o seu nome em vão e santificar o dia do Senhor. Os outros sete dizem respeito ao próximo: honrar pai e mãe, não matar, não cometer adultério, não roubar, não levantar falso testemunho, não cobiçar.',
          'Jesus não aboliu os mandamentos: ele os levou à plenitude. No Sermão da Montanha, ele mostra que a lei não se cumpre só por fora — não basta não matar; é preciso não odiar. Não basta não adulterar; é preciso guardar o coração puro.',
          'Os mandamentos não são um peso: são um caminho de liberdade. Quem os vive descobre que a obediência a Deus não diminui a vida — ela a protege do que destrói: da idolatria, da mentira, da violência e da cobiça.',
        ],
        quotes: [
          Quote(
            text:
                'Eu sou o Senhor, teu Deus, que te tirei da terra do Egito, da casa da servidão.',
            reference: 'Ex 20,2',
          ),
          Quote(
            text:
                'Não vim abolir a Lei, mas levá-la à plenitude.',
            reference: 'Mt 5,17',
          ),
        ],
        questions: [
          'Qual mandamento é mais difícil para mim hoje? Por quê?',
          'Vejo os mandamentos como caminho de liberdade ou como peso?',
          'O que a minha vida diria sobre o primeiro mandamento — "não terás outros deuses"?',
        ],
      ),
      Lesson(
        id: 'm-mandamentos-l2',
        title: 'O mandamento novo: amar como Cristo amou',
        minutes: 13,
        cover: 'assets/images/capa-palavra.webp',
        body: [
          'Quando perguntaram a Jesus qual é o maior mandamento, ele respondeu com dois: amar a Deus de todo o coração, de toda a alma e de todo o entendimento, e amar o próximo como a si mesmo. "Destes dois mandamentos dependem toda a Lei e os Profetas."',
          'Na Última Ceia, Jesus deu um mandamento novo: "Amai-vos uns aos outros, como eu vos amei". A medida do amor já não é o que fazemos por nós mesmos, mas o que Cristo fez por nós — até dar a vida na cruz.',
          'O amor é o cumprimento da lei: quem ama de verdade não mata, não rouba, não mente, não cobiça. Por isso São Paulo diz que o amor é paciente, benigno, não se irrita, tudo crê, tudo espera, tudo suporta.',
          'Amar como Cristo amou não é um sentimento: é uma decisão, renovada todos os dias, de servir, perdoar e dar-se. É o que a comunidade do Caminho tenta viver: irmãos que se amam não por simpatia, mas porque Cristo os amou primeiro.',
        ],
        quotes: [
          Quote(
            text:
                'Amarás o Senhor, teu Deus, de todo o teu coração, de toda a tua alma e de todo o teu entendimento.',
            reference: 'Mt 22,37',
          ),
          Quote(
            text: 'Dou-vos um mandamento novo: amai-vos uns aos outros, como eu vos amei.',
            reference: 'Jo 13,34',
          ),
          Quote(
            text:
                'O amor é o cumprimento da lei.',
            reference: 'Rm 13,10',
          ),
        ],
        questions: [
          'Quem é o "próximo" que Deus me pede para amar hoje?',
          'Amo mais por sentimento ou por decisão?',
          'O que mudaria na minha vida se eu amasse como Cristo amou?',
        ],
      ),
      Lesson(
        id: 'm-mandamentos-l3',
        title: 'A consciência e o exame de consciência',
        minutes: 12,
        cover: 'assets/images/capa-oracao.webp',
        body: [
          'A consciência é a voz interior que diz o que é bom e o que é mau: é, como diz a tradição, o "santuário" onde Deus fala ao coração. Formar bem a consciência — pela Palavra, pelo Catecismo e pelo acompanhamento espiritual — é uma das tarefas mais importantes da vida cristã.',
          'O exame de consciência é a prática de parar, no fim do dia, e perguntar: onde Deus esteve hoje? O que fiz de bom? Onde falhei? É um olhar sereno, sem condenação e sem desculpas, feito diante de Deus.',
          'Um bom exame tem três passos: agradecer o dia, reconhecer as faltas com sinceridade e pedir a graça de recomeçar. Cinco minutos por noite bastam — e mudam a forma de viver o dia seguinte.',
          'A consciência pode se deformar: pelo costume do pecado, pela opinião dos outros ou pela falta de formação. Por isso ela precisa ser formada sempre — e a confissão regular é um dos melhores meios para isso.',
        ],
        quotes: [
          Quote(
            text:
                'Sonda-me, ó Deus, e conhece o meu coração; prova-me e conhece os meus pensamentos.',
            reference: 'Sl 139,23',
          ),
          Quote(
            text:
                'A consciência é o núcleo mais secreto e o santuário do homem, onde ele se encontra a sós com Deus.',
            reference: 'Gaudium et Spes, 16',
          ),
        ],
        questions: [
          'Tenho o hábito do exame de consciência? Quando e como o faço?',
          'Consigo reconhecer as minhas faltas sem me condenar nem me desculpar?',
          'O que a minha consciência tem me dito nestes dias?',
        ],
      ),
      Lesson(
        id: 'm-mandamentos-l4',
        title: 'Pecado, perdão e recomeço',
        minutes: 13,
        cover: 'assets/images/capa-amanhecer.webp',
        body: [
          'O pecado é, antes de tudo, uma ruptura: com Deus, com os outros e consigo mesmo. Ele começa no coração — no desejo desordenado, na mentira, no orgulho — e se torna ato. Ninguém está livre dele: "quem diz que não tem pecado, engana-se a si mesmo".',
          'Mas a história não termina no pecado: ela continua no perdão. A parábola do filho pródigo mostra o Pai que espera, corre ao encontro do filho que volta e faz festa pelo seu retorno. Deus não se cansa de perdoar — somos nós que nos cansamos de pedir perdão.',
          'O perdão de Deus chega a nós sobretudo no sacramento da Penitência, mas também se vive no dia a dia: pedindo perdão a quem ofendemos, perdoando quem nos ofendeu e recomeçando, sem ficar preso ao passado.',
          'A vida moral não é uma sucessão de quedas e castigos: é uma caminhada de recomeços. Cada manhã é uma chance nova. Como diz o profeta, as misericórdias do Senhor se renovam a cada manhã — e o cristão vive dessa novidade.',
        ],
        quotes: [
          Quote(
            text:
                'Pai, pequei contra o céu e contra ti; já não sou digno de ser chamado teu filho.',
            reference: 'Lc 15,21',
          ),
          Quote(
            text:
                'Se confessarmos os nossos pecados, ele é fiel e justo para nos perdoar os pecados.',
            reference: '1Jo 1,9',
          ),
        ],
        questions: [
          'Consigo crer que Deus me perdoa de verdade — ou fico preso à culpa?',
          'A quem devo pedir perdão? A quem preciso perdoar?',
          'O que significa, para mim, recomeçar a cada manhã?',
        ],
      ),
    ],
  ),
  StudyTrack(
    id: 'm-maria',
    title: 'Maria, Mãe da Igreja',
    description:
        'Maria na Escritura, os dogmas marianos, o Rosário e as devoções, e Nossa Senhora Aparecida, padroeira do Brasil.',
    lessons: [
      Lesson(
        id: 'm-maria-l1',
        title: 'Maria na Escritura',
        minutes: 12,
        body: [
          'Maria aparece no Evangelho como a serva que diz sim: na Anunciação, o anjo Gabriel lhe anuncia que será a Mãe do Salvador, e ela responde: "Eis aqui a escrava do Senhor; faça-se em mim segundo a vossa palavra" (Lc 1,38).',
          'Em Caná, é Maria quem percebe a falta de vinho e diz aos serventes: "Fazei tudo o que ele vos disser" (Jo 2,5) — palavras que resumem toda a devoção mariana: Maria sempre aponta para Jesus. Ao pé da cruz, Jesus a entrega a João como mãe: "Eis a tua mãe" (Jo 19,27), e João representa todos os discípulos.',
          'O Catecismo ensina que Maria, "a Mãe de Jesus, é também a Mãe da Igreja, porque ela é a Mãe daquele que é a Cabeça de todo o Corpo" (cf. CIC 963). A devoção a Maria nunca tira nada de Cristo: ela é o caminho mais curto para chegar a Ele.',
          'O Rosário, a oração mariana mais querida do povo, é uma meditação da vida de Cristo com Maria: em cada dezena, contemplamos um mistério da vida do Senhor, acompanhados pela Ave Maria.',
        ],
        quotes: [
          Quote(
            text: 'Fazei tudo o que ele vos disser.',
            reference: 'Jo 2,5',
          ),
          Quote(
            text: 'Bendita és tu entre as mulheres e bendito é o fruto do teu ventre.',
            reference: 'Lc 1,42',
          ),
        ],
        questions: [
          'O que a resposta de Maria na Anunciação me ensina sobre a fé?',
          'Em que momentos da minha vida eu preciso ouvir "fazei tudo o que ele vos disser"?',
          'Como é a minha relação com Maria: distante, de costume ou de confiança?',
        ],
      ),
      Lesson(
        id: 'm-maria-l2',
        title: 'Os dogmas marianos',
        minutes: 12,
        body: [
          'A Igreja proclamou quatro dogmas sobre Maria, ao longo dos séculos, para proteger a fé em Jesus. O primeiro, no Concílio de Éfeso (431), declarou Maria como Theotokos, Mãe de Deus: porque o filho que ela gerou é verdadeiramente Deus, Maria é verdadeiramente Mãe de Deus.',
          'A virgindade perpétua de Maria — antes, durante e depois do parto — foi professada desde os primeiros séculos e confirmada pelo Concílio de Latrão (649). Ela é sinal de que Jesus nasceu por obra do Espírito Santo, não por vontade humana.',
          'A Imaculada Conceição, proclamada por Pio IX em 1854, ensina que Maria foi preservada do pecado original desde o primeiro instante de sua existência, em vista dos méritos de Cristo. Ela é a primeira redimida, a "cheia de graça" (Lc 1,28).',
          'A Assunção, proclamada por Pio XII em 1950, ensina que Maria, ao fim de sua vida terrena, foi elevada em corpo e alma à glória do céu. Ela é a imagem da Igreja que há de vir: o que Deus fez nela, fará em todos os que são de Cristo.',
        ],
        quotes: [
          Quote(
            text:
                'A Virgem Maria é reconhecida e honrada como verdadeira Mãe de Deus e do Redentor.',
            reference: 'CIC 509',
          ),
        ],
        questions: [
          'Por que defender quem é Maria é defender quem é Jesus?',
          'O que a Imaculada Conceição diz sobre a graça de Deus?',
          'A Assunção me dá esperança para a minha própria vida?',
        ],
      ),
      Lesson(
        id: 'm-maria-l3',
        title: 'O Rosário e as devoções marianas',
        minutes: 10,
        body: [
          'O Rosário é a oração mariana mais difundida no mundo. São João Paulo II o chamou de "oração contemplativa por excelência": enquanto os lábios repetem a Ave Maria, o coração contempla os mistérios da vida de Cristo — gozosos, luminosos, dolorosos e gloriosos.',
          'A tradição liga o Rosário a São Domingos de Gusmão, no século XIII, e a sua difusão à vitória de Lepanto, em 1571, atribuída à intercessão de Nossa Senhora do Rosário. Em 2002, João Paulo II acrescentou os mistérios luminosos, completando o ciclo da vida de Jesus.',
          'Outras devoções marianas marcam a vida da Igreja: a novena, o escapulário do Carmo, as festas de Nossa Senhora ao longo do ano litúrgico, e as peregrinações aos santuários marianos — Fátima, Lourdes, Guadalupe e, no Brasil, Aparecida.',
          'A devoção a Maria não é superstição: é a imitação de sua fé. O Catecismo resume: Maria é "o modelo da fé e da caridade" (CIC 967), e a verdadeira devoção a ela conduz sempre a Cristo.',
        ],
        quotes: [
          Quote(
            text: 'O Rosário é a oração que acompanha sempre a minha vida.',
            reference: 'São João Paulo II',
          ),
        ],
        questions: [
          'Já rezei o Rosário com atenção, meditando os mistérios, ou só repeti as palavras?',
          'Qual devoção mariana faz mais sentido para mim e por quê?',
          'O que posso imitar de Maria nesta semana?',
        ],
      ),
      Lesson(
        id: 'm-maria-l4',
        title: 'Nossa Senhora Aparecida',
        minutes: 10,
        body: [
          'Em 1717, três pescadores — Domingos Garcia, João Alves e Filipe Pedroso — lançaram as redes no rio Paraíba do Sul e, em vez de peixes, pescaram uma imagem de Nossa Senhora da Conceição, primeiro o corpo, depois a cabeça. Depois disso, a pesca foi abundante.',
          'A imagem, escura pela água do rio, ficou conhecida como Nossa Senhora Aparecida — "aparecida" nas águas. A devoção cresceu de boca em boca, e o santuário de Aparecida tornou-se o maior do Brasil e um dos maiores do mundo.',
          'Em 1930, o Papa Pio XI proclamou Nossa Senhora Aparecida padroeira do Brasil, e sua festa, em 12 de outubro, é feriado nacional. Em 1980, São João Paulo II consagrou a basílica; em 2017, o Papa Francisco celebrou os 300 anos do aparecimento da imagem.',
          'Aparecida é a Mãe do povo brasileiro: a ela recorrem os pobres, os doentes, os viajantes e as famílias. Sua imagem nos lembra que Maria apareceu entre pescadores simples — e continua aparecendo na vida de quem a procura com fé.',
        ],
        quotes: [
          Quote(
            text:
                'A devoção a Nossa Senhora Aparecida é a maior expressão da fé do povo brasileiro.',
            reference: 'CNBB',
          ),
        ],
        questions: [
          'O que Nossa Senhora Aparecida representa para o Brasil?',
          'Já visitei ou gostaria de visitar o santuário de Aparecida?',
          'Que graça eu pediria hoje a Nossa Senhora Aparecida?',
        ],
      ),
    ],
  ),
];
