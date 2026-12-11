import '../models/models.dart';
import 'expanded_study_content.dart';

/// Formação católica geral: profissão de fé, vida moral, sacramentos,
/// mariologia, história e fundamentos bíblicos. O índice temático fica
/// em study_topics.dart e é navegável a partir da Bíblia.
const List<StudyTrack> studyModules = [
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
  ...expandedStudyModules,
];
