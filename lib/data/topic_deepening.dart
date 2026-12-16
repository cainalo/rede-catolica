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
  'discernimento': TopicDeepening(subLessons: [
    TopicSubLesson(
      title: 'Discernir à luz da Palavra e da oração',
      paragraphs: [
        "O discernimento cristão é o processo pelo qual a pessoa procura reconhecer, à luz do Evangelho, o que corresponde à vontade de Deus em uma situação concreta. Não consiste em adivinhar o futuro nem em atribuir automaticamente cada sentimento a uma inspiração divina. Exige escuta da Palavra, oração, conhecimento da fé, exame das motivações e atenção aos frutos que determinada escolha produz.",
        "A oração ajuda a colocar os desejos diante de Deus com liberdade. Às vezes, uma decisão parece atraente porque promete conforto ou reconhecimento; em outras ocasiões, uma escolha exigente pode ser confundida com a vontade de Deus apenas por parecer heroica. A prudência cristã examina as circunstâncias, os deveres já assumidos, as consequências previsíveis e o bem das pessoas envolvidas."
      ],
      note: TopicPopupNote(
        title: 'Discernimento espiritual',
        body: "É a busca orante e racional de reconhecer o que conduz à fidelidade a Cristo. Não dispensa a consciência, a razão, a Escritura nem o acompanhamento prudente.",
        reference: 'Rm 12,1-2; Fl 1,9-10; CIC 1783-1785'
      ),
    ),
    TopicSubLesson(
      title: 'A consciência precisa ser formada',
      paragraphs: [
        "A consciência é o juízo da razão pelo qual a pessoa reconhece a qualidade moral de um ato concreto. Ela não é uma voz infalível independente da verdade. Pode errar por ignorância, hábito, pressão social ou falta de formação; por isso precisa ser educada pela Palavra de Deus, pela doutrina da Igreja, pela oração e pelo conselho de pessoas prudentes.",
        "A decisão responsável não transfere a própria liberdade a outra pessoa. Um diretor espiritual, confessor ou conselheiro pode ajudar a enxergar aspectos que passaram despercebidos, mas não substitui a consciência. Quando existe dúvida séria, é necessário buscar informação, evitar precipitação e escolher com responsabilidade aquilo que reconhecidamente promove o bem."
      ],
      note: TopicPopupNote(
        title: 'Consciência moral',
        body: "É um juízo da razão que reconhece a qualidade moral de um ato concreto. Sua dignidade exige formação contínua e busca sincera da verdade.",
        reference: 'Gaudium et Spes 16; CIC 1776-1802'
      ),
    ),
  ]),
  'tradicao-apostolica': TopicDeepening(subLessons: [
    TopicSubLesson(
      title: 'A transmissão da fé recebida dos apóstolos',
      paragraphs: [
        "A Tradição apostólica é a transmissão viva do Evangelho confiado por Cristo aos apóstolos. Ela não é uma coleção de costumes locais nem uma autorização para acrescentar qualquer crença à fé. A Igreja transmite aquilo que recebeu do Senhor, por meio da pregação, da vida comunitária, do culto, da sucessão apostólica e do testemunho dos cristãos ao longo das gerações.",
        "A Sagrada Escritura e a Sagrada Tradição brotam da mesma fonte divina e estão intimamente unidas. A Escritura registra por inspiração do Espírito Santo a Palavra de Deus; a Tradição transmite integralmente essa Palavra confiada aos apóstolos. Ambas constituem um só depósito sagrado da fé, que é interpretado autenticamente pelo Magistério da Igreja."
      ],
      note: TopicPopupNote(
        title: 'Depósito da fé',
        body: "É o conjunto da Palavra de Deus confiada à Igreja, contido na Escritura e na Tradição apostólica. A Igreja é servidora e guardiã desse depósito, não sua proprietária.",
        reference: 'Dei Verbum 7-10; CIC 84-87'
      ),
    ),
    TopicSubLesson(
      title: 'Tradição, tradições e desenvolvimento doutrinal',
      paragraphs: [
        "É importante distinguir a Tradição apostólica, de caráter fundamental, das tradições teológicas, disciplinares, litúrgicas e devocionais que surgiram em contextos históricos. Algumas dessas formas podem mudar, amadurecer ou ser reformadas; isso não significa que a Igreja esteja revogando a fé apostólica. O critério é a fidelidade ao Evangelho recebido e a comunhão da Igreja.",
        "O desenvolvimento da compreensão doutrinal não é uma mudança de sentido da Revelação. A Igreja pode explicitar com maior precisão aquilo que já estava contido na fé, especialmente diante de novas perguntas e controvérsias. O crescimento acontece na contemplação, no estudo, na experiência espiritual e na transmissão fiel, sem transformar uma novidade contraditória em doutrina apostólica."
      ],
      note: TopicPopupNote(
        title: 'Desenvolvimento da doutrina',
        body: "A compreensão da fé pode crescer ao longo do tempo, mas não pode contradizer a Revelação recebida. Desenvolvimento legítimo aprofunda e explicita o mesmo depósito apostólico.",
        reference: 'Dei Verbum 8; CIC 94'
      ),
    ),
  ]),


  'direito-canonico': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Direitos e deveres de todos os fiéis', paragraphs: [
      "O Código de Direito Canônico começa por reconhecer a dignidade comum dos batizados. O cânon 208 ensina que existe verdadeira igualdade entre os fiéis quanto à dignidade e à ação pela qual todos cooperam na edificação do Corpo de Cristo. Isso não elimina a diversidade de vocações, ministérios e funções; estabelece que diferenças de serviço não justificam desprezo ou abuso. A autoridade eclesial existe para servir à comunhão e ao bem das pessoas.",
      "Os cânones 209 a 223 tratam de deveres e direitos concretos: conservar a comunhão com a Igreja, buscar a santidade, trabalhar pela evangelização, receber os bens espirituais, prestar culto segundo o rito próprio, associar-se, promover iniciativas apostólicas e manifestar necessidades e opiniões com respeito. Também protegem a boa fama, a intimidade e o exercício legítimo dos direitos. Esses direitos devem ser vividos em comunhão e não podem ser usados para prejudicar a fé, a disciplina eclesial ou os direitos de outras pessoas."
    ], note: TopicPopupNote(title: 'A dignidade jurídica do batizado', body: "O batizado é sujeito de direitos e deveres na Igreja. A condição de fiel não é apenas uma identificação social: implica comunhão, participação na missão e respeito à disciplina comum.", reference: 'Código de Direito Canônico, cânones 96; 204; 208–223; CIC 871–873')),
    TopicSubLesson(title: 'Diocese, paróquia e autoridade pastoral', paragraphs: [
      "A diocese é uma porção do povo de Deus confiada a um bispo para que ele a conduza com a colaboração do presbitério. O bispo diocesano possui autoridade própria, ordinária e imediata na Igreja particular, dentro dos limites do direito universal e das competências reservadas à autoridade suprema. A cúria diocesana o auxilia na administração; o tribunal eclesiástico trata dos processos de sua competência; os conselhos oferecem colaboração e pareceres conforme as normas.",
      "A paróquia é uma comunidade estável de fiéis constituída na diocese e confiada a um pároco como pastor próprio, sob a autoridade do bispo. O pároco não é proprietário da comunidade: exerce um ofício com deveres definidos, como anunciar a Palavra, celebrar os sacramentos, visitar os fiéis e cuidar dos necessitados. A participação dos leigos é essencial, mas os diferentes ministérios não devem ser confundidos nem assumir funções que a lei reserva a ministros ordenados."
    ], note: TopicPopupNote(title: 'Igreja particular e paróquia', body: "A diocese é confiada ao bispo diocesano; a paróquia é uma comunidade pastoral estável dentro dela, confiada a um pároco sob a autoridade do bispo.", reference: 'Código de Direito Canônico, cânones 369; 381; 515; 519; 528–530')),
  ]),
  'estrutura-missa': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Os ritos iniciais e a escuta da Palavra', paragraphs: [
      "Os ritos iniciais criam a unidade da assembleia e introduzem a celebração. A procissão de entrada, o canto, a saudação, o ato penitencial e a coleta não são gestos decorativos. A Igreja se reúne como povo convocado por Deus, reconhece sua necessidade de misericórdia e apresenta em oração as intenções da celebração. O Glória e o Credo aparecem nos dias previstos pelos livros litúrgicos e não devem ser acrescentados ou retirados por decisão individual.",
      "A liturgia da Palavra possui uma estrutura própria: leituras, salmo responsorial, aclamação, Evangelho, homilia, profissão de fé quando prevista e oração dos fiéis. O leitor proclama a leitura a partir do Lecionário; não deve substituí-la por textos particulares. O salmo é resposta orante à Palavra proclamada. A homilia, confiada a ministro ordenado, ajuda a compreender as Escrituras e a viver o mistério celebrado."
    ], note: TopicPopupNote(title: 'A Palavra e a mesa eucarística', body: "A celebração da Missa está organizada em duas grandes partes — liturgia da Palavra e liturgia eucarística — tão estreitamente unidas que formam um só ato de culto.", reference: 'Sacrosanctum Concilium 56; IGMR 28–45; CIC 1346')),
    TopicSubLesson(title: 'A Oração Eucarística e a Comunhão', paragraphs: [
      "A Oração Eucarística é o centro da celebração. O sacerdote, agindo na pessoa de Cristo Cabeça e em nome da Igreja, dirige ao Pai a ação de graças e a súplica. A epiclese invoca o Espírito Santo sobre os dons; a narrativa da instituição e as palavras da consagração estão no coração sacramental da oração; a anamnese proclama o mistério pascal; a oblação une a Igreja à oferta de Cristo; as intercessões exprimem a comunhão com toda a Igreja, vivos e falecidos.",
      "Depois da oração eucarística vêm o Pai-Nosso, o rito da paz, a fração do pão e a Comunhão. Os fiéis aproximam-se para receber o Corpo de Cristo com fé e disposição adequada, observando as normas litúrgicas sobre o modo de receber. O silêncio e a oração depois da Comunhão ajudam a acolher o dom recebido. A Missa segue para os ritos finais e a despedida, que envia os participantes à vida cotidiana."
    ], note: TopicPopupNote(title: 'Ação sacramental da Igreja', body: "A Eucaristia torna presente sacramentalmente o sacrifício pascal de Cristo. A Igreja não repete a cruz: celebra o memorial que o próprio Senhor confiou aos apóstolos.", reference: 'CIC 1362–1372; IGMR 78–90; 90')),
  ]),
  'preceitos-igreja': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Domingo, Eucaristia e descanso', paragraphs: [
      "O domingo é o dia do Senhor e da Ressurreição. A participação na Missa dominical expressa a identidade da comunidade cristã reunida em torno de Cristo. O cânon 1247 estabelece o dever de participar da Missa e de abster-se de trabalhos e atividades que impeçam o culto, a alegria própria do Dia do Senhor e o descanso da mente e do corpo. A obrigação pode ser cumprida na própria festa ou na tarde do dia anterior, conforme o cânon 1248.",
      "Quando a participação na celebração eucarística se torna impossível por ausência de ministro sagrado ou por outra causa grave, o cânon 1248 §2 recomenda participar de uma celebração da Palavra, se houver, ou dedicar um tempo conveniente à oração pessoal ou familiar. Doença, cuidado de pessoas dependentes, riscos sérios e outras situações concretas exigem discernimento pastoral; não se deve presumir culpa sem conhecer as circunstâncias."
    ], note: TopicPopupNote(title: 'A obrigação dominical', body: "A participação na Missa aos domingos e festas de preceito é obrigação grave da vida católica, mas a avaliação de uma ausência considera as circunstâncias e as causas legítimas.", reference: 'Código de Direito Canônico, cânones 1246–1248; CIC 2180–2183')),
    TopicSubLesson(title: 'Jejum, abstinência e vida sacramental', paragraphs: [
      "Na disciplina latina, o jejum consiste em limitar a alimentação conforme as normas da Igreja; a abstinência consiste em deixar de consumir carne. O cânon 1251 determina abstinência de carne ou de outro alimento conforme as disposições da conferência episcopal nas sextas-feiras, salvo quando coincide com solenidade, e jejum e abstinência na Quarta-feira de Cinzas e na Sexta-feira Santa. O cânon 1252 estabelece a obrigação segundo a idade, sem excluir outras formas de penitência.",
      "A confissão anual e a Comunhão durante o tempo pascal são preceitos mínimos. O cânon 989 exige confessar os pecados graves ao menos uma vez por ano; o cânon 920 determina receber a sagrada Comunhão ao menos uma vez por ano, no tempo pascal, salvo causa justa quando cumprida em outro período. Esses mínimos não substituem a prática regular dos sacramentos, a formação da consciência nem a participação consciente na Eucaristia."
    ], note: TopicPopupNote(title: 'Penitência e sacramentos', body: "A disciplina penitencial ajuda os fiéis a viver conversão e solidariedade. As normas concretas devem ser lidas junto às disposições da conferência episcopal e às condições pessoais previstas no direito.", reference: 'Código de Direito Canônico, cânones 989; 920; 1249–1253; CIC 2041–2043')),
  ]),

};


