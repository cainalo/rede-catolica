/// Desdobramentos dos temas doutrinais: subaulas de aprofundamento e notas
/// contextuais que podem ser abertas sem abandonar a leitura principal.
class TopicPopupNote {
  const TopicPopupNote({
    required this.title,
    required this.body,
    required this.reference,
  });
  final String title;
  final String body;
  final String reference;
}

class TopicSubLesson {
  const TopicSubLesson({
    required this.title,
    required this.paragraphs,
    required this.note,
  });
  final String title;
  final List<String> paragraphs;
  final TopicPopupNote note;
}

class TopicDeepening {
  const TopicDeepening({required this.subLessons});
  final List<TopicSubLesson> subLessons;
}

const Map<String, TopicDeepening> topicDeepening = {
  'alianca': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'As alianças na história da salvação', paragraphs: [
      "A Bíblia apresenta uma sequência de alianças que não são episódios desconectados. Noé recebe a promessa de que Deus preservará a criação; Abraão é chamado a sair de sua terra e recebe a promessa de uma descendência; no Sinai, Israel é constituído povo da aliança; a casa de Davi recebe a promessa de um reino; os profetas anunciam uma aliança nova, escrita no coração. Cada etapa amplia a compreensão da fidelidade divina e prepara a missão universal.",
      "Essas alianças têm sinais, responsabilidades e promessas próprias. A eleição de Israel não significa fechamento diante das nações: desde Abraão, a bênção tem horizonte universal. A leitura cristã reconhece a plenitude em Cristo sem desprezar a história e a tradição de Israel, pois a raiz judaica da fé cristã permanece constitutiva de sua identidade.",
    ], note: TopicPopupNote(title: 'Berit: aliança', body: "A palavra hebraica berit indica um vínculo solene, estabelecido por promessa e compromisso. Na Bíblia, Deus toma a iniciativa e convida o povo a responder com fidelidade.", reference: 'Gn 9; 15; Ex 19–24; Jr 31,31-34; CIC 54-64')),
    TopicSubLesson(title: 'A aliança celebrada na Eucaristia', paragraphs: [
      "Na Última Ceia, Jesus identifica o cálice com o sangue da nova aliança. A cruz e a Ressurreição realizam a libertação definitiva do pecado e da morte. A Eucaristia torna presente sacramentalmente o sacrifício pascal e reúne a comunidade na comunhão com Cristo. Participar da mesa do Senhor exige reconhecer o vínculo entre culto e vida: a aliança celebrada pede fidelidade, reconciliação e caridade.",
      "A aliança é dom antes de ser tarefa. A obediência cristã não compra o amor de Deus; é resposta agradecida a uma graça recebida. Isso impede tanto o legalismo, que imagina merecer a salvação por desempenho, quanto o relativismo, que separa a graça de qualquer conversão concreta.",
    ], note: TopicPopupNote(title: 'Nova e eterna aliança', body: "Cristo é mediador da nova aliança. Seu sangue não inaugura um pacto provisório, mas a comunhão definitiva que a Igreja celebra e anuncia até sua vinda gloriosa.", reference: 'Lc 22,20; Hb 8–10; 1Cor 11,23-26; CIC 613-614')),
  ]),
  'batismo': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Água, Espírito e participação na Páscoa', paragraphs: [
      "O Batismo une a pessoa à morte e à Ressurreição de Cristo. A água evoca purificação, nascimento e passagem: assim como Israel atravessou o mar rumo à liberdade, o batizado passa de uma existência dominada pelo pecado para a vida nova em Cristo. O sacramento perdoa os pecados, comunica a graça santificante e incorpora à Igreja.",
      "Essa vida nova não elimina imediatamente as fragilidades humanas nem dispensa o combate espiritual. O batizado continua precisando de formação, oração, Eucaristia e conversão. O caráter batismal permanece, mas a vida batismal precisa ser alimentada diariamente e amadurecer em caridade.",
    ], note: TopicPopupNote(title: 'Caráter indelével', body: "É a marca espiritual permanente que configura o batizado a Cristo. Por isso o Batismo é recebido uma única vez e não pode ser repetido.", reference: 'Rm 6,3-11; CIC 1262-1274')),
    TopicSubLesson(title: 'Batismo de crianças e catecumenato de adultos', paragraphs: [
      "O Batismo de crianças expressa que a salvação é dom gratuito e que ninguém começa a vida cristã por mérito próprio. Pais, padrinhos e comunidade assumem a responsabilidade de educar a criança na fé. O adulto, por sua vez, percorre um itinerário catecumenal de escuta, conversão, oração e profissão de fé antes de receber o sacramento.",
      "A diferença de preparação não altera o dom recebido. Em ambos os casos, o Batismo insere na Igreja e chama à santidade. A comunidade não deve abandonar os recém-batizados: precisa acompanhá-los na iniciação cristã, na participação litúrgica e na descoberta concreta da vocação.",
    ], note: TopicPopupNote(title: 'Catecumenato', body: "É o processo de iniciação dos adultos que se preparam para receber os sacramentos do Batismo, da Confirmação e da Eucaristia. Inclui catequese, liturgia, conversão e integração comunitária.", reference: 'At 8,26-40; CIC 1229-1233')),
  ]),
  'caridade': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A caridade como forma da vida cristã', paragraphs: [
      "A caridade não é apenas uma emoção favorável nem uma disposição genérica de ajudar. É a virtude teologal pela qual amamos a Deus sobre todas as coisas e ao próximo por amor de Deus. Sua fonte é a própria vida trinitária comunicada pela graça. O cristão aprende a amar porque foi amado primeiro e recebeu em Cristo a medida do amor.",
      "A caridade integra as demais virtudes e dá forma à vida moral. Justiça sem caridade pode endurecer; generosidade sem justiça pode manter dependências; verdade sem caridade pode humilhar. O amor cristão procura o bem integral da pessoa, inclui correção fraterna quando necessária e evita tanto a violência quanto a indiferença.",
    ], note: TopicPopupNote(title: 'Virtude teologal', body: "As virtudes teologais têm Deus como origem, motivo e objeto: fé, esperança e caridade. São infundidas por Deus e orientam a pessoa para a comunhão com Ele.", reference: '1Cor 13; CIC 1812-1829')),
    TopicSubLesson(title: 'Caridade, justiça e obras de misericórdia', paragraphs: [
      "As obras de misericórdia corporais e espirituais tornam visível o amor ao próximo: alimentar, acolher, visitar, ensinar, aconselhar, consolar e perdoar. Elas respondem a necessidades imediatas, mas não substituem a busca pela justiça. A caridade cristã também pergunta por que certas pessoas permanecem vulneráveis e como estruturas injustas podem ser transformadas.",
      "A Eucaristia educa a comunidade para essa coerência. Quem recebe o Corpo de Cristo não pode desprezar seus membros. A partilha dos bens, a defesa da dignidade dos trabalhadores, o cuidado dos enfermos e o acolhimento dos estrangeiros são expressões históricas da mesma caridade celebrada no altar.",
    ], note: TopicPopupNote(title: 'Caridade e justiça', body: "A caridade ultrapassa a justiça sem dispensá-la. O amor deve reconhecer e respeitar os direitos de cada pessoa e também ir além do mínimo legal em serviço e solidariedade.", reference: 'Mt 25,31-46; Tg 2,14-17; CIC 1939-1942')),
  ]),
  'criacao': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Criação do nada e bondade do mundo', paragraphs: [
      "Confessar que Deus cria significa reconhecer que tudo o que existe depende radicalmente dEle. A criação não é uma parte de Deus nem uma realidade eterna independente. Deus chama o mundo à existência livremente, sem necessidade ou rivalidade. Por isso, tudo o que foi criado é bom em sua origem e possui consistência própria, embora dependa continuamente do Criador.",
      "A doutrina da criação não compete com as ciências naturais. A ciência investiga processos, estruturas e a história do universo; a fé pergunta pela origem última, pelo sentido e pela dependência ontológica de tudo em relação a Deus. Confundir esses planos leva a falsos conflitos e empobrece tanto a investigação científica quanto a reflexão teológica.",
    ], note: TopicPopupNote(title: 'Creatio ex nihilo', body: "Expressão latina que significa criação a partir do nada. Afirma que Deus não utiliza uma matéria eterna independente, mas dá existência a tudo o que não é Ele.", reference: 'Gn 1; 2Mc 7,28; CIC 296-301')),
    TopicSubLesson(title: 'Providência e responsabilidade humana', paragraphs: [
      "Deus não apenas inicia a criação e a abandona: sustenta e conduz todas as criaturas. Essa providência não transforma seres humanos em marionetes. A liberdade criada é real, e as pessoas são chamadas a cooperar com o bem, cuidar da terra e responder pelos próprios atos. A permissão do mal permanece um mistério, mas a fé confessa que Deus pode fazer surgir um bem maior sem chamar o mal de bem.",
      "O cuidado da criação nasce da responsabilidade diante do Criador e das próximas gerações. O mundo não é propriedade absoluta do ser humano; é dom confiado à sua administração. A exploração destrutiva, o desperdício e a indiferença aos pobres contradizem uma visão cristã da criação como casa comum.",
    ], note: TopicPopupNote(title: 'Providência divina', body: "É o cuidado pelo qual Deus conduz suas criaturas ao fim para o qual foram criadas, respeitando a liberdade e as causas secundárias.", reference: 'Sb 11,24-26; CIC 302-324')),
  ]),
  'eucaristia': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Ação de graças e memorial pascal', paragraphs: [
      "A palavra Eucaristia significa ação de graças. Na celebração, a Igreja agradece ao Pai pela criação, pela aliança e sobretudo pela entrega pascal de Cristo. O memorial litúrgico torna presente, de modo sacramental, o único sacrifício da cruz; não o repete nem o substitui. A Igreja entra na oferta do Filho e aprende a oferecer a própria vida.",
      "A liturgia da Palavra e a liturgia eucarística formam uma única ação de culto. A Escritura proclama as obras de Deus; a oração eucarística agradece, invoca o Espírito, recorda a instituição, oferece Cristo e conduz à comunhão. Separar Palavra e sacramento enfraquece a compreensão da Missa.",
    ], note: TopicPopupNote(title: 'Memorial', body: "Na linguagem bíblica e litúrgica, o memorial não é mera recordação subjetiva: é celebração que torna presente a obra salvadora de Deus e introduz a comunidade nela.", reference: 'Ex 12; Lc 22,19; CIC 1362-1367')),
    TopicSubLesson(title: 'Presença real e vida de comunhão', paragraphs: [
      "A presença de Cristo na Eucaristia é singular: Ele está presente verdadeira, real e substancialmente sob as espécies do pão e do vinho. Essa fé sustenta a adoração eucarística e exige reverência. A comunhão une o fiel a Cristo, fortalece a unidade da Igreja e compromete a comunidade com a caridade.",
      "A disposição para comungar inclui fé, preparação e ausência de impedimento grave segundo a disciplina da Igreja. A Reconciliação restaura a comunhão quando ela foi ferida pelo pecado grave. A adoração fora da Missa prolonga a fé na presença real e deve conduzir de volta à participação litúrgica e ao serviço.",
    ], note: TopicPopupNote(title: 'Transubstanciação', body: "É a conversão de toda a substância do pão e do vinho no Corpo e Sangue de Cristo, enquanto permanecem as aparências sensíveis. O termo protege a afirmação da presença real.", reference: 'Jo 6,51-58; CIC 1373-1381')),
  ]),
  'encarnacao': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'O Verbo assume a natureza humana', paragraphs: [
      "A Encarnação é o acontecimento pelo qual o Filho eterno de Deus assume verdadeira natureza humana sem deixar de ser Deus. Jesus não é uma mistura de divindade e humanidade nem duas pessoas unidas externamente. É uma única Pessoa divina, com natureza divina e natureza humana completas. Essa afirmação protege a realidade da salvação: o Filho assume aquilo que precisa ser curado.",
      "A humanidade de Cristo inclui corpo, inteligência, vontade humana, afetos e uma história concreta. Ele nasceu de Maria, cresceu, trabalhou, sentiu fome e cansaço, sofreu e morreu. Sua humanidade não é aparência. Ao mesmo tempo, sua divindade não é diminuída pela condição humana que assumiu.",
    ], note: TopicPopupNote(title: 'União hipostática', body: "É a união da natureza divina e da natureza humana na única Pessoa do Verbo. As naturezas permanecem distintas, sem confusão e sem separação.", reference: 'Jo 1,14; Fl 2,6-11; CIC 464-469')),
    TopicSubLesson(title: 'A Encarnação como centro da salvação', paragraphs: [
      "O Filho se fez homem para nos salvar, revelar o amor do Pai e conduzir a humanidade à comunhão com Deus. A obediência de Cristo recapitula a história humana, e sua Páscoa vence o pecado e a morte. A Encarnação não é um episódio isolado do Natal: orienta toda a vida de Jesus, desde o nascimento até a cruz, a Ressurreição e a glorificação.",
      "A liturgia do Natal celebra esse mistério com a Páscoa no horizonte. A humildade do presépio revela a condescendência divina e convida a reconhecer Cristo nos pequenos. A verdadeira devoção à infância de Jesus conduz ao seguimento do Senhor inteiro, não a uma imagem sentimental desligada da missão redentora.",
    ], note: TopicPopupNote(title: 'Theotokos', body: "Maria é chamada Mãe de Deus porque aquele que ela concebeu e deu à luz segundo a humanidade é a Pessoa divina do Filho. O título protege a unidade de Cristo.", reference: 'Concílio de Éfeso (431); CIC 495')),
  ]),
  'esperanca': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Esperar a partir da Ressurreição de Cristo', paragraphs: [
      "A esperança cristã não é otimismo psicológico nem previsão de que tudo terminará como desejamos. Ela se apoia na fidelidade de Deus e na Ressurreição de Jesus. Por isso, pode coexistir com sofrimento, incerteza e luto. O cristão espera porque Cristo venceu a morte e prometeu conduzir os seus à vida plena.",
      "A esperança purifica os desejos, impede o desespero e também afasta a presunção. Ela não autoriza abandonar responsabilidades presentes: justamente porque a criação é destinada à renovação, o cristão trabalha pela justiça, reconciliação e cuidado dos outros, sem absolutizar projetos terrenos.",
    ], note: TopicPopupNote(title: 'Virtude da esperança', body: "É a virtude teologal pela qual desejamos e aguardamos de Deus a vida eterna e as graças necessárias para alcançá-la, confiando em suas promessas.", reference: 'Rm 8,18-25; CIC 1817-1821')),
    TopicSubLesson(title: 'A esperança diante da morte', paragraphs: [
      "A morte continua sendo uma ruptura dolorosa da existência humana, mas não tem a última palavra. A fé confessa que a pessoa comparece diante de Deus e aguarda a Ressurreição dos mortos e a renovação de toda a criação. A esperança cristã não se reduz à sobrevivência de uma alma desencarnada: aguarda a redenção integral da pessoa.",
      "A oração pelos falecidos expressa a comunhão dos santos e a confiança na misericórdia divina. Ela não substitui a responsabilidade de viver bem, mas recorda que a Igreja peregrina, padecente e gloriosa participa da mesma comunhão em Cristo.",
    ], note: TopicPopupNote(title: 'Parusia', body: "É a manifestação gloriosa de Cristo no fim dos tempos. A Igreja aguarda sua vinda, a ressurreição dos mortos e o juízo final.", reference: '1Ts 4,13-18; CIC 673-677')),
  ]),
  'fe': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A fé como resposta livre à Revelação', paragraphs: [
      "A fé é resposta pessoal à iniciativa de Deus, mas nunca é um ato puramente privado. A pessoa confia em Deus e acolhe as verdades que Ele revela, apoiada não em evidência fabricada por si mesma, mas na autoridade do Deus que não engana. A graça move e sustenta essa resposta sem destruir a liberdade.",
      "A fé busca compreender. Estudo, oração, vida sacramental e comunhão eclesial ajudam a amadurecer o que foi recebido. Dúvidas podem surgir e devem ser tratadas com honestidade, evitando tanto a recusa precipitada quanto a credulidade sem discernimento.",
    ], note: TopicPopupNote(title: 'Fé teologal', body: "É a virtude pela qual cremos em Deus e em tudo o que Ele revelou e a Igreja propõe para crer, porque Deus é a própria Verdade.", reference: 'Hb 11,1; CIC 150-165')),
    TopicSubLesson(title: 'Fé pessoal e fé da Igreja', paragraphs: [
      "A pessoa crê dentro de uma comunidade que recebeu o Evangelho dos apóstolos. O Credo é pronunciado no singular e no plural: cada fiel professa a fé e participa da confissão de toda a Igreja. Essa dimensão eclesial protege a fé contra a redução a opiniões individuais e permite que a tradição seja transmitida entre gerações.",
      "A fé precisa atuar pela caridade. Uma profissão verbal que não transforma escolhas e relações contradiz o próprio conteúdo que anuncia. As obras não compram a salvação, mas manifestam a fé viva recebida pela graça.",
    ], note: TopicPopupNote(title: 'Obediência da fé', body: "É a entrega livre do ser humano a Deus, com submissão da inteligência e da vontade à Revelação. Essa obediência é resposta de confiança, não anulação da razão.", reference: 'Rm 1,5; DV 5; CIC 143-149')),
  ]),
  'graca': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Graça como dom gratuito', paragraphs: [
      "A graça é favor gratuito e auxílio de Deus para participar de sua vida. Não é uma energia impessoal nem recompensa por desempenho moral. O ser humano não pode merecer a primeira graça; é Deus quem toma a iniciativa, chama à conversão e capacita a resposta. Toda a vida cristã é precedida, acompanhada e sustentada por esse dom.",
      "A graça não destrói a natureza nem a liberdade. Ela cura, eleva e fortalece as capacidades humanas, permitindo que a pessoa pratique o bem e cresça na caridade. A cooperação humana é real, mas sempre acontece porque Deus age primeiro e torna possível responder.",
    ], note: TopicPopupNote(title: 'Graça santificante', body: "É o dom estável e sobrenatural que aperfeiçoa a pessoa para viver com Deus e agir por amor a Ele. É também chamada graça habitual.", reference: 'Ef 2,8-10; CIC 1996-2005')),
    TopicSubLesson(title: 'Graça atual, sacramental e cooperação', paragraphs: [
      "A graça atual designa auxílios de Deus em momentos concretos para iniciar, sustentar ou aperfeiçoar o bem. A graça sacramental é própria dos sacramentos e ordena a pessoa aos frutos de cada sinal. Deus permanece livre e soberano; a Igreja confessa que os sacramentos são meios instituídos por Cristo, não mecanismos que possam ser controlados.",
      "A cooperação com a graça inclui decisão, esforço, perseverança e uso responsável da liberdade. Não se trata de competir com Deus: a ação divina torna possível a resposta humana. Essa relação impede tanto o orgulho de atribuir tudo aos próprios méritos quanto a passividade que usa a graça como desculpa para não agir.",
    ], note: TopicPopupNote(title: 'Graça atual', body: "É a intervenção de Deus que ilumina o entendimento e move a vontade para realizar o bem, converter-se ou perseverar na vida cristã.", reference: 'Fl 2,12-13; CIC 2000-2002')),
  ]),
  'igreja': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Mistério, povo e corpo de Cristo', paragraphs: [
      "A Igreja é ao mesmo tempo realidade visível e mistério espiritual. É povo reunido pelo Pai, Corpo de Cristo e templo do Espírito Santo. Essas imagens não são metáforas concorrentes: cada uma revela uma dimensão. A Igreja é comunidade histórica, dotada de ministérios, sacramentos e estruturas, e é também comunhão de graça que ultrapassa o que os olhos veem.",
      "A Igreja é santa por sua origem e pelos dons de Cristo, mas reúne pecadores que precisam de conversão. Sua santidade não significa que todos os seus membros ou decisões históricas sejam impecáveis. A distinção ajuda a amar a Igreja sem ocultar falhas e a trabalhar por reforma sem rejeitar sua identidade recebida de Cristo.",
    ], note: TopicPopupNote(title: 'Povo de Deus', body: "Expressão bíblica e conciliar que destaca a aliança e a peregrinação comum de todos os batizados. A diversidade de vocações e ministérios existe dentro dessa dignidade fundamental.", reference: '1Pd 2,9-10; Lumen Gentium 9-17')),
    TopicSubLesson(title: 'Unidade, santidade, catolicidade e apostolicidade', paragraphs: [
      "As quatro notas da Igreja expressam sua identidade: é una na fé, nos sacramentos e na comunhão; santa pelos dons de Cristo; católica porque possui a plenitude dos meios de salvação e é enviada a todos os povos; apostólica porque está fundada no testemunho dos apóstolos e conserva sua missão.",
      "Essas notas são dons e tarefas. A unidade pede reconciliação; a santidade, conversão; a catolicidade, missão e acolhida; a apostolicidade, fidelidade ao Evangelho recebido. A história mostra tensões e separações, mas a Igreja continua chamada a testemunhar a unidade em Cristo.",
    ], note: TopicPopupNote(title: 'Sucessão apostólica', body: "É a continuidade do ministério dos apóstolos nos bispos, por meio da ordenação e da comunhão eclesial. Está ligada à transmissão da fé e à missão pastoral.", reference: 'CIC 857-865; Lumen Gentium 18-29')),
  ]),
  'misericordia': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A misericórdia revelada por Jesus', paragraphs: [
      "Jesus revela o rosto misericordioso do Pai ao aproximar-se dos pecadores, doentes, pobres e excluídos. As parábolas da ovelha perdida, da moeda encontrada e do pai misericordioso mostram que Deus procura, acolhe e restaura. Essa misericórdia não nega a verdade sobre o pecado: oferece um caminho de retorno e vida nova.",
      "A misericórdia cristã é ativa. Ela perdoa, socorre, corrige com caridade, promove justiça e não abandona quem sofre. A compaixão não transforma o mal em bem; ajuda a pessoa a sair do mal e a reencontrar sua dignidade.",
    ], note: TopicPopupNote(title: 'Misericórdia', body: "É o amor de Deus que se inclina sobre a miséria humana para perdoar, curar e restaurar. Na vida cristã torna-se prática de perdão e cuidado.", reference: 'Lc 15; Ef 2,4-10; CIC 1846-1848')),
    TopicSubLesson(title: 'Perdão, justiça e reparação', paragraphs: [
      "Perdoar não significa apagar a verdade, negar danos ou dispensar proteção das vítimas. A reconciliação requer conversão, responsabilidade e, quando possível, reparação. Em situações de violência ou abuso, a prioridade é a segurança e a justiça; o perdão nunca deve ser usado para silenciar quem sofreu ou impedir a denúncia.",
      "A comunidade cristã é chamada a criar condições para a verdade e a restauração. A misericórdia alcança também quem praticou o mal, mas não elimina a responsabilidade moral e civil. A justiça e a misericórdia não são inimigas: a justiça procura dar a cada um o que lhe é devido, e a misericórdia busca curar e reabrir um futuro.",
    ], note: TopicPopupNote(title: 'Indulgência e misericórdia', body: "A indulgência não é licença para pecar nem substituto da confissão. Ela se relaciona à purificação das consequências temporais dos pecados cuja culpa já foi perdoada.", reference: 'CIC 1471-1479')),
  ]),
  'oracao': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A oração como relação e aliança', paragraphs: [
      "A oração é elevação da mente e do coração a Deus, resposta à iniciativa divina e participação na relação filial de Jesus com o Pai. A Escritura apresenta formas diversas: louvor, ação de graças, súplica, intercessão, lamento e contemplação. Nenhuma dessas formas precisa ser artificialmente separada da vida; a oração abraça alegrias, medos, decisões e sofrimento.",
      "A oração cristã é trinitária: dirige-se ao Pai, por Cristo, no Espírito Santo. A liturgia é sua expressão pública e eclesial; a oração pessoal e familiar prolonga a vida sacramental no cotidiano. A perseverança não depende de sentir consolação em todos os momentos, mas de permanecer em relação de confiança.",
    ], note: TopicPopupNote(title: 'Oração vocal, meditação e contemplação', body: "São formas fundamentais da oração cristã. A vocal expressa a fé com palavras; a meditação procura compreender e acolher a Palavra; a contemplação é olhar de fé fixo em Jesus e permanecer em sua presença.", reference: 'CIC 2700-2724')),
    TopicSubLesson(title: 'O Pai-Nosso e o discernimento', paragraphs: [
      "O Pai-Nosso é a oração ensinada por Jesus e síntese do Evangelho. Suas invocações ordenam o desejo: primeiro o nome, o Reino e a vontade de Deus; depois o pão, o perdão, a proteção contra a tentação e o mal. Rezar essa oração compromete o cristão com a fraternidade e com o perdão que pede.",
      "O discernimento na oração exige confrontar desejos e decisões com a Palavra, os mandamentos, os deveres de estado e os frutos da caridade. Nem toda emoção intensa é sinal de inspiração divina. A oração madura procura a vontade de Deus com humildade, conselho e perseverança.",
    ], note: TopicPopupNote(title: 'Lectio divina', body: "É uma leitura orante da Escritura que inclui leitura atenta, meditação, oração e contemplação, levando a Palavra à vida.", reference: 'CIC 1177; 2653-2654')),
  ]),
  'pecado': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Pecado como ruptura da comunhão', paragraphs: [
      "O pecado é um ato ou omissão contrário à razão, à verdade e ao amor de Deus. Ele fere a pessoa e a comunhão, porque o ser humano foi criado para viver em relação. A Escritura descreve o pecado como desconfiança, idolatria, injustiça e fechamento ao próximo. A liberdade é usada de modo desordenado quando escolhe um bem menor contra a ordem do amor.",
      "A responsabilidade pode ser diminuída por ignorância, medo, coação, imaturidade e fatores psicológicos ou sociais. Isso não altera automaticamente a avaliação objetiva do ato, mas impede conclusões precipitadas sobre a culpa subjetiva. A Igreja anuncia a verdade moral e confia o juízo definitivo da pessoa à justiça e à misericórdia de Deus.",
    ], note: TopicPopupNote(title: 'Pecado original', body: "É a condição de privação da santidade e justiça originais transmitida à humanidade. Não é uma falta pessoal cometida por cada descendente, mas uma condição que Cristo vem curar.", reference: 'Rm 5,12-21; CIC 396-409')),
    TopicSubLesson(title: 'Conversão e sacramento da Reconciliação', paragraphs: [
      "A conversão cristã é mudança de orientação da vida: reconhecer o pecado, voltar-se para Deus e aprender a agir de modo novo. Ela começa pela graça e envolve liberdade. A penitência sacramental oferece ao pecador batizado o perdão de Deus e a reconciliação com a Igreja por meio do ministério do sacerdote.",
      "A vida cristã permanece um combate. A pessoa precisa evitar ocasiões próximas de pecado, reparar danos e cultivar virtudes. A graça não elimina a necessidade de vigilância; torna possível recomeçar quando a pessoa cai e perseverar no bem.",
    ], note: TopicPopupNote(title: 'Pecado mortal', body: "Exige simultaneamente matéria grave, pleno conhecimento e consentimento deliberado. A ausência de um desses elementos pode alterar a culpabilidade subjetiva.", reference: 'CIC 1854-1864')),
  ]),
  'ressurreicao': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A Ressurreição corporal de Jesus', paragraphs: [
      "A fé pascal não afirma apenas que a mensagem de Jesus continuou viva na memória dos discípulos. Confessa que o próprio Jesus crucificado ressuscitou e foi elevado à glória. Os relatos evangélicos apresentam o túmulo vazio, as aparições e a transformação dos discípulos em testemunhas. A Ressurreição é acontecimento real que ultrapassa a história sem ser mera metáfora.",
      "O Ressuscitado conserva a identidade daquele que foi crucificado, mas seu corpo participa de uma condição gloriosa. A Ressurreição confirma a verdade da missão de Jesus, inaugura a nova criação e fundamenta a esperança na ressurreição dos mortos. Sem ela, a fé cristã perderia seu centro.",
    ], note: TopicPopupNote(title: 'Ressurreição e reanimação', body: "A Ressurreição de Cristo não é simples retorno à vida mortal, como nos relatos de Lázaro. É passagem a uma condição gloriosa e definitiva, na qual a morte já não domina.", reference: '1Cor 15; CIC 638-658')),
    TopicSubLesson(title: 'A ressurreição dos mortos', paragraphs: [
      "A Igreja espera a ressurreição da pessoa inteira, corpo e alma. A identidade pessoal não é descartada; o corpo será transformado e participará da glória de Deus. A fé cristã não despreza a matéria: confessa que a criação é boa e que a redenção alcança a pessoa em sua unidade.",
      "A esperança na ressurreição orienta o cuidado com o corpo, com os mortos e com a vida presente. A sepultura cristã expressa respeito pela pessoa e esperança na vitória de Cristo. A ressurreição final permanece ligada à vinda gloriosa do Senhor e ao juízo.",
    ], note: TopicPopupNote(title: 'Corpo glorioso', body: "A condição do corpo ressuscitado será transformada por Deus. A Escritura fala de incorruptibilidade, glória, poder e vida no Espírito, sem oferecer uma descrição física detalhada.", reference: '1Cor 15,42-49; CIC 999-1004')),
  ]),
  'salvacao': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A iniciativa de Deus e a história da salvação', paragraphs: [
      "A salvação é obra da Santíssima Trindade: o Pai envia o Filho, o Filho realiza a redenção e o Espírito Santo aplica seus frutos ao povo de Deus. A história bíblica mostra criação, queda, aliança, promessa, Encarnação, Páscoa e consumação. Esses momentos formam uma única economia da salvação, na qual Deus procura reunir a humanidade em Cristo.",
      "A graça precede a resposta humana e torna possível a fé. A liberdade é chamada a cooperar, mas não pode reivindicar a salvação como pagamento. A Igreja anuncia que Cristo morreu e ressuscitou por todos e que Deus quer que todos sejam salvos, sem presumir conhecer o destino definitivo de cada pessoa.",
    ], note: TopicPopupNote(title: 'Economia da salvação', body: "É o plano e a realização histórica pela qual Deus se revela e comunica a salvação, culminando na Encarnação, morte e Ressurreição de Cristo e na missão do Espírito.", reference: 'Ef 1,3-14; CIC 50-73')),
    TopicSubLesson(title: 'Justificação, santificação e vida eterna', paragraphs: [
      "A justificação é passagem do estado de pecado à vida da graça, mediante a obra de Cristo e a ação do Espírito. A santificação é crescimento nessa vida recebida, pela fé que atua na caridade, pelos sacramentos e pela prática das virtudes. Não são projetos rivais: a graça que perdoa também transforma e torna a pessoa capaz de amar.",
      "A salvação possui dimensão pessoal e eclesial. Deus chama cada pessoa à comunhão e reúne um povo. A vida eterna é o cumprimento da vocação humana: ver Deus face a face e participar de sua vida, sem perder a identidade pessoal nem a riqueza da criação renovada.",
    ], note: TopicPopupNote(title: 'Universalidade da salvação', body: "Cristo é o único Salvador e sua obra é destinada a todos. A Igreja anuncia a necessidade de Cristo e da Igreja sem limitar a misericórdia divina nem presumir julgar o destino eterno de quem não recebeu o Evangelho de modo conhecido.", reference: '1Tm 2,3-6; Lumen Gentium 14-16; CIC 846-848')),
  ]),
  'santissima-trindade': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Um só Deus em três Pessoas', paragraphs: [
      "A fé trinitária confessa um único Deus em três Pessoas realmente distintas: Pai, Filho e Espírito Santo. Não são três deuses, nem três partes de Deus, nem três modos temporários de aparecer. A unidade divina é absoluta; as Pessoas se distinguem pelas relações de origem: o Pai não é gerado, o Filho é eternamente gerado pelo Pai e o Espírito procede.",
      "A Trindade é mistério central da fé e da vida cristã. Não foi deduzida por especulação filosófica, mas revelada por Cristo e confessada na experiência apostólica do Espírito. A linguagem dogmática protege o mistério contra interpretações que dissolvem a unidade ou confundem as Pessoas.",
    ], note: TopicPopupNote(title: 'Consubstancial', body: "Afirma que o Filho possui a mesma natureza divina do Pai. O termo foi usado para preservar a fé na divindade plena do Verbo.", reference: 'Mt 28,19; Jo 1,1-18; CIC 253-256')),
    TopicSubLesson(title: 'A Trindade na liturgia e na vida cristã', paragraphs: [
      "Toda a vida sacramental é trinitária. O Batismo é celebrado em nome do Pai, do Filho e do Espírito Santo; a oração eucarística é dirigida ao Pai, por Cristo, na unidade do Espírito; a bênção e a doxologia reconhecem a glória do Deus trino. A fé na Trindade não é uma fórmula distante, mas a estrutura da vida de oração e comunhão.",
      "A comunhão trinitária ilumina a vocação humana à relação e à caridade, embora nenhuma comunidade criada possa reproduzir plenamente o mistério divino. A Igreja aprende a buscar unidade sem uniformidade e diversidade sem divisão, sempre como participação limitada na comunhão de Deus.",
    ], note: TopicPopupNote(title: 'Pericórese', body: "Termo teológico que expressa a mútua interioridade das Pessoas divinas: cada Pessoa está plenamente nas outras, sem confusão nem separação.", reference: 'CIC 255-267')),
  ]),
  'espirito-santo': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'O Espírito na Escritura', paragraphs: [
      "No Antigo Testamento, o Espírito de Deus aparece como sopro criador, força que capacita juízes e profetas e promessa de renovação interior. Os profetas anunciam um tempo em que Deus derramará seu Espírito sobre o povo e dará um coração novo. Em Jesus, o Espírito repousa sobre o Messias e acompanha sua missão.",
      "Em Pentecostes, o Espírito é derramado sobre a comunidade apostólica e a envia a testemunhar Cristo a todos os povos. O Espírito não substitui Jesus nem anuncia uma mensagem concorrente: recorda suas palavras, conduz à verdade e torna presente sua obra na Igreja.",
    ], note: TopicPopupNote(title: 'Paráclito', body: "Título do Espírito Santo no Evangelho de João, traduzido como Consolador, Advogado ou Defensor. Indica sua presença junto aos discípulos e sua ação de ensinar e recordar.", reference: 'Jo 14,16-17.26; 15,26; 16,7-15')),
    TopicSubLesson(title: 'Dons, carismas e discernimento', paragraphs: [
      "Os dons do Espírito fortalecem a vida teologal e dispõem à docilidade diante de Deus. Os carismas são graças especiais ordenadas ao bem comum e à edificação da Igreja. Nenhum carisma torna alguém superior ou dispensa discernimento e comunhão; deve ser avaliado pelos frutos, pela fidelidade ao Evangelho e pela caridade.",
      "O Espírito atua na liturgia, nos sacramentos, na Escritura, no Magistério, na oração e na vida dos santos. Sua ação é ampla e não pode ser reduzida a experiências extraordinárias. A docilidade ao Espírito aparece também na perseverança, na humildade, na unidade e no serviço cotidiano.",
    ], note: TopicPopupNote(title: 'Carisma', body: "É um dom particular concedido pelo Espírito para a edificação da Igreja e o serviço ao próximo. Sua autenticidade deve ser discernida em comunhão.", reference: '1Cor 12–14; CIC 799-801')),
  ]),
  'revelacao': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Deus se revela na história', paragraphs: [
      "Deus se dá a conhecer por palavras e acontecimentos intimamente unidos. A criação manifesta sinais do Criador; a história de Israel testemunha a aliança; os profetas interpretam os acontecimentos à luz da Palavra; e Jesus Cristo é a plenitude da Revelação. O cristianismo não apresenta uma filosofia inventada pelo homem, mas uma iniciativa divina que entra na história.",
      "A Revelação foi transmitida pelos apóstolos e confiada à Igreja. A Escritura é Palavra de Deus consignada por escrito sob inspiração do Espírito; a Tradição transmite a Palavra recebida e vivida na comunidade. O Magistério tem a tarefa de interpretar autenticamente o depósito, sem se colocar acima dele.",
    ], note: TopicPopupNote(title: 'Inspiração bíblica', body: "A Igreja confessa que os livros da Escritura têm Deus como autor e foram escritos por autores humanos verdadeiros, que agiram como instrumentos sem perder suas capacidades e estilos.", reference: '2Tm 3,16; Dei Verbum 11')),
    TopicSubLesson(title: 'Revelação pública e revelações privadas', paragraphs: [
      "A Revelação pública foi completada em Cristo e não se espera outra antes de sua manifestação gloriosa. Ao longo da história podem ocorrer revelações privadas, mas elas não pertencem ao depósito da fé. Sua função, quando reconhecidas pela autoridade eclesial, é ajudar a viver mais plenamente o Evangelho em determinada época.",
      "O discernimento de experiências religiosas exige prudência. Uma mensagem atribuída ao céu não pode contradizer a Escritura, a fé apostólica ou a moral cristã. A Igreja examina frutos, contexto, testemunhos e conteúdo, evitando tanto a credulidade quanto o desprezo automático pela experiência religiosa.",
    ], note: TopicPopupNote(title: 'Depósito da Revelação', body: "É a totalidade da Palavra de Deus transmitida na Escritura e na Tradição apostólica. O Magistério serve a esse depósito e o interpreta com autoridade.", reference: 'Dei Verbum 7-10; CIC 74-100')),
  ]),
  'justificacao': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A graça que torna justo', paragraphs: [
      "A justificação é obra da graça de Deus pela qual o pecador é perdoado e recebe uma vida nova em Cristo. Não é simples declaração externa sem transformação, nem conquista alcançada por esforço humano. A graça de Cristo precede a resposta, desperta a fé e torna possível a cooperação livre da pessoa.",
      "A Escritura fala da justificação pela fé e também da fé que atua pela caridade. A tradição católica ensina que a iniciativa é inteiramente divina e que a pessoa, movida pela graça, pode responder. As boas obras não compram a primeira graça; são frutos da vida recebida e cooperam com seu crescimento.",
    ], note: TopicPopupNote(title: 'Justificação', body: "É a passagem do estado de pecado à vida da graça, que envolve perdão dos pecados e santificação interior. É concedida pelos méritos de Cristo.", reference: 'Rm 3–5; Gl 2–5; CIC 1987-1995')),
    TopicSubLesson(title: 'Fé, obras e crescimento na santidade', paragraphs: [
      "A controvérsia da Reforma levou a Igreja a esclarecer a relação entre fé, obras e graça. A fé é o início da salvação, fundamento e raiz da justificação; a caridade aperfeiçoa a vida da fé. As obras realizadas em Cristo são frutos da graça, não troféus de autossuficiência moral.",
      "O crescimento na graça não significa que o cristão deixe de depender de Deus. Significa que a liberdade é curada e elevada para cooperar com o Espírito. A santidade é dom e tarefa: acolher a graça, perseverar e deixar que o amor transforme decisões concretas.",
    ], note: TopicPopupNote(title: 'Mérito cristão', body: "O mérito cristão é possível porque Deus livremente quis associar a pessoa à obra da graça. Toda iniciativa e capacidade de fazer o bem procedem primeiro de Cristo.", reference: 'Concílio de Trento, Decreto sobre a Justificação; CIC 2006-2011')),
  ]),
  'liturgia': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Ação de Cristo e da Igreja', paragraphs: [
      "A liturgia é o exercício do sacerdócio de Cristo: por sinais sensíveis, a santificação humana é significada e realizada, e o Corpo místico presta culto público ao Pai. Não é espetáculo nem reunião organizada apenas pela comunidade. Cristo age na assembleia, na Palavra proclamada, nos ministros, nos sacramentos e de modo singular sob as espécies eucarísticas.",
      "A liturgia possui dimensão trinitária e pascal. O Pai é a fonte e o fim da bênção; o Filho é o mediador e sacerdote; o Espírito torna presente a obra salvadora e reúne a Igreja. O centro do ano litúrgico é o Tríduo Pascal, de onde brota a celebração dominical e todo o calendário.",
    ], note: TopicPopupNote(title: 'Lex orandi, lex credendi', body: "Expressão tradicional que indica a relação entre a oração da Igreja e sua fé. A liturgia manifesta e alimenta a fé recebida, sem ser uma fonte isolada da Revelação.", reference: 'Sacrosanctum Concilium 10; CIC 1124')),
    TopicSubLesson(title: 'Ano litúrgico, sinais e participação', paragraphs: [
      "O ano litúrgico celebra o mistério de Cristo ao longo do tempo: Advento, Natal, Quaresma, Páscoa e Tempo Comum. Cores, gestos, música, silêncio, arquitetura e calendário ajudam a comunidade a entrar no mistério. Esses elementos não são decoração vazia; devem servir à oração, à Palavra e à participação de todos.",
      "A participação ativa não significa que todos realizem todas as funções. Significa que os fiéis unem mente, voz e vida à ação litúrgica, cada qual segundo seu ministério. Preparação, silêncio, canto, escuta e comunhão são formas concretas de participar da celebração.",
    ], note: TopicPopupNote(title: 'Participação plena, consciente e ativa', body: "É a participação interior e exterior dos fiéis na liturgia, segundo sua condição e ministério. Não se reduz à quantidade de tarefas realizadas.", reference: 'Sacrosanctum Concilium 14; CIC 1140-1144')),
  ]),
  'mandamentos': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Os mandamentos como caminho de liberdade', paragraphs: [
      "Os mandamentos protegem bens fundamentais e orientam a liberdade para sua realização. A Lei não é inimiga da autonomia: impede que a pessoa seja escravizada pela idolatria, violência, mentira, exploração e desordem dos desejos. A obediência cristã deve ser iluminada pela aliança e pela graça, e não vivida como legalismo.",
      "Jesus leva a Lei à plenitude ao revelar suas exigências interiores. O Sermão da Montanha aprofunda homicídio, adultério, juramento, vingança e amor aos inimigos. A moral cristã não fica na aparência; examina intenções, atitudes e hábitos que moldam a pessoa.",
    ], note: TopicPopupNote(title: 'Decálogo e lei natural', body: "O Decálogo apresenta em linguagem revelada princípios fundamentais da lei moral. Seus mandamentos correspondem a exigências reconhecíveis pela razão e são iluminados pela aliança.", reference: 'Ex 20; Dt 5; CIC 2052-2082')),
    TopicSubLesson(title: 'Formação moral e virtudes', paragraphs: [
      "A observância dos mandamentos amadurece por meio das virtudes. Prudência, justiça, fortaleza e temperança ordenam as escolhas; fé, esperança e caridade orientam diretamente para Deus. A pessoa não se torna virtuosa por um ato isolado, mas por hábitos que se formam com graça, educação e prática perseverante.",
      "A formação moral envolve família, comunidade, liturgia, leitura da Palavra, acompanhamento espiritual e reflexão sobre experiências concretas. O objetivo não é decorar proibições, mas formar pessoas capazes de amar e agir com responsabilidade.",
    ], note: TopicPopupNote(title: 'Virtudes cardeais', body: "Prudência, justiça, fortaleza e temperança são chamadas cardeais porque estruturam a vida moral e sustentam as demais virtudes.", reference: 'Sb 8,7; CIC 1804-1809')),
  ]),
  'maria': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Maria na fé e na vida da Igreja', paragraphs: [
      "A posição de Maria na Igreja depende inteiramente de sua relação com Cristo. Ela é discípula, mãe do Senhor e figura da Igreja. Sua maternidade espiritual não substitui a mediação única de Cristo; participa dela de modo subordinado, como graça recebida. A devoção mariana autêntica aprofunda a fé no Filho e a pertença ao seu Corpo.",
      "A tradição contempla Maria como nova Eva, obediente à Palavra em contraste com a desobediência que marcou a queda. Essa tipologia não a transforma em divindade nem a separa da humanidade redimida. Maria é criatura salva por Cristo de modo singular e sinal daquilo que a Igreja espera ser pela graça.",
    ], note: TopicPopupNote(title: 'Nova Eva', body: "Título tipológico que apresenta Maria como mulher cuja obediência à Palavra participa, de modo subordinado a Cristo, da história da salvação e da nova criação.", reference: 'Gn 3; Lc 1,26-38; Lumen Gentium 56')),
    TopicSubLesson(title: 'Veneração, intercessão e comunhão dos santos', paragraphs: [
      "Pedir a intercessão de Maria e dos santos é reconhecer que a comunhão em Cristo não é destruída pela morte. A Igreja peregrina pode pedir que os santos intercedam, assim como pede oração aos irmãos vivos. A adoração permanece devida somente a Deus, e toda veneração autêntica reconhece a graça que Ele realiza.",
      "As devoções marianas devem ser avaliadas por sua fidelidade ao Evangelho, pela comunhão com a liturgia e pelos frutos de conversão e caridade. A Igreja acolhe a piedade popular, mas também a purifica de superstições e exageros. O centro da fé permanece a Santíssima Trindade e a Páscoa de Cristo.",
    ], note: TopicPopupNote(title: 'Hiperdulia', body: "É a veneração singular prestada a Maria, superior à veneração dos demais santos, mas essencialmente distinta da adoração devida somente a Deus.", reference: 'Lumen Gentium 66; CIC 971')),
  ]),
  'purgatorio': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Purificação final e santidade', paragraphs: [
      "O purgatório designa a purificação final daqueles que morrem na graça e na amizade de Deus, mas ainda precisam ser purificados para entrar na alegria do céu. Não é uma segunda oportunidade de conversão depois da morte nem uma condenação temporária. É consequência da santidade de Deus e da necessidade de que a pessoa seja inteiramente curada do que ainda a prende ao pecado.",
      "A doutrina não descreve mecanismos físicos, duração cronológica ou mapas do além. A Igreja fala com sobriedade e se apoia na comunhão dos santos, na oração pelos mortos e na esperança da purificação. A finalidade é a plena comunhão com Deus.",
    ], note: TopicPopupNote(title: 'Pena temporal', body: "É a consequência desordenadora do pecado que pode permanecer mesmo depois de perdoada a culpa. A purificação restaura a pessoa para a comunhão plena com Deus.", reference: '2Mc 12,38-46; 1Cor 3,12-15; CIC 1030-1032; 1472')),
    TopicSubLesson(title: 'Oração pelos falecidos e comunhão dos santos', paragraphs: [
      "A prática de rezar pelos mortos expressa a esperança de que a comunhão em Cristo continua. A Eucaristia, as orações e as obras de sufrágio são oferecidas em favor dos falecidos, confiando-os à misericórdia de Deus. Essa oração não compra a salvação; é expressão de amor e de comunhão eclesial.",
      "A doutrina do purgatório deve consolar sem alimentar curiosidade especulativa. O fiel é chamado a viver já agora uma conversão profunda, cultivar a caridade e confiar na justiça misericordiosa de Deus. O juízo pertence ao Senhor, que conhece plenamente a liberdade e a história de cada pessoa.",
    ], note: TopicPopupNote(title: 'Sufrágio pelos mortos', body: "São orações, sobretudo o sacrifício eucarístico, oferecidas pelos falecidos. A Igreja recomenda essa prática desde a tradição antiga.", reference: '2Mc 12,44-46; CIC 958; 1032')),
  ]),
  'reino-de-deus': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'O Reino anunciado e inaugurado por Jesus', paragraphs: [
      "O Reino de Deus não é apenas um território nem um projeto político. É a soberania salvadora de Deus que se aproxima em Jesus, vence o domínio do pecado e convoca à conversão. As parábolas revelam seu crescimento discreto, sua força transformadora e a exigência de uma resposta livre.",
      "Os milagres e exorcismos de Jesus são sinais de que o Reino chegou e de que o mal não tem a última palavra. A cruz parece derrota, mas é o caminho paradoxal pelo qual o Rei entrega a vida. A Ressurreição inaugura a nova criação e confirma que a vitória de Deus já começou, embora ainda aguarde sua consumação.",
    ], note: TopicPopupNote(title: 'Já e ainda não', body: "Expressão teológica que descreve o Reino inaugurado por Cristo e presente na Igreja, mas ainda não consumado plenamente. A Igreja vive entre a Páscoa e a vinda gloriosa.", reference: 'Mc 1,14-15; Lc 17,20-21; CIC 541-550')),
    TopicSubLesson(title: 'Igreja, missão e esperança do Reino', paragraphs: [
      "A Igreja é sinal e instrumento do Reino, mas não se identifica com sua realização plena. Ela anuncia o Evangelho, celebra os sacramentos, promove a justiça e testemunha a reconciliação. Seus membros precisam de conversão contínua para que a vida comunitária corresponda ao Reino que proclamam.",
      "A esperança do Reino relativiza os poderes humanos e impede que qualquer sistema histórico seja apresentado como salvação definitiva. O cristão participa da vida pública, promove o bem comum e combate a injustiça, mas sabe que a plenitude só virá de Deus.",
    ], note: TopicPopupNote(title: 'Parábola do fermento', body: "A imagem do fermento mostra que o Reino age de modo discreto e transformador, fazendo crescer uma realidade nova a partir de começos pequenos.", reference: 'Mt 13,33; CIC 546')),
  ]),
  'sacramentos': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Sacramentos e economia da salvação', paragraphs: [
      "Os sacramentos são ações de Cristo na Igreja, confiadas à comunidade apostólica e celebradas por sinais sensíveis. Eles acompanham a vida desde o nascimento cristão até o sofrimento, o serviço e a vocação. Não são cerimônias opcionais anexadas à fé: pertencem à forma como Cristo quis comunicar sua graça à Igreja.",
      "Cada sacramento possui matéria, forma, ministro e efeitos próprios. A compreensão desses elementos ajuda a distinguir o que é essencial no rito de costumes legítimos que podem variar. A liturgia sacramental é pública e eclesial: ninguém celebra um sacramento como propriedade privada.",
    ], note: TopicPopupNote(title: 'Sacramental e sacramento', body: "Os sacramentos foram instituídos por Cristo e comunicam a graça que significam. Os sacramentais são sinais sagrados instituídos pela Igreja que dispõem os fiéis a receber a graça e santificam circunstâncias da vida.", reference: 'CIC 1113-1134; 1667-1679')),
    TopicSubLesson(title: 'Disposição, fruto e comunhão', paragraphs: [
      "A eficácia do sacramento provém de Cristo, mas a frutificação na pessoa depende de sua disposição e abertura à graça. Receber um sacramento sem fé, conversão ou caridade pode reduzir a celebração a formalidade exterior. A preparação catequética, a oração e a vida comunitária ajudam a acolher seu fruto.",
      "Os sacramentos constroem a Igreja e não apenas a espiritualidade individual. O Batismo incorpora, a Eucaristia une, a Reconciliação restaura, a Ordem serve e o Matrimônio santifica uma aliança. A vida sacramental conduz à missão e à caridade concreta.",
    ], note: TopicPopupNote(title: 'Sacramentos de iniciação', body: "Batismo, Confirmação e Eucaristia formam uma unidade: comunicam o nascimento, o fortalecimento e o alimento da vida cristã.", reference: 'CIC 1212')),
  ]),
  'santidade': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Vocação universal à santidade', paragraphs: [
      "A santidade não é privilégio de uma pequena elite espiritual. Pelo Batismo, todos são chamados à plenitude da vida cristã e à perfeição da caridade, cada qual segundo sua vocação. A Igreja é santa pelos dons de Cristo e está sempre em necessidade de purificação em seus membros e estruturas.",
      "A santidade assume formas concretas: vida familiar, ministério ordenado, vida consagrada, trabalho, serviço público, cuidado dos pobres e fidelidade nas pequenas tarefas. Não consiste em excentricidade ou fuga do mundo, mas em conformar a vida a Cristo pela graça.",
    ], note: TopicPopupNote(title: 'Vocação universal', body: "O Concílio Vaticano II ensina que todos os fiéis, de qualquer estado ou condição, são chamados à plenitude da vida cristã e à perfeição da caridade.", reference: 'Lumen Gentium 39-42; Mt 5,48')),
    TopicSubLesson(title: 'Santos, virtudes e discernimento', paragraphs: [
      "Os santos mostram a diversidade de caminhos de santidade e a ação da graça em culturas e épocas diferentes. Sua veneração não transforma suas escolhas prudenciais em normas universais. A Igreja canoniza para reconhecer publicamente que uma pessoa viveu em grau heroico as virtudes ou deu a vida por Cristo e pode ser proposta como intercessora e exemplo.",
      "A santidade cresce pela participação nos sacramentos, pela oração, pela penitência, pela caridade e pela perseverança. Também inclui reconhecer limites, pedir ajuda e buscar reconciliação. O cristão não se santifica sozinho: é formado na comunhão da Igreja.",
    ], note: TopicPopupNote(title: 'Virtudes heroicas', body: "São virtudes praticadas com constância e intensidade extraordinárias, de modo livre e consciente, com a ajuda da graça. Sua avaliação integra o processo de reconhecimento da santidade.", reference: 'Lumen Gentium 40; CIC 828')),
  ]),
  'vida-eterna': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Comunhão com Deus e visão beatífica', paragraphs: [
      "A vida eterna é a comunhão plena com o Deus vivo, a realização da vocação humana para a qual a pessoa foi criada. O céu não é apenas um lugar distante ou uma recompensa externa: é a participação na vida trinitária, a visão de Deus e a comunhão dos santos. Essa plenitude ultrapassa nossas imagens e não pode ser descrita como simples prolongamento da vida presente.",
      "A visão beatífica não destrói a personalidade nem a liberdade. Em Deus, a pessoa encontra a verdade e o amor pelos quais sempre buscou, e a comunhão com os outros é purificada e aperfeiçoada. A esperança do céu dá sentido às escolhas presentes e impede que bens passageiros sejam tratados como absolutos.",
    ], note: TopicPopupNote(title: 'Visão beatífica', body: "É a contemplação direta de Deus na glória celeste, que constitui a felicidade definitiva dos bem-aventurados. É dom sobrenatural, não conquista da capacidade humana.", reference: '1Jo 3,2; CIC 1023-1029')),
    TopicSubLesson(title: 'Ressurreição, juízo e nova criação', paragraphs: [
      "A fé na vida eterna inclui a ressurreição dos mortos, o juízo final e a renovação da criação. A esperança cristã não despreza a matéria nem reduz a salvação à imortalidade da alma. Deus salva a pessoa inteira e leva a criação à liberdade dos filhos de Deus.",
      "O juízo revela a verdade da vida diante de Cristo e manifesta a justiça e a misericórdia de Deus. A Igreja não conhece o destino definitivo de cada pessoa; anuncia a seriedade da liberdade e confia todos ao Senhor. A esperança final sustenta a responsabilidade pelo mundo e pelo próximo.",
    ], note: TopicPopupNote(title: 'Nova Jerusalém', body: "É a imagem bíblica da comunhão definitiva de Deus com a humanidade e da criação renovada, na qual não haverá morte, luto nem dor.", reference: 'Ap 21–22; CIC 1042-1050')),
  ]),
};

TopicDeepening? topicDeepeningFor(String topicId) => topicDeepening[topicId];