const Map<String, TopicDeepening> supplementalTopicDeepening = {
  'alianca': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A fidelidade de Deus e a resposta do povo', paragraphs: [
      "A aliança bíblica revela que Deus não se relaciona com a humanidade por contratos comerciais entre iguais. Ele toma a iniciativa, promete, chama e permanece fiel mesmo quando o povo falha. A resposta humana é necessária, mas vem depois do dom: Israel recebe a libertação antes de escutar os mandamentos, e os discípulos recebem a vida nova antes de serem enviados em missão.",
      "Essa lógica atravessa toda a história da salvação. A infidelidade de Israel não faz Deus abandonar sua promessa; os profetas anunciam juízo, mas também conversão e restauração. Em Cristo, a nova aliança não apaga a história anterior: leva a promessa à sua plenitude e abre a bênção a todos os povos.",
    ], note: TopicPopupNote(title: 'Aliança e eleição', body: "A eleição bíblica é sempre vocação e responsabilidade. Deus escolhe pessoas e um povo para que sejam sinal de sua bênção, e não para justificar orgulho ou desprezo pelas nações.", reference: 'Gn 12,1–3; Ex 19,4–6; Jr 31,31–34; CIC 60–64')),
  ]),
  'batismo': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A identidade batismal e a missão dos fiéis', paragraphs: [
      "O Batismo não concede apenas uma pertença nominal à comunidade. Ele configura o cristão a Cristo, torna-o filho adotivo do Pai e o incorpora ao povo sacerdotal. Dessa identidade nasce uma missão: anunciar o Evangelho, santificar as realidades cotidianas e oferecer a própria vida em louvor a Deus. A dignidade batismal é comum a todos, embora as vocações e os ministérios sejam diversos.",
      "A graça recebida precisa ser cultivada. A pessoa batizada é chamada a crescer na fé, participar da Eucaristia, aprender a oração da Igreja, praticar as obras de misericórdia e renovar continuamente a renúncia ao pecado. Quando alguém se afasta da vida cristã, a comunidade não deve tratá-lo como alguém sem história: deve recordar a promessa recebida e acompanhar o caminho de retorno.",
    ], note: TopicPopupNote(title: 'Sacerdócio comum dos fiéis', body: "Pelo Batismo, todos os fiéis participam do sacerdócio de Cristo e são chamados a oferecer a própria vida como sacrifício espiritual. Esse sacerdócio é distinto do ministério ordenado.", reference: '1Pd 2,4–10; Lumen Gentium, 10–11')),
  ]),
  'caridade': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A caridade transforma as relações e a sociedade', paragraphs: [
      "A caridade cristã não se limita a gestos individuais de generosidade. Ela deve transformar a maneira como a pessoa trabalha, utiliza os bens, participa da vida pública e trata quem não pode retribuir. A parábola do bom samaritano mostra que o próximo não é definido por afinidade ou pertencimento: é aquele cuja necessidade se torna um chamado à responsabilidade.",
      "A caridade também precisa caminhar com a justiça. Dar esmola não substitui o dever de pagar um salário justo, reparar uma injustiça ou defender a dignidade de quem sofre. As obras de misericórdia tornam visível o amor, enquanto a doutrina social da Igreja ajuda a examinar estruturas e práticas que impedem pessoas e comunidades de viver com dignidade.",
    ], note: TopicPopupNote(title: 'Obras de misericórdia', body: "A tradição reúne obras corporais, como alimentar quem tem fome e visitar enfermos, e espirituais, como ensinar, aconselhar, consolar e perdoar. São expressões concretas da caridade.", reference: 'Mt 25,31–46; CIC 2447')),
  ]),
  'criacao': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A responsabilidade humana pelo mundo criado', paragraphs: [
      "A criação é dom de Deus e não propriedade absoluta do ser humano. A missão de cultivar e guardar a terra indica uma responsabilidade: desenvolver seus recursos sem destruir as condições de vida, respeitar os animais, proteger a água e o solo e considerar as consequências das decisões para os pobres e para as gerações futuras.",
      "A fé na criação também evita dois extremos. O primeiro transforma a natureza em objeto de exploração sem limites; o segundo atribui à criação uma autonomia divina, como se o mundo fosse Deus. A visão cristã reconhece a bondade das criaturas, sua dependência do Criador e a vocação humana de cuidar delas com inteligência, gratidão e prudência.",
    ], note: TopicPopupNote(title: 'Mordomia da criação', body: "A expressão indica que o ser humano administra os bens recebidos de Deus e deve prestar contas do uso que faz deles. A autoridade humana sobre a terra é serviço responsável, não domínio arbitrário.", reference: 'Gn 1,26–31; 2,15; Laudato Si’, 67–69')),
  ]),
  'eucaristia': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A Eucaristia edifica a unidade do Corpo de Cristo', paragraphs: [
      "A Comunhão une cada fiel a Cristo e, por isso mesmo, une os fiéis entre si. Não é uma experiência puramente individual: quem recebe o mesmo Senhor é chamado a reconhecer os outros como membros do mesmo Corpo. São Paulo critica as divisões de Corinto justamente porque a celebração eucarística contradizia a desigualdade e o desprezo presentes na assembleia.",
      "A participação na Missa não termina quando o rito acaba. A despedida litúrgica envia os fiéis à vida cotidiana para testemunhar o que celebraram. A partilha com os necessitados, a reconciliação, o serviço e o compromisso com a comunidade tornam visível a comunhão recebida no altar. A adoração eucarística prolonga essa relação com Cristo e deve conduzir de volta à vida sacramental e fraterna.",
    ], note: TopicPopupNote(title: 'Comunhão eclesial', body: "A Eucaristia significa e realiza a unidade da Igreja em Cristo. Por isso, sua celebração exige comunhão na fé, nos sacramentos e na vida eclesial.", reference: '1Cor 10,16–17; Ecclesia de Eucharistia, 34–39; CIC 1396')),
  ]),
  'encarnacao': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A verdadeira humanidade de Jesus', paragraphs: [
      "O Filho de Deus assumiu uma humanidade completa: corpo, inteligência, vontade, afetos e uma história concreta. Os Evangelhos mostram Jesus nascendo, crescendo, aprendendo, trabalhando, sentindo compaixão, sofrendo e morrendo. Essas realidades não são aparência ou encenação. O Salvador entra verdadeiramente na condição humana para curá-la e conduzi-la à comunhão com Deus.",
      "A humanidade de Cristo ilumina também a dignidade de cada pessoa. O corpo não é um obstáculo à vida espiritual, o trabalho pode ser santificado e os sofrimentos humanos podem ser apresentados a Deus. A Encarnação não diviniza automaticamente cada escolha humana, mas revela que a natureza humana é digna de ser assumida e redimida pelo Filho.",
    ], note: TopicPopupNote(title: 'União hipostática', body: "É a união da natureza divina e da natureza humana na única Pessoa do Filho. Jesus Cristo é verdadeiro Deus e verdadeiro homem, sem divisão de pessoa nem confusão das naturezas.", reference: 'Concílio de Calcedônia (451); CIC 464–469')),
  ]),
  'esperanca': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A esperança cristã diante da provação', paragraphs: [
      "A esperança não elimina o sofrimento nem exige que o cristão finja estar sempre bem. Ela sustenta a pessoa quando os resultados desejados não chegam, quando a injustiça persiste ou quando a morte parece encerrar toda possibilidade. O fundamento da esperança não é a previsão de um futuro confortável, mas a fidelidade de Deus manifestada na Ressurreição de Cristo.",
      "A esperança também educa a ação. Quem espera a vida eterna não abandona as responsabilidades presentes; trabalha pela justiça, acompanha os frágeis e persevera no bem sem transformar o sucesso imediato em medida de verdade. Ela protege tanto do desespero, que considera tudo perdido, quanto da presunção, que dispensa conversão e confiança na graça.",
    ], note: TopicPopupNote(title: 'Virtude teologal da esperança', body: "É a virtude pela qual desejamos e esperamos de Deus a vida eterna e as graças necessárias para alcançá-la, confiando nas promessas de Cristo.", reference: 'Rm 5,1–5; Hb 6,18–19; CIC 1817–1821')),
  ]),
  'fe': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Crer envolve inteligência, vontade e vida', paragraphs: [
      "A fé não é um sentimento passageiro nem a aceitação sem reflexão de qualquer afirmação religiosa. Ela envolve a inteligência, que reconhece a verdade anunciada, e a vontade, que responde livremente àquele que se revela. A pessoa crê porque confia em Deus, não porque tenha resolvido todas as perguntas ou eliminado toda dificuldade.",
      "A fé procura compreender. O estudo da Escritura, da doutrina e da história ajuda o cristão a perceber a coerência da Revelação e a responder a dúvidas reais. Essa busca não substitui a oração nem transforma o mistério em algo totalmente dominado pela razão; permite, porém, que a fé amadureça e seja professada com maior responsabilidade.",
    ], note: TopicPopupNote(title: 'Obediência da fé', body: "É a entrega livre e integral do ser humano a Deus que se revela, pela qual a pessoa submete inteligência e vontade à sua Palavra e acolhe a verdade que Ele comunica.", reference: 'Rm 1,5; Dei Verbum, 5; CIC 143–149')),
  ]),
  'graca': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A graça cura e eleva a liberdade humana', paragraphs: [
      "A graça não destrói a liberdade, como se Deus agisse no lugar da pessoa. Ela cura a vontade ferida pelo pecado, ilumina a inteligência e torna possível uma resposta que, sem o auxílio divino, não alcançaria a comunhão sobrenatural. A iniciativa continua sendo de Deus, mas a pessoa é chamada a cooperar livremente com o dom recebido.",
      "Essa cooperação não transforma a salvação numa conquista individual. Até a capacidade de responder é sustentada pela graça. A vida cristã cresce por meio da oração, dos sacramentos, das virtudes e da caridade; tudo isso é resposta a uma iniciativa divina anterior e não pagamento pelo amor de Deus.",
    ], note: TopicPopupNote(title: 'Graça preveniente', body: "É a graça que precede e desperta a resposta humana. Deus toma a iniciativa de chamar, mover e sustentar a pessoa antes que ela possa apresentar qualquer mérito próprio.", reference: 'Jo 6,44; Fl 2,13; CIC 1996–2001')),
  ]),
  'igreja': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Igrejas particulares e comunhão universal', paragraphs: [
      "A Igreja universal não é uma associação externa de comunidades independentes. Ela está presente nas Igrejas particulares reunidas em torno de seus bispos e em comunhão com o sucessor de Pedro. Cada diocese celebra a mesma fé, os mesmos sacramentos e a mesma missão, mas desenvolve sua vida concreta em uma cultura, território e história determinados.",
      "A comunhão exige unidade sem uniformidade. Ritos orientais e latinos, espiritualidades, carismas e formas legítimas de organização podem ser diferentes sem romper a fé apostólica. A diversidade deixa de servir à comunhão quando se transforma em isolamento, rivalidade ou recusa da doutrina recebida; por isso, a autoridade eclesial tem função de preservar a unidade e favorecer a missão.",
    ], note: TopicPopupNote(title: 'Igreja particular', body: "É uma porção do povo de Deus confiada a um bispo, na qual a Igreja de Cristo está verdadeiramente presente e opera, em comunhão com as demais Igrejas.", reference: 'Christus Dominus, 11; CIC 832–835')),
  ]),
  'misericordia': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Misericórdia, verdade e reparação', paragraphs: [
      "A misericórdia cristã não chama o mal de bem nem apaga a responsabilidade de quem o praticou. Jesus acolhe pecadores e lhes oferece uma possibilidade real de recomeço, mas também os chama à conversão. O perdão não é uma declaração de que nada aconteceu; é a graça que impede que o pecado tenha a última palavra e abre caminho para a verdade.",
      "Quando há dano causado a outra pessoa, a reconciliação pode exigir restituição, pedido de perdão, mudança de conduta e aceitação das consequências justas. Em situações de violência ou abuso, proteger quem sofreu e buscar justiça é indispensável. A misericórdia não pode ser usada para silenciar vítimas ou obrigá-las a permanecer em perigo.",
    ], note: TopicPopupNote(title: 'Justiça restaurativa', body: "É uma abordagem que procura reconhecer o dano, responsabilizar quem o causou e promover reparação possível. Na perspectiva cristã, não substitui a justiça devida nem elimina a proteção das vítimas.", reference: 'Lc 19,1–10; Mt 5,23–24; CIC 2412')),
  ]),
  'oracao': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Perseverar na oração em tempos de silêncio', paragraphs: [
      "A oração não depende de sentir consolação em todos os momentos. Há períodos de alegria, distração, secura e dificuldade. A tradição espiritual ensina que a fidelidade pode amadurecer justamente quando a pessoa permanece diante de Deus sem experimentar emoções intensas. O silêncio não é necessariamente ausência de Deus, e a falta de sensações não prova que a oração tenha fracassado.",
      "A perseverança pode ser sustentada por horários simples, leitura orante da Escritura, participação na liturgia e oração comunitária. Quando surgem dificuldades persistentes, conversar com alguém experiente na vida espiritual pode ajudar. O objetivo não é acumular experiências extraordinárias, mas crescer na confiança, na conversão e na caridade.",
    ], note: TopicPopupNote(title: 'Secura espiritual', body: "É a experiência em que a oração parece não produzir consolação ou gosto sensível. Pode ter causas diversas e não deve ser interpretada automaticamente como abandono de Deus ou falta de fé.", reference: 'Catecismo da Igreja Católica, 2731–2733')),
  ]),
  'pecado': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Pecado pessoal e consequências sociais', paragraphs: [
      "O pecado é sempre um ato ou omissão pelo qual a liberdade se afasta do bem conhecido e devido. Ele fere a relação com Deus, prejudica a própria pessoa e pode atingir outras pessoas. Alguns pecados produzem consequências que ultrapassam o indivíduo: injustiças repetidas, corrupção, exploração e hábitos coletivos podem formar ambientes que facilitam novas escolhas más.",
      "Falar de estruturas de pecado não elimina a responsabilidade pessoal. As estruturas surgem e permanecem por meio de decisões humanas, mas também condicionam as possibilidades de quem vive dentro delas. A conversão inclui reconhecer atos pessoais, reparar danos e colaborar para transformar práticas e instituições injustas.",
    ], note: TopicPopupNote(title: 'Estruturas de pecado', body: "São situações e instituições contrárias à lei divina que se consolidam e favorecem novos pecados. Sua origem está em atos pessoais, mas seus efeitos podem atingir comunidades inteiras.", reference: 'Sollicitudo Rei Socialis, 36; CIC 1869')),
  ]),
  'ressurreicao': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'O corpo ressuscitado e a nova criação', paragraphs: [
      "A Ressurreição de Jesus não significa apenas que sua mensagem continuou viva na memória dos discípulos. Os testemunhos apostólicos afirmam que o Crucificado vive de modo novo e que os discípulos o encontraram. Seu corpo ressuscitado conserva a identidade daquele que foi crucificado, mas já não está submetido à corrupção e à morte.",
      "A esperança cristã inclui a ressurreição dos mortos. A salvação não consiste em abandonar definitivamente o corpo ou escapar da criação material; Deus quer redimir a pessoa inteira e renovar todas as coisas. A forma dessa vida ultrapassa nossa experiência atual, por isso a Igreja confessa a realidade da ressurreição sem pretender descrever todos os seus detalhes.",
    ], note: TopicPopupNote(title: 'Corpo glorioso', body: "Expressão teológica para indicar o corpo ressuscitado, transformado e incorruptível, que permanece verdadeiramente corpo, mas participa da glória de Cristo.", reference: '1Cor 15,35–54; Fl 3,20–21; CIC 999–1004')),
  ]),
  'salvacao': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A Páscoa de Cristo como centro da salvação', paragraphs: [
      "A salvação cristã não é apenas uma melhora moral ou uma libertação política, embora tenha consequências para toda a existência. Ela é reconciliação com Deus, libertação do pecado e da morte e participação na vida do Filho. A cruz revela a entrega de Cristo; a Ressurreição manifesta a vitória de Deus e inaugura a nova criação.",
      "A graça salvadora alcança a pessoa inteira e abre uma vida de fé, esperança e caridade. Por isso, a Igreja anuncia a conversão, celebra os sacramentos e serve concretamente os necessitados. A salvação é dom gratuito, mas não torna indiferentes as escolhas humanas: a pessoa é chamada a acolher a graça e a perseverar na comunhão com Cristo.",
    ], note: TopicPopupNote(title: 'Mistério pascal', body: "É o mistério da Paixão, Morte, Ressurreição e glorificação de Jesus Cristo, pelo qual a obra da salvação foi realizada e é celebrada sacramentalmente pela Igreja.", reference: '1Cor 15,3–5; Sacrosanctum Concilium, 5–6; CIC 571–573')),
  ]),
  'santissima-trindade': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A Trindade revelada na missão do Filho e do Espírito', paragraphs: [
      "A fé trinitária não é uma conclusão filosófica acrescentada ao Evangelho. Ela nasce daquilo que Jesus revela sobre sua relação com o Pai e da experiência apostólica do Espírito Santo. O Filho é enviado pelo Pai e, depois de sua Ressurreição, comunica o Espírito à Igreja. A liturgia batiza em nome do Pai, do Filho e do Espírito Santo, confessando um único Deus em três Pessoas.",
      "As missões do Filho e do Espírito na história manifestam as relações eternas da Trindade sem dividir a ação divina. A criação, a redenção e a santificação são obra do único Deus, embora a tradição possa atribuir certas ações de modo apropriado a uma Pessoa para ajudar a contemplar o mistério.",
    ], note: TopicPopupNote(title: 'Missões trinitárias', body: "São os envios do Filho e do Espírito Santo na história da salvação. Eles manifestam temporalmente as relações eternas entre as Pessoas divinas.", reference: 'Jo 14–16; Mt 28,19; CIC 243–248')),
  ]),
  'espirito-santo': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'O Espírito Santo na vida e na missão da Igreja', paragraphs: [
      "O Espírito Santo não é uma força impessoal nem uma energia que o cristão controla. É a terceira Pessoa da Santíssima Trindade, que habita nos fiéis, distribui dons e conduz a Igreja à verdade. Ele recorda os ensinamentos de Cristo, fortalece a oração, suscita vocações e torna possível o testemunho cristão.",
      "Os carismas são concedidos para o bem comum e precisam ser discernidos. Nenhuma experiência individual pode se colocar acima do Evangelho, dos sacramentos ou da comunhão eclesial. Os frutos do Espírito — caridade, alegria, paz, paciência e domínio de si — ajudam a avaliar se uma experiência conduz realmente a Cristo e ao serviço dos irmãos.",
    ], note: TopicPopupNote(title: 'Discernimento dos carismas', body: "É o processo de avaliar dons e experiências à luz da Escritura, da fé da Igreja, da prudência pastoral e dos frutos concretos de caridade e unidade.", reference: '1Cor 12–14; Gl 5,22–25; Lumen Gentium, 12')),
  ]),
  'revelacao': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Como ler a Escritura na unidade da fé', paragraphs: [
      "A leitura da Bíblia considera que os livros foram escritos em épocas, línguas e gêneros diferentes. Narrativa, poesia, profecia, legislação, evangelho, carta e apocalipse não comunicam a verdade da mesma maneira. Para compreender um texto, é necessário observar seu contexto histórico, sua forma literária, a intenção do autor humano e a unidade de toda a Escritura.",
      "A leitura católica também reconhece a relação entre Antigo e Novo Testamento e a centralidade de Cristo. Isso não autoriza ignorar o sentido histórico dos textos nem impor qualquer interpretação alegórica. A oração, o estudo e a comunhão com a fé da Igreja ajudam a acolher a Palavra como alimento para a doutrina e a vida.",
    ], note: TopicPopupNote(title: 'Sentidos da Escritura', body: "A tradição distingue o sentido literal e os sentidos espirituais — alegórico, moral e anagógico. Os sentidos espirituais se apoiam no literal e ajudam a perceber a unidade do desígnio de Deus.", reference: 'CIC 115–119; Dei Verbum, 12')),
  ]),
  'justificacao': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A justificação e o caminho da santificação', paragraphs: [
      "A justificação não é um prêmio concedido a quem já se tornou bom por esforço próprio. Deus toma a iniciativa, perdoa o pecado e comunica a graça de Cristo. Essa graça transforma a pessoa interiormente e inaugura uma vida nova. A fé acolhe o dom, e a caridade manifesta que essa fé está viva.",
      "A santificação é o crescimento dessa vida recebida. O cristão continua precisando de perdão, formação e perseverança, mas pode cooperar livremente com a graça. As boas obras não compram a primeira justificação; são frutos do Espírito e expressão da comunhão com Cristo. Essa distinção ajuda a compreender juntos os ensinamentos de Paulo e Tiago.",
    ], note: TopicPopupNote(title: 'Justificação e santificação', body: "A justificação inaugura a vida da graça por meio do perdão e da renovação interior. A santificação designa o crescimento nessa vida e a configuração progressiva a Cristo.", reference: 'Rm 5,1–5; Tg 2,14–26; CIC 1987–1995')),
  ]),
  'liturgia': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Os sinais litúrgicos e a participação dos fiéis', paragraphs: [
      "A liturgia comunica a graça por sinais sensíveis: palavras, água, óleo, pão, vinho, gestos, silêncio, música, cores e espaços. Esses elementos não são acessórios arbitrários, pois a celebração cristã envolve a pessoa inteira. O sinal visível ajuda a Igreja a reconhecer e acolher a ação de Deus, sem reduzir o mistério a um espetáculo ou a uma explicação intelectual.",
      "A participação ativa exige atenção interior, oração, escuta e união com a ação celebrada. Nem todos precisam exercer funções ministeriais em cada Missa. A assembleia participa quando cada fiel assume o próprio lugar e oferece sua vida em comunhão com Cristo. A liturgia é fonte e ápice da vida eclesial, mas conduz à missão e à caridade.",
    ], note: TopicPopupNote(title: 'Sinal sacramental', body: "É um sinal sensível que, na economia sacramental, comunica a realidade espiritual que significa. A ação litúrgica une palavra, gesto e fé da Igreja.", reference: 'Sacrosanctum Concilium, 7; CIC 1131–1134')),
  ]),
  'mandamentos': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Os mandamentos e a formação de uma consciência livre', paragraphs: [
      "Os mandamentos não foram dados para produzir medo servil, mas para orientar a liberdade para o bem. Eles protegem relações fundamentais: a relação com Deus, com a família, com a vida, com a sexualidade, com os bens e com a verdade. A obediência cristã amadurece quando a pessoa compreende o bem protegido por cada preceito e aprende a desejá-lo por amor.",
      "A consciência precisa ser formada para aplicar os princípios morais a situações concretas. Isso exige conhecimento da doutrina, atenção às circunstâncias, prudência e abertura à correção. A liberdade não consiste em fazer qualquer coisa, mas em poder escolher o bem com responsabilidade e sem ser escravizado por paixões, pressões ou falsos absolutos.",
    ], note: TopicPopupNote(title: 'Lei moral natural', body: "É a participação da criatura racional na sabedoria e na bondade de Deus. Seus princípios fundamentais podem ser reconhecidos pela razão e são iluminados pela Revelação.", reference: 'Rm 2,14–16; CIC 1954–1960')),
  ]),
  'maria': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Maria como discípula e figura da Igreja', paragraphs: [
      "Maria é a primeira entre os discípulos não por ocupar o lugar de Cristo, mas por acolher a Palavra com fé e permanecer unida a seu Filho. Sua presença em Caná, aos pés da cruz e junto aos apóstolos reunidos em oração mostra uma maternidade que acompanha a missão de Jesus e a vida nascente da Igreja.",
      "A Igreja contempla em Maria aquilo que é chamada a ser: escutar a Palavra, acolher Cristo, perseverar na fé e gerar frutos de caridade. A veneração mariana encontra seu sentido nesse vínculo com o mistério de Cristo. Quanto mais autêntica, mais conduz à Escritura, à liturgia, à oração e à missão.",
    ], note: TopicPopupNote(title: 'Maria, tipo da Igreja', body: "Maria é apresentada como figura e modelo da Igreja na fé, na caridade e na união com Cristo. Sua missão singular ilumina a vocação de todo o povo de Deus.", reference: 'Jo 19,25–27; Lumen Gentium, 63–65')),
  ]),
  'purgatorio': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A tradição da oração pelos falecidos', paragraphs: [
      "A oração pelos mortos está ligada à fé na comunhão dos santos. Desde a antiguidade, os cristãos recordam os falecidos na liturgia e oferecem sufrágios por eles, confiando-os à misericórdia de Deus. Essa prática expressa a esperança de que a morte não destrói a comunhão em Cristo e de que os fiéis podem interceder uns pelos outros.",
      "O purgatório não deve ser imaginado por meio de mapas, cálculos de duração ou descrições físicas sem fundamento. A doutrina afirma a purificação final daqueles que morrem na graça, mas ainda não estão plenamente purificados. O essencial é a santidade de Deus, a necessidade de uma transformação completa e a esperança da comunhão definitiva.",
    ], note: TopicPopupNote(title: 'Sufrágios', body: "São orações e obras oferecidas em favor dos falecidos, especialmente a celebração eucarística. A Igreja recomenda os sufrágios como expressão da comunhão dos santos.", reference: '2Mc 12,38–46; CIC 958; 1032')),
  ]),
  'reino-de-deus': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'As parábolas e os sinais do Reino', paragraphs: [
      "Jesus anuncia o Reino por meio de parábolas que revelam tanto sua gratuidade quanto a exigência de uma resposta. A semente cresce de modo discreto, o fermento transforma a massa e o tesouro encontrado exige uma decisão. Essas imagens mostram que o reinado de Deus já atua, mesmo quando seus efeitos ainda não aparecem plenamente.",
      "Os milagres e os exorcismos são sinais da chegada do Reino, pois manifestam a vitória de Deus sobre o mal e a restauração da vida. A cruz parece contradizer essa vitória, mas revela que o Reino não se impõe pela violência: o Rei entrega a própria vida. A Ressurreição confirma a inauguração da nova criação.",
    ], note: TopicPopupNote(title: 'Parábolas do Reino', body: "São narrativas breves usadas por Jesus para revelar o modo de agir de Deus, provocar uma decisão e iluminar a presença do Reino na vida cotidiana.", reference: 'Mt 13; Mc 4; Lc 8; CIC 546')),
  ]),
  'sacramentos': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'O ministro, a celebração e a disposição de quem recebe', paragraphs: [
      "Nos sacramentos, é Cristo quem age por meio da Igreja. A eficácia do sinal não depende da perfeição moral do ministro, pois a graça procede do Senhor. Isso não torna a preparação dispensável: quem recebe deve aproximar-se com fé e disposição adequada, para que o dom sacramental produza seus frutos na vida.",
      "Cada sacramento possui requisitos próprios de matéria, forma, ministro e sujeito. Conhecê-los ajuda a distinguir o essencial da celebração de costumes legítimos que podem variar segundo os ritos. A liturgia sacramental é sempre ação da Igreja: não é propriedade privada do ministro, da família ou de quem organiza a celebração.",
    ], note: TopicPopupNote(title: 'A disposição do sujeito', body: "É a abertura de fé e liberdade com que a pessoa recebe o sacramento. A disposição não produz a graça, mas pode favorecer ou impedir sua frutificação na vida.", reference: 'CIC 1128; 1131')),
  ]),
  'santidade': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A santidade nas vocações e nas tarefas comuns', paragraphs: [
      "A santidade não está reservada a pessoas que realizam feitos extraordinários. Ela pode amadurecer na fidelidade ao matrimônio, no cuidado dos filhos, no trabalho honesto, no ministério ordenado, na vida consagrada, no serviço público e na atenção aos pobres. O que unifica esses caminhos é a caridade, pela qual a pessoa procura viver unida a Cristo.",
      "A vida santa inclui combate espiritual, conversão e recomeço. Não significa ausência de limites ou de sofrimento, nem deve ser medida por visibilidade religiosa. A oração, os sacramentos, a direção espiritual quando necessária e a prática perseverante das virtudes formam o coração para responder à graça nas circunstâncias concretas.",
    ], note: TopicPopupNote(title: 'Vocação universal à santidade', body: "Todos os fiéis, de qualquer estado ou condição, são chamados à plenitude da vida cristã e à perfeição da caridade. A santidade assume formas diversas segundo a vocação de cada pessoa.", reference: 'Lumen Gentium, 39–42; CIC 2012–2016')),
  ]),
  'vida-eterna': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A nova criação e a comunhão dos santos', paragraphs: [
      "A vida eterna não é apenas a continuação interminável do tempo presente. É a comunhão plena com Deus, na qual a pessoa encontra a verdade e o amor para os quais foi criada. A esperança cristã inclui a ressurreição do corpo e a renovação da criação, pois Deus não abandona aquilo que criou, mas conduz todas as coisas à sua plenitude em Cristo.",
      "A comunhão dos santos une os fiéis que ainda peregrinam, aqueles que passam pela purificação final e os que já contemplam Deus. Essa comunhão sustenta a oração pelos falecidos, a intercessão dos santos e a esperança da Igreja. O destino último não é isolamento individual, mas participação na vida de Deus e na comunhão de todos os redimidos.",
    ], note: TopicPopupNote(title: 'Comunhão dos santos', body: "A expressão designa tanto a comunhão nas coisas santas, especialmente na Eucaristia, quanto a comunhão entre os fiéis unidos em Cristo, vivos e falecidos.", reference: 'CIC 946–962; Ap 21–22')),
  ]),
  'discernimento': TopicDeepening(subLessons: [
    TopicSubLesson(
      title: 'Os frutos ajudam a avaliar as escolhas',
      paragraphs: [
        "Jesus ensina que a árvore é conhecida pelos frutos. No discernimento, isso significa observar se uma escolha favorece a fé, a esperança, a caridade, a verdade e a paz, ou se alimenta divisão, vaidade, injustiça e fechamento. Os frutos não são avaliados apenas pela satisfação imediata: decisões boas podem exigir sacrifício, enquanto decisões ruins podem oferecer prazer passageiro.",
        "Também é preciso considerar o tempo. Nem toda inquietação demonstra que uma decisão está errada, e nem toda tranquilidade confirma que ela é boa. A avaliação cristã combina oração, fatos, deveres objetivos, conselho prudente e fidelidade à doutrina moral."
      ],
      note: TopicPopupNote(
        title: 'Frutos do discernimento',
        body: "A avaliação dos frutos considera se a escolha conduz à caridade, à verdade, à justiça e à comunhão, sem confundir paz interior com simples conforto emocional.",
        reference: 'Mt 7,15-20; Gl 5,22-25; CIC 1806'
      ),
    ),
  ]),
  'tradicao-apostolica': TopicDeepening(subLessons: [
    TopicSubLesson(
      title: 'A comunidade persevera no ensinamento apostólico',
      paragraphs: [
        "Os Atos dos Apóstolos descrevem a primeira comunidade perseverando no ensinamento dos apóstolos, na comunhão fraterna, na fração do pão e nas orações. A transmissão da fé acontece, portanto, dentro de uma vida eclesial concreta. Não é somente uma passagem de informações: envolve culto, testemunho, caridade, catequese e comunhão entre as Igrejas.",
        "A sucessão apostólica preserva a continuidade do ministério recebido dos apóstolos. Os bispos, em comunhão com o sucessor de Pedro, têm a responsabilidade de guardar e ensinar a fé. Essa missão não os torna autores da Revelação, mas servidores de uma Palavra que os precede e os julga."
      ],
      note: TopicPopupNote(
        title: 'Sucessão apostólica',
        body: "É a continuidade do ministério apostólico transmitido pela imposição das mãos e pela comunhão dos bispos, a serviço da fidelidade ao Evangelho.",
        reference: 'At 2,42; 2Tm 1,6; CIC 77-79'
      ),
    ),
  ]),


  'direito-canonico': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Leis universais e leis particulares', paragraphs: [
      "A Igreja possui leis universais que se aplicam à Igreja latina ou a determinados sujeitos, segundo o texto da norma, e normas particulares promulgadas por autoridades competentes para territórios ou comunidades específicos. Uma conferência episcopal pode emitir decretos gerais quando o direito lhe concede competência e quando são cumpridas as condições previstas; um bispo diocesano pode estabelecer normas para sua diocese dentro de sua autoridade. Por isso, uma prática local não deve ser apresentada automaticamente como obrigação mundial.",
      "O Código também prevê a possibilidade de dispensa de determinadas leis meramente eclesiásticas em casos particulares, concedida pela autoridade competente e dentro dos limites do direito. Dispensa não significa declarar que a lei era errada: é uma relaxação legítima de sua observância em uma situação concreta. O fiel não deve presumir que pode dispensar a si mesmo de qualquer norma por conveniência."
    ], note: TopicPopupNote(title: 'Lei universal e direito particular', body: "A disciplina eclesial pode ser universal ou particular. A autoridade que legisla precisa agir dentro de sua competência e respeitar as normas superiores.", reference: 'Código de Direito Canônico, cânones 7–22; 85–93; 455')),
  ]),
  'estrutura-missa': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Ministérios, gestos e silêncio', paragraphs: [
      "A celebração envolve ministros ordenados, leitores, salmistas, acólitos, ministros extraordinários da Comunhão quando legitimamente instituídos ou delegados, corais e assembleia. Cada serviço possui uma função própria. O sacerdote preside a Eucaristia; o diácono exerce o ministério que lhe é próprio; os leigos colaboram segundo os livros litúrgicos e as normas da Igreja. A distribuição de tarefas não deve apagar a diferença entre sacerdócio ministerial e sacerdócio comum dos fiéis.",
      "As posturas corporais — ficar de pé, sentar-se, ajoelhar-se e fazer inclinações — exprimem unidade, escuta, adoração e reverência. O silêncio também é parte da celebração: permite acolher a Palavra, rezar e agradecer. A assembleia não precisa preencher cada intervalo com conversas ou músicas. A participação ativa inclui interioridade e atenção, não apenas atividade externa."
    ], note: TopicPopupNote(title: 'A participação ativa', body: "A participação plena, consciente e ativa é desejada pela liturgia; ela envolve a resposta interior e os gestos exteriores adequados de todo o povo de Deus.", reference: 'Sacrosanctum Concilium 14; IGMR 42–45; 91–111')),
  ]),
  'preceitos-igreja': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A contribuição material e a caridade', paragraphs: [
      "O sustento da Igreja não se reduz à manutenção de edifícios. As contribuições dos fiéis ajudam a manter a liturgia, a formação, a evangelização, a ação missionária, a assistência aos pobres e o trabalho pastoral. O cânon 222 §1 recorda o dever de ajudar nas necessidades da Igreja; o §2 chama os fiéis a promover a justiça social e a socorrer os pobres com os próprios recursos.",
      "A contribuição deve ser livre de manipulação e administrada de modo responsável. A oferta não compra bênçãos, não garante acesso privilegiado aos sacramentos e não pode ser exigida como condição para receber a graça. A Igreja tem o dever de administrar os bens conforme a finalidade eclesial, as normas canônicas e a transparência necessária."
    ], note: TopicPopupNote(title: 'Responsabilidade pela missão', body: "Os fiéis colaboram com as necessidades da Igreja e com o socorro aos pobres, segundo suas possibilidades. A contribuição é serviço à missão e não pagamento por bens espirituais.", reference: 'Código de Direito Canônico, cânon 222; CIC 2043; 2443–2449')),
  ]),

};


/// Terceira camada de cada verbete: uma subaula que liga a doutrina à
/// Escritura, à Tradição e às perguntas concretas da vida cristã.
const Map<String, TopicDeepening> additionalTopicDeepening = {
  'alianca': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Aliança, liberdade e fidelidade', paragraphs: [
      "A aliança bíblica não transforma Israel em propriedade de um poder arbitrário. Deus liberta o povo e o chama a uma relação de fidelidade que deve produzir justiça, culto verdadeiro e cuidado com o vulnerável. Por isso, os profetas denunciam a incoerência entre oferecer sacrifícios e explorar o pobre.",
      "Na nova aliança, a participação na vida de Cristo também exige coerência. A Eucaristia reúne os fiéis, mas não pode ser separada da reconciliação e da caridade. A comunhão celebrada no altar deve aparecer nas relações familiares, comunitárias e sociais."
    ], note: TopicPopupNote(title: 'Aliança e justiça', body: "Na Bíblia, a fidelidade à aliança inclui culto a Deus e responsabilidade ética. A defesa do pobre, do estrangeiro, da viúva e do órfão é parte concreta da vida do povo da aliança.", reference: 'Dt 10,17–19; Am 5,21–24; Tg 2,14–17; CIC 2061–2063'))
  ]),
  'batismo': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'O Batismo e a unidade dos cristãos', paragraphs: [
      "O Batismo é fundamento da comunhão entre todos os que foram batizados validamente em Cristo. Mesmo quando existem divisões entre comunidades cristãs, o Batismo recebido não é repetido por causa da separação. Ele permanece vínculo real, embora não signifique, por si só, plena comunhão eclesial.",
      "A identidade batismal sustenta a vocação universal à santidade. Cada fiel participa da missão de Cristo segundo sua condição e seus dons. A diferença entre leigos, ministros ordenados e consagrados não elimina a dignidade comum que nasce do mesmo sacramento."
    ], note: TopicPopupNote(title: 'Vínculo batismal', body: "O Batismo válido incorpora a pessoa a Cristo e estabelece um vínculo sacramental que fundamenta uma comunhão real entre os cristãos, ainda que permaneçam divisões que precisam ser superadas.", reference: 'Ef 4,4–6; Unitatis Redintegratio 3; CIC 818–822'))
  ]),
  'caridade': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A caridade como critério de autenticidade cristã', paragraphs: [
      "A caridade não é um sentimento reservado a ocasiões excepcionais. Ela se manifesta na paciência, na escuta, na justiça, no perdão e na disposição de ajudar sem transformar o necessitado em objeto de piedade. São Paulo apresenta a caridade como maior que os dons extraordinários, porque ela permanece e edifica a comunidade.",
      "A ação caritativa da Igreja deve respeitar a dignidade de quem recebe ajuda. O serviço não pode ser usado para manipular consciências ou buscar prestígio. A pessoa necessitada é sujeito de direitos e irmã em Cristo, não instrumento para a reputação de quem ajuda."
    ], note: TopicPopupNote(title: 'Obras de misericórdia', body: "As obras de misericórdia corporais e espirituais traduzem a caridade em atitudes concretas. Elas unem o cuidado das necessidades materiais ao acompanhamento da pessoa em sua vida espiritual.", reference: 'Mt 25,31–46; Tg 2,14–17; CIC 2447'))
  ]),
  'criacao': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A criação como dom e responsabilidade', paragraphs: [
      "A criação é recebida, não produzida pelo ser humano. Por isso, a relação com a natureza não pode ser guiada apenas pelo lucro ou pelo consumo imediato. A tradição cristã reconhece a bondade da matéria, a dignidade da pessoa e a responsabilidade de cuidar das condições de vida das gerações futuras.",
      "O domínio humano sobre a terra deve ser entendido como administração responsável. O cuidado ambiental não é uma divinização da natureza: é reconhecimento de que a criação pertence a Deus e foi confiada ao cuidado humano. A justiça ambiental também envolve os pobres, que frequentemente sofrem primeiro os efeitos da degradação."
    ], note: TopicPopupNote(title: 'Ecologia integral', body: "A ecologia integral relaciona o cuidado da criação com a dignidade humana, a justiça social, a economia e a cultura. Os problemas ambientais não podem ser separados das condições de vida das pessoas.", reference: 'Gn 1,26–31; Laudato Si’ 137–162; CIC 2415–2418'))
  ]),
  'eucaristia': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Adoração e participação na Missa', paragraphs: [
      "A adoração eucarística nasce da fé na presença real de Cristo e prolonga a atitude de reverência vivida na celebração. Ela não substitui a Missa, que é a ação litúrgica central da comunidade, mas ajuda os fiéis a permanecer em oração diante do Senhor e a aprofundar a união com Ele.",
      "A participação plena na Eucaristia envolve escuta da Palavra, oração, oferta da própria vida e Comunhão quando se está devidamente disposto. A reverência exterior deve expressar a fé interior, sem transformar gestos litúrgicos em motivo de competição ou julgamento precipitado dos outros."
    ], note: TopicPopupNote(title: 'Presença real', body: "A Igreja ensina que Cristo está presente de modo verdadeiro, real e substancial na Eucaristia. Essa presença começa na consagração e permanece enquanto subsistem as espécies eucarísticas.", reference: 'CIC 1373–1381; Sacrosanctum Concilium 7'))
  ]),
  'encarnacao': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A humanidade assumida por Cristo', paragraphs: [
      "A Encarnação significa que o Filho eterno assumiu uma natureza humana completa: corpo, alma, inteligência e vontade. Jesus não apenas aparentou ser homem nem utilizou um corpo como instrumento exterior. Ele viveu uma existência humana verdadeira, sem deixar de ser Deus.",
      "Essa verdade tem consequências para a salvação. Cristo cura a humanidade por dentro, assumindo nossa condição sem pecado e levando-a à comunhão com o Pai. A dignidade do corpo, do trabalho, das relações e da história humana é iluminada pelo fato de que o Verbo se fez carne."
    ], note: TopicPopupNote(title: 'União hipostática', body: "É a união da natureza divina e da natureza humana na única Pessoa do Filho. Jesus Cristo é verdadeiro Deus e verdadeiro homem, sem confusão das naturezas e sem divisão da Pessoa.", reference: 'Jo 1,14; Concílio de Calcedônia (451); CIC 464–469'))
  ]),
  'esperanca': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Esperança em meio à provação', paragraphs: [
      "A esperança cristã não nega o sofrimento nem promete que toda dificuldade será resolvida imediatamente. Ela se apoia na fidelidade de Deus e na Ressurreição de Cristo. Por isso, permite atravessar a provação sem declarar que o mal tem a última palavra.",
      "Esperar não significa permanecer passivo. A esperança sustenta o trabalho pela justiça, a perseverança na oração e o cuidado com quem sofre. Ela impede o desespero, mas também impede a presunção de que a salvação pode ser controlada por nossos próprios méritos."
    ], note: TopicPopupNote(title: 'Virtude teologal da esperança', body: "A esperança é a virtude pela qual desejamos e aguardamos de Deus a vida eterna e as graças necessárias para alcançá-la, confiando nas promessas de Cristo e não em nossas próprias forças.", reference: 'Rm 5,1–5; Hb 6,18–20; CIC 1817–1821'))
  ]),
  'fe': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Fé, razão e liberdade', paragraphs: [
      "A fé não é uma fuga da razão. Ela acolhe a Revelação de Deus e procura compreender o que foi recebido. A inteligência pode investigar a credibilidade do testemunho cristão, estudar a Escritura e esclarecer conceitos, embora não consiga esgotar o mistério de Deus.",
      "A resposta da fé é livre, mas liberdade não significa inventar o conteúdo da Revelação. A pessoa é chamada a confiar em Deus, e essa confiança envolve inteligência, vontade e vida. Dúvidas sinceras podem fazer parte do amadurecimento quando levam à busca honesta da verdade."
    ], note: TopicPopupNote(title: 'Obediência da fé', body: "É a entrega livre e inteira do ser humano a Deus que se revela, envolvendo a adesão da inteligência e da vontade. A fé é resposta à graça e não imposição exterior.", reference: 'Rm 1,5; Dei Verbum 5; CIC 142–165'))
  ]),
  'graca': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A graça e a cooperação humana', paragraphs: [
      "A graça precede e sustenta toda resposta salvadora. O ser humano não consegue comprar a amizade de Deus por desempenho moral. Ao mesmo tempo, a graça não destrói a liberdade: capacita a pessoa a responder, cooperar e crescer na caridade.",
      "A cooperação não significa que Deus e o ser humano contribuam como forças equivalentes. A iniciativa é divina; a resposta humana é possível porque a graça já está agindo. Essa compreensão evita tanto o orgulho de quem se considera autor da própria salvação quanto a passividade de quem julga que nada precisa fazer."
    ], note: TopicPopupNote(title: 'Graça preveniente', body: "É a graça que toma a iniciativa e precede a resposta humana. Deus chama, desperta e sustenta a liberdade para que a pessoa possa acolher a salvação.", reference: 'Jo 6,44; Fl 2,12–13; CIC 1996–2001'))
  ]),
  'igreja': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Igreja universal e Igrejas particulares', paragraphs: [
      "A Igreja universal não é uma organização abstrata distante das comunidades locais. Ela está presente nas Igrejas particulares reunidas em torno de seus bispos e em comunhão com o sucessor de Pedro. Cada diocese vive a mesma fé e os mesmos sacramentos, mas possui história, necessidades pastorais e expressões culturais próprias.",
      "A diversidade legítima não rompe a unidade. Ritos, línguas, espiritualidades e disciplinas podem variar, desde que permaneçam na comunhão da fé apostólica. A catolicidade significa universalidade e plenitude, não uniformidade cultural."
    ], note: TopicPopupNote(title: 'Igreja particular', body: "É a porção do povo de Deus confiada a um bispo, reunida no Espírito Santo pelo Evangelho e pela Eucaristia. Nela está presente e opera a Igreja de Cristo.", reference: 'Christus Dominus 11; CIC 832–835'))
  ]),
  'misericordia': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Misericórdia e justiça não são inimigas', paragraphs: [
      "A misericórdia não apaga a verdade sobre o mal cometido. Ela olha para a pessoa ferida pelo pecado e oferece um caminho de conversão, sem negar a necessidade de justiça e reparação. O perdão cristão não deve ser usado para silenciar vítimas nem para proteger abusadores.",
      "Na prática pastoral, misericórdia significa acompanhar com paciência, orientar com clareza e proteger a dignidade de todos. A Igreja é chamada a anunciar a possibilidade de recomeço e, ao mesmo tempo, assumir responsabilidade diante de danos reais."
    ], note: TopicPopupNote(title: 'Misericórdia e reparação', body: "O perdão recebido deve conduzir à conversão e, quando possível, à reparação do dano. A misericórdia cristã não elimina a justiça, mas impede que a culpa seja tratada sem esperança.", reference: 'Lc 19,1–10; Mt 5,23–24; CIC 1459–1460'))
  ]),
  'oracao': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A oração na vida cotidiana', paragraphs: [
      "A oração cristã não está limitada a momentos formais. A pessoa pode dirigir-se a Deus no trabalho, no descanso, na família e nas dificuldades, sem abandonar a oração litúrgica e as práticas tradicionais. A constância ajuda a ordenar o coração e a reconhecer a presença de Deus na vida real.",
      "A oração também precisa de silêncio e escuta. Nem toda oração consiste em falar; a meditação da Escritura, a adoração e a contemplação permitem acolher a Palavra e discernir a própria vida à luz do Evangelho."
    ], note: TopicPopupNote(title: 'Oração contínua', body: "A tradição cristã chama a permanecer em oração ao longo da vida, unindo os atos cotidianos a Deus. Isso não significa repetir palavras sem parar, mas viver numa atitude constante de fé e caridade.", reference: '1Ts 5,17; CIC 2697–2699; 2742–2745'))
  ]),
  'pecado': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Responsabilidade, hábito e liberdade ferida', paragraphs: [
      "A avaliação moral de uma ação considera o objeto escolhido, a intenção e as circunstâncias. Hábitos, medo, ignorância e pressões podem afetar a responsabilidade subjetiva, mas não tornam automaticamente bom aquilo que é objetivamente mau. É necessário distinguir a avaliação do ato do julgamento definitivo sobre a pessoa.",
      "O pecado pode criar hábitos que diminuem a liberdade e tornam a conversão mais difícil. A graça, os sacramentos, a formação da consciência e o apoio comunitário ajudam a recuperar a capacidade de escolher o bem. A responsabilidade cristã inclui buscar ajuda quando uma situação ultrapassa as forças individuais."
    ], note: TopicPopupNote(title: 'Imputabilidade', body: "É a possibilidade de atribuir moralmente um ato à pessoa. Conhecimento, liberdade, intenção e circunstâncias influenciam a responsabilidade, por isso não se deve julgar levianamente a consciência alheia.", reference: 'CIC 1735; 1749–1756; 1857–1860'))
  ]),
  'ressurreicao': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A Ressurreição e a transformação da criação', paragraphs: [
      "A Ressurreição de Cristo é acontecimento real e fundamento da esperança cristã. O Crucificado vive; não se trata apenas de sua mensagem permanecer na memória dos discípulos. O corpo ressuscitado é o mesmo corpo de Jesus, mas transformado e já não submetido à corrupção.",
      "A esperança da ressurreição dos mortos afirma a salvação da pessoa inteira. O cristianismo não ensina que o corpo é descartável ou que a criação material seja má. Deus chama a humanidade à vida plena e promete renovar a criação em Cristo."
    ], note: TopicPopupNote(title: 'Ressurreição da carne', body: "A expressão afirma que a pessoa humana, e não apenas uma alma separada, será chamada à vida por Deus. O corpo será transformado e participará da glória de Cristo.", reference: '1Cor 15,12–58; Fl 3,20–21; CIC 988–1004'))
  ]),
  'salvacao': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Salvação, conversão e missão', paragraphs: [
      "A salvação é dom gratuito que reconcilia o ser humano com Deus e o introduz na vida de Cristo. Ela não é simples melhoria moral, embora transforme as escolhas e as relações. A graça chama à conversão, sustenta a fé e produz frutos de caridade.",
      "A pessoa salva não se fecha numa segurança privada. A comunhão com Cristo envia à missão, ao anúncio do Evangelho e ao serviço do próximo. A Igreja proclama a salvação e oferece os sacramentos, reconhecendo que a iniciativa e a realização final pertencem a Deus."
    ], note: TopicPopupNote(title: 'Justificação e santificação', body: "A justificação inaugura a vida da graça por meio do perdão e da renovação interior. A santificação é o crescimento nessa vida e a configuração progressiva a Cristo.", reference: 'Rm 5,1–5; Ef 2,4–10; CIC 1987–1995'))
  ]),
  'santissima-trindade': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A Trindade na oração e na liturgia', paragraphs: [
      "A fé trinitária não é apenas uma fórmula para ser repetida. A oração cristã dirige-se ao Pai, por meio do Filho, no Espírito Santo. O sinal da cruz, a doxologia e a celebração dos sacramentos educam a Igreja a viver diante do Deus que se revelou como comunhão de Pessoas.",
      "A distinção entre as Pessoas não divide Deus em três deuses. O Pai, o Filho e o Espírito Santo possuem a mesma natureza divina e são um único Deus. A linguagem teológica procura preservar simultaneamente a unidade divina e a realidade das relações pessoais."
    ], note: TopicPopupNote(title: 'Pericorese', body: "É a expressão teológica usada para indicar a mútua inerência e comunhão das Pessoas divinas. O Pai, o Filho e o Espírito Santo são distintos sem separação e unidos sem confusão.", reference: 'Jo 14–17; CIC 253–255'))
  ]),
  'espirito-santo': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Discernir os frutos do Espírito', paragraphs: [
      "A experiência do Espírito deve ser discernida pelos seus frutos. Caridade, alegria, paz, paciência, bondade, fidelidade e domínio de si indicam uma vida transformada pelo Evangelho. Emoções intensas podem acompanhar uma experiência religiosa, mas não são, por si só, prova de autenticidade espiritual.",
      "Os carismas são concedidos para o bem comum. Devem ser acolhidos com gratidão, examinados com prudência e vividos em comunhão com a Igreja. Nenhuma manifestação individual está acima da Escritura, da fé apostólica ou da caridade."
    ], note: TopicPopupNote(title: 'Carisma', body: "É um dom particular do Espírito Santo concedido para a edificação da Igreja e o serviço ao próximo. O carisma precisa ser discernido e exercido em comunhão.", reference: '1Cor 12–14; Gl 5,22–25; Lumen Gentium 12'))
  ]),
  'revelacao': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A interpretação católica da Escritura', paragraphs: [
      "A Bíblia deve ser lida considerando a intenção dos autores humanos, os gêneros literários, o contexto histórico e a unidade de toda a Escritura. Narrativa, poesia, profecia, carta e apocalipse utilizam linguagens diferentes. Interpretar um texto sem considerar sua forma pode produzir conclusões distorcidas.",
      "A leitura católica reconhece Cristo como centro da história da salvação e considera a relação entre Antigo e Novo Testamento. Isso não autoriza ignorar o sentido literal nem impor alegorias arbitrárias. A interpretação espiritual deve apoiar-se no sentido literal e respeitar a fé da Igreja."
    ], note: TopicPopupNote(title: 'Sentido literal e sentidos espirituais', body: "O sentido literal procura compreender o que o texto afirma segundo a intenção do autor e seu gênero. Os sentidos espirituais — alegórico, moral e anagógico — aprofundam a unidade da Escritura a partir desse fundamento.", reference: 'CIC 109–119; Dei Verbum 12'))
  ]),
  'justificacao': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Fé viva e obras de caridade', paragraphs: [
      "A fé acolhe a graça de Deus e abre a pessoa à vida nova. As boas obras não compram a primeira justificação, mas são frutos da graça e expressão de uma fé viva. A tradição católica lê Paulo e Tiago em conjunto, distinguindo a confiança em Cristo da pretensão de merecer a salvação por desempenho próprio.",
      "A santificação é um caminho de crescimento. O fiel coopera com a graça por meio da oração, dos sacramentos, das virtudes e da caridade. Essa cooperação não elimina a primazia de Deus; mostra que a graça transforma a liberdade e a torna capaz de amar."
    ], note: TopicPopupNote(title: 'Fé que atua pela caridade', body: "A fé cristã não é mera concordância intelectual. Ela se manifesta numa vida transformada pela graça, cuja expressão concreta é a caridade.", reference: 'Gl 5,6; Tg 2,14–26; CIC 1814–1816; 1987–2005'))
  ]),
  'liturgia': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A liturgia e a vida cotidiana', paragraphs: [
      "A liturgia é fonte e ápice da vida da Igreja, mas não esgota toda a sua atividade. Dela nascem a oração pessoal, a catequese, a missão e a caridade; para ela converge a vida oferecida pelos fiéis. A celebração não pode ser separada da conversão e do serviço.",
      "A participação ativa não significa que todos precisem executar uma função visível. A assembleia participa quando escuta, responde, canta, silencia, oferece a própria vida e se une à ação de Cristo. Cada ministério possui lugar e responsabilidade próprios."
    ], note: TopicPopupNote(title: 'Participação plena, consciente e ativa', body: "A participação litúrgica envolve o corpo, a inteligência, a vontade e a vida espiritual. Ela não se mede pela quantidade de funções realizadas, mas pela união interior e exterior à ação de Cristo e da Igreja.", reference: 'Sacrosanctum Concilium 14, 48; CIC 1140–1144'))
  ]),
  'mandamentos': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Os mandamentos e a vida das virtudes', paragraphs: [
      "Os mandamentos protegem bens fundamentais, mas a vida moral não se limita a evitar transgressões. As virtudes formam a pessoa para escolher o bem de modo estável. Prudência, justiça, fortaleza e temperança ajudam a aplicar os princípios morais em situações concretas e a ordenar os desejos.",
      "A graça aperfeiçoa a liberdade e torna possível viver os mandamentos por amor. O cristão não obedece apenas por medo de punição; aprende a reconhecer a bondade do caminho indicado por Deus e a desejá-lo."
    ], note: TopicPopupNote(title: 'Virtudes cardeais', body: "Prudência, justiça, fortaleza e temperança são chamadas cardeais porque sustentam a vida moral. Elas orientam a inteligência, a vontade e os desejos para o bem.", reference: 'Sb 8,7; CIC 1804–1809'))
  ]),
  'maria': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'A devoção mariana na vida da Igreja', paragraphs: [
      "A devoção a Maria assume formas legítimas diferentes segundo povos, épocas e tradições litúrgicas. Peregrinações, festas, hinos, imagens e orações expressam a veneração do povo cristão. Essas práticas precisam permanecer orientadas a Cristo e em harmonia com a liturgia, que possui lugar próprio na vida da Igreja.",
      "Uma devoção autêntica não se mede por promessas extraordinárias ou pela quantidade de práticas realizadas. Ela deve produzir fé, esperança, caridade, vida sacramental e disponibilidade para a missão. Maria é contemplada como discípula que conduz ao Filho."
    ], note: TopicPopupNote(title: 'Devoção e culto litúrgico', body: "A veneração mariana é legítima e possui grande valor espiritual, mas difere essencialmente da adoração. A liturgia e a devoção popular se relacionam sem se confundir.", reference: 'Lumen Gentium 66–67; Marialis Cultus 24–31'))
  ]),
  'purgatorio': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Purificação final e esperança da comunhão', paragraphs: [
      "A doutrina do purgatório não é uma segunda oportunidade de conversão depois da morte nem uma forma de comprar a salvação. Refere-se à purificação final daqueles que morrem na graça de Deus, mas ainda precisam ser plenamente purificados para entrar na alegria do céu.",
      "A linguagem popular sobre fogo e sofrimento deve ser lida com cuidado. A Igreja não oferece mapas, cálculos de duração ou descrições físicas detalhadas. O centro da doutrina é a santidade de Deus, a necessidade de purificação e a esperança na misericórdia."
    ], note: TopicPopupNote(title: 'Purificação final', body: "É a purificação daqueles que morrem na amizade de Deus, mas ainda não estão plenamente purificados. É distinta da condenação e está orientada à comunhão definitiva com Deus.", reference: 'CIC 1030–1032; 2Mc 12,38–46'))
  ]),
  'reino-de-deus': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'O Reino já presente e ainda esperado', paragraphs: [
      "Jesus anuncia que o Reino de Deus chegou, mas ensina os discípulos a rezar para que ele venha plenamente. Essa tensão entre presença e consumação explica por que o cristão encontra sinais do Reino e, ao mesmo tempo, continua esperando a plenitude. A Igreja não é idêntica ao Reino em sua realização final, mas é seu sinal e instrumento.",
      "A esperança do Reino não autoriza fuga do mundo. Os discípulos são enviados a trabalhar pela paz, pela justiça e pela dignidade humana, sabendo que a plenitude não será obra exclusiva de seus esforços. A missão une compromisso concreto e confiança em Deus."
    ], note: TopicPopupNote(title: 'Já e ainda não', body: "Expressão teológica que descreve a presença real do Reino inaugurado por Cristo e sua consumação futura. A Igreja vive entre os sinais presentes e a esperança da plenitude.", reference: 'Mc 1,14–15; Lc 17,20–21; Lumen Gentium 5'))
  ]),
  'sacramentos': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Os sacramentos e a comunidade celebrante', paragraphs: [
      "Os sacramentos são celebrados pela Igreja e não pertencem exclusivamente ao ministro, à família ou ao grupo que organiza a cerimônia. A liturgia expressa a fé comum e possui normas que protegem a integridade dos sinais recebidos de Cristo. A criatividade pastoral deve respeitar o que a Igreja determina para cada celebração.",
      "A participação sacramental exige disposição adequada, mas não perfeição moral. O fiel é convidado a preparar-se, compreender o significado do rito e permitir que a graça produza frutos. O acompanhamento pastoral ajuda a esclarecer dúvidas sem transformar a disciplina em instrumento de humilhação."
    ], note: TopicPopupNote(title: 'Celebração eclesial', body: "Os sacramentos são ações de Cristo e da Igreja. Sua celebração manifesta a fé comum, a comunhão e a missão, respeitando os livros litúrgicos e a disciplina sacramental.", reference: 'CIC 1117–1121; 1131–1134; Sacrosanctum Concilium 22'))
  ]),
  'santidade': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Santidade nas vocações e no cotidiano', paragraphs: [
      "A santidade pode amadurecer em diferentes vocações: matrimônio, ministério ordenado, vida consagrada, trabalho, vida comunitária e serviço público. Não existe um único modelo exterior que todos devam imitar. O que unifica os caminhos é a caridade e a configuração a Cristo.",
      "A santidade não significa ausência de fraqueza ou de conflitos. Ela envolve conversão, sacramentos, oração, responsabilidade e perseverança. A Igreja reconhece santos canonizados, mas a vocação universal à santidade é dirigida a todos os batizados."
    ], note: TopicPopupNote(title: 'Vocação universal à santidade', body: "Todos os fiéis, qualquer que seja seu estado de vida, são chamados à plenitude da vida cristã e à perfeição da caridade. Os caminhos concretos são diversos.", reference: 'Lumen Gentium 39–42; CIC 2012–2014'))
  ]),
  'vida-eterna': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Juízo, comunhão e esperança', paragraphs: [
      "A vida eterna não é apenas uma duração sem fim. É a participação na comunhão com Deus, em que a pessoa conhece e ama o Senhor de modo pleno. A esperança cristã inclui a ressurreição do corpo e a renovação da criação, não apenas a sobrevivência de uma alma isolada.",
      "A doutrina do juízo recorda a seriedade das escolhas e a responsabilidade diante de Deus. O cristão vive com esperança e vigilância, sem presumir conhecer antecipadamente o destino definitivo de outra pessoa. A Igreja confia os falecidos à misericórdia divina e reza por eles."
    ], note: TopicPopupNote(title: 'Visão beatífica', body: "É a contemplação de Deus face a face na comunhão definitiva dos santos. A vida eterna é participação na própria vida de Deus, realizada plenamente pela graça.", reference: '1Cor 13,12; 1Jo 3,2; CIC 1023–1029'))
  ]),
  'discernimento': TopicDeepening(subLessons: [
    TopicSubLesson(
      title: 'Prudência nas decisões cotidianas',
      paragraphs: [
        "A prudência é a virtude que dispõe a razão prática a discernir, em cada circunstância, o verdadeiro bem e a escolher os meios adequados para realizá-lo. Ela não significa medo de agir nem cálculo egoísta. É uma virtude que ajuda a aplicar os princípios morais às situações concretas, considerando pessoas, responsabilidades, limites e consequências.",
        "Uma decisão prudente não procura apenas o resultado mais conveniente. Pergunta o que é justo, verdadeiro e coerente com a dignidade humana. Por isso, o discernimento cristão não legitima uma ação moralmente má sob a justificativa de que a intenção seria boa: os meios escolhidos também precisam respeitar o bem."
      ],
      note: TopicPopupNote(
        title: 'Prudência',
        body: "A prudência orienta o juízo prático e a escolha dos meios corretos para fazer o bem. Ela ajuda a consciência a aplicar a verdade moral às situações concretas.",
        reference: 'CIC 1806; 1787-1789'
      ),
    ),
  ]),
  'tradicao-apostolica': TopicDeepening(subLessons: [
    TopicSubLesson(
      title: 'A Tradição viva e a leitura da Escritura',
      paragraphs: [
        "A Escritura deve ser lida no mesmo Espírito em que foi escrita. Isso requer atenção à unidade de toda a Bíblia, à Tradição viva da Igreja e à analogia da fé. A interpretação católica não separa um versículo do conjunto da Revelação nem transforma a leitura pessoal em autoridade absoluta sobre a fé comum.",
        "A Tradição viva não é imobilidade. A Igreja continua meditando a Palavra, celebrando os sacramentos e respondendo às questões de cada época. A continuidade é preservada quando o desenvolvimento permanece fiel ao testemunho apostólico e à comunhão eclesial."
      ],
      note: TopicPopupNote(
        title: 'Interpretação eclesial',
        body: "A leitura da Escritura considera a unidade da Bíblia, a Tradição viva e a analogia da fé, evitando interpretações isoladas e contrárias ao conjunto da doutrina.",
        reference: 'Dei Verbum 12; CIC 111-114'
      ),
    ),
  ]),


  'direito-canonico': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Procedimentos, defesa e aplicação das normas', paragraphs: [
      "O Direito Canônico prevê procedimentos para que decisões administrativas, processos judiciais e sanções sejam tratados com autoridade competente e respeito às garantias jurídicas. A pessoa envolvida deve conhecer, dentro dos limites legais, os fundamentos da decisão, ter oportunidade de apresentar sua defesa e utilizar os meios de recurso previstos. A autoridade não deve agir por mera preferência pessoal nem confundir correção pastoral com aplicação automática de pena.",
      "As sanções canônicas possuem finalidade medicinal e de proteção da comunhão, além de outras finalidades previstas no direito. Não se aplicam por simples boato ou antipatia. A determinação da responsabilidade exige verificar os elementos jurídicos, a imputabilidade, as circunstâncias e o procedimento adequado. Casos concretos, especialmente os que envolvem sacramentos, nulidade matrimonial, delitos ou direitos de pessoas, devem ser encaminhados a profissionais e autoridades eclesiásticas competentes."
    ], note: TopicPopupNote(title: 'Justiça eclesial', body: "A autoridade da Igreja está vinculada à lei e deve proteger a justiça, a defesa e o bem das pessoas. A disciplina não autoriza decisões arbitrárias.", reference: 'Código de Direito Canônico, cânones 221; 1400–1752')),
  ]),
  'estrutura-missa': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'Fidelidade ao rito e unidade da Igreja', paragraphs: [
      "A liturgia pertence à Igreja inteira e não ao celebrante individual. O sacerdote não pode alterar livremente os textos, acrescentar fórmulas ou substituir os sinais sacramentais por escolhas pessoais. Os livros litúrgicos aprovados oferecem a forma comum pela qual a Igreja celebra em comunhão. A adaptação legítima existe, mas depende das possibilidades e limites previstos pelo próprio rito e pela autoridade competente.",
      "A diversidade de línguas, cantos, culturas e expressões rituais pode enriquecer a celebração quando respeita sua natureza e a unidade da fé. A fidelidade não significa rigidez sem compreensão; significa receber a liturgia como dom, estudar seu sentido e celebrar sem transformá-la em espetáculo ou propriedade de um grupo."
    ], note: TopicPopupNote(title: 'A liturgia não é propriedade privada', body: "A regulamentação da liturgia compete à autoridade da Igreja. Nenhum ministro pode modificar por iniciativa própria aquilo que os livros litúrgicos determinam.", reference: 'Sacrosanctum Concilium 22; IGMR 24; CIC 838')),
  ]),
  'preceitos-igreja': TopicDeepening(subLessons: [
    TopicSubLesson(title: 'O mínimo jurídico e a plenitude da vida cristã', paragraphs: [
      "Cumprir os preceitos é importante, mas não significa que a pessoa tenha alcançado a plenitude da vida cristã. O mandamento de amar a Deus e ao próximo ultrapassa qualquer lista de mínimos. O fiel é chamado a participar da Missa com fé, reconciliar-se, cultivar a oração, conhecer a doutrina, viver a caridade, respeitar a dignidade humana e discernir a própria vocação.",
      "Também é incorreto usar os preceitos para julgar rapidamente a situação espiritual de outra pessoa. A doença, a pobreza, as responsabilidades familiares, a distância, a impossibilidade real e outras circunstâncias podem influenciar a aplicação de uma obrigação. A disciplina da Igreja deve ser conhecida com seriedade e aplicada com justiça e caridade, sem relativizar as normas nem transformar a prática religiosa em instrumento de superioridade."
    ], note: TopicPopupNote(title: 'Preceitos e conversão', body: "Os preceitos estabelecem uma base mínima para proteger a vida cristã. A vocação de todo batizado, porém, é crescer na santidade e na caridade.", reference: 'CIC 2041–2043; Mt 22,36–40; Lumen Gentium 40')),
  ]),

};

TopicDeepening? topicDeepeningFor(String topicId) {
  final original = topicDeepening[topicId];
  final supplement = supplementalTopicDeepening[topicId];
  final additional = additionalTopicDeepening[topicId];
  final subLessons = <TopicSubLesson>[
    ...?original?.subLessons,
    ...?supplement?.subLessons,
    ...?additional?.subLessons,
  ];
  if (subLessons.isEmpty) return null;
  return TopicDeepening(subLessons: subLessons);
}
