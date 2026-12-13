/// Conteúdo de aprofundamento das aulas.
///
/// A aula funciona como um capítulo de livro: texto principal, capítulos
/// internos, subaulas recolhíveis e notas que se abrem em modal.
class StudyDepthPopup {
  const StudyDepthPopup({
    required this.title,
    required this.body,
    required this.reference,
  });
  final String title;
  final String body;
  final String reference;
}

class StudyDepthSubLesson {
  const StudyDepthSubLesson({
    required this.title,
    required this.paragraphs,
    this.popups = const [],
  });
  final String title;
  final List<String> paragraphs;
  final List<StudyDepthPopup> popups;
}

class StudyDepthChapter {
  const StudyDepthChapter({
    required this.title,
    required this.paragraphs,
    required this.subLessons,
  });
  final String title;
  final List<String> paragraphs;
  final List<StudyDepthSubLesson> subLessons;
}

class StudyLessonDepth {
  const StudyLessonDepth({required this.chapters});
  final List<StudyDepthChapter> chapters;
}

const Map<String, StudyLessonDepth> studyLessonDepth = {
  'm-credo-l1': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A Revelação e a resposta da fé', paragraphs: [
      "A fé cristã começa na iniciativa de Deus. Antes de o ser humano procurar respostas religiosas, Deus se dá a conhecer, chama pessoas concretas e estabelece uma história de aliança. A Revelação não consiste apenas em transmitir informações sobre o céu: Deus comunica a si mesmo, revela seu desígnio de salvação e convida a humanidade a entrar em comunhão com Ele. Por isso, a resposta da fé envolve inteligência, vontade, confiança e uma vida inteira.",
      "A Escritura testemunha essa pedagogia ao longo da história: a criação manifesta a bondade do Criador; Abraão recebe uma promessa; Israel é libertado e constituído povo da aliança; os profetas anunciam a conversão do coração; e, na plenitude dos tempos, o Filho eterno assume nossa humanidade. Em Jesus Cristo, a Revelação chega à sua plenitude. A Igreja não acrescenta outra revelação pública, mas guarda, celebra e transmite o depósito recebido dos apóstolos.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Tradição apostólica e transmissão da fé', paragraphs: [
        "A transmissão da fé não é uma repetição mecânica de frases antigas. A Igreja conserva a mesma fé apostólica e a comunica em diferentes épocas, línguas e culturas, aprofundando sua compreensão sem mudar seu conteúdo essencial. Escritura e Tradição procedem da mesma fonte divina e formam um único depósito confiado à Igreja.",
      ], popups: [
        StudyDepthPopup(title: 'Depósito da fé', body: "É o conjunto da Revelação confiada aos apóstolos e transmitida à Igreja. O Magistério não é dono da Palavra: serve-a, escutando-a, guardando-a e explicando-a fielmente.", reference: '1Tm 6,20; 2Tm 1,13-14; Dei Verbum 10'),
      ]),
    ]),
    StudyDepthChapter(title: 'Os símbolos da fé e a linguagem do Credo', paragraphs: [
      "A palavra símbolo indicava originalmente um sinal de reconhecimento. O Símbolo da Fé reúne fórmulas pelas quais a comunidade reconhece e professa a fé recebida. O Credo não pretende esgotar o mistério de Deus; organiza as verdades fundamentais para que a Igreja possa confessá-las em unidade, ensiná-las aos catecúmenos e transmiti-las às novas gerações.",
      "O Símbolo dos Apóstolos e o Niceno-Constantinopolitano têm histórias e usos litúrgicos diferentes. O primeiro preserva uma forma antiga da profissão batismal romana; o segundo explicita, especialmente após as controvérsias dos primeiros séculos, a fé na divindade do Filho e do Espírito Santo. Não são credos concorrentes: ambos confessam o mesmo Deus trino e a mesma obra salvadora de Cristo.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Por que a Igreja usa fórmulas comuns?', paragraphs: [
        "A profissão comum protege a unidade da fé e permite que cristãos separados por séculos e culturas confessem a mesma verdade. A fórmula não substitui a experiência pessoal de fé; dá-lhe uma linguagem e impede que cada geração reconstrua o Evangelho segundo suas preferências.",
      ], popups: [
        StudyDepthPopup(title: 'Símbolo Niceno-Constantinopolitano', body: "É a profissão de fé ligada aos concílios de Niceia (325) e Constantinopla (381), recebida na liturgia e usada para confessar a fé trinitária e cristológica da Igreja.", reference: 'Concílio de Niceia I (325); Constantinopla I (381); CIC 185-197'),
      ]),
    ]),
  ]),
  'm-credo-l2': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Cristo, origem e centro da vida sacramental', paragraphs: [
      "Os sacramentos pertencem à economia da salvação: são ações de Cristo na Igreja, por sinais sensíveis, que comunicam a graça significada. Jesus cura, perdoa, reúne, alimenta e envia; depois da Páscoa, essas ações continuam sacramentalmente na comunidade apostólica. A Igreja não inventa ritos para preencher necessidades religiosas: reconhece que Cristo confiou a ela os sinais pelos quais sua obra salvadora alcança os fiéis.",
      "Cada sacramento tem matéria, forma, ministro e efeitos próprios, mas todos comunicam a graça de Cristo e edificam a Igreja. Água, óleo, imposição das mãos, pão, vinho e palavras não são elementos mágicos. São sinais assumidos pela ação do Espírito Santo e pela promessa de Cristo. A eficácia sacramental não depende da santidade pessoal do ministro, embora a disposição de quem recebe seja importante para a frutificação da graça.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Sinal visível e graça invisível', paragraphs: [
        "A linguagem sacramental respeita a condição humana: Deus nos alcança por sinais corporais e comunitários. A água lava e dá vida; o óleo fortalece e consagra; a mesa alimenta; a palavra declara e realiza a ação sacramental. O sinal não é uma ilustração vazia, mas instrumento escolhido por Cristo para comunicar a graça.",
      ], popups: [
        StudyDepthPopup(title: 'Ex opere operato', body: "Expressão teológica que indica que a eficácia do sacramento se fundamenta na ação de Cristo, e não no mérito pessoal do ministro. Isso não dispensa a fé e a disposição do destinatário para acolher os frutos da graça.", reference: 'CIC 1127-1128'),
      ]),
    ]),
    StudyDepthChapter(title: 'Iniciação, cura e serviço da comunhão', paragraphs: [
      "A tradição católica agrupa os sete sacramentos em três conjuntos. Batismo, Confirmação e Eucaristia introduzem e amadurecem a vida cristã. Penitência e Unção dos Enfermos estão ligados à cura espiritual e, quando convém à salvação, corporal. Ordem e Matrimônio configuram vocações específicas a serviço da comunhão e da missão. A classificação não cria sacramentos de importância desigual: mostra como a graça acompanha toda a existência.",
      "A iniciação cristã possui uma unidade profunda. O Batismo é nascimento para a vida nova; a Confirmação fortalece o vínculo e a missão pelo dom do Espírito; a Eucaristia alimenta a comunhão com Cristo e com seu Corpo, a Igreja. A ordem concreta de recepção pode variar segundo a tradição litúrgica e a disciplina pastoral, mas os três sacramentos permanecem organicamente relacionados.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'A vida sacramental ao longo da existência', paragraphs: [
        "A graça sacramental não fica confinada ao momento da celebração. O batizado é chamado a viver como filho de Deus; o confirmado, a testemunhar; o comungante, a construir comunhão; o penitente, a reconciliar-se; o enfermo, a unir seu sofrimento à Páscoa; os ordenados e os esposos, a servir segundo sua vocação.",
      ], popups: [
        StudyDepthPopup(title: 'Caráter sacramental', body: "Batismo, Confirmação e Ordem imprimem um caráter espiritual permanente. Por isso, não podem ser repetidos: configuram a pessoa de modo estável para a participação na missão de Cristo.", reference: 'CIC 1121; 1272; 1304; 1582'),
      ]),
    ]),
  ]),
  'm-credo-l3': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'O pecado e a iniciativa da misericórdia', paragraphs: [
      "A experiência do pecado não é apenas a quebra de uma regra externa. O pecado fere a relação com Deus, prejudica a comunhão com o próximo e desordena a própria pessoa. A tradição cristã distingue a gravidade objetiva do ato, o conhecimento de quem o pratica e o consentimento dado. Essa distinção evita dois erros: tratar todo pecado como equivalente ou julgar a consciência alheia com uma certeza que pertence somente a Deus.",
      "A misericórdia divina não banaliza o mal. Jesus acolhe pecadores, denuncia aquilo que destrói e chama à conversão. O perdão é gratuito, mas não significa permanecer na mesma situação: a graça restaura a liberdade e torna possível reparar danos, abandonar hábitos e reconstruir relações. Na Igreja, essa reconciliação assume uma forma sacramental e comunitária.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Contrição, confissão e reparação', paragraphs: [
        "A conversão interior inclui reconhecer o mal, arrepender-se, confessar com sinceridade, receber a absolvição e cumprir a penitência. A satisfação não compra o perdão; é resposta concreta à graça e procura reparar, na medida do possível, aquilo que foi ferido pelo pecado.",
      ], popups: [
        StudyDepthPopup(title: 'Contrição perfeita e imperfeita', body: "A contrição perfeita nasce do amor a Deus acima de tudo e inclui o propósito de confessar-se sacramentalmente quando possível. A contrição imperfeita, também chamada atrição, nasce do reconhecimento da feiura do pecado ou do temor das consequências e pode dispor ao sacramento.", reference: 'CIC 1451-1453'),
      ]),
    ]),
    StudyDepthChapter(title: 'A Unção e a presença da Igreja junto ao sofrimento', paragraphs: [
      "A doença grave altera a vida da pessoa e de sua família. O sacramento da Unção dos Enfermos mostra que a Igreja não abandona quem sofre e que a enfermidade pode ser vivida em união com Cristo, sem romantizar a dor. A celebração inclui oração comunitária e unção com óleo, pedindo força, paz, perdão e, se for para o bem da pessoa, recuperação da saúde.",
      "A Unção não é um rito exclusivo dos últimos instantes e não deve ser confundida com uma sentença de morte. Pode ser recebida quando o fiel começa a estar em perigo por doença grave ou idade avançada; pode ser reiterada quando há agravamento ou nova enfermidade grave. Quando possível, a Penitência e a Eucaristia acompanham esse cuidado pastoral.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Viático e cuidado pastoral', paragraphs: [
        "Quando a morte se aproxima, a Eucaristia recebida como Viático é alimento para a passagem desta vida à comunhão eterna. A comunidade acompanha o enfermo com oração, presença, ajuda concreta e respeito à sua dignidade, evitando transformar o sacramento numa formalidade de emergência.",
      ], popups: [
        StudyDepthPopup(title: 'Viático', body: "É a comunhão eucarística dada ao fiel em perigo de morte. A Igreja a considera alimento para a passagem e sinal da esperança na Ressurreição.", reference: 'CIC 1524-1525'),
      ]),
    ]),
  ]),
  'm-credo-l4': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'O sacramento da Ordem e a missão apostólica', paragraphs: [
      "O ministério ordenado nasce da missão confiada por Cristo aos apóstolos. Na Igreja, o sacramento da Ordem possui três graus: episcopado, presbiterado e diaconado. O bispo recebe a plenitude do sacramento e é sinal de unidade da Igreja particular; o presbítero coopera com o bispo no ministério pastoral e sacramental; o diácono é ordenado para o serviço da Palavra, da liturgia e da caridade.",
      "O sacerdócio ministerial difere essencialmente, e não apenas em grau, do sacerdócio comum dos batizados, mas ambos se ordenam um ao outro. O ministro não age como proprietário da comunidade: serve a Igreja em nome de Cristo Cabeça e Pastor. A autoridade eclesial deve, portanto, assumir a forma do serviço, da santidade e da responsabilidade pastoral.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Celibato, disciplina e natureza do sacramento', paragraphs: [
        "Na Igreja latina, o celibato sacerdotal é uma disciplina eclesiástica de grande significado espiritual, mas não constitui a essência do sacramento da Ordem. As Igrejas católicas orientais possuem presbíteros casados e celibatários segundo sua disciplina. O episcopado, na tradição católica, é reservado a homens celibatários. É importante distinguir doutrina sacramental, disciplina canônica e tradições litúrgicas.",
      ], popups: [
        StudyDepthPopup(title: 'Sucessão apostólica', body: "A sucessão dos bispos pela imposição das mãos expressa a continuidade do ministério recebido dos apóstolos. Não é mera genealogia administrativa: está ligada à transmissão da fé, à comunhão e à missão pastoral.", reference: 'CIC 861-862; 1555-1561'),
      ]),
    ]),
    StudyDepthChapter(title: 'O Matrimônio como aliança e vocação', paragraphs: [
      "O matrimônio cristão é aliança pela qual homem e mulher estabelecem entre si uma comunhão de toda a vida, ordenada ao bem dos cônjuges e à geração e educação dos filhos. Entre batizados, Cristo elevou essa aliança à dignidade de sacramento. A graça matrimonial fortalece a fidelidade, a unidade, a abertura à vida e a santificação cotidiana da família.",
      "A unidade e a indissolubilidade não são ideal romântico imposto de fora, mas propriedades que correspondem à aliança e ao amor fiel de Cristo pela Igreja. A vida conjugal exige diálogo, perdão, responsabilidade econômica, educação dos filhos, respeito mútuo e proteção da dignidade de cada pessoa. A Igreja acompanha os esposos com preparação, celebração litúrgica e pastoral familiar.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Igreja doméstica e educação da fé', paragraphs: [
        "A família é chamada Igreja doméstica porque nela se aprende a oração, o perdão, a escuta da Palavra e a solidariedade. Essa vocação não depende de uma família sem dificuldades: manifesta-se na perseverança, na busca de reconciliação e no cuidado com os mais frágeis.",
      ], popups: [
        StudyDepthPopup(title: 'Consentimento matrimonial', body: "É o ato humano pelo qual os noivos se entregam e se recebem mutuamente numa aliança irrevogável. Nenhuma autoridade pode substituir esse consentimento livre, que constitui o matrimônio.", reference: 'CIC 1625-1632'),
      ]),
    ]),
  ]),
  'm-mandamentos-l1': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A Lei nasce da libertação', paragraphs: [
      "O Decálogo começa com a memória da ação salvadora de Deus: o Senhor libertou Israel da escravidão antes de apresentar os mandamentos. Essa ordem é fundamental para compreender a moral bíblica. A obediência não compra a salvação; é resposta de um povo que recebeu a liberdade e aprende a viver segundo a aliança. O mandamento protege a relação com Deus e a dignidade da comunidade.",
      "A numeração e a divisão dos mandamentos apresentam pequenas diferenças entre tradições judaicas e cristãs, sem alterar o conteúdo essencial. Os três primeiros ordenam a relação com Deus; os demais protegem a vida, a família, a verdade, a justiça e os desejos do coração. A lei exterior educa a liberdade para o bem e prepara a compreensão mais profunda que Jesus oferece no Sermão da Montanha.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'A intenção moral e os atos interiores', paragraphs: [
        "Jesus mostra que a fidelidade não se reduz à aparência. A ira cultivada, o desprezo, a cobiça e a mentira interior podem preparar atos externos de violência e infidelidade. A moral cristã examina o objeto do ato, a intenção e as circunstâncias, sem esquecer que o coração também precisa ser convertido.",
      ], popups: [
        StudyDepthPopup(title: 'Decálogo', body: "É o conjunto dos Dez Mandamentos transmitidos em Ex 20 e Dt 5. A tradição católica lê os mandamentos como expressão da lei natural e da aliança, iluminada pelo ensinamento de Cristo.", reference: 'Ex 20,1-17; Dt 5,6-21; CIC 2052-2082'),
      ]),
    ]),
    StudyDepthChapter(title: 'Os mandamentos e a dignidade da pessoa', paragraphs: [
      "Os mandamentos sobre o próximo não podem ser lidos isoladamente da dignidade humana. O quinto mandamento protege a vida; o sexto e o nono ordenam a sexualidade e o desejo; o sétimo e o décimo tratam da justiça e do uso dos bens; o oitavo exige respeito à verdade. Cada mandamento protege relações concretas e impede que o outro seja reduzido a instrumento.",
      "A moral católica não pretende controlar cada decisão privada por medo. Ela procura formar uma consciência capaz de reconhecer o bem, avaliar os meios e assumir responsabilidade. A liberdade cresce quando se orienta à verdade e à caridade. Por isso, o estudo dos mandamentos precisa ser acompanhado de oração, virtudes e exame concreto das escolhas cotidianas.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Mandamentos, virtudes e bem comum', paragraphs: [
        "A virtude torna estável a disposição para o bem. A prudência ajuda a discernir meios concretos; a justiça reconhece o que é devido; a fortaleza sustenta a fidelidade; a temperança ordena os desejos. A vida moral amadurece quando a lei é interiorizada pela graça e se transforma em hábito de caridade.",
      ], popups: [
        StudyDepthPopup(title: 'Lei natural', body: "É a participação da criatura racional na sabedoria e bondade do Criador. Seus princípios fundamentais podem ser reconhecidos pela razão e encontram expressão nos mandamentos.", reference: 'CIC 1954-1960'),
      ]),
    ]),
  ]),
  'm-mandamentos-l2': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'O amor a Deus e ao próximo', paragraphs: [
      "Quando Jesus reúne os mandamentos no amor a Deus e ao próximo, não elimina os conteúdos concretos da lei. Ele revela sua origem e finalidade. Amar a Deus com todo o ser significa reconhecê-lo como Senhor e fonte da vida; amar o próximo como a si mesmo implica procurar seu verdadeiro bem, respeitar sua dignidade e agir com justiça.",
      "Na Última Ceia, Jesus oferece uma medida nova: amar como Ele amou. Esse amor não é apenas sentimento espontâneo. É entrega, serviço, verdade e fidelidade, inclusive quando exige renúncia. O lava-pés interpreta a autoridade como serviço; a cruz manifesta o amor que permanece até o fim; a Ressurreição confirma que a caridade não é derrotada pela morte.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Caridade não é sentimentalismo', paragraphs: [
        "A caridade cristã não significa aprovar toda escolha nem evitar conflitos a qualquer custo. Ela busca o bem integral da pessoa, combina verdade e misericórdia e rejeita tanto a dureza que humilha quanto a condescendência que abandona o outro ao mal. Corrigir com caridade exige humildade, prudência e disposição para também ser corrigido.",
      ], popups: [
        StudyDepthPopup(title: 'Ágape', body: "Termo grego usado no Novo Testamento para expressar o amor que se doa. Em Cristo, a caridade recebe forma concreta: serviço, perdão e entrega pelo bem do outro.", reference: 'Jo 13,34-35; 1Cor 13; CIC 1822-1829'),
      ]),
    ]),
    StudyDepthChapter(title: 'As obras de misericórdia e a justiça', paragraphs: [
      "O amor ao próximo se torna visível no cuidado corporal e espiritual. As obras de misericórdia recordam que a fé precisa alcançar fome, sede, doença, prisão, ignorância, sofrimento e solidão. Elas não substituem a justiça social: ajudam a responder às necessidades imediatas e convocam a transformar condições que produzem exclusão e miséria.",
      "A tradição cristã também ensina que a caridade deve orientar a vida econômica, a política e as relações de trabalho. O bem comum não é a soma de interesses privados; exige condições para que pessoas e comunidades se desenvolvam. Assim, o mandamento do amor tem consequências pessoais, familiares, eclesiais e sociais.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'A caridade na comunidade cristã', paragraphs: [
        "A comunidade apostólica partilhava bens para que ninguém passasse necessidade. Essa prática não foi uniforme em todos os tempos, mas permanece como critério evangélico: a Eucaristia reúne pessoas que não podem ignorar a fome e a dignidade dos irmãos. A caridade começa perto e se abre a todos.",
      ], popups: [
        StudyDepthPopup(title: 'Bem comum', body: "É o conjunto das condições sociais que permite a pessoas e grupos alcançar mais plena e facilmente a própria perfeição. Inclui respeito à pessoa, bem-estar social e paz.", reference: 'CIC 1905-1912'),
      ]),
    ]),
  ]),
  'm-mandamentos-l3': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A consciência como juízo da razão', paragraphs: [
      "A consciência moral não é uma voz infalível que transforma qualquer preferência em bem. É o juízo da razão pelo qual a pessoa reconhece a qualidade moral de um ato concreto. Ela aplica princípios gerais a situações particulares, considera fatos, responsabilidades e consequências e chama a agir. Por ser um juízo humano, pode errar e precisa ser formada.",
      "A dignidade da consciência exige que a pessoa não seja forçada a agir contra ela; porém, também exige uma busca sincera da verdade. Ignorância, medo, hábitos e paixões podem obscurecer o julgamento. Por isso, a consciência precisa da Palavra de Deus, do ensinamento da Igreja, da oração, do conselho prudente e do exame honesto das próprias motivações.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Consciência certa, duvidosa e errônea', paragraphs: [
        "Uma consciência certa julga com segurança moral razoável; uma consciência duvidosa percebe incerteza relevante; uma consciência errônea julga incorretamente. A pessoa tem o dever de formar a consciência e não agir de modo leviano quando reconhece dúvida séria. A responsabilidade subjetiva pode variar, mas a verdade moral não muda conforme a opinião individual.",
      ], popups: [
        StudyDepthPopup(title: 'Formação da consciência', body: "A formação acontece ao longo da vida, por meio da educação, da Palavra, da oração, do Magistério, dos dons do Espírito, do conselho de pessoas prudentes e da prática das virtudes.", reference: 'CIC 1783-1785'),
      ]),
    ]),
    StudyDepthChapter(title: 'O exame de consciência e o discernimento', paragraphs: [
      "O exame de consciência não deve ser uma lista mecânica nem uma ocasião de desespero. Ele coloca a vida diante de Deus, reconhece graças recebidas, identifica decisões e omissões, percebe padrões e prepara a conversão. É útil examinar pensamentos, palavras, ações, relações e deveres concretos, sempre distinguindo tentação, sentimento involuntário e consentimento deliberado.",
      "O discernimento cristão considera a Palavra, os mandamentos, as virtudes, os deveres de estado e as circunstâncias reais. Quando a situação é complexa, pode ser necessário buscar orientação espiritual ou profissional competente. A consciência não dispensa a prudência nem transforma a pessoa em juiz absoluto de si mesma; permanece aberta à verdade e à misericórdia.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Prudência e decisão concreta', paragraphs: [
        "A prudência é a virtude que dispõe a razão prática a discernir o verdadeiro bem em cada circunstância e a escolher os meios adequados. Ela não é timidez nem cálculo egoísta: ajuda a realizar o bem possível sem abandonar o princípio moral. A experiência, o conselho e a reflexão fortalecem essa virtude.",
      ], popups: [
        StudyDepthPopup(title: 'Escândalo', body: "É uma atitude ou comportamento que leva outra pessoa a praticar o mal. A responsabilidade cresce quando alguém induz deliberadamente o outro ao pecado, sobretudo quando exerce autoridade ou tem influência.", reference: 'CIC 2284-2287'),
      ]),
    ]),
  ]),
  'm-mandamentos-l4': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A realidade do pecado', paragraphs: [
      "O pecado é uma falta contra a razão, a verdade e a reta consciência; é uma ofensa ao amor de Deus e ao próximo. Pode ser cometido por pensamento, palavra, ação ou omissão. A tradição distingue pecado mortal e venial conforme a matéria, o pleno conhecimento e o consentimento deliberado. Essa distinção não autoriza a julgar a consciência de outra pessoa, mas permite compreender a seriedade objetiva dos atos.",
      "O pecado pessoal possui dimensões sociais: injustiças, estruturas de exploração e hábitos coletivos podem favorecer o mal e ferir comunidades inteiras. Isso não elimina a responsabilidade individual, mas impede reduzir a moral a uma relação isolada entre sujeito e regra. A conversão exige examinar tanto os atos pessoais quanto as condições que prejudicam o bem comum.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Pecado mortal e pecado venial', paragraphs: [
        "O pecado mortal destrói a caridade no coração da pessoa quando estão presentes simultaneamente matéria grave, pleno conhecimento e consentimento deliberado. O pecado venial fere a caridade sem rompê-la. A Igreja ensina essa distinção para chamar à conversão e à responsabilidade, não para estimular escrúpulo ou autodiagnóstico superficial.",
      ], popups: [
        StudyDepthPopup(title: 'Matéria grave', body: "É avaliada à luz da lei moral e do objeto do ato. O Catecismo oferece exemplos, mas a gravidade objetiva não basta sozinha para concluir sobre a culpabilidade subjetiva.", reference: 'CIC 1857-1860'),
      ]),
    ]),
    StudyDepthChapter(title: 'Arrependimento e vida nova', paragraphs: [
      "A conversão cristã não termina no sentimento de culpa. Ela reconhece o pecado, acolhe o perdão, procura reparar os danos e inicia um caminho concreto de mudança. A graça não substitui o esforço humano: cura e fortalece a liberdade para que a pessoa abandone ocasiões de pecado, reconstrua relações e pratique as virtudes.",
      "O sacramento da Reconciliação celebra essa passagem. O penitente manifesta a contrição, confessa os pecados, recebe a absolvição e cumpre a penitência. A absolvição é ação de Cristo por meio do ministério da Igreja; a penitência é sinal de conversão e colaboração com a graça, não pagamento pelo perdão.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Reparação e restituição', paragraphs: [
        "Quando o pecado causou prejuízo, a conversão inclui, na medida do possível, reparar o dano e restituir o que foi injustamente tomado. Pedir perdão sem corrigir uma injustiça evitável deixa incompleta a resposta moral. A reparação deve ser prudente, segura e respeitosa com todos os envolvidos.",
      ], popups: [
        StudyDepthPopup(title: 'Propósito de emenda', body: "É a decisão sincera de evitar o pecado e as ocasiões próximas que podem levar a ele. Não significa garantir que nunca haverá queda, mas assumir uma vontade real de mudança.", reference: 'CIC 1451-1454'),
      ]),
    ]),
  ]),
  'm-maria-l1': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Maria nos Evangelhos da infância', paragraphs: [
      "Os relatos de Mateus e Lucas apresentam Maria no interior da história de Israel e da esperança messiânica. A anunciação mostra uma jovem de Nazaré que recebe uma missão incompreensível por suas próprias forças e responde com liberdade. O consentimento de Maria não é causa autônoma da Encarnação: é resposta humana à iniciativa de Deus, realizada pela ação do Espírito Santo.",
      "Na visita a Isabel, Maria é reconhecida como bendita entre as mulheres e pronuncia o Magnificat, que une gratidão pessoal e esperança histórica. O cântico recorda a fidelidade de Deus às promessas, sua misericórdia para com os pequenos e sua oposição à soberba e à injustiça. A espiritualidade mariana nasce dessa centralidade de Deus e não de uma devoção separada de Cristo.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'O Magnificat como oração bíblica', paragraphs: [
        "O Magnificat retoma a linguagem dos salmos e do cântico de Ana. Maria interpreta sua própria experiência à luz das promessas feitas a Israel e louva a ação de Deus na história. A oração ensina a reconhecer a graça, a recordar a aliança e a esperar uma justiça que transforma a ordem humana.",
      ], popups: [
        StudyDepthPopup(title: 'Theotokos', body: "O título Mãe de Deus foi confirmado em Éfeso para proteger a unidade da pessoa de Cristo: aquele que Maria concebeu segundo a humanidade é o Filho eterno de Deus.", reference: 'Lc 1,43; Concílio de Éfeso (431); CIC 495'),
      ]),
    ]),
    StudyDepthChapter(title: 'Caná, a cruz e a comunidade apostólica', paragraphs: [
      "Em Caná, Maria percebe uma necessidade concreta e a apresenta a Jesus. Sua orientação aos serventes — fazer tudo o que Ele disser — conduz ao sinal e à fé dos discípulos. O episódio não apresenta Maria como fonte independente da graça; mostra sua função de apontar para Cristo e favorecer a obediência à sua palavra.",
      "No Calvário, Maria permanece junto à cruz e é confiada ao discípulo amado. A tradição católica vê nesse gesto uma dimensão eclesial: a maternidade de Maria se relaciona com os discípulos de Cristo. Em Atos, ela aparece em oração com a comunidade que aguarda o Espírito. A Escritura, portanto, apresenta Maria ligada à Encarnação, à missão de Jesus e ao nascimento missionário da Igreja.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Maria e a Igreja', paragraphs: [
        "Maria é membro eminente da Igreja e, ao mesmo tempo, figura de sua vocação. Nela, a Igreja contempla a escuta da Palavra, a fé perseverante, a união com Cristo e a esperança da glória. A relação entre Maria e os cristãos deve sempre conduzir à maior adesão ao Filho.",
      ], popups: [
        StudyDepthPopup(title: 'Discípulo amado', body: "Em Jo 19,25-27, Jesus confia sua mãe ao discípulo e o discípulo a Maria. A leitura eclesial reconhece nesse gesto uma maternidade espiritual, sem reduzir o sentido histórico da cena.", reference: 'Jo 19,25-27; Lumen Gentium 58-62'),
      ]),
    ]),
  ]),
  'm-maria-l2': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Os dogmas e sua finalidade cristológica', paragraphs: [
      "Os dogmas marianos não são privilégios isolados nem afirmações que desviam a atenção de Cristo. Eles protegem verdades sobre a Encarnação, a graça, a Igreja e a esperança humana. A maternidade divina confirma que Jesus é uma só Pessoa, divina, que assumiu verdadeira natureza humana. A virgindade perpétua confessa a singularidade da entrega de Maria e a origem divina da missão de seu Filho.",
      "A Imaculada Conceição ensina que Maria foi preservada do pecado original desde o primeiro instante de sua existência, por graça singular de Deus e em vista dos méritos de Cristo. A Assunção afirma que, terminado o curso de sua vida terrestre, Maria foi elevada em corpo e alma à glória celeste. Em todos esses dogmas, a redenção de Cristo permanece a fonte; Maria é a primeira redimida de modo singular.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Desenvolvimento e definição dogmática', paragraphs: [
        "A Igreja não define um dogma por novidade arbitrária. A definição surge após longa recepção litúrgica, reflexão teológica e discernimento do Magistério. A formulação dogmática procura proteger a fé e esclarecer seu sentido, especialmente quando uma questão doutrinal exige precisão para evitar interpretações incompatíveis com o Evangelho.",
      ], popups: [
        StudyDepthPopup(title: 'Imaculada Conceição', body: "Dogma definido por Pio IX em 1854: Maria, desde o primeiro instante de sua concepção, foi preservada imune de toda mancha do pecado original por singular graça e privilégio de Deus, em vista dos méritos de Jesus Cristo.", reference: 'Ineffabilis Deus (1854); CIC 490-493'),
      ]),
    ]),
    StudyDepthChapter(title: 'A veneração mariana e a adoração cristã', paragraphs: [
      "A Igreja presta a Maria uma veneração singular, distinta essencialmente da adoração devida somente a Deus. A honra dada aos santos reconhece a graça de Deus que atuou neles; não compete com a mediação única de Cristo. A devoção mariana autêntica é cristológica, bíblica e eclesial: conduz à oração, à conversão e ao seguimento do Senhor.",
      "As expressões populares de piedade podem variar por cultura e época. A Igreja as acompanha para que sejam purificadas de superstição, exageros ou confusões doutrinais. A devoção não substitui os sacramentos nem a escuta da Palavra. Seu fruto deve ser uma fé mais firme em Cristo, uma caridade mais concreta e uma pertença mais profunda à comunhão dos santos.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Hiperdulia e latria', paragraphs: [
        "A teologia distingue latria, adoração devida somente a Deus, e dulia, veneração dos santos; a honra singular a Maria é chamada hiperdulia. A distinção não é um jogo de termos: protege a transcendência de Deus e reconhece a participação das criaturas na graça.",
      ], popups: [
        StudyDepthPopup(title: 'Assunção', body: "Dogma definido por Pio XII em 1950: Maria, terminado o curso de sua vida terrestre, foi elevada em corpo e alma à glória celeste. A definição não exige decidir se morreu antes ou se foi preservada da morte.", reference: 'Munificentissimus Deus (1950); CIC 966'),
      ]),
    ]),
  ]),
  'm-maria-l3': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A oração do Rosário e sua estrutura', paragraphs: [
      "O Rosário combina oração vocal e contemplação. A repetição da Ave-Maria cria um ritmo de oração que permite meditar os mistérios da vida de Cristo com Maria. A oração não deve se transformar em contagem automática: cada dezena é uma oportunidade para contemplar uma passagem do Evangelho e deixar que ela ilumine a vida.",
      "Os mistérios gozosos, luminosos, dolorosos e gloriosos percorrem momentos da Encarnação, da vida pública, da Paixão e da Ressurreição. A distribuição tradicional ao longo da semana ajuda a Igreja a rezar o conjunto do mistério de Cristo. A contemplação conduz ao Pai, por Cristo, no Espírito Santo.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'A repetição como pedagogia da oração', paragraphs: [
        "A repetição cristã não é fórmula mágica nem tentativa de convencer Deus pelo número de palavras. Ela educa a atenção, pacifica a imaginação e cria espaço para a meditação. O conteúdo permanece evangélico: cada oração vocal acompanha a contemplação de Cristo.",
      ], popups: [
        StudyDepthPopup(title: 'Mistérios luminosos', body: "Foram propostos por São João Paulo II para contemplar momentos centrais da vida pública de Jesus: Batismo no Jordão, Caná, anúncio do Reino, Transfiguração e instituição da Eucaristia.", reference: 'Rosarium Virginis Mariae, 19-21'),
      ]),
    ]),
    StudyDepthChapter(title: 'Devoções e discernimento eclesial', paragraphs: [
      "A piedade popular é uma riqueza da Igreja quando permanece unida à liturgia e à fé apostólica. Procissões, novenas, consagrações e festas podem expressar a fé de um povo e transmitir a memória cristã entre gerações. Elas precisam de formação para evitar promessas supersticiosas ou práticas que atribuam poder automático a objetos e fórmulas.",
      "O discernimento eclesial pergunta se a devoção conduz a Cristo, respeita os sacramentos, favorece a caridade e está em harmonia com a Escritura e o Magistério. A variedade de títulos marianos não significa várias Marias: são expressões culturais e espirituais que contemplam a única Mãe de Jesus em diferentes contextos.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Devoção privada e liturgia', paragraphs: [
        "A liturgia é ação pública de Cristo e da Igreja; as devoções a acompanham e prolongam a oração dos fiéis, mas não a substituem. A vida espiritual católica cresce quando a piedade popular leva à Missa, à Palavra, à Reconciliação e às obras de misericórdia.",
      ], popups: [
        StudyDepthPopup(title: 'Piedade popular', body: "É o conjunto de expressões de oração e religiosidade do povo cristão, que a Igreja acolhe, orienta e purifica para que permaneça centrado em Cristo e em comunhão com a liturgia.", reference: 'Diretório sobre Piedade Popular e Liturgia (2001), 9-13'),
      ]),
    ]),
  ]),
  'm-maria-l4': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A origem histórica da devoção de Aparecida', paragraphs: [
      "A devoção a Nossa Senhora Aparecida está ligada à imagem encontrada por pescadores no rio Paraíba do Sul, em 1717, segundo a memória histórica preservada pelo santuário. A narrativa tradicional relata a pesca da imagem em duas partes e uma pesca abundante depois do encontro. A devoção cresceu em torno da imagem e da experiência religiosa das comunidades da região.",
      "A história da devoção inclui a construção de capelas, o fluxo crescente de peregrinos, a organização do santuário e o reconhecimento eclesial. O estudo precisa distinguir o núcleo da tradição, os documentos disponíveis e as interpretações devocionais posteriores. Essa distinção não diminui a fé popular: permite que a memória seja transmitida com honestidade histórica.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'A imagem, a cor e o povo brasileiro', paragraphs: [
        "A imagem de Nossa Senhora da Conceição Aparecida é venerada como sinal da maternidade de Maria e da proximidade de Deus com os humildes. Sua cor escurecida por circunstâncias históricas foi recebida pelo povo como parte de sua identidade devocional. A imagem não é objeto de adoração: remete à pessoa representada e, em última instância, a Cristo.",
      ], popups: [
        StudyDepthPopup(title: 'Padroeira do Brasil', body: "Nossa Senhora Aparecida foi proclamada padroeira principal do Brasil por Pio XI em 1930. A festa litúrgica é celebrada em 12 de outubro.", reference: 'Decreto de Pio XI (1930); calendário litúrgico brasileiro'),
      ]),
    ]),
    StudyDepthChapter(title: 'Santuário, peregrinação e missão', paragraphs: [
      "O santuário é lugar de peregrinação, celebração sacramental, caridade e anúncio. A peregrinação expressa uma caminhada de fé: o fiel leva suas necessidades, agradece, pede perdão e retorna à vida cotidiana com responsabilidade renovada. O encontro com Maria não termina na emoção do santuário; deve fortalecer a pertença à Igreja e a prática do Evangelho.",
      "A devoção nacional reúne pessoas de diferentes regiões e condições sociais. Ela pode ser um sinal de unidade, mas precisa acolher a diversidade e evitar transformar símbolos religiosos em instrumentos de disputa. A missão do santuário inclui acolhida, formação, celebração litúrgica e atenção aos pobres e vulneráveis.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Peregrinar como caminho de conversão', paragraphs: [
        "A peregrinação cristã recorda que a vida inteira é caminho para Deus. O esforço físico, a oração comunitária e a celebração sacramental ajudam a expressar arrependimento e esperança, mas não substituem a conversão moral, a reconciliação e o compromisso com o próximo.",
      ], popups: [
        StudyDepthPopup(title: 'Basílica de Aparecida', body: "O atual Santuário Nacional tornou-se centro de peregrinação e celebração mariana. São João Paulo II consagrou a Basílica em 1980; em 2017, a Igreja recordou os trezentos anos do encontro da imagem.", reference: 'História institucional do Santuário Nacional de Aparecida'),
      ]),
    ]),
  ]),
  'm-sacramentos-batismo': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A instituição e o sinal sacramental', paragraphs: [
      "O mandato missionário de Mt 28,19 une fazer discípulos, batizar e ensinar. O Batismo é, portanto, inseparável da fé e da vida eclesial. A água é sinal de purificação e nascimento; a fórmula trinitária manifesta a comunhão com o Pai, o Filho e o Espírito Santo. Na celebração, a pessoa é incorporada à morte e à Ressurreição de Cristo e começa uma existência nova.",
      "A Igreja reconhece como válido o Batismo conferido com água verdadeira e a fórmula trinitária, por um ministro que tenha a intenção de fazer o que a Igreja faz. A forma concreta pode variar entre imersão e infusão. A validade do sacramento não depende de solenidade exterior, mas da ação de Cristo e dos elementos essenciais confiados à Igreja.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Batismo de crianças e de adultos', paragraphs: [
        "O Batismo de crianças manifesta a gratuidade da graça e a responsabilidade da família e da comunidade na educação cristã. O adulto, por sua vez, passa por catecumenato, escuta da Palavra, conversão e profissão de fé. Em ambos os casos, o sacramento é dom e começo de uma vida que precisa amadurecer.",
      ], popups: [
        StudyDepthPopup(title: 'Caráter batismal', body: "É a marca espiritual indelével que configura o batizado a Cristo e o incorpora à Igreja. Por isso, o Batismo não se repete, mesmo quando a vida cristã precisa ser renovada pela conversão.", reference: 'CIC 1272-1274'),
      ]),
    ]),
    StudyDepthChapter(title: 'Efeitos: perdão, filiação e incorporação', paragraphs: [
      "O Batismo perdoa o pecado original e os pecados pessoais, quando recebido por quem os cometeu. Não elimina automaticamente todas as consequências históricas do pecado, como a fragilidade, a concupiscência e a possibilidade de sofrer. Ele comunica a graça santificante, as virtudes teologais e os dons do Espírito, fazendo do batizado filho adotivo de Deus e membro do Corpo de Cristo.",
      "A incorporação à Igreja não é apenas inscrição administrativa. O batizado passa a participar da missão sacerdotal, profética e régia de Cristo segundo sua vocação. Essa pertença exige comunhão, vida sacramental, testemunho e serviço. A iniciação cristã se completa organicamente com a Confirmação e a Eucaristia.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'As promessas batismais', paragraphs: [
        "Renunciar ao pecado e professar a fé é assumir publicamente a direção da vida recebida. Na Vigília Pascal, a Igreja renova as promessas batismais como memória da Páscoa e compromisso de viver como povo de Deus. A renovação não repete o sacramento: atualiza a consciência do dom recebido.",
      ], popups: [
        StudyDepthPopup(title: 'Batismo de desejo', body: "A Igreja confia à misericórdia de Deus aqueles que, sem receber o sacramento, desejavam explicitamente o Batismo e morreram antes de recebê-lo, assim como aqueles que, sem culpa, não conheceram o Evangelho, mas buscaram sinceramente a verdade e o bem.", reference: 'CIC 1257-1261'),
      ]),
    ]),
  ]),
  'm-sacramentos-confirmacao': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A raiz apostólica da Confirmação', paragraphs: [
      "Atos dos Apóstolos relata a imposição das mãos sobre batizados para que recebessem o Espírito Santo. A tradição da Igreja reconhece nesses gestos uma raiz apostólica do sacramento da Confirmação. O dom do Espírito não significa que o Batismo tenha sido insuficiente; significa o fortalecimento e a maturação da graça batismal para a missão.",
      "Na tradição latina, o bispo é o ministro ordinário da Confirmação, embora o direito canônico reconheça situações em que presbíteros podem conferi-la. O rito inclui a renovação das promessas batismais, a imposição das mãos e a unção com o santo crisma. As Igrejas orientais celebram a crismação em estreita ligação com o Batismo, segundo sua tradição litúrgica.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'O crisma e a imposição das mãos', paragraphs: [
        "O óleo perfumado exprime consagração, fortalecimento e pertença. A imposição das mãos manifesta a invocação do dom do Espírito. O sinal não é mágico: a Igreja suplica a graça de Deus e o confirmado é chamado a corresponder com fé, vida sacramental e missão.",
      ], popups: [
        StudyDepthPopup(title: 'Santo Crisma', body: "É óleo misturado com perfume, consagrado pelo bispo, usado na Confirmação, no Batismo, na Ordenação e na dedicação de igrejas e altares, conforme os ritos da Igreja.", reference: 'CIC 1241; 1289; 1294'),
      ]),
    ]),
    StudyDepthChapter(title: 'Os dons e a missão do confirmado', paragraphs: [
      "A Confirmação fortalece a união com Cristo, aprofunda a filiação divina, aumenta os dons do Espírito e vincula mais estreitamente à Igreja. O confirmado recebe força especial para testemunhar a fé e defender o Evangelho. Essa missão pode assumir formas diferentes: catequese, serviço aos pobres, vida familiar, atuação profissional, missão e participação na comunidade.",
      "O sacramento não é uma formatura da catequese nem uma recompensa por comportamento perfeito. É dom gratuito que chama à responsabilidade. A maturidade cristã não coincide automaticamente com a idade ou com o rito; desenvolve-se ao longo da vida, pela oração, pela Eucaristia, pela caridade e pelo discernimento.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Carismas e comunhão', paragraphs: [
        "Os dons do Espírito são dados para a edificação da Igreja. Carismas pessoais não são títulos de superioridade nem autorização para agir sem discernimento. Devem ser acolhidos em comunhão, avaliados à luz do Evangelho e colocados a serviço do bem comum.",
      ], popups: [
        StudyDepthPopup(title: 'Dons do Espírito Santo', body: "A tradição enumera sabedoria, entendimento, conselho, fortaleza, ciência, piedade e temor de Deus. Eles dispõem o cristão a seguir a inspiração do Espírito e a viver a fé com maior docilidade.", reference: 'Is 11,2-3; CIC 1830-1831'),
      ]),
    ]),
  ]),
  'm-sacramentos-eucaristia': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A instituição na Última Ceia', paragraphs: [
      "A Eucaristia nasce do gesto de Jesus na Última Ceia, quando toma pão e cálice, dá graças e os entrega aos discípulos como seu Corpo e Sangue. O mandamento de fazer isso em memória dele constitui a Igreja celebrante. A memória bíblica não é lembrança psicológica do passado: na liturgia, o acontecimento pascal se torna sacramentalmente presente para a comunidade.",
      "A instituição da Eucaristia está ligada à Páscoa de Israel, à aliança e à entrega de Jesus. Os relatos dos Evangelhos e de Paulo mostram que a Igreja primitiva compreendeu a fração do pão como centro da vida comunitária. A celebração eucarística reúne Palavra, oração, oferenda, consagração, comunhão e envio missionário.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Memorial e sacrifício', paragraphs: [
        "O sacrifício de Cristo aconteceu uma vez por todas na cruz. A Missa não o repete nem acrescenta outro sacrifício: torna presente sacramentalmente a única oferta de Cristo. A Igreja oferece o sacrifício de Cristo e une a ele sua própria vida, louvor, trabalho e sofrimento.",
      ], popups: [
        StudyDepthPopup(title: 'Anamnese', body: "É a memória litúrgica que proclama e torna presente a obra salvadora de Deus. Na oração eucarística, a Igreja recorda a Paixão, a Ressurreição e a Ascensão de Cristo, aguardando sua vinda gloriosa.", reference: 'Lc 22,19; 1Cor 11,24-26; CIC 1362-1367'),
      ]),
    ]),
    StudyDepthChapter(title: 'Presença real e transubstanciação', paragraphs: [
      "A Igreja confessa que Cristo está presente na Eucaristia de modo verdadeiro, real e substancial. Pela consagração, a substância do pão e do vinho torna-se o Corpo e o Sangue de Cristo, permanecendo as aparências sensíveis. A palavra transubstanciação procura expressar essa conversão radical, que ultrapassa a observação física e é acolhida pela fé.",
      "A presença eucarística não significa que Cristo esteja dividido em partes. Sob cada espécie e em cada parte separada, Cristo inteiro está presente. Essa fé fundamenta a adoração eucarística e exige reverência, cuidado com as espécies consagradas e preparação adequada para a comunhão.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Comunhão, unidade e caridade', paragraphs: [
        "Receber a Eucaristia une mais profundamente a Cristo e aumenta a comunhão com a Igreja. Por isso, a divisão deliberada, a indiferença aos pobres e a recusa da reconciliação contradizem o sacramento recebido. A comunhão exige discernimento e uma vida que procure corresponder ao dom.",
      ], popups: [
        StudyDepthPopup(title: 'Transubstanciação', body: "É a conversão de toda a substância do pão na substância do Corpo de Cristo e de toda a substância do vinho na substância do Sangue de Cristo. Permanecem as espécies ou aparências sensíveis.", reference: 'Concílio de Trento, sessão XIII; CIC 1376'),
      ]),
    ]),
  ]),
  'm-sacramentos-reconciliacao': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A instituição do sacramento do perdão', paragraphs: [
      "Na tarde da Ressurreição, Jesus sopra sobre os apóstolos e lhes confia o ministério de reconciliar os pecadores. A Igreja entende esse gesto como fundamento do sacramento da Penitência. O perdão é obra de Cristo, não de um poder humano independente; o sacerdote atua ministerialmente em nome de Cristo e da Igreja.",
      "A confissão individual e integral dos pecados graves é a forma ordinária de reconciliação. A tradição também conhece celebrações penitenciais comunitárias, mas a absolvição sacramental exige a confissão pessoal dos pecados graves, salvo situações excepcionais previstas pela disciplina da Igreja. O sacramento combina verdade, misericórdia e responsabilidade.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'As partes da celebração', paragraphs: [
        "A contrição é a dor pelo pecado; a confissão manifesta a verdade diante de Deus e da Igreja; o propósito de emenda expressa a vontade de mudança; a absolvição é a palavra eficaz do perdão; e a satisfação procura reparar o mal e curar as consequências. Essas partes não são etapas burocráticas: formam um único caminho de conversão.",
      ], popups: [
        StudyDepthPopup(title: 'Absolvição sacramental', body: "É a fórmula pela qual o sacerdote, em nome de Cristo, concede o perdão dos pecados ao penitente devidamente disposto. A eficácia vem da misericórdia de Cristo e do ministério confiado à Igreja.", reference: 'Jo 20,22-23; CIC 1449'),
      ]),
    ]),
    StudyDepthChapter(title: 'A penitência como caminho de vida', paragraphs: [
      "A confissão não deve ser reduzida a alívio psicológico nem a uma contabilidade de faltas. Ela é encontro sacramental com a misericórdia, no qual a pessoa reconhece o pecado, recebe perdão e é reintegrada na comunhão. A direção espiritual pode ajudar no crescimento, mas não se confunde com a absolvição sacramental.",
      "O perdão recebido deve produzir frutos: reconciliação possível com pessoas feridas, restituição, mudança de hábitos e maior vigilância diante das ocasiões de pecado. A penitência não compra a graça; educa o coração para cooperar com ela. A frequência da confissão ajuda a formar a consciência e a crescer na humildade.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Indulgências e purificação das consequências', paragraphs: [
        "O perdão remove a culpa, mas podem permanecer consequências temporais do pecado, como desordens e danos que precisam ser purificados. A penitência, a caridade, a oração e as indulgências se relacionam com essa purificação, sempre como participação na comunhão dos santos e na graça de Cristo.",
      ], popups: [
        StudyDepthPopup(title: 'Indulgência', body: "É a remissão, diante de Deus, da pena temporal devida pelos pecados cuja culpa já foi perdoada, concedida pela Igreja em condições determinadas e em virtude do tesouro da redenção de Cristo.", reference: 'CIC 1471-1479'),
      ]),
    ]),
  ]),
  'm-sacramentos-uncao': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Fundamento bíblico e destinatários', paragraphs: [
      "A Carta de Tiago orienta que o enfermo chame os presbíteros para orar e ungi-lo em nome do Senhor. A Unção dos Enfermos é sacramento para os fiéis que começam a estar em perigo por doença grave ou velhice. Não é reservado exclusivamente à agonia e não deve ser interpretado como previsão de morte iminente.",
      "O ministro é o sacerdote ou bispo. O rito inclui oração da Igreja e unção com o óleo dos enfermos, abençoado pelo bispo ou, em situações previstas, pelo sacerdote. O sacramento pode ser repetido quando o estado de saúde se agrava ou quando ocorre outra doença grave.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Os efeitos da Unção', paragraphs: [
        "A Unção comunica graça de fortalecimento, paz e coragem diante da enfermidade; une o enfermo à Paixão de Cristo; pode conceder perdão dos pecados quando a pessoa não pôde confessar; e pode favorecer a recuperação física, se isso convier à salvação. A cura física não é prometida automaticamente.",
      ], popups: [
        StudyDepthPopup(title: 'Óleo dos Enfermos', body: "É o óleo usado no sacramento, abençoado para esse fim. Na tradição latina, a unção é feita na fronte e nas mãos, acompanhada da oração sacramental.", reference: 'Tg 5,14-15; CIC 1511-1519'),
      ]),
    ]),
    StudyDepthChapter(title: 'A comunidade cristã junto ao doente', paragraphs: [
      "A pastoral dos enfermos não se resume à administração do sacramento. Inclui visita, escuta, ajuda prática, oração e apoio à família. A comunidade é chamada a respeitar a autonomia, a dignidade e a consciência do doente, sem impor interpretações religiosas simplistas sobre a dor ou a cura.",
      "Quando a morte se aproxima, a Igreja oferece a Reconciliação, a Unção e a Eucaristia como Viático, conforme a condição da pessoa. A esperança cristã não nega a fragilidade do corpo; confessa que a vida humana está nas mãos de Deus e que a Ressurreição de Cristo abre um horizonte que ultrapassa a morte.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Sofrimento, solidariedade e esperança', paragraphs: [
        "A união com Cristo não significa procurar sofrimento nem deixar de tratar a doença. O cristão busca cuidados adequados, aceita a ajuda da comunidade e pode oferecer sua provação em oração. A solidariedade evita que o enfermo seja isolado e transforma a compaixão em presença concreta.",
      ], popups: [
        StudyDepthPopup(title: 'Viático', body: "É a Eucaristia recebida como alimento para a passagem desta vida à vida eterna. A Igreja recomenda que seja oferecida ao fiel em perigo de morte, sempre que possível.", reference: 'CIC 1524-1525'),
      ]),
    ]),
  ]),
  'm-sacramentos-ordem': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Origem apostólica e os três graus', paragraphs: [
      "Cristo escolheu os Doze e os enviou para anunciar o Reino, santificar e pastorear o povo. A Igreja reconhece no sacramento da Ordem a continuidade ministerial dessa missão. O episcopado, o presbiterado e o diaconado são três graus de um único sacramento, cada qual com configuração e tarefas próprias.",
      "O bispo recebe a plenitude da Ordem e é princípio visível de unidade na Igreja particular, em comunhão com o sucessor de Pedro e o colégio episcopal. O presbítero coopera com o bispo na pregação, santificação e governo pastoral; o diácono é ordenado para o serviço da liturgia, da Palavra e da caridade. Nenhum grau é uma promoção social: cada um é serviço e responsabilidade.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Ordenação e imposição das mãos', paragraphs: [
        "A ordenação é celebrada pela imposição das mãos e pela oração consecratória do bispo. O sacramento imprime caráter e configura o ordenado para o serviço de Cristo e da Igreja. A formação intelectual e espiritual prepara o candidato, mas não substitui a ação sacramental.",
      ], popups: [
        StudyDepthPopup(title: 'Bispo, presbítero e diácono', body: "O bispo possui a plenitude da Ordem; o presbítero participa do ministério sacerdotal do bispo; o diácono recebe a imposição das mãos não para o sacerdócio, mas para o ministério do serviço.", reference: 'CIC 1554-1571'),
      ]),
    ]),
    StudyDepthChapter(title: 'Ministério, celibato e serviço pastoral', paragraphs: [
      "O ministério ordenado exige comunhão e obediência eclesial, vida de oração, formação contínua e cuidado pastoral. A autoridade não se identifica com poder pessoal: o ministro deve conhecer o povo, anunciar a Palavra, celebrar os sacramentos e defender a dignidade dos vulneráveis. O exercício ministerial requer prestação de contas e fidelidade às normas da Igreja.",
      "Na Igreja latina, a disciplina ordinária prevê candidatos celibatários ao presbiterado, enquanto diáconos permanentes podem ser casados segundo as condições canônicas. Nas Igrejas católicas orientais, homens casados podem ser ordenados presbíteros conforme a disciplina própria, mas os bispos são escolhidos entre celibatários. Essas distinções ajudam a separar a essência do sacramento das disciplinas eclesiásticas.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Sacerdócio comum e ministerial', paragraphs: [
        "Todos os batizados participam do sacerdócio comum de Cristo e oferecem a própria vida como sacrifício espiritual. O sacerdócio ministerial difere essencialmente e se coloca a serviço do sacerdócio comum, especialmente na Eucaristia e na edificação da comunhão eclesial.",
      ], popups: [
        StudyDepthPopup(title: 'Celibato sacerdotal', body: "É uma disciplina muito antiga e valorizada na Igreja latina, ligada à dedicação indivisa ao Senhor e ao serviço pastoral. Não é elemento constitutivo do sacramento da Ordem em todas as tradições católicas.", reference: 'CIC 1579-1580; Presbyterorum Ordinis 16'),
      ]),
    ]),
  ]),
  'm-sacramentos-matrimonio': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Aliança, consentimento e sacramento', paragraphs: [
      "O matrimônio cristão é uma aliança de toda a vida entre homem e mulher, orientada ao bem dos cônjuges e à geração e educação dos filhos. Entre batizados, Cristo elevou essa aliança à dignidade de sacramento. O consentimento livre e verdadeiro constitui o matrimônio: ninguém pode substituí-lo, e nenhuma autoridade pode obrigar alguém a casar contra a própria vontade.",
      "A unidade e a indissolubilidade pertencem à natureza da aliança matrimonial. O vínculo não depende da intensidade do sentimento em cada momento, mas da entrega assumida livremente diante de Deus e da Igreja. A graça sacramental sustenta os esposos na fidelidade, no perdão, na fecundidade e na santificação da vida cotidiana.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'O consentimento e a validade', paragraphs: [
        "Para que haja matrimônio válido, os noivos precisam consentir livremente, compreender o que assumem e não excluir elementos essenciais da aliança. Medo grave, incapacidade de assumir obrigações essenciais, simulação ou erro determinante podem afetar a validade. A Igreja possui um processo de declaração de nulidade para verificar se o vínculo surgiu validamente.",
      ], popups: [
        StudyDepthPopup(title: 'Nulidade matrimonial', body: "Uma declaração de nulidade não dissolve um matrimônio válido. É um juízo eclesiástico de que, desde o início, faltou algum elemento essencial para a constituição válida do vínculo.", reference: 'CIC 1095-1107; 1671-1691'),
      ]),
    ]),
    StudyDepthChapter(title: 'A família como igreja doméstica', paragraphs: [
      "A família cristã participa da missão evangelizadora da Igreja. Na vida doméstica, a fé é transmitida por oração, exemplo, perdão, trabalho, educação e cuidado dos idosos e crianças. Os pais são os primeiros responsáveis pela educação cristã dos filhos, mas não agem isoladamente: a paróquia e a comunidade sustentam essa missão.",
      "A fecundidade matrimonial não se reduz à procriação, embora a abertura à vida seja dimensão constitutiva do matrimônio. Inclui acolhida, hospitalidade, serviço, educação e contribuição para o bem comum. A pastoral familiar deve acompanhar os casais em suas alegrias e crises com verdade, misericórdia e respeito.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Espiritualidade conjugal', paragraphs: [
        "A espiritualidade dos esposos é vivida em decisões concretas: diálogo, fidelidade, gestão responsável dos bens, educação dos filhos, oração compartilhada e reconciliação. A santidade familiar não é ausência de conflito, mas perseverança na caridade e procura sincera do bem do outro.",
      ], popups: [
        StudyDepthPopup(title: 'Igreja doméstica', body: "Expressão que designa a família cristã como lugar de oração, educação na fé, caridade e testemunho. É uma verdadeira comunidade de graça e missão.", reference: 'Lumen Gentium 11; CIC 1655-1658'),
      ]),
    ]),
  ]),
  'm-historia-apostolica': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Pentecostes e a primeira comunidade', paragraphs: [
      "Pentecostes não é um episódio isolado de entusiasmo religioso. Em At 2, Lucas apresenta o Espírito Santo como dom prometido por Jesus e força para a missão universal. A diversidade de línguas manifesta que o Evangelho não fica restrito a um povo ou idioma. Pedro interpreta o acontecimento à luz das Escrituras e proclama a Ressurreição de Jesus, chamando os ouvintes à conversão e ao Batismo.",
      "At 2,42 oferece um retrato programático da comunidade: ensinamento apostólico, comunhão fraterna, fração do pão e orações. Esses elementos não descrevem uma comunidade sem problemas. Atos registra tensões, necessidades materiais, conflitos entre grupos e decisões pastorais. A Igreja apostólica é santa por sua origem em Cristo e peregrina porque seus membros precisam de conversão.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'O Concílio de Jerusalém', paragraphs: [
        "A entrada dos gentios levantou uma questão decisiva: era necessário tornar-se judeu segundo toda a Lei mosaica para pertencer à Igreja? At 15 relata a reunião dos apóstolos e presbíteros, a escuta dos testemunhos missionários e uma decisão comum. O episódio é importante para compreender o discernimento apostólico e a unidade na diversidade.",
      ], popups: [
        StudyDepthPopup(title: 'Concílio de Jerusalém', body: "A reunião narrada em At 15 reconheceu que os gentios não precisavam assumir a circuncisão e toda a legislação ritual judaica para serem acolhidos como cristãos. É um marco da missão universal e do discernimento eclesial.", reference: 'At 15,1-29; CIC 849-856'),
      ]),
    ]),
    StudyDepthChapter(title: 'Ministérios, missão e sucessão apostólica', paragraphs: [
      "As primeiras comunidades estavam ligadas aos apóstolos e a seus colaboradores. Os textos do Novo Testamento mencionam presbíteros, epíscopos, diáconos, profetas, mestres e evangelizadores, com funções que se desenvolveram de modo orgânico. A diversidade de ministérios não elimina a unidade da Igreja: cada serviço existe para edificar o Corpo de Cristo.",
      "A expansão ocorreu por rotas comerciais, cidades portuárias, redes familiares e viagens missionárias. Jerusalém, Antioquia, Éfeso, Corinto e Roma aparecem como centros relevantes. A evangelização não foi uma simples expansão cultural do Império: produziu novas comunidades, atravessou fronteiras étnicas e exigiu discernimento sobre a relação entre o Evangelho e costumes locais.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'As fontes para estudar a Igreja apostólica', paragraphs: [
        "Atos dos Apóstolos, as cartas paulinas, as cartas católicas e o Apocalipse são fontes canônicas, mas têm gêneros e finalidades distintos. A leitura histórica considera autoria, destinatários, contexto, linguagem e intenção teológica, sem separar artificialmente o testemunho de fé dos acontecimentos narrados.",
      ], popups: [
        StudyDepthPopup(title: 'Igreja apostólica', body: "Designa a Igreja fundada por Cristo sobre o testemunho dos apóstolos e que conserva sua fé e missão. A apostolicidade é uma das notas professadas no Credo.", reference: 'At 2; Ef 2,19-22; CIC 857-865'),
      ]),
    ]),
  ]),
  'm-historia-perseguicoes': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A situação dos cristãos no Império Romano', paragraphs: [
      "As comunidades cristãs surgiram dentro do mundo judaico e se expandiram por cidades do Império. Sua recusa de participar de certos cultos cívicos e de oferecer sacrifícios aos deuses tradicionais podia ser interpretada como deslealdade religiosa e política. A suspeita pública também cresceu por causa de rumores sobre reuniões privadas, incompreensão da Eucaristia e tensões sociais.",
      "Não existiu uma perseguição uniforme, permanente e idêntica durante três séculos. Houve episódios locais, medidas imperiais específicas e períodos de relativa tolerância. A perseguição de Décio, a de Valeriano e a chamada Grande Perseguição sob Diocleciano tiveram contextos e políticas diferentes. A análise histórica precisa distinguir legislação, aplicação regional e testemunhos cristãos.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Mártires e testemunhos documentais', paragraphs: [
        "Os relatos de martírio incluem atas judiciais, cartas comunitárias, inscrições, calendários litúrgicos e narrativas hagiográficas posteriores. Cada gênero precisa ser lido criticamente: alguns documentos são próximos dos acontecimentos, outros incorporam elementos edificantes. A memória litúrgica dos mártires preserva o testemunho de fé e a identidade das comunidades.",
      ], popups: [
        StudyDepthPopup(title: 'Martírio', body: "É o testemunho supremo da fé, no qual o cristão aceita a morte por fidelidade a Cristo. O martírio não é procura voluntária da violência nem autorização para hostilidade contra outros.", reference: 'Ap 2,10; CIC 2473-2474'),
      ]),
    ]),
    StudyDepthChapter(title: 'Os lapsi, a penitência e a reconciliação', paragraphs: [
      "Durante as perseguições, alguns cristãos negaram a fé, ofereceram sacrifícios ou obtiveram certificados de conformidade; outros resistiram. Depois da crise, as comunidades precisaram decidir como acolher os que haviam caído. A questão dos lapsi provocou debates sobre penitência, autoridade episcopal e comunhão eclesial.",
      "A controvérsia não se resolveu por uma simples oposição entre rigor e permissividade. A Igreja procurou preservar a gravidade da apostasia e, ao mesmo tempo, a possibilidade real de perdão para quem se arrependesse. Esse debate contribuiu para o desenvolvimento da disciplina penitencial e mostrou que a santidade da Igreja não elimina a fragilidade de seus membros.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'A memória dos mártires na liturgia', paragraphs: [
        "A celebração dos aniversários dos mártires junto aos seus túmulos e a leitura de seus testemunhos ajudaram a formar o calendário litúrgico. A veneração é dirigida à obra da graça neles realizada; a adoração permanece devida somente a Deus. A memória dos mártires educa a Igreja para a fidelidade sem violência.",
      ], popups: [
        StudyDepthPopup(title: 'Lapsi', body: "Termo latino usado para designar cristãos que cederam durante as perseguições, especialmente por oferecerem sacrifícios ou obterem certificados. O modo de sua reconciliação foi discutido pelas Igrejas antigas.", reference: 'Fontes patrísticas dos séculos III-IV; CIC 1434-1439'),
      ]),
    ]),
  ]),
  'm-historia-concilios': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Niceia e Constantinopla: a fé trinitária', paragraphs: [
      "A controvérsia ariana obrigou a Igreja a esclarecer como o Filho se relaciona com o Pai. Ário sustentava que o Filho não era eterno como o Pai e havia sido criado. O Concílio de Niceia, em 325, confessou o Filho como consubstancial ao Pai. A palavra homoousios não substitui a Bíblia: procura proteger a afirmação bíblica de que o Verbo é Deus e participa plenamente da divindade.",
      "O Concílio de Constantinopla, em 381, reafirmou a fé nicena e explicitou a divindade do Espírito Santo. O desenvolvimento da linguagem trinitária ocorreu em meio a debates, recepção episcopal e reflexão dos Padres capadócios. A Igreja procurou confessar a unidade de Deus sem confundir as Pessoas do Pai, do Filho e do Espírito.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'A linguagem conciliar', paragraphs: [
        "Termos como natureza, pessoa e consubstancialidade foram usados com cuidado para expressar a fé sem pretender esgotar o mistério. O estudo histórico deve perguntar qual erro a fórmula combatia e qual verdade procurava resguardar, evitando projetar sobre os autores antigos sentidos filosóficos posteriores sem análise.",
      ], popups: [
        StudyDepthPopup(title: 'Homoousios', body: "Termo grego traduzido como consubstancial. Em Niceia, afirma que o Filho possui a mesma natureza divina do Pai e não é uma criatura.", reference: 'Credo de Niceia (325); CIC 242-248'),
      ]),
    ]),
    StudyDepthChapter(title: 'Éfeso e Calcedônia: a identidade de Cristo', paragraphs: [
      "No século V, a controvérsia cristológica perguntava como confessar a unidade de Cristo e a distinção entre divindade e humanidade. Éfeso, em 431, protegeu a unidade pessoal do Filho e recebeu o título Theotokos para Maria, porque aquele que dela nasceu segundo a humanidade é a Pessoa divina do Verbo. Calcedônia, em 451, confessou o único Cristo em duas naturezas, sem confusão, mudança, divisão ou separação.",
      "Essas definições foram recebidas em contextos políticos, linguísticos e culturais complexos. Algumas Igrejas orientais não acolheram Calcedônia e desenvolveram tradições próprias; compreender essas separações exige distinguir a linguagem doutrinal original, traduções e disputas de autoridade. O diálogo ecumênico atual procura reconhecer a fé comum em Cristo e esclarecer diferenças históricas.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Concílio, recepção e comunhão', paragraphs: [
        "Um concílio não é apenas uma reunião política. A recepção de suas decisões envolve o episcopado, a liturgia, o testemunho da tradição e a vida da Igreja. A história mostra que a unidade doutrinal precisa ser explicada, acolhida e traduzida em comunhão concreta.",
      ], popups: [
        StudyDepthPopup(title: 'Theotokos', body: "Significa Mãe de Deus. O título foi defendido no contexto de Éfeso para afirmar que Jesus é uma só Pessoa divina, verdadeiro Deus e verdadeiro homem.", reference: 'Concílio de Éfeso (431); CIC 495'),
      ]),
    ]),
  ]),
  'm-historia-padres': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Os Padres como testemunhas da Tradição', paragraphs: [
      "Os Padres da Igreja são autores antigos cuja doutrina, santidade de vida, reconhecimento eclesial e proximidade com a tradição apostólica os tornam testemunhas privilegiadas da fé. Entre eles há bispos, presbíteros, teólogos, pregadores e escritores de diferentes línguas. Seus textos ajudam a compreender a leitura cristã da Escritura, a liturgia, a disciplina e os debates doutrinais.",
      "A patrística não é uma coleção uniforme de opiniões. Os Padres podem divergir em questões ainda não definidas e escrever em contextos culturais diferentes. O método de estudo considera a data, o gênero, os destinatários, a língua e a recepção posterior de cada obra. A autoridade patrística está ligada ao testemunho da fé, não à ideia de que cada frase de cada autor seja infalível.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Escola de Alexandria e escola de Antioquia', paragraphs: [
        "A tradição alexandrina valorizou frequentemente leituras tipológicas e espirituais da Escritura; a tradição antioquena destacou o sentido histórico e literal. A distinção não deve ser caricaturada: autores de ambas as escolas usaram diversos métodos, e a interpretação católica procura integrar o sentido literal e os sentidos espirituais.",
      ], popups: [
        StudyDepthPopup(title: 'Padres da Igreja', body: "São testemunhas antigas da fé cristã, reconhecidas por sua doutrina, santidade, antiguidade e comunhão eclesial. Entre os mais conhecidos estão Irineu, Atanásio, Basílio, Gregório de Nazianzo, João Crisóstomo, Ambrósio, Jerônimo e Agostinho.", reference: 'CIC 688; Dei Verbum 8'),
      ]),
    ]),
    StudyDepthChapter(title: 'Monaquismo e evangelização', paragraphs: [
      "O monaquismo surgiu em formas eremíticas e comunitárias no Oriente e no Ocidente. A busca de oração, ascese, silêncio, trabalho e vida fraterna influenciou profundamente a espiritualidade cristã. Mosteiros se tornaram centros de oração, hospitalidade, cópia de manuscritos, educação e assistência, embora sua relação com poderes políticos variasse muito.",
      "A evangelização de povos europeus e de outras regiões ocorreu por missionários, monges, bispos, famílias e comunidades locais. Os processos foram longos, com traduções, adaptações litúrgicas e tensões com estruturas políticas. A missão cristã deve ser estudada reconhecendo frutos espirituais e culturais, mas também ambiguidades e coerções presentes em determinados contextos.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Regra de São Bento e vida comunitária', paragraphs: [
        "A Regra beneditina organiza a vida do mosteiro em torno da oração litúrgica, da leitura, do trabalho e da obediência. Seu princípio de equilíbrio e estabilidade influenciou o monaquismo ocidental e oferece um modelo de comunidade que integra oração, responsabilidade e serviço.",
      ], popups: [
        StudyDepthPopup(title: 'Ora et labora', body: "Expressão tradicionalmente associada ao ideal beneditino de integrar oração e trabalho. Não é uma fórmula literal central da Regra, mas resume de modo popular seu equilíbrio espiritual.", reference: 'Regra de São Bento; CIC 2685'),
      ]),
    ]),
  ]),
  'm-historia-medieval': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Mosteiros, escolas e universidades', paragraphs: [
      "A sociedade medieval foi diversa em regiões, séculos e estruturas políticas. Mosteiros conservaram e copiaram manuscritos, mas também produziram conhecimento, música, agricultura e redes de hospitalidade. Escolas monásticas e catedralícias prepararam o desenvolvimento das universidades, que surgiram como corporações de mestres e estudantes com estatutos próprios.",
      "A escolástica procurou articular fé e razão, usando perguntas, distinções e argumentos. Anselmo, Abelardo, Boaventura e Tomás de Aquino pertencem a contextos distintos e não representam uma única escola homogênea. O método escolástico não opunha automaticamente razão e fé: buscava compreender racionalmente aquilo que era recebido pela Revelação.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'A universidade medieval', paragraphs: [
        "Bolonha, Paris, Oxford e outras universidades desenvolveram faculdades, graus e métodos de ensino. A teologia era estudada em diálogo com artes liberais, filosofia, direito e medicina. A vida intelectual medieval demonstra que a cultura cristã não se reduziu à conservação passiva de textos antigos.",
      ], popups: [
        StudyDepthPopup(title: 'Escolástica', body: "Método teológico e filosófico que organiza questões, apresenta argumentos, distingue conceitos e procura responder de modo racional à luz da fé.", reference: 'Fides et Ratio 43-44'),
      ]),
    ]),
    StudyDepthChapter(title: 'Poder, conflitos e movimentos de reforma', paragraphs: [
      "A Igreja medieval estava profundamente ligada às estruturas políticas de seu tempo. Bispos podiam exercer funções territoriais, mosteiros recebiam privilégios e papas e imperadores disputavam a nomeação e a autoridade sobre instituições. Essas relações produziram cooperação, mas também conflitos, simonia, interferências e abusos.",
      "Movimentos reformadores procuraram renovar a disciplina clerical, a vida monástica e a liberdade da Igreja diante de poderes laicos. A reforma gregoriana é um processo amplo, não apenas uma iniciativa pessoal de um papa. Estudar a Idade Média exige reconhecer a riqueza litúrgica, intelectual e assistencial e também examinar criticamente a associação entre autoridade espiritual e poder temporal.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Cultura, arte e assistência', paragraphs: [
        "Catedrais, hospitais, confrarias, universidades, obras de caridade e ordens religiosas marcaram a paisagem medieval. A arte cristã servia à liturgia e à catequese, mas também expressava disputas de patronato e identidades locais. A história cultural ajuda a perceber como a fé foi vivida em formas materiais e comunitárias.",
      ], popups: [
        StudyDepthPopup(title: 'Reforma gregoriana', body: "Nome dado a um conjunto de reformas dos séculos XI e XII que procurou combater a simonia, fortalecer a disciplina clerical e afirmar a liberdade da Igreja diante de ingerências laicas.", reference: 'História da Igreja medieval; CIC 1550-1551'),
      ]),
    ]),
  ]),
  'm-historia-reformas': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A separação entre Oriente e Ocidente', paragraphs: [
      "A ruptura entre as Igrejas do Oriente e do Ocidente foi resultado de séculos de diferenças linguísticas, culturais, políticas, litúrgicas e teológicas. Roma e Constantinopla desenvolveram tradições distintas; a relação entre primado e autoridade conciliar, a questão do Filioque e conflitos imperiais contribuíram para tensões acumuladas. O ano de 1054 tornou-se marco simbólico, mas não resume sozinho o processo.",
      "As relações posteriores incluíram tentativas de união, alianças políticas, conflitos e períodos de aproximação. O saque de Constantinopla em 1204 aprofundou a ferida e deixou memória dolorosa. A busca da unidade hoje exige estudo das fontes, reconhecimento das responsabilidades históricas e diálogo teológico respeitoso, sem apagar diferenças reais.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Primado, conciliaridade e Filioque', paragraphs: [
        "As Igrejas católica e ortodoxas partilham a fé nos primeiros concílios ecumênicos, os sacramentos e grande parte da tradição patrística. Permanecem questões sobre a forma do primado romano, a autoridade universal do bispo de Roma e a formulação latina do Filioque. O diálogo procura compreender o sentido das fórmulas e as condições históricas de sua recepção.",
      ], popups: [
        StudyDepthPopup(title: 'Filioque', body: "Expressão latina que significa 'e do Filho', acrescentada na tradição ocidental ao Credo para confessar a relação do Espírito Santo com o Pai e o Filho. A controvérsia envolve teologia trinitária, autoridade e história litúrgica.", reference: 'CIC 243-248; Concílio de Florença (1439)'),
      ]),
    ]),
    StudyDepthChapter(title: 'A Reforma protestante e a crise do século XVI', paragraphs: [
      "A Reforma protestante surgiu em um contexto de pedidos de renovação, controvérsias sobre indulgências, autoridade, justificação, sacramentos e disciplina eclesiástica. Martinho Lutero, Ulrico Zuínglio e João Calvino tiveram percursos e posições distintas; não devem ser tratados como um único movimento sem diferenças. Fatores políticos, econômicos e culturais contribuíram para a expansão das rupturas.",
      "A resposta católica incluiu o Concílio de Trento e reformas espirituais e institucionais. A Igreja corrigiu abusos, reorganizou a formação sacerdotal e clarificou doutrinas discutidas. Uma leitura rigorosa distingue a doutrina católica das falhas de seus membros e reconhece que a crise também expôs necessidades reais de reforma pastoral.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Justificação, Escritura e sacramentos', paragraphs: [
        "As controvérsias sobre justificação envolveram a relação entre graça, fé, liberdade e obras. A doutrina católica afirma a iniciativa absoluta da graça e a cooperação humana possibilitada por ela. O estudo deve comparar textos confessionais e conciliares diretamente, evitando caricaturas de ambas as tradições.",
      ], popups: [
        StudyDepthPopup(title: 'Reforma católica', body: "Expressão usada para designar a renovação interna da Igreja nos séculos XVI e XVII: reforma disciplinar, formação clerical, catequese, novas ordens religiosas e impulso missionário, em diálogo com as definições de Trento.", reference: 'Concílio de Trento; Catecismo da Igreja Católica 198-202'),
      ]),
    ]),
  ]),
  'm-historia-contemporanea': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A Igreja diante da modernidade', paragraphs: [
      "A modernidade trouxe industrialização, urbanização, novas ciências, Estados nacionais, revoluções políticas e ideologias que desafiaram a presença pública da religião. A Igreja respondeu de formas diversas, por vezes defensivas e por vezes por meio de renovação intelectual e pastoral. O estudo histórico deve observar documentos, decisões e contextos, sem resumir todo o período a uma única atitude.",
      "A doutrina social católica desenvolveu princípios sobre dignidade humana, trabalho, propriedade, solidariedade, subsidiariedade e bem comum. Rerum Novarum, de Leão XIII, em 1891, marcou uma formulação moderna da questão operária; documentos posteriores aprofundaram temas como justiça social, paz, desenvolvimento e direitos humanos.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Doutrina social como parte da missão', paragraphs: [
        "A doutrina social não é um programa partidário nem um sistema econômico fechado. É reflexão moral sobre a vida social à luz do Evangelho e da lei natural, que oferece princípios para discernir situações concretas e promover a dignidade da pessoa e o bem comum.",
      ], popups: [
        StudyDepthPopup(title: 'Rerum Novarum', body: "Encíclica de Leão XIII, publicada em 1891, sobre a condição dos operários, os direitos dos trabalhadores, a propriedade, a associação e os deveres do Estado e dos empregadores.", reference: 'Leão XIII, Rerum Novarum (1891)'),
      ]),
    ]),
    StudyDepthChapter(title: 'Vaticano II e a recepção conciliar', paragraphs: [
      "O Concílio Vaticano II (1962-1965) promulgou quatro constituições, nove decretos e três declarações. Seus textos trataram da liturgia, da Revelação, da Igreja, da relação com o mundo contemporâneo, dos bispos, dos presbíteros, dos leigos, do ecumenismo, das religiões não cristãs, da liberdade religiosa e da missão. O Concílio não substituiu a fé apostólica: aprofundou a compreensão da Igreja e sua missão.",
      "A recepção conciliar ocorreu em contextos nacionais muito diferentes e foi acompanhada de debates, interpretações e tensões. A leitura fiel exige distinguir os textos promulgados, as reformas disciplinares posteriores e as interpretações teológicas. Nem toda mudança posterior foi ordenada pelo Concílio, assim como nem toda dificuldade pode ser atribuída aos documentos conciliares.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Como ler os documentos conciliares', paragraphs: [
        "Uma leitura séria começa pelo texto, identifica seu gênero, destinatários, contexto e continuidade com o Magistério anterior. As constituições dogmáticas, pastorais, decretos e declarações possuem pesos e finalidades próprios. A recepção deve ser examinada sem slogans de ruptura ou de imobilidade.",
      ], popups: [
        StudyDepthPopup(title: 'Gaudium et Spes', body: "Constituição pastoral sobre a Igreja no mundo contemporâneo. Trata da dignidade da pessoa, comunidade humana, atividade humana, família, cultura, vida econômica, política e paz.", reference: 'Concílio Vaticano II, Gaudium et Spes (1965)'),
      ]),
    ]),
  ]),

  'm-historia-imperio': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Diocleciano, Galério e o fim das perseguições imperiais', paragraphs: [
      "A Grande Perseguição de 303 ocorreu numa fase de forte reorganização do Império Romano. Diocleciano buscava estabilidade política e religiosa e associou a unidade imperial aos cultos tradicionais. Os editos contra os cristãos variaram na aplicação, mas atingiram lugares de reunião, livros litúrgicos, ministros e a possibilidade de recusar sacrifícios públicos. A experiência foi especialmente dura em certas províncias, enquanto outras regiões conheceram aplicações menos constantes.",
      "A memória dos que cederam sob pressão gerou uma questão pastoral: como acolher os lapsi depois da crise? A Igreja precisava preservar a verdade sobre a apostasia e, ao mesmo tempo, reconhecer a possibilidade de penitência e reconciliação. O período mostra que a perseguição não foi apenas uma disputa entre Estado e religião, mas também uma prova de unidade, autoridade pastoral e discernimento comunitário.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'O acordo de 311 e a liberdade de culto', paragraphs: [
        "A medida de Galério, em 311, reconheceu a existência dos cristãos e permitiu que se reunissem novamente sob condições. Em 313, o acordo de Constantino e Licínio ampliou a política de liberdade religiosa e restituição dos bens confiscados. Esses atos não transformaram imediatamente o cristianismo na religião oficial, mas mudaram sua condição jurídica e pública.",
      ], popups: [
        StudyDepthPopup(title: 'Édito de Milão', body: "Nome tradicional dado ao acordo de 313 entre Constantino e Licínio, conhecido por meio de Lactâncio e Eusébio. Seu conteúdo estabeleceu uma política de liberdade religiosa e restituição de bens, não a oficialização imediata do cristianismo.", reference: 'Lactâncio, De mortibus persecutorum, 48; Eusébio, História Eclesiástica, X, 5'),
      ]),
    ]),
    StudyDepthChapter(title: 'Constantino, Teodósio e a nova relação com o poder', paragraphs: [
      "Constantino favoreceu a Igreja, apoiou a construção de basílicas e convocou o Concílio de Niceia em 325 para enfrentar a controvérsia ariana. O patrocínio imperial ofereceu condições novas de organização e presença pública, mas abriu também a possibilidade de interferência política nos debates eclesiais. A relação entre imperador e bispos não foi simplesmente de submissão nem de independência absoluta.",
      "Em 380, o edito de Tessalônica, sob Teodósio I, favoreceu o cristianismo niceno como religião oficial do Império. A mudança alterou o estatuto das comunidades cristãs e dos cultos tradicionais. É importante distinguir a liberdade religiosa, o favorecimento imperial e a oficialização de uma confissão: são etapas diferentes, com consequências jurídicas e pastorais próprias.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'O risco de confundir Igreja e Império', paragraphs: [
        "A liberdade pública é um bem, mas a Igreja não pode identificar o Reino de Deus com um regime político. A proximidade do poder pode favorecer obras e organização, mas também criar dependência, privilégios e coerções. A história do século IV ajuda a compreender por que a missão da Igreja deve permanecer livre para anunciar o Evangelho, inclusive diante dos governantes.",
      ], popups: [
        StudyDepthPopup(title: 'César e o culto cristão', body: "A distinção evangélica entre o que pertence a César e o que pertence a Deus impede que o poder político reivindique a consciência religiosa. A Igreja pode cooperar com a autoridade civil no bem comum, sem entregar a ela a sua missão espiritual.", reference: 'Mt 22,15-22; Jo 18,36; Dignitatis Humanae 1-3'),
      ]),
    ]),
  ]),
  'm-historia-primado': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Pedro, os apóstolos e a Igreja de Roma', paragraphs: [
      "O Novo Testamento atribui a Pedro um papel particular entre os apóstolos: ele confessa a fé em Cristo, recebe a missão de confirmar os irmãos e é chamado a apascentar o rebanho. A tradição antiga associa seu testemunho final a Roma, onde também Paulo é venerado como apóstolo das nações. Essa memória deu à comunidade romana uma importância singular na vida da Igreja.",
      "A carta de Clemente de Roma aos coríntios, escrita no final do século I, é uma das primeiras manifestações documentadas de intervenção de uma comunidade em favor da ordem eclesial de outra. Inácio de Antioquia e Irineu de Lião também testemunham a relevância de Roma. Esses textos precisam ser lidos com atenção ao vocabulário antigo e às formas de comunhão entre as Igrejas locais.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Sucessão apostólica e episcopado', paragraphs: [
        "A sucessão apostólica não é apenas uma lista de nomes. Expressa a continuidade do ministério, da fé e da comunhão recebidos dos apóstolos. Os bispos são chamados a guardar o Evangelho, celebrar os sacramentos e cuidar pastoralmente do povo, em comunhão com os demais bispos e com a Igreja universal.",
      ], popups: [
        StudyDepthPopup(title: 'Sucessão apostólica', body: "É a transmissão do ministério apostólico aos bispos por meio da ordenação e da comunhão eclesial. Sua finalidade é conservar a fé recebida e assegurar a continuidade da missão.", reference: 'CIC 857-862; Lumen Gentium 18-23'),
      ]),
    ]),
    StudyDepthChapter(title: 'Desenvolvimento histórico do primado romano', paragraphs: [
      "A consciência do papel de Roma desenvolveu-se em diálogo com a estrutura das Igrejas antigas, os concílios, as disputas doutrinais e as circunstâncias do Império. A posição da antiga capital, a memória de Pedro e Paulo, a tradição litúrgica e a função de referência doutrinal contribuíram para o reconhecimento de uma responsabilidade especial do bispo de Roma.",
      "A formulação do primado e as formas de seu exercício não foram idênticas em todos os séculos. A história registra apelos à autoridade romana, resistências, concílios, conflitos políticos e desenvolvimentos teológicos. O estudo católico precisa distinguir a convicção doutrinal sobre o sucessor de Pedro das circunstâncias históricas em que essa autoridade foi exercida.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Primado e colegialidade episcopal', paragraphs: [
        "A doutrina católica apresenta o primado do bispo de Roma e a colegialidade dos bispos como realidades que não se anulam. O colégio episcopal, unido ao seu chefe, exerce responsabilidade sobre a Igreja universal. O primado deve servir à unidade, à fé e à comunhão, não à afirmação de interesses particulares.",
      ], popups: [
        StudyDepthPopup(title: 'Colegialidade', body: "É a comunhão e responsabilidade conjunta dos bispos pela Igreja universal, sempre em união com o bispo de Roma, sucessor de Pedro e cabeça do colégio episcopal.", reference: 'Lumen Gentium 22-23; CIC 880-887'),
      ]),
    ]),
  ]),
  'm-historia-oriente': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'As antigas sedes e a diversidade das tradições orientais', paragraphs: [
      "Jerusalém, Antioquia, Alexandria e Constantinopla foram centros fundamentais da vida cristã oriental. Desenvolveram liturgias, línguas, calendários, escolas teológicas e formas de organização próprias. A unidade da Igreja antiga não significava uniformidade ritual ou administrativa: existia comunhão entre tradições diferentes, sustentada pela mesma fé apostólica e pela participação nos sacramentos.",
      "As controvérsias dos séculos V e VI sobre a unidade de Cristo provocaram separações entre comunidades que receberam de modo diverso as fórmulas conciliares. A linguagem filosófica, as diferenças entre grego, siríaco e outras línguas e os conflitos políticos tornaram a recepção dos concílios complexa. O estudo precisa distinguir divergência terminológica, desacordo teológico e ruptura de comunhão.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Calcedônia e as Igrejas orientais antigas', paragraphs: [
        "O Concílio de Calcedônia, em 451, confessou o único Cristo em duas naturezas, divina e humana, sem confusão nem separação. Algumas Igrejas não receberam a definição nos mesmos termos e passaram a desenvolver tradições próprias. Os diálogos ecumênicos recentes identificaram importantes convergências cristológicas e procuraram superar mal-entendidos históricos.",
      ], popups: [
        StudyDepthPopup(title: 'Concílio de Calcedônia', body: "Reuniu-se em 451 e formulou a fé no único Cristo, perfeito em divindade e perfeito em humanidade, reconhecido em duas naturezas sem confusão, mudança, divisão ou separação.", reference: 'Definição de Calcedônia (451); CIC 467'),
      ]),
    ]),
    StudyDepthChapter(title: '1054, 1204 e a busca da comunhão', paragraphs: [
      "As tensões entre Roma e Constantinopla acumularam fatores políticos, culturais, litúrgicos e teológicos. O ano de 1054 tornou-se um marco simbólico, mas não representa sozinho o momento em que duas realidades antes perfeitamente separadas passaram a existir. A distância já vinha crescendo e continuou a ser aprofundada por acontecimentos posteriores.",
      "O saque de Constantinopla em 1204, durante a Quarta Cruzada, agravou profundamente a memória de hostilidade entre cristãos ocidentais e orientais. A restauração da comunhão exige reconhecer as feridas históricas, estudar as diferenças sobre autoridade e formular a fé com precisão e caridade. As Igrejas católicas orientais testemunham a possibilidade de preservar tradições próprias em plena comunhão com Roma.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Igrejas católicas orientais e tradição bizantina', paragraphs: [
        "As Igrejas católicas orientais estão em plena comunhão com o sucessor de Pedro, mas conservam ritos, disciplinas, espiritualidades e patrimônios teológicos distintos do rito latino. Sua existência recorda que a unidade católica não exige uniformidade e que a tradição oriental é parte viva da Igreja universal.",
      ], popups: [
        StudyDepthPopup(title: 'Orientalium Ecclesiarum', body: "Decreto do Concílio Vaticano II sobre as Igrejas católicas orientais. Reconhece a dignidade das tradições orientais e incentiva sua preservação e desenvolvimento.", reference: 'Concílio Vaticano II, Orientalium Ecclesiarum 1-6'),
      ]),
    ]),
  ]),
  'm-historia-missoes-medievais': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Evangelização e formação das comunidades medievais', paragraphs: [
      "A evangelização de povos europeus ocorreu por processos longos e variados. Missionários, monges, bispos, famílias e comunidades locais transmitiram a fé em contextos políticos distintos. Em alguns lugares, a conversão de governantes favoreceu a criação de instituições cristãs; em outros, a formação das comunidades foi gradual e ligada à tradução da Escritura, à pregação e ao testemunho cotidiano.",
      "A missão entre os povos eslavos, associada a Cirilo e Metódio no século IX, é importante para a história da inculturação. A tradução da liturgia e de textos cristãos para uma língua compreendida pelo povo mostrou que a unidade da fé podia conviver com a diversidade linguística. A experiência enfrentou disputas jurisdicionais e debates sobre o uso de línguas locais na liturgia.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Cirilo, Metódio e o uso das línguas locais', paragraphs: [
        "Os irmãos de Tessalônica prepararam traduções e contribuíram para uma tradição escrita eslava. Sua missão evidencia a importância da formação de clero local, da tradução e do diálogo com as autoridades eclesiais. A inculturação não significa alterar o núcleo da fé, mas permitir que o Evangelho crie raízes em culturas diversas.",
      ], popups: [
        StudyDepthPopup(title: 'Inculturação', body: "É o processo pelo qual o Evangelho penetra uma cultura e nela se exprime, purificando o que for incompatível com a fé e assumindo elementos legítimos sem dissolver a identidade cristã.", reference: 'Ad Gentes 22; Redemptoris Missio 52-54'),
      ]),
    ]),
    StudyDepthChapter(title: 'Monaquismo, educação e cultura', paragraphs: [
      "Mosteiros medievais integraram oração litúrgica, leitura, trabalho e vida comunitária. Muitos conservaram manuscritos, acolheram viajantes, organizaram escolas e ofereceram cuidado aos pobres e enfermos. O trabalho monástico influenciou a agricultura, a música, a arte e a transmissão de textos clássicos e cristãos.",
      "A contribuição cultural dos mosteiros não deve ser idealizada: suas condições variavam, havia relações com proprietários e governantes e nem todas as comunidades tinham os mesmos recursos. O valor histórico está em compreender como a fé se tornou forma de vida, instituição e serviço, e como essas formas responderam às necessidades de cada época.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'A Regra de São Bento', paragraphs: [
        "A Regra de São Bento organizou a vida comunitária em torno da oração, da leitura, do trabalho, da obediência e da estabilidade. Seu equilíbrio influenciou profundamente o monaquismo ocidental e oferece uma visão de comunidade em que a disciplina está a serviço da busca de Deus e do bem fraterno.",
      ], popups: [
        StudyDepthPopup(title: 'Regra de São Bento', body: "Texto monástico do século VI que regula a vida comunitária, a oração litúrgica, o trabalho, a hospitalidade, a autoridade do abade e a formação dos monges.", reference: 'Regra de São Bento, prólogo e capítulos 4-7; 53'),
      ]),
    ]),
  ]),
  'm-historia-cruzadas': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Contexto das cruzadas e espiritualidade medieval', paragraphs: [
      "A chamada à primeira cruzada em 1095 ocorreu em contexto de peregrinações, conflitos no Mediterrâneo e pedidos de apoio vindos do Oriente cristão. A pregação de Urbano II associou a defesa de cristãos orientais e o acesso aos lugares santos à penitência e à promessa de remissão. Os participantes, porém, tinham motivações diferentes: fé, aventura, interesses familiares, busca de terras, devoção e pressões sociais.",
      "A cruzada foi uma realidade histórica complexa, com participação de nobres, camponeses, clérigos, comerciantes e comunidades locais. A linguagem religiosa conviveu com violência, saques e disputas de poder. A análise precisa reconhecer o ideal espiritual proclamado e confrontá-lo com as ações concretas, sem justificar atrocidades em nome da religião.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Peregrinação e penitência', paragraphs: [
        "A peregrinação à Terra Santa era uma prática antiga de devoção. Na mentalidade medieval, a viagem podia ser entendida como penitência e expressão pública de fé. Quando essa espiritualidade foi associada a campanhas militares, surgiram questões morais sobre guerra, autoridade, proteção de peregrinos e limites da violência.",
      ], popups: [
        StudyDepthPopup(title: 'Urbano II e Clermont', body: "Em 1095, o papa Urbano II pregou uma expedição armada em Clermont. As versões da sua fala foram registradas por cronistas posteriores e devem ser analisadas criticamente como fontes históricas.", reference: 'Concílio de Clermont (1095); cronistas medievais'),
      ]),
    ]),
    StudyDepthChapter(title: 'Consequências e purificação da memória', paragraphs: [
      "As campanhas provocaram mortes, deslocamentos, mudanças políticas e relações duradouras de desconfiança entre comunidades religiosas. O saque de Constantinopla em 1204 foi particularmente grave, pois atingiu uma cidade cristã e aprofundou a separação entre latinos e bizantinos. Os acontecimentos posteriores demonstram que o objetivo proclamado de proteger cristãos não impediu a prática de injustiças contra outros cristãos.",
      "A Igreja contemporânea promove uma leitura que reconhece pecados e ambiguidades de seus membros e procura diálogo com judeus e muçulmanos. Purificar a memória não significa negar o contexto medieval, mas julgar atos concretos à luz da dignidade humana, do Evangelho e da responsabilidade histórica.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'A violência e o testemunho cristão', paragraphs: [
        "A fé cristã não autoriza converter a religião em instrumento de conquista ou humilhação. O estudo das cruzadas deve considerar a diferença entre legítima defesa, guerra, peregrinação e violência indiscriminada. A memória histórica pode contribuir para a paz quando reconhece as vítimas e evita a repetição de justificativas religiosas para a agressão.",
      ], popups: [
        StudyDepthPopup(title: 'Purificação da memória', body: "É o exercício eclesial de reconhecer faltas cometidas por membros e instituições ao longo da história, pedir perdão quando necessário e renovar o compromisso com a verdade e a reconciliação.", reference: 'Comissão Teológica Internacional, Memória e Reconciliação (2000)'),
      ]),
    ]),
  ]),
  'm-historia-trento': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'As controvérsias doutrinais do século XVI', paragraphs: [
      "O Concílio de Trento reuniu-se em três períodos entre 1545 e 1563, no contexto da Reforma protestante e de pedidos anteriores de renovação da Igreja. Os debates trataram da relação entre Escritura e Tradição, do cânon bíblico, do pecado original, da justificação e dos sacramentos. O objetivo não foi criar uma fé nova, mas formular com precisão a doutrina católica diante de controvérsias.",
      "O decreto sobre a justificação afirmou a iniciativa da graça e a transformação interior do pecador, rejeitando tanto a autossuficiência das obras quanto uma compreensão que excluísse a cooperação humana movida pela graça. O Concílio também aprofundou a doutrina eucarística e a compreensão do ministério ordenado.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Justificação e graça', paragraphs: [
        "A Igreja ensina que a justificação é dom gratuito, obtido pelos méritos de Cristo. A fé é o início da salvação, mas a graça também transforma e capacita a liberdade a cooperar. As boas obras não compram a primeira graça; são frutos da vida nova recebida.",
      ], popups: [
        StudyDepthPopup(title: 'Sessão VI de Trento', body: "O Decreto sobre a Justificação, promulgado em 1547, apresenta a iniciativa da graça, a fé, a conversão e a cooperação livre do ser humano movida por Deus.", reference: 'Concílio de Trento, Sessão VI (13 de janeiro de 1547)'),
      ]),
    ]),
    StudyDepthChapter(title: 'Reforma disciplinar e renovação pastoral', paragraphs: [
      "Trento também tratou da vida concreta da Igreja: residência dos bispos, formação dos sacerdotes, criação de seminários, pregação, disciplina dos sacramentos e organização pastoral. Essas medidas procuraram responder a problemas reais, como formação insuficiente do clero e abusos na administração eclesiástica.",
      "A chamada Reforma Católica foi mais ampla do que o próprio concílio. Envolveu santos, ordens religiosas, catequese, escolas, renovação litúrgica e impulso missionário. A recepção variou entre países e dioceses; por isso, é necessário distinguir decisões conciliares, reformas posteriores e contextos políticos.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Seminários e formação do clero', paragraphs: [
        "A criação de seminários diocesanos buscou oferecer formação espiritual, intelectual e pastoral estável aos futuros sacerdotes. A medida fortaleceu a responsabilidade dos bispos pela formação e procurou aproximar a vida clerical das exigências do ministério pastoral.",
      ], popups: [
        StudyDepthPopup(title: 'Sessão XXIII de Trento', body: "O decreto sobre o sacramento da Ordem incluiu disposições disciplinares para melhorar a formação e a vida do clero, contribuindo para a criação de seminários.", reference: 'Concílio de Trento, Sessão XXIII (1563)'),
      ]),
    ]),
  ]),
  'm-historia-missoes-modernas': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Evangelização em contextos coloniais', paragraphs: [
      "A expansão marítima europeia criou novos contatos entre continentes e colocou missionários católicos diante de línguas, culturas e religiões diferentes. A evangelização nas Américas, na África e na Ásia ocorreu em contextos de conquista, comércio e disputa imperial. Houve missionários que defenderam povos e denunciaram abusos; também houve participação de agentes eclesiásticos em estruturas coloniais e situações de coerção.",
      "A avaliação histórica requer documentos específicos, conhecimento das línguas, legislação colonial e testemunhos das populações envolvidas. Generalizações que idealizam todos os missionários ou condenam todos do mesmo modo impedem compreender a diversidade de experiências e as disputas internas da própria Igreja.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Defesa da dignidade dos povos indígenas', paragraphs: [
        "A bula Sublimis Deus, de Paulo III, em 1537, afirmou a capacidade dos povos indígenas de receber a fé e sua condição de seres humanos livres, que não deveriam ser privados da liberdade ou dos bens. O documento precisa ser lido junto a outras intervenções e à história da aplicação concreta de suas disposições.",
      ], popups: [
        StudyDepthPopup(title: 'Sublimis Deus', body: "Bula de Paulo III (1537) que afirma que os povos indígenas são verdadeiramente humanos, capazes de receber a fé, e não devem ser privados de liberdade e propriedade.", reference: 'Paulo III, Sublimis Deus (1537)'),
      ]),
    ]),
    StudyDepthChapter(title: 'Inculturação e adaptação missionária', paragraphs: [
      "Na Ásia, missionários enfrentaram culturas filosóficas e religiosas antigas. O trabalho de tradução e diálogo exigiu distinguir elementos culturais legítimos de práticas incompatíveis com a fé cristã. As controvérsias sobre os ritos chineses e malabares revelaram a dificuldade de encontrar um equilíbrio entre respeito às culturas, unidade eclesial e autoridade sobre a liturgia.",
      "O Concílio Vaticano II aprofundou a compreensão da missão como testemunho, diálogo, serviço e formação de Igrejas locais. A inculturação não é simples adaptação estética nem imposição de costumes europeus: é o encontro entre Evangelho e cultura, no qual a fé transforma a cultura e é expressa por linguagens locais sem perder sua identidade.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Tradução, língua e liturgia', paragraphs: [
        "A língua local pode tornar a Escritura, a catequese e a liturgia compreensíveis e próximas das comunidades. A tradução exige fidelidade ao conteúdo da fé e atenção às formas de pensamento da cultura receptora. A missão não deve confundir unidade com uniformidade.",
      ], popups: [
        StudyDepthPopup(title: 'Ad Gentes', body: "Decreto conciliar sobre a atividade missionária da Igreja. Apresenta a missão como participação na missão do Filho e do Espírito e trata da formação de comunidades e Igrejas locais.", reference: 'Concílio Vaticano II, Ad Gentes 2-6; 19-22'),
      ]),
    ]),
  ]),
  'm-historia-social': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A questão operária e o nascimento da doutrina social moderna', paragraphs: [
      "A industrialização transformou a produção, as cidades e as relações de trabalho. Jornadas exaustivas, trabalho infantil, insegurança, moradias precárias e concentração de riqueza exigiram reflexão moral. Em 1891, Leão XIII publicou Rerum Novarum, defendendo a dignidade do trabalhador, o direito de associação, o salário justo, a propriedade e a responsabilidade do Estado e dos empregadores.",
      "A doutrina social não é um sistema político fechado. É parte da missão evangelizadora e oferece princípios para avaliar a vida econômica e política à luz da dignidade humana, do bem comum, da solidariedade e da subsidiariedade. O Magistério posterior desenvolveu esses princípios diante de novas condições históricas.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Solidariedade e subsidiariedade', paragraphs: [
        "A solidariedade reconhece a interdependência humana e exige responsabilidade pelo bem de todos. A subsidiariedade protege a iniciativa das pessoas e comunidades menores, impedindo que instâncias superiores absorvam tarefas que podem ser realizadas localmente; ao mesmo tempo, exige que instâncias maiores apoiem quando necessário.",
      ], popups: [
        StudyDepthPopup(title: 'Princípios da doutrina social', body: "A dignidade da pessoa, o bem comum, a solidariedade, a subsidiariedade e a destinação universal dos bens formam princípios fundamentais para o discernimento social católico.", reference: 'CIC 1877-1948; Compêndio da Doutrina Social da Igreja'),
      ]),
    ]),
    StudyDepthChapter(title: 'Guerras, totalitarismos e consciência cristã', paragraphs: [
      "As duas guerras mundiais, o nazismo, o fascismo, o comunismo estatal e outras formas de totalitarismo desafiaram a Igreja e as sociedades. Cristãos resistiram, protegeram perseguidos e denunciaram injustiças; também houve omissões, ambiguidades e falhas de autoridades e comunidades. A história exige examinar documentos, decisões e contextos, sem apagar complexidade ou justificar crimes.",
      "Pacem in Terris, Gaudium et Spes e documentos sociais posteriores desenvolveram a reflexão sobre direitos, paz, liberdade, trabalho e participação. O compromisso cristão não termina na denúncia: envolve formação de consciência, defesa da dignidade de cada pessoa e promoção de estruturas mais justas.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Liberdade religiosa e direitos humanos', paragraphs: [
        "A dignidade da pessoa exige que ninguém seja coagido a agir contra a própria consciência em matéria religiosa, dentro dos limites da justa ordem pública. Essa liberdade não significa que todas as crenças sejam igualmente verdadeiras; significa que a busca religiosa deve respeitar a consciência e a responsabilidade humana.",
      ], popups: [
        StudyDepthPopup(title: 'Dignitatis Humanae', body: "Declaração do Vaticano II sobre a liberdade religiosa. Afirma o direito da pessoa e das comunidades à imunidade de coerção em matéria religiosa, fundamentado na dignidade humana.", reference: 'Concílio Vaticano II, Dignitatis Humanae 2-4'),
      ]),
    ]),
  ]),
  'm-historia-vaticano-documentos': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'As quatro constituições conciliares', paragraphs: [
      "Sacrosanctum Concilium trata da liturgia e de sua relação com a vida da Igreja; Dei Verbum apresenta a doutrina sobre a Revelação, a Escritura e a Tradição; Lumen Gentium aprofunda o mistério da Igreja e a vocação de todo o Povo de Deus; Gaudium et Spes aborda a relação da Igreja com o mundo contemporâneo. Essas constituições formam o eixo teológico e pastoral do Concílio.",
      "Ler os textos exige observar a estrutura, os termos usados, as notas e as referências. Uma frase retirada do contexto pode receber sentido que o documento não lhe atribui. A interpretação deve considerar o texto integral, sua relação com outros documentos e a continuidade com a doutrina anterior.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Como estudar um documento conciliar', paragraphs: [
        "Comece pelo contexto histórico e pelo gênero do documento. Identifique a questão que os padres conciliares procuravam tratar, leia os parágrafos próximos e observe as fontes citadas. Depois compare com o Catecismo e com documentos magisteriais posteriores que explicam sua recepção.",
      ], popups: [
        StudyDepthPopup(title: 'Constituição, decreto e declaração', body: "São gêneros documentais diferentes. As constituições apresentam princípios fundamentais e grandes sínteses; os decretos tratam de áreas específicas da vida e missão da Igreja; as declarações abordam temas particulares e sua relação com a doutrina católica.", reference: 'Vaticano II: coleção dos 16 documentos conciliares'),
      ]),
    ]),
    StudyDepthChapter(title: 'Recepção e continuidade', paragraphs: [
      "A recepção do Concílio ocorreu em contextos nacionais e culturais diversos. Mudanças litúrgicas, catequéticas e disciplinares posteriores não podem ser atribuídas automaticamente a frases isoladas. Algumas foram determinadas pelos próprios documentos e pelas reformas autorizadas; outras resultaram de decisões posteriores, interpretações locais ou abusos que precisam ser avaliados separadamente.",
      "Uma leitura católica evita dois extremos: apresentar o Vaticano II como ruptura absoluta com a Igreja anterior ou negar que tenha produzido verdadeiro desenvolvimento pastoral e doutrinal. A continuidade não significa imobilidade; o desenvolvimento não significa contradição. O caminho exige leitura integral, fidelidade à Tradição e discernimento eclesial.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'A hermenêutica da reforma', paragraphs: [
        "A interpretação do Concílio deve considerar a renovação dentro da continuidade do único sujeito Igreja. Isso exige estudar os textos, a história de sua elaboração e a recepção posterior, sem transformar disputas contemporâneas em atalhos para evitar a leitura dos documentos.",
      ], popups: [
        StudyDepthPopup(title: 'Recepção conciliar', body: "É o processo pelo qual a Igreja acolhe, interpreta e põe em prática os ensinamentos e orientações do Concílio. É histórico, gradual e sujeito a discernimento.", reference: 'Bento XVI, Discurso à Cúria Romana, 22 de dezembro de 2005'),
      ]),
    ]),
  ]),

};


const Map<String, StudyLessonDepth> supplementalStudyLessonDepth = {
  'm-credo-l1': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A fé recebida e transmitida pela Igreja', paragraphs: [
      "A fé cristã não nasce de uma descoberta isolada nem depende da experiência privada de uma pessoa. Ela é uma resposta pessoal a Deus, mas essa resposta é despertada e alimentada pelo testemunho apostólico que chega até nós por meio da Igreja. Os cristãos de cada geração recebem uma mesma notícia: Deus entrou na história, revelou seu amor em Jesus Cristo e chama todos à comunhão com Ele.",
      "Por isso, professar o Credo é entrar numa história que começou antes de nós e continuará depois de nós. A comunidade não fabrica o conteúdo da fé conforme as preferências de cada época; ela o recebe, celebra, explica e transmite. Ao mesmo tempo, cada fiel é chamado a compreender melhor aquilo que professa, relacionando as palavras do Credo com a Escritura, a liturgia e a vida concreta.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'O papel da Escritura, da Tradição e do Magistério', paragraphs: [
        "A Escritura contém a Palavra de Deus consignada por inspiração do Espírito Santo. A Tradição apostólica transmite essa mesma Palavra na vida, na pregação, na liturgia e no testemunho da Igreja. O Magistério tem a missão de interpretar autenticamente o depósito da fé; não está acima da Palavra de Deus, mas a serve, escutando-a, guardando-a e explicando-a fielmente.",
        "Essas realidades não competem entre si. A leitura católica da Bíblia acontece dentro da fé da Igreja, considera o sentido histórico dos textos e procura reconhecer a unidade da Escritura em Cristo. Assim se evita tanto separar a Bíblia da comunidade que a recebeu quanto transformar a Tradição numa coleção de costumes sem vínculo com o Evangelho.",
      ], popups: [
        StudyDepthPopup(title: 'Depósito da fé', body: "É a Revelação confiada por Cristo aos apóstolos e transmitida à Igreja. O seu conteúdo não é substituído por novas revelações públicas; cresce a compreensão daquilo que foi recebido.", reference: 'Dei Verbum, 7–10; CIC 74–100'),
        StudyDepthPopup(title: 'Desenvolvimento da doutrina', body: "A Igreja pode aprofundar a compreensão de uma verdade sem mudar seu sentido essencial. O desenvolvimento autêntico conserva a identidade da fé apostólica e a exprime com maior clareza diante de novas perguntas.", reference: 'Dei Verbum, 8; CIC 94'),
      ]),
    ]),
  ]),
  'm-credo-l2': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Os sacramentos dentro da história da salvação', paragraphs: [
      "A vida sacramental não começa como uma invenção posterior dos cristãos. Na história bíblica, Deus utiliza sinais concretos para comunicar sua promessa: a água do Êxodo, a unção dos reis, as refeições de aliança e os gestos proféticos preparam a compreensão dos sinais realizados por Cristo. Na Encarnação, o Filho assume a humanidade e torna visível a proximidade de Deus; os sacramentos prolongam, na Igreja, a ação salvadora de Cristo por sinais sensíveis.",
      "Cada sacramento possui uma identidade própria, mas os sete formam uma unidade. Não são sete caminhos independentes de espiritualidade: conduzem à mesma vida em Cristo e edificam a mesma Igreja. O Batismo incorpora, a Confirmação fortalece, a Eucaristia alimenta, a Reconciliação restaura, a Unção sustenta, a Ordem serve e o Matrimônio santifica uma aliança de amor.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'A relação entre sacramentos e vida cotidiana', paragraphs: [
        "A graça sacramental não deve ficar restrita ao momento da celebração. O Batismo chama a uma existência filial; a Eucaristia educa para a entrega; a Reconciliação torna possível recomeçar; a Unção acompanha a fragilidade; a Ordem e o Matrimônio configuram formas estáveis de serviço. A vida cristã amadurece quando o que se celebra passa a orientar o modo de trabalhar, decidir, perdoar e cuidar dos outros.",
        "A preparação para os sacramentos também faz parte da vida da Igreja. Catequese, acompanhamento, participação litúrgica e conversão não substituem a ação de Deus, mas ajudam a pessoa a acolher o dom com liberdade e responsabilidade. Receber um sacramento não é completar uma etapa social: é entrar mais profundamente na missão de Cristo.",
      ], popups: [
        StudyDepthPopup(title: 'Ex opere operato', body: "Expressão teológica que afirma que a eficácia sacramental provém da ação de Cristo, e não do mérito pessoal do ministro. Isso não elimina a necessidade de disposição adequada em quem recebe o sacramento.", reference: 'CIC 1127–1128'),
      ]),
    ]),
  ]),
  'm-credo-l3': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A cura sacramental e a restauração da comunhão', paragraphs: [
      "Depois do Batismo, o cristão continua sujeito à fragilidade, à doença e à possibilidade de pecar. A Igreja não interpreta essa condição como abandono de Deus. Cristo se aproxima de quem está ferido, oferece perdão e sustenta os enfermos. Por isso, Penitência e Unção dos Enfermos são chamados sacramentos de cura: cada um responde a uma situação específica da existência humana.",
      "A Reconciliação trata da ruptura causada pelo pecado e restaura a comunhão com Deus e com a Igreja. A Unção dos Enfermos fortalece quem enfrenta uma doença grave ou a fragilidade própria da velhice. Não são sacramentos intercambiáveis: um não substitui o outro, e a Unção não deve ser reduzida a um rito reservado aos últimos instantes de vida.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Perdão, cuidado pastoral e dignidade da pessoa', paragraphs: [
        "O cuidado cristão não reduz uma pessoa ao pecado cometido nem à doença que enfrenta. Na confissão, o penitente é acolhido para reconhecer a verdade, receber a absolvição e iniciar uma mudança concreta. Junto ao enfermo, a comunidade reza, oferece presença, respeita sua consciência e procura também os cuidados médicos adequados.",
        "A misericórdia não dispensa a responsabilidade. Quando o pecado feriu outras pessoas, a conversão inclui reparar o dano na medida do possível. Quando alguém está doente, a oração sacramental não autoriza abandonar tratamentos nem prometer cura física automática. A Igreja acompanha a pessoa inteira, corpo e alma, com prudência e esperança.",
      ], popups: [
        StudyDepthPopup(title: 'Contrição perfeita e imperfeita', body: "A contrição perfeita nasce do amor a Deus acima de todas as coisas; a contrição imperfeita surge também do reconhecimento da fealdade do pecado ou do temor de suas consequências. Ambas dispõem à conversão, e a contrição perfeita inclui o propósito de confessar-se assim que possível.", reference: 'CIC 1452–1453'),
        StudyDepthPopup(title: 'Viático', body: "É a Eucaristia recebida por quem está próximo da morte, como alimento para a passagem desta vida à comunhão definitiva com Cristo.", reference: 'CIC 1524–1525'),
      ]),
    ]),
  ]),
  'm-credo-l4': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Vocação, sacramento e serviço da comunhão', paragraphs: [
      "Ordem e Matrimônio são sacramentos diferentes, mas ambos estão orientados ao bem de outras pessoas e à edificação da Igreja. A Ordem configura o ministro para servir à comunidade por meio da pregação, da celebração dos sacramentos e do cuidado pastoral. O Matrimônio consagra a aliança dos esposos e faz da vida familiar um caminho de santificação, acolhida e educação dos filhos.",
      "A vocação cristã não deve ser medida por prestígio, poder ou comparação entre estados de vida. O sacerdócio ministerial e o sacerdócio comum dos fiéis participam, de modos distintos, do único sacerdócio de Cristo. Do mesmo modo, a vida matrimonial não é uma alternativa inferior à vida consagrada: cada vocação tem dons, responsabilidades e exigências próprias.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'O sacerdócio comum e o sacerdócio ministerial', paragraphs: [
        "Todos os batizados participam do sacerdócio de Cristo e são chamados a oferecer a própria vida como sacrifício espiritual, testemunhando o Evangelho e praticando a caridade. O sacerdócio ministerial, recebido pelo sacramento da Ordem, difere essencialmente e não apenas em grau: existe para servir à edificação do povo de Deus, especialmente pela presidência da Eucaristia e pelo ministério da Palavra.",
        "Essa distinção impede dois equívocos. O ministro ordenado não é proprietário da comunidade nem superior em dignidade humana aos demais fiéis; o leigo, por sua vez, não substitui o ministério ordenado por iniciativa própria. A Igreja é um corpo com vocações e ministérios diversos, unidos na missão.",
      ], popups: [
        StudyDepthPopup(title: 'Igreja doméstica', body: "É a família cristã enquanto comunidade de fé, oração, serviço e transmissão da vida cristã. Não substitui a comunidade paroquial, mas nela encontra sua primeira escola de caridade.", reference: 'Lumen Gentium, 11; CIC 1655–1658'),
      ]),
    ]),
  ]),
  'm-mandamentos-l1': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'As duas tábuas e a unidade do Decálogo', paragraphs: [
      "A tradição cristã costuma organizar os mandamentos em duas grandes relações: os três primeiros tratam do amor a Deus, e os sete seguintes orientam o relacionamento com o próximo. Essa divisão não separa religião e vida moral. O culto verdadeiro exige justiça, e a justiça cristã nasce do reconhecimento de que toda pessoa é criatura amada por Deus.",
      "O Decálogo protege a liberdade de modo concreto. Proíbe a idolatria porque o ser humano não deve entregar sua consciência a falsos absolutos; protege o nome de Deus contra a manipulação; santifica o tempo; resguarda a família, a vida, a fidelidade, os bens, a verdade e o desejo interior. A Lei forma um povo capaz de viver a liberdade recebida na libertação do Egito.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Da letra da Lei à intenção do coração', paragraphs: [
        "Jesus não elimina o Decálogo. Ele revela sua profundidade ao ensinar que a violência começa também no desprezo, que a infidelidade pode ser alimentada pelo olhar e que a verdade não precisa de manipulação para ser confiável. A observância exterior é necessária, mas não basta quando o coração cultiva aquilo que a Lei procura impedir.",
        "A interpretação cristã deve evitar tanto o legalismo quanto a indiferença moral. O primeiro reduz a fidelidade a uma lista de atos exteriores; a segunda transforma a misericórdia em desculpa para não mudar. A graça de Cristo chama a uma liberdade interior capaz de escolher o bem por amor.",
      ], popups: [
        StudyDepthPopup(title: 'Decálogo', body: "Nome tradicional dos Dez Mandamentos, palavra de origem grega que significa literalmente dez palavras. A Escritura apresenta sua entrega em Ex 20 e Dt 5.", reference: 'Ex 20,1–17; Dt 5,6–21; CIC 2056–2063'),
      ]),
    ]),
  ]),
  'm-mandamentos-l2': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'As Bem-aventuranças e a forma de vida de Cristo', paragraphs: [
      "O mandamento novo não é uma regra isolada acrescentada às antigas. Jesus oferece a si mesmo como medida do amor: amar como Ele amou significa entregar-se, buscar o bem do outro, servir e permanecer fiel mesmo quando isso exige sacrifício. As Bem-aventuranças descrevem a forma de vida daqueles que recebem o Reino e começam a viver segundo essa lógica.",
      "A caridade cristã inclui o amor aos inimigos, a oração por quem persegue e a recusa da vingança. Isso não significa aprovar a injustiça, impedir a defesa de quem sofre ou dispensar a aplicação da justiça. Significa não permitir que o mal recebido determine o coração e a resposta moral do discípulo.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Amar o inimigo sem chamar o mal de bem', paragraphs: [
        "O amor aos inimigos é possível porque o cristão procura o bem da pessoa diante de Deus, inclusive sua conversão, sem negar a verdade sobre seus atos. Perdoar não obriga a restabelecer confiança sem prudência, nem exige manter alguém em posição de causar novos danos. Pode ser necessário estabelecer limites, buscar proteção e recorrer às autoridades competentes.",
        "A cruz revela um amor que não responde ao ódio com outro ódio. A comunidade cristã procura romper ciclos de violência por meio da verdade, da justiça, da oração e da reparação. Essa atitude não é fraqueza: é participação na liberdade de Cristo, que não se deixa governar pela vingança.",
      ], popups: [
        StudyDepthPopup(title: 'Caridade', body: "É a virtude teologal pela qual amamos a Deus sobre todas as coisas e ao próximo por amor de Deus. Ela dá forma às demais virtudes e procura o bem verdadeiro da pessoa.", reference: '1Cor 13; CIC 1822–1829'),
      ]),
    ]),
  ]),
  'm-mandamentos-l3': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Consciência, verdade e responsabilidade', paragraphs: [
      "A consciência moral não cria o bem e o mal segundo a preferência individual. Ela é um juízo da razão pelo qual a pessoa reconhece a qualidade moral de uma ação concreta. Sua dignidade está em procurar a verdade e obedecer a ela; por isso, a consciência precisa ser formada, examinada e educada, e não apenas seguida de maneira automática.",
      "A formação da consciência exige escuta da Palavra, conhecimento dos ensinamentos da Igreja, estudo da situação, conselho prudente e exame das próprias motivações. A ignorância pode diminuir a responsabilidade em determinadas circunstâncias, mas não torna irrelevante a obrigação de buscar a verdade, sobretudo quando a pessoa poderia ter se informado.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Prudência: aplicar princípios a situações reais', paragraphs: [
        "A prudência é a virtude que ajuda a discernir o verdadeiro bem em cada circunstância e escolher os meios adequados para realizá-lo. Ela não é esperteza nem cálculo egoísta. Uma decisão prudente considera princípios morais, fatos, consequências previsíveis, deveres e pessoas envolvidas, sem transformar um resultado desejado em justificativa para qualquer meio.",
        "Duas pessoas podem enfrentar situações externas semelhantes e ter responsabilidades diferentes por causa do conhecimento, da liberdade, da intenção e das circunstâncias. Isso não significa relativizar a lei moral; significa reconhecer que o juízo sobre uma pessoa concreta exige cuidado e que somente Deus conhece plenamente o coração.",
      ], popups: [
        StudyDepthPopup(title: 'Consciência invencivelmente errônea', body: "É aquela cujo erro não pode ser superado pela pessoa naquele momento, apesar de uma busca moralmente responsável. Quem age seguindo-a pode não ser culpável pelo erro, mas continua chamado a procurar a verdade e corrigir a consciência quando possível.", reference: 'CIC 1790–1794'),
      ]),
    ]),
  ]),
  'm-mandamentos-l4': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Conversão contínua e reconstrução da vida', paragraphs: [
      "O perdão cristão não é o encerramento artificial de um problema. A conversão começa pela graça, mas envolve reconhecer o mal, abandonar o pecado, receber a reconciliação e reorganizar a vida para não voltar deliberadamente à mesma situação. O propósito de emenda não exige a certeza de nunca mais cair; exige uma vontade sincera de mudar e de utilizar os meios concretos para isso.",
      "Quando o pecado produz consequências, a reparação pertence ao caminho moral. Devolver o que foi tomado, corrigir uma mentira, reconhecer publicamente um dano ou buscar ajuda para vencer um hábito destrutivo podem ser passos necessários. A reparação não compra a absolvição: é fruto de uma conversão que deseja restaurar, tanto quanto possível, o bem ferido.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Reconciliação sacramental e vida nova', paragraphs: [
        "Na confissão, o penitente apresenta seus pecados com sinceridade, manifesta contrição e recebe a absolvição pelo ministério do sacerdote. A celebração não é uma conversa informal nem uma exposição pública: é um sacramento com forma própria, no qual Cristo reconcilia o pecador com Deus e com a Igreja. O sigilo sacramental protege absolutamente aquilo que o penitente manifesta.",
        "Depois da absolvição, a pessoa é chamada a cumprir a penitência e a prosseguir na conversão. O acompanhamento espiritual, a oração, a participação na Eucaristia, a vigilância sobre as ocasiões de pecado e a prática das virtudes ajudam a transformar a decisão sacramental em vida concreta.",
      ], popups: [
        StudyDepthPopup(title: 'Sigilo sacramental', body: "O sacerdote está absolutamente proibido de revelar, por palavras ou de qualquer modo, o que conhece pela confissão. O sigilo não admite exceções motivadas por conveniência ou pressão externa.", reference: 'CIC 1467; Código de Direito Canônico, cân. 983–984'),
      ]),
    ]),
  ]),
  'm-maria-l1': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Maria na grande unidade da Escritura', paragraphs: [
      "A leitura cristã reconhece em Maria uma mulher concreta de Israel e, ao mesmo tempo, uma figura decisiva na história da salvação. O anúncio do anjo retoma promessas feitas a Israel, apresenta Jesus como Filho de Davi e revela que a concepção será obra do Espírito Santo. A resposta de Maria não é um gesto mágico: é obediência livre à Palavra que lhe foi anunciada.",
      "A tradição cristã também lê certos textos do Antigo Testamento em perspectiva tipológica, como a mulher que participa da promessa de vitória sobre a serpente e a filha de Sião que acolhe a salvação. Essas leituras não substituem o sentido original dos textos, mas mostram como a Igreja reconhece a unidade da Escritura quando contempla sua plenitude em Cristo.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'A nova Eva e a obediência da fé', paragraphs: [
        "A comparação entre Eva e Maria aparece na tradição cristã antiga para explicar como a desobediência foi respondida pela obediência. Maria não é uma segunda salvadora independente: Cristo é o único Redentor. A participação de Maria é recebida, dependente e inteiramente orientada para o Filho, assim como a vocação de todo discípulo consiste em acolher a Palavra e cooperar com a graça.",
        "Essa leitura ajuda a compreender por que Maria é modelo da Igreja. A comunidade cristã é chamada a escutar, acolher, gerar Cristo para o mundo pelo testemunho e permanecer fiel junto à cruz. A maternidade espiritual de Maria é apresentada dentro dessa relação e nunca como concorrência à mediação única de Jesus.",
      ], popups: [
        StudyDepthPopup(title: 'Tipologia bíblica', body: "É a leitura pela qual pessoas, acontecimentos e instituições da história da salvação são reconhecidos como figuras que encontram plenitude em Cristo. Não apaga o sentido histórico do texto anterior.", reference: 'CIC 128–130; Lumen Gentium, 55–56'),
      ]),
    ]),
  ]),
  'm-maria-l2': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Como a Igreja reconheceu os dogmas marianos', paragraphs: [
      "Os dogmas marianos não foram criados para afastar Maria de Cristo. Eles protegem afirmações sobre o próprio mistério de Jesus e sobre a graça que Deus realiza na humanidade. A maternidade divina foi definida em Éfeso para confessar que aquele que nasceu de Maria é a única Pessoa do Filho eterno; a virgindade perpétua expressa a singularidade de sua maternidade e de sua consagração.",
      "A Imaculada Conceição e a Assunção foram proclamadas solenemente em épocas posteriores, após longo amadurecimento da fé e da liturgia. A primeira afirma que Maria, em vista dos méritos de Cristo, foi preservada do pecado original desde o primeiro instante de sua concepção; a segunda confessa que, ao terminar sua vida terrena, foi elevada em corpo e alma à glória celeste.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Definição dogmática e desenvolvimento da fé', paragraphs: [
        "Uma definição dogmática não é uma opinião teológica elevada por votação. É um ato do Magistério que declara de modo definitivo uma verdade contida na Revelação ou necessariamente ligada a ela. A história permite acompanhar a linguagem utilizada, as controvérsias enfrentadas e a forma como a Igreja reconheceu com maior precisão aquilo que já era professado na fé.",
        "Os dogmas marianos devem ser lidos em conjunto com a cristologia, a graça e a eclesiologia. A Imaculada Conceição depende inteiramente da redenção de Cristo; a Assunção antecipa a esperança da Igreja; a maternidade divina protege a unidade pessoal de Jesus. A mariologia católica é, portanto, inseparável do centro cristológico da fé.",
      ], popups: [
        StudyDepthPopup(title: 'Theotokos', body: "Termo grego que significa Mãe de Deus. Foi afirmado no Concílio de Éfeso para confessar que Maria é mãe da Pessoa divina do Filho, segundo a humanidade que Ele assumiu.", reference: 'Concílio de Éfeso (431); CIC 495'),
        StudyDepthPopup(title: 'Imaculada Conceição', body: "Dogma definido por Pio IX em 1854: Maria, desde o primeiro instante de sua concepção, foi preservada do pecado original por singular graça de Deus, em vista dos méritos de Jesus Cristo.", reference: 'Ineffabilis Deus; CIC 490–493'),
      ]),
    ]),
  ]),
  'm-maria-l3': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'O Rosário como contemplação dos mistérios de Cristo', paragraphs: [
      "O Rosário combina repetição vocal e contemplação. As Ave-Marias não são um fim em si mesmas: formam um ritmo de oração que permite meditar os acontecimentos centrais da vida de Jesus com Maria. A repetição pode educar a atenção, acalmar a dispersão e dar continuidade à oração, desde que permaneça orientada para os mistérios evangélicos.",
      "Os mistérios gozosos contemplam a Encarnação e a infância de Jesus; os luminosos, sua vida pública; os dolorosos, sua Paixão; e os gloriosos, a Ressurreição e a glória de Cristo e de sua Mãe. A sequência não substitui a leitura bíblica nem a liturgia, mas pode aprofundar a assimilação pessoal do Evangelho.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Da oração vocal à contemplação', paragraphs: [
        "A oração vocal envolve o corpo, a voz, a memória e a comunidade. A meditação procura compreender o mistério, relacioná-lo à Escritura e reconhecer o que ele revela sobre Cristo. A contemplação é um olhar de fé e amor que permanece diante de Deus, sem exigir imagens interiores extraordinárias ou emoções constantes.",
        "Uma forma simples de rezar cada mistério é anunciar o acontecimento, ler a passagem bíblica correspondente, permanecer alguns instantes em silêncio e depois rezar as orações. A atenção não precisa ser perfeita: quando a mente se dispersa, o fiel retorna com humildade ao mistério, sem transformar a oração numa prova de desempenho.",
      ], popups: [
        StudyDepthPopup(title: 'Mistérios luminosos', body: "Conjunto introduzido por São João Paulo II em 2002, que contempla momentos significativos da vida pública de Jesus: Batismo no Jordão, Caná, anúncio do Reino, Transfiguração e instituição da Eucaristia.", reference: 'Rosarium Virginis Mariae, 21–25'),
      ]),
    ]),
  ]),
  'm-maria-l4': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Aparecida: devoção, identidade e missão', paragraphs: [
      "A devoção a Nossa Senhora Aparecida está ligada à imagem encontrada no rio Paraíba do Sul, em 1717, e à formação gradual de um lugar de oração e peregrinação. A memória do acontecimento foi transmitida pela tradição local, pelos registros e pelo crescimento do santuário. É importante distinguir o núcleo histórico documentado, a memória devocional e as interpretações espirituais que surgiram ao longo do tempo.",
      "A imagem escura tornou-se sinal de acolhida e unidade para pessoas de diferentes condições sociais, especialmente no contexto brasileiro. A devoção mariana, porém, não se encerra na imagem nem transforma Maria em objeto de culto separado de Deus. O santuário é chamado a conduzir à Palavra, aos sacramentos, à caridade e à missão evangelizadora.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Peregrinação e responsabilidade pastoral', paragraphs: [
        "A peregrinação expressa que a vida cristã é caminho para Deus. O deslocamento, a oração comunitária e o encontro com outros peregrinos podem favorecer conversão e esperança, mas não substituem os sacramentos nem dispensam a vida cotidiana de caridade. A experiência do santuário precisa retornar ao lar, ao trabalho e à comunidade local.",
        "A devoção popular deve ser acolhida e acompanhada com formação. Isso significa explicar a diferença entre veneração e adoração, aproximar os fiéis da Escritura e da liturgia, combater práticas supersticiosas e favorecer o compromisso com quem sofre. Uma devoção mariana é autenticamente cristã quando aprofunda a união com Jesus.",
      ], popups: [
        StudyDepthPopup(title: 'Piedade popular', body: "É o conjunto de expressões de fé que nasce da cultura e da vida do povo cristão. A Igreja acolhe essas expressões, discerne seus frutos e procura orientá-las para a liturgia e o Evangelho.", reference: 'Diretório sobre Piedade Popular e Liturgia; Evangelii Gaudium, 122–126'),
      ]),
    ]),
  ]),
  'm-sacramentos-batismo': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Os sinais do rito e a transformação batismal', paragraphs: [
      "A água é o sinal sacramental central do Batismo porque reúne sentidos bíblicos de vida, purificação, passagem e nascimento. A invocação trinitária liga o gesto à missão confiada por Cristo. A Igreja pode celebrar o Batismo por imersão ou infusão, desde que se conserve a matéria e a forma essenciais previstas pelo rito. Os demais sinais ajudam a explicitar os efeitos do sacramento.",
      "A veste branca recorda a nova dignidade recebida; a vela acesa manifesta a luz de Cristo; a unção com o óleo do crisma indica a participação na missão sacerdotal, profética e real do Senhor. Esses sinais não são adornos teatrais. Eles tornam visível a identidade que o batizado recebe e que deverá amadurecer ao longo de toda a vida.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'O Batismo como nascimento e incorporação eclesial', paragraphs: [
        "O Batismo perdoa o pecado original e os pecados pessoais, concede a graça santificante, faz a pessoa filho adotivo de Deus e a incorpora à Igreja. Esses efeitos não são apenas uma mudança de registro comunitário: indicam uma transformação real da relação com Deus e com os irmãos. O batizado passa a participar da vida de Cristo e recebe uma vocação que não pode ser reduzida à infância ou ao dia da celebração.",
        "A comunidade tem responsabilidade depois do rito. A família, os padrinhos, a paróquia e os catequistas ajudam o neófito a aprender a rezar, conhecer a Escritura, participar da Eucaristia e viver a caridade. O Batismo é começo de um caminho, não um ponto final.",
      ], popups: [
        StudyDepthPopup(title: 'Caráter sacramental', body: "É a marca espiritual indelével que configura a pessoa a Cristo e a torna participante de sua missão. Por isso, Batismo, Confirmação e Ordem não podem ser repetidos.", reference: 'CIC 1121; 1272–1274'),
      ]),
    ]),
  ]),
  'm-sacramentos-confirmacao': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A imposição das mãos, o crisma e a missão', paragraphs: [
      "O gesto de impor as mãos aparece nos Atos dos Apóstolos associado à oração para que os batizados recebam o Espírito Santo. A unção com o crisma também pertence à tradição sacramental antiga. Na liturgia latina, o ministro unge a fronte do confirmando, traçando o sinal da cruz e pronunciando a fórmula própria; esse gesto expressa o selo do Espírito e a pertença mais firme à missão de Cristo.",
      "As Igrejas orientais celebram a Crisma normalmente junto ao Batismo, utilizando o santo myron. Essa diversidade litúrgica não significa diferença na fé sobre o sacramento. Ela testemunha tradições legítimas que exprimem a mesma iniciação cristã e mostram que o Espírito age na Igreja por meio de sinais recebidos e transmitidos apostolicamente.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Dons do Espírito e discernimento dos carismas', paragraphs: [
        "A tradição enumera os dons de sabedoria, entendimento, conselho, fortaleza, ciência, piedade e temor de Deus. Eles não são poderes para se destacar nem garantias de decisões infalíveis. São disposições que tornam a pessoa mais dócil à ação do Espírito e a ajudam a discernir e praticar o bem.",
        "Os carismas são graças especiais concedidas para o bem da Igreja. Podem assumir formas diversas, mas precisam ser discernidos em comunhão com os pastores e avaliados pelos frutos de fé, unidade e caridade. A Confirmação fortalece o cristão para servir, não para buscar reconhecimento pessoal.",
      ], popups: [
        StudyDepthPopup(title: 'Selo do Espírito Santo', body: "Imagem bíblica e litúrgica que expressa a pertença definitiva a Cristo e a ação do Espírito na Confirmação. Não designa uma marca física, mas uma realidade sacramental.", reference: 'Ef 1,13–14; CIC 1295–1296'),
      ]),
    ]),
  ]),
  'm-sacramentos-eucaristia': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A estrutura da Missa e a unidade do sacrifício', paragraphs: [
      "A Missa possui duas grandes partes inseparáveis: a liturgia da Palavra e a liturgia eucarística. Na primeira, a assembleia escuta as Escrituras, recebe a homilia, professa a fé e apresenta suas preces. Na segunda, o pão e o vinho são apresentados, a oração eucarística é proclamada e os fiéis recebem a Comunhão. Os ritos iniciais e finais preparam e prolongam a ação celebrada.",
      "A Eucaristia torna presente sacramentalmente o único sacrifício de Cristo. Não acrescenta uma nova cruz nem repete a Paixão como se ela estivesse incompleta. A Igreja participa do oferecimento do Filho ao Pai e recebe o fruto de sua Páscoa. A linguagem do memorial bíblico indica uma celebração que torna presente a obra salvadora, e não uma simples recordação psicológica.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Adoração eucarística e missão', paragraphs: [
        "A adoração fora da Missa nasce da fé na presença real de Cristo sob as espécies consagradas. Ela prolonga a atitude de louvor e silêncio diante do Senhor, mas não substitui a participação na celebração eucarística. A reserva do Santíssimo Sacramento também está ligada ao cuidado dos enfermos e à comunhão levada aos que não podem participar da assembleia.",
        "A Eucaristia exige coerência entre culto e vida. São Paulo adverte contra participar da mesa do Senhor enquanto se despreza o irmão. Por isso, a adoração deve conduzir à reconciliação, ao cuidado dos pobres e à unidade da comunidade. Quem recebe o Corpo de Cristo é chamado a tornar-se, em sua vida, sinal de comunhão.",
      ], popups: [
        StudyDepthPopup(title: 'Memorial pascal', body: "É a celebração sacramental da Páscoa de Cristo. Na Eucaristia, a Igreja não apenas recorda um evento passado: participa de seu mistério salvador, que permanece eficaz.", reference: 'Lc 22,19–20; 1Cor 11,23–26; CIC 1362–1367'),
      ]),
    ]),
  ]),
  'm-sacramentos-reconciliacao': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A celebração da Reconciliação passo a passo', paragraphs: [
      "O sacramento começa pela conversão interior e se expressa em atos concretos do penitente: contrição, confissão dos pecados, propósito de emenda e satisfação. A absolvição é pronunciada pelo sacerdote em nome de Cristo e da Igreja. Esses elementos não formam uma burocracia; revelam o movimento de retorno ao Pai, no qual a graça desperta a verdade e sustenta a liberdade.",
      "A confissão deve ser íntegra segundo a consciência do penitente, sem ocultar deliberadamente pecados graves de que se lembra. O fiel pode procurar orientação quando tem dúvidas, mas não precisa transformar a preparação num interrogatório exaustivo de si mesmo. O sacramento pede sinceridade, confiança na misericórdia e disposição real para reparar o mal.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'O sacerdote, o penitente e o sigilo', paragraphs: [
        "O sacerdote age como ministro da Igreja e instrumento de Cristo. Sua tarefa não é humilhar, investigar curiosidades ou substituir a consciência do fiel, mas acolher a confissão, oferecer orientação prudente e pronunciar a absolvição quando estão presentes as condições sacramentais. O penitente, por sua vez, assume a responsabilidade de dizer a verdade e de buscar mudança.",
        "O sigilo sacramental protege integralmente a liberdade da confissão. O sacerdote não pode revelar o que ouviu nem utilizar esse conhecimento em prejuízo do penitente. Essa proteção não é mero costume disciplinar: pertence à confiança e à natureza própria do sacramento.",
      ], popups: [
        StudyDepthPopup(title: 'Absolvição', body: "É a fórmula sacramental pela qual o sacerdote, agindo em nome de Cristo e da Igreja, concede o perdão dos pecados ao penitente devidamente disposto.", reference: 'Jo 20,21–23; CIC 1449'),
      ]),
    ]),
  ]),
  'm-sacramentos-uncao': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A Unção na vida pastoral da comunidade', paragraphs: [
      "A Igreja recomenda que a Unção seja celebrada quando o fiel começa a estar em perigo por doença grave ou velhice, e não apenas quando já não consegue falar. O momento oportuno permite que a pessoa participe conscientemente, reze com a comunidade e receba a força sacramental. A repetição é possível quando a enfermidade se agrava ou surge outra doença grave.",
      "A celebração pode acontecer na residência, no hospital ou na igreja, conforme a situação da pessoa. O sacerdote unge a fronte e as mãos com o óleo próprio e pronuncia a oração sacramental. A família e a comunidade não devem esperar que o doente esteja inconsciente ou à beira da morte para chamar o presbítero.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'O sofrimento cristão e a esperança da cura', paragraphs: [
        "A Unção não explica por que determinada pessoa sofre, nem permite afirmar que a doença seja castigo por um pecado pessoal. O sacramento une o enfermo à Paixão de Cristo e pede a graça de suportar a provação com fé. Pode conceder perdão dos pecados quando o doente não pôde confessar-se e, se for conveniente à salvação, também a recuperação da saúde.",
        "A oração sacramental é compatível com a medicina, a analgesia, o acompanhamento psicológico e os cuidados paliativos. A Igreja não opõe fé e tratamento; reconhece o valor da ciência e acompanha a pessoa até o fim, sem reduzir a dignidade humana à possibilidade de cura.",
      ], popups: [
        StudyDepthPopup(title: 'Óleo dos enfermos', body: "Óleo abençoado pelo bispo, utilizado na celebração da Unção dos Enfermos como sinal sacramental de fortalecimento e cuidado de Cristo.", reference: 'Tg 5,14–15; CIC 1513–1516'),
      ]),
    ]),
  ]),
  'm-sacramentos-ordem': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Bispos, presbíteros e diáconos', paragraphs: [
      "O sacramento da Ordem possui três graus: episcopado, presbiterado e diaconado. O bispo recebe a plenitude do sacramento e é responsável por uma Igreja particular em comunhão com o colégio episcopal e o bispo de Roma. O presbítero coopera com o bispo no cuidado pastoral e na celebração dos sacramentos. O diácono é ordenado para o serviço da Palavra, da liturgia e da caridade.",
      "A diversidade dos graus não cria três categorias de valor humano. Expressa diferentes formas de participação no ministério apostólico. A ordenação é conferida pela imposição das mãos e pela oração consecratória; não é uma delegação temporária concedida pela comunidade, mas um sacramento que configura o ordenado para um serviço estável.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Sucessão apostólica e comunhão episcopal', paragraphs: [
        "A sucessão apostólica significa que a missão confiada por Cristo aos apóstolos continua na Igreja por meio dos bispos, que recebem a ordenação em continuidade histórica e sacramental. Ela não é apenas uma lista administrativa de nomes: envolve fidelidade à doutrina apostólica, comunhão e responsabilidade pastoral.",
        "Um bispo não governa como proprietário isolado. Seu ministério está ligado à comunhão com os demais bispos e com o sucessor de Pedro. Essa dimensão colegial protege a unidade da Igreja e recorda que a autoridade eclesial existe para ensinar a fé, santificar e servir o povo de Deus.",
      ], popups: [
        StudyDepthPopup(title: 'Plenitude da Ordem', body: "Expressão aplicada ao episcopado: pela ordenação episcopal, o bispo recebe a plenitude do sacramento da Ordem e entra no colégio dos bispos.", reference: 'Lumen Gentium, 21; CIC 1555–1561'),
      ]),
    ]),
  ]),
  'm-sacramentos-matrimonio': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Consentimento, fidelidade e indissolubilidade', paragraphs: [
      "O consentimento matrimonial é o ato livre pelo qual um homem e uma mulher se entregam e se recebem mutuamente numa aliança para toda a vida. Nenhuma autoridade humana pode substituir esse consentimento. A celebração pública manifesta que o matrimônio não é apenas um acordo privado: envolve a Igreja e a sociedade, e cria deveres concretos de fidelidade e cuidado.",
      "A indissolubilidade não significa que a Igreja ignore violência, abandono ou situações em que a convivência se torna impossível. A separação física pode ser legítima em determinadas circunstâncias, e a proteção da pessoa em perigo tem prioridade. A indissolubilidade afirma que um matrimônio válido não pode ser dissolvido por simples decisão posterior; a declaração de nulidade examina se o vínculo chegou a existir validamente desde o início.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'A família como igreja doméstica', paragraphs: [
        "A família cristã é chamada a ser lugar de oração, perdão, educação na fé e serviço. Os pais transmitem o Evangelho não apenas por explicações, mas pelo modo como tratam os filhos, resolvem conflitos, acolhem os pobres e participam da comunidade. A casa torna-se um espaço onde a fé pode ser aprendida e praticada.",
        "A espiritualidade conjugal não elimina diferenças nem promete ausência de sofrimento. Ela pede diálogo, fidelidade, paciência, responsabilidade econômica e abertura à vida, segundo a vocação dos esposos. O matrimônio é caminho de santidade porque transforma o amor cotidiano em entrega concreta.",
      ], popups: [
        StudyDepthPopup(title: 'Consentimento matrimonial', body: "É o ato de vontade pelo qual os nubentes se entregam e se recebem para constituir o matrimônio. Sem consentimento verdadeiro, não há vínculo matrimonial válido.", reference: 'CIC 1625–1632; Código de Direito Canônico, cân. 1057'),
      ]),
    ]),
  ]),
  'm-historia-apostolica': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Fontes e organização da Igreja apostólica', paragraphs: [
      "A Igreja dos primeiros anos é conhecida sobretudo pelo livro dos Atos dos Apóstolos, pelas cartas de Paulo e por outras cartas do Novo Testamento. Esses textos não são crônicas neutras escritas de fora: são testemunhos de fé que registram acontecimentos, conflitos, decisões e interpretações teológicas. Por isso, o historiador precisa distinguir o que cada autor pretende comunicar, o contexto de sua comunidade e os dados que podem ser comparados com outras fontes.",
      "A expansão cristã não ocorreu como um movimento uniforme. Jerusalém permaneceu importante, mas Antioquia, Éfeso, Corinto e Roma tornaram-se centros de comunidades que se comunicavam por cartas, mensageiros e viagens missionárias. A unidade era preservada pela mesma fé em Cristo, pela fração do pão, pela oração e pela comunhão entre as Igrejas locais.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'O Concílio de Jerusalém e a missão aos gentios', paragraphs: [
        "Atos 15 apresenta uma decisão fundamental: os gentios que acolhiam o Evangelho não deveriam ser obrigados a assumir toda a legislação ritual judaica para pertencer à Igreja. O discernimento envolveu testemunho missionário, leitura das Escrituras, debate e decisão comunitária. A questão não era desprezar Israel, mas reconhecer como a salvação em Cristo alcançava os povos.",
        "O episódio mostra que a Igreja apostólica já enfrentava problemas de unidade e precisava discernir como conservar a fé recebida em novas situações. A missão universal exigiu decisões pastorais e doutrinais, e a comunhão não significou ausência de debate.",
      ], popups: [
        StudyDepthPopup(title: 'A Igreja em saída missionária', body: "Desde o início, a comunidade cristã compreendeu que a Ressurreição de Cristo deveria ser anunciada a todos os povos. A missão aos gentios não foi uma etapa secundária, mas parte da vocação apostólica.", reference: 'At 1,8; 15; Gl 2,1–10'),
      ]),
    ]),
  ]),
  'm-historia-perseguicoes': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Como compreender as perseguições pelas fontes antigas', paragraphs: [
      "As perseguições aos cristãos no Império Romano não foram uma política contínua, idêntica e aplicada com a mesma intensidade em todos os lugares. Houve momentos de hostilidade local, decisões de governadores, acusações populares e medidas imperiais mais amplas. A situação variava conforme a cidade, o período e a relação entre as autoridades e as comunidades cristãs.",
      "Cartas administrativas, atas de processos, relatos apologéticos e narrativas de martírio oferecem perspectivas diferentes. Plínio, governador da Bitínia, descreveu a Trajano como interrogava os acusados; autores cristãos registraram a memória dos mártires e a esperança que sustentava as comunidades. Ler essas fontes lado a lado ajuda a distinguir o testemunho histórico da elaboração litúrgica e espiritual posterior.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Martírio, culto e memória eclesial', paragraphs: [
        "O mártir é testemunha de Cristo que prefere permanecer fiel à fé a renunciar a ela sob ameaça. A Igreja não celebra a violência sofrida nem procura o sofrimento por si mesmo; celebra a fidelidade e a esperança na Ressurreição. A memória dos mártires foi preservada em orações, aniversários litúrgicos e relatos que fortaleceram outras comunidades.",
        "O culto dos mártires contribuiu para a compreensão da comunhão dos santos e da esperança cristã diante da morte. Ao estudar cada relato, é importante verificar sua proximidade com os acontecimentos, o gênero literário e a transmissão manuscrita, sem confundir tradição venerável com transcrição literal de um processo judicial.",
      ], popups: [
        StudyDepthPopup(title: 'Lapsi', body: "Termo latino usado para designar cristãos que cederam durante perseguições, por exemplo oferecendo sacrifícios exigidos pelas autoridades. A questão de sua reconciliação provocou debates pastorais sobre penitência e misericórdia.", reference: 'Cipriano de Cartago, De lapsis; CIC 817–822'),
      ]),
    ]),
  ]),
  'm-historia-concilios': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Por que a Igreja convoca concílios', paragraphs: [
      "Os concílios surgem quando a comunhão e a transmissão da fé exigem discernimento comum dos pastores. Desde os primeiros séculos, bispos reuniam-se para tratar de questões doutrinais, disciplinares e pastorais. A forma de convocação, a participação e a recepção das decisões variaram ao longo da história, mas a finalidade permaneceu ligada à unidade da fé e à edificação das Igrejas.",
      "Niceia, em 325, respondeu à controvérsia ariana e confessou que o Filho é consubstancial ao Pai. Constantinopla, em 381, aprofundou a confissão da fé trinitária. Éfeso, em 431, defendeu a unidade pessoal de Cristo e o título Theotokos; Calcedônia, em 451, confessou Cristo em duas naturezas, sem confusão nem divisão. Esses marcos não são apenas datas: respondem a perguntas concretas sobre quem é Jesus.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Definição, recepção e vida das Igrejas', paragraphs: [
        "Uma definição conciliar procura proteger a fé recebida, muitas vezes esclarecendo palavras que se tornaram necessárias por causa de controvérsias. O uso de um termo técnico não pretende substituir o Evangelho, mas impedir interpretações incompatíveis com o testemunho apostólico. Para compreender uma fórmula, é preciso estudar a pergunta à qual ela responde.",
        "A recepção de um concílio é o processo pelo qual suas decisões são reconhecidas, ensinadas e vividas nas Igrejas. Essa recepção pode envolver debates e dificuldades históricas. O estudo sério distingue o texto oficial, as reações de seus contemporâneos e a interpretação posterior do Magistério.",
      ], popups: [
        StudyDepthPopup(title: 'Homoousios', body: "Termo grego traduzido como consubstancial. No Credo de Niceia, afirma que o Filho possui a mesma natureza divina do Pai, contra a ideia de que seria uma criatura superior.", reference: 'Concílio de Niceia (325); CIC 242'),
      ]),
    ]),
  ]),
  'm-historia-padres': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Os Padres como leitores da Escritura e mestres da fé', paragraphs: [
      "Os Padres da Igreja são testemunhas antigas cuja doutrina, santidade de vida e reconhecimento eclesial contribuíram de modo decisivo para a transmissão da fé. Eles escreveram em contextos muito diferentes: perseguições, controvérsias trinitárias e cristológicas, organização das comunidades e desenvolvimento da vida litúrgica. Seus textos incluem homilias, cartas, tratados, comentários bíblicos e regras de vida.",
      "A leitura patrística não consiste em retirar frases isoladas para confirmar qualquer opinião atual. É preciso conhecer o problema discutido, o vocabulário de cada autor e a tradição que ele recebeu. A diversidade entre autores gregos e latinos revela uma riqueza de abordagens, sem eliminar a unidade da fé professada pela Igreja.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Antioquia, Alexandria e a interpretação bíblica', paragraphs: [
        "A tradição alexandrina frequentemente explorou a dimensão espiritual e tipológica da Escritura, enquanto autores ligados a Antioquia deram grande atenção ao sentido histórico e literário. Essas tendências não devem ser caricaturadas como oposição absoluta. Bons intérpretes de ambas as tradições procuraram reconhecer o sentido do texto e sua unidade com o mistério de Cristo.",
        "O estudo patrístico ajuda a perceber como a Igreja leu a Bíblia antes das divisões modernas entre disciplinas acadêmicas. Também mostra que a interpretação exige oração, inteligência, vida comunitária e atenção ao conjunto da fé, e não apenas a escolha de uma frase isolada.",
      ], popups: [
        StudyDepthPopup(title: 'Padres da Igreja', body: "Designação aplicada a testemunhas antigas reconhecidas por sua ortodoxia, santidade de vida e contribuição para a transmissão da fé. Entre os mais conhecidos estão Irineu, Atanásio, Basílio, Agostinho e João Crisóstomo.", reference: 'Dei Verbum, 8; Catecismo, 688'),
      ]),
    ]),
  ]),
  'm-historia-medieval': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Reformas, ensino e vida cristã no Ocidente medieval', paragraphs: [
      "A Idade Média não foi um período homogêneo nem uma simples interrupção da cultura antiga. Houve transformação das estruturas políticas, crescimento das cidades, circulação de manuscritos, fundação de escolas e universidades e desenvolvimento de novas formas de espiritualidade. Mosteiros e catedrais foram centros de oração, ensino, produção intelectual e assistência, embora também estivessem envolvidos em relações de poder próprias de sua época.",
      "Movimentos de reforma procuraram renovar a vida clerical e monástica, combater a simonia, afirmar a disciplina eclesiástica e aprofundar a formação. A reforma gregoriana, as escolas catedrais e as universidades surgiram em contextos diversos. A história precisa reconhecer tanto a contribuição cultural da Igreja quanto os conflitos, abusos e limites das instituições medievais.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Escolástica e o diálogo entre fé e razão', paragraphs: [
        "A escolástica desenvolveu métodos de ensino baseados na leitura de autoridades, na formulação de questões, na apresentação de objeções e na busca de respostas argumentadas. Autores como Anselmo, Tomás de Aquino e Boaventura procuraram mostrar que a fé não teme o uso rigoroso da razão, embora reconheçam que o mistério de Deus ultrapassa a capacidade humana.",
        "A universidade medieval contribuiu para organizar o estudo de teologia, direito, medicina e artes. Seu surgimento não foi obra de uma única pessoa ou instituição: resultou de comunidades de mestres e estudantes, privilégios eclesiásticos e civis e novas necessidades urbanas.",
      ], popups: [
        StudyDepthPopup(title: 'Escolástica', body: "Método intelectual medieval que procura esclarecer questões por meio de leitura, distinção conceitual, debate de objeções e argumentação. Seu objetivo era ordenar o conhecimento em diálogo com a fé.", reference: 'Tomás de Aquino, Suma Teológica, Prólogo'),
      ]),
    ]),
  ]),
  'm-historia-reformas': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Rupturas, respostas e renovação católica', paragraphs: [
      "A Reforma protestante do século XVI nasceu de uma combinação de debates teológicos, críticas a abusos, tensões políticas e transformações culturais. As controvérsias sobre autoridade, justificação, sacramentos e interpretação da Escritura provocaram divisões que se consolidaram em diferentes comunidades e tradições. Uma narrativa responsável não reduz tudo a um único protagonista nem trata todas as correntes reformadoras como se fossem idênticas.",
      "A Igreja Católica respondeu por meio de debates doutrinais, reformas disciplinares, novas formas de vida religiosa, renovação pastoral e do Concílio de Trento. A resposta não foi apenas defensiva: incluiu a formação do clero, a catequese, a reforma de ordens religiosas e a expansão missionária. Também é necessário distinguir definições doutrinais, decisões disciplinares e políticas dos governantes.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Unidade da Igreja e diálogo ecumênico', paragraphs: [
        "As divisões históricas não anulam o Batismo e os elementos de santificação presentes em outras comunidades cristãs. O movimento ecumênico procura restaurar a unidade visível querida por Cristo, sem tratar a verdade doutrinal como algo negociável. O diálogo exige conhecer com precisão as posições de cada tradição e reconhecer com humildade as responsabilidades históricas.",
        "A reconciliação não depende de apagar diferenças nem de relativizar os sacramentos e o ministério apostólico. Ela requer oração, estudo, conversão e busca paciente da comunhão. A Igreja Católica afirma que a unidade é dom de Deus e também tarefa de todos os batizados.",
      ], popups: [
        StudyDepthPopup(title: 'Ecumenismo', body: "É o conjunto de iniciativas e relações voltadas à busca da unidade entre os cristãos. Não equivale ao diálogo inter-religioso, que envolve tradições religiosas diferentes.", reference: 'Unitatis Redintegratio, 1–4'),
      ]),
    ]),
  ]),
  'm-historia-contemporanea': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A Igreja entre os séculos XIX e XXI', paragraphs: [
      "A Igreja contemporânea enfrentou revoluções políticas, secularização, industrialização, mudanças sociais, guerras mundiais e novas formas de comunicação. O Magistério aprofundou a reflexão sobre liberdade religiosa, relação entre Igreja e Estado, questão operária, paz, desenvolvimento, missão e dignidade humana. Essas respostas não surgiram de uma única vez: foram formuladas em documentos sucessivos e em diálogo com acontecimentos concretos.",
      "O Concílio Vaticano II reuniu bispos de todo o mundo e procurou renovar a vida e a missão da Igreja sem abandonar a fé apostólica. Seus documentos trataram da liturgia, da Revelação, da Igreja, da missão, do ecumenismo, da liberdade religiosa e da presença cristã na sociedade. A recepção conciliar continua a exigir leitura integral, formação e discernimento.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'A recepção do Concílio no mundo atual', paragraphs: [
        "A aplicação do Concílio ocorreu em contextos nacionais muito diferentes. A reforma litúrgica, a renovação bíblica, o diálogo ecumênico e a participação dos leigos são temas conciliares que exigem conhecer os textos oficiais e as normas posteriores. Práticas locais não devem ser automaticamente atribuídas ao Concílio sem verificar sua origem e seu fundamento.",
        "A missão da Igreja permanece anunciar Cristo, celebrar os sacramentos e servir à dignidade humana. O diálogo com a sociedade não significa aceitar toda corrente cultural, assim como a fidelidade à tradição não exige recusar toda mudança legítima. O discernimento cristão procura uma renovação enraizada na continuidade da fé.",
      ], popups: [
        StudyDepthPopup(title: 'Aggiornamento', body: "Termo italiano associado à intenção de renovação pastoral do Concílio Vaticano II. Não significa adaptar a fé a qualquer moda, mas apresentá-la de modo inteligível e missionário em cada época.", reference: 'João XXIII, discurso de abertura do Vaticano II; Sacrosanctum Concilium'),
      ]),
    ]),
  ]),
  'm-historia-imperio': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'O cristianismo público e os novos desafios do século IV', paragraphs: [
      "A liberdade concedida aos cristãos alterou a relação entre Igreja e sociedade, mas não eliminou imediatamente as disputas religiosas. A proteção imperial permitiu construir basílicas, convocar concílios e reorganizar comunidades; ao mesmo tempo, criou o risco de que interesses políticos interferissem em decisões eclesiais. A proximidade entre bispos e governantes produziu oportunidades pastorais e tensões que continuariam por muitos séculos.",
      "A distinção entre liberdade de culto, favorecimento imperial e religião oficial é essencial. O acordo associado a Constantino e Licínio em 313 concedeu liberdade e restituição de bens; o cristianismo niceno recebeu condição de religião oficial do Império sob Teodósio I, em 380. Essas datas representam mudanças diferentes e não devem ser confundidas.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'A controvérsia ariana e a unidade da fé', paragraphs: [
        "A controvérsia ariana levantou uma pergunta central: o Filho é verdadeiramente Deus ou uma criatura, ainda que superior a todas as outras? A resposta de Niceia protegeu a confissão cristã de que a salvação vem do próprio Deus: se o Filho não fosse plenamente divino, não poderia revelar o Pai nem comunicar a vida divina. A controvérsia continuou depois do concílio, mostrando que uma definição exige recepção e formação.",
        "Bispos, imperadores e comunidades assumiram posições diferentes, e o conflito não pode ser reduzido a uma luta simples entre ortodoxos e políticos. A história mostra como a linguagem teológica, a disciplina e o poder imperial se encontraram em circunstâncias concretas.",
      ], popups: [
        StudyDepthPopup(title: 'Edito de Tessalônica', body: "Medida promulgada em 380 por Teodósio I e seus coimperadores, associada ao reconhecimento oficial da fé nicena como norma religiosa imperial.", reference: 'Codex Theodosianus, XVI, 1, 2 (380)'),
      ]),
    ]),
  ]),
  'm-historia-primado': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'O ministério de Pedro na comunhão dos bispos', paragraphs: [
      "A doutrina católica sobre o primado romano está ligada à missão que Cristo confiou a Pedro e à continuidade do ministério apostólico na Igreja. O Novo Testamento apresenta Pedro em posição de destaque, mas também mostra a responsabilidade colegial dos apóstolos e a participação de outros líderes na missão. A compreensão católica do primado deve considerar ambos os aspectos.",
      "Os testemunhos dos primeiros séculos mostram que a Igreja de Roma era reconhecida como uma referência importante de comunhão e de fidelidade apostólica. A linguagem utilizada por Clemente, Inácio e Irineu precisa ser lida no contexto das estruturas eclesiais antigas, sem projetar sobre o século I todas as formas jurídicas que se desenvolveriam posteriormente.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Primado e colegialidade: serviços que se relacionam', paragraphs: [
        "O primado do bispo de Roma e a colegialidade episcopal não são princípios rivais. O Papa é princípio visível e perpétuo de unidade; os bispos, em comunhão com ele, exercem responsabilidade real sobre as Igrejas particulares e sobre a Igreja universal. A comunhão exige que a autoridade sirva à unidade, à fé e à caridade, não ao prestígio pessoal.",
        "A história do primado inclui testemunhos teológicos, decisões conciliares, disputas políticas e diferentes modos de exercer a autoridade. Para estudar o tema, é preciso separar a doutrina sobre o ministério petrino de práticas históricas contingentes e de conflitos entre governantes.",
      ], popups: [
        StudyDepthPopup(title: 'Colegialidade episcopal', body: "É a comunhão e responsabilidade conjunta dos bispos, que exercem seu ministério em unidade entre si e com o bispo de Roma. Não elimina a autoridade própria de cada bispo em sua Igreja particular.", reference: 'Lumen Gentium, 22–23'),
      ]),
    ]),
  ]),
  'm-historia-oriente': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Diversidade oriental e caminhos de reconciliação', paragraphs: [
      "As tradições orientais cristãs desenvolveram liturgias, espiritualidades, disciplinas e formas de organização próprias. A tradição bizantina, a siríaca, a alexandrina, a armênia e outras não são variações superficiais de uma única cultura: possuem histórias e patrimônios teológicos que enriquecem a Igreja. A unidade cristã dos primeiros séculos não exigia uniformidade ritual.",
      "As separações posteriores envolveram controvérsias cristológicas, rivalidades imperiais, disputas sobre jurisdição e diferenças culturais. O marco de 1054 não explica sozinho o afastamento entre Roma e Constantinopla; o saque de Constantinopla em 1204 agravou uma ferida já profunda. O diálogo ecumênico procura recuperar a comunhão sem apagar a memória dos acontecimentos.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Igrejas católicas orientais e ortodoxas', paragraphs: [
        "As Igrejas católicas orientais estão em plena comunhão com o bispo de Roma e preservam tradições litúrgicas, teológicas e disciplinares próprias. As Igrejas ortodoxas não estão em plena comunhão com Roma, mas conservam sucessão apostólica, sacramentos e uma rica tradição espiritual. Não se deve tratar todo o Oriente cristão como se fosse uma única instituição.",
        "O diálogo católico-ortodoxo procura esclarecer questões sobre primado, sinodalidade e história das separações. A unidade desejada não significa latinizar as Igrejas orientais, mas reconhecer a legitimidade de tradições diversas dentro da mesma fé apostólica.",
      ], popups: [
        StudyDepthPopup(title: 'Sinodalidade', body: "É a dimensão da vida e do discernimento eclesial que envolve caminhar juntos, escutar, deliberar e assumir responsabilidades em comunhão. Sua expressão varia conforme a tradição e a estrutura da Igreja.", reference: 'Lumen Gentium, 22–23; Orientalium Ecclesiarum'),
      ]),
    ]),
  ]),
  'm-historia-missoes-medievais': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Tradução, liturgia e formação de Igrejas locais', paragraphs: [
      "A evangelização medieval teve maior profundidade quando a mensagem cristã foi anunciada na língua e na cultura dos povos. A missão de Cirilo e Metódio entre os eslavos é exemplo importante: a tradução litúrgica e bíblica permitiu que comunidades locais participassem da oração e da formação cristã em seu próprio idioma. A adaptação exigia discernimento sobre o que podia variar e sobre o conteúdo essencial da fé.",
      "A formação de Igrejas locais dependia de mais do que a conversão de um governante. Era necessário formar ministros, organizar a liturgia, transmitir a Escritura, acompanhar famílias e criar comunidades estáveis. O processo foi gradual e encontrou resistências, conflitos políticos e limites culturais; não deve ser descrito como uma expansão uniforme ou inevitavelmente pacífica.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Inculturação antes da linguagem moderna', paragraphs: [
        "A inculturação procura anunciar o Evangelho de modo que ele seja compreendido e vivido por um povo, sem confundir a fé com uma cultura estrangeira. A tradução da Escritura, a música, a arte e as formas de oração podem assumir expressões locais, desde que permaneçam fiéis à fé e à comunhão eclesial.",
        "A história missionária permite observar experiências bem-sucedidas e também tensões. Uma adaptação pode ser rejeitada por razões disciplinares, políticas ou teológicas; por isso, é importante estudar os argumentos e os documentos de cada época antes de emitir um juízo simplificador.",
      ], popups: [
        StudyDepthPopup(title: 'Igreja local', body: "É a comunidade cristã reunida em torno de seu bispo e em comunhão com as demais Igrejas. A missão procura formar comunidades enraizadas na própria cultura e unidas à Igreja universal.", reference: 'Ad Gentes, 19–22; Christus Dominus, 11'),
      ]),
    ]),
  ]),
  'm-historia-cruzadas': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Fontes, motivações e avaliação histórica das cruzadas', paragraphs: [
      "As cruzadas precisam ser estudadas a partir de fontes diversas: cartas papais, crônicas latinas e orientais, relatos muçulmanos, registros urbanos e testemunhos de peregrinos. Cada fonte possui um ponto de vista e uma finalidade. A convocação de 1095, por exemplo, foi recebida em sociedades marcadas por espiritualidade penitencial, conflitos territoriais, insegurança de rotas e tensões entre poderes cristãos.",
      "Nenhuma motivação isolada explica todos os participantes ou todas as campanhas. Fé, penitência, honra, interesses dinásticos, busca de terras e oportunidades econômicas podiam se misturar. Reconhecer essa diversidade não justifica massacres, ataques contra comunidades judaicas ou cristãs orientais e abusos cometidos em nome da religião.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'A crítica das fontes e a purificação da memória', paragraphs: [
        "Uma avaliação responsável distingue o objetivo declarado de uma expedição, as decisões concretas de seus líderes e as consequências para as populações atingidas. O saque de Constantinopla em 1204 mostra que uma campanha convocada sob linguagem religiosa podia desviar-se profundamente de sua finalidade e produzir uma ferida duradoura entre cristãos.",
        "A memória histórica deve evitar tanto a glorificação acrítica quanto a condenação indiferenciada de séculos inteiros. O cristão reconhece a dignidade das vítimas, examina responsabilidades e procura aprender com os erros para promover paz, liberdade religiosa e respeito entre os povos.",
      ], popups: [
        StudyDepthPopup(title: 'Purificação da memória', body: "Expressão usada para indicar o reconhecimento honesto de culpas, omissões e feridas históricas, sem apagar o contexto nem transformar o passado em arma contra pessoas de outras épocas.", reference: 'Comissão Teológica Internacional, Memória e Reconciliação (2000)'),
      ]),
    ]),
  ]),
  'm-historia-trento': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Doutrina, disciplina e renovação pastoral', paragraphs: [
      "As decisões de Trento podem ser estudadas em dois grandes planos. No doutrinal, o Concílio esclareceu questões sobre Escritura e Tradição, pecado original, justificação, sacramentos, Eucaristia, Ordem e outros pontos debatidos na Reforma. No disciplinar e pastoral, procurou corrigir abusos, fortalecer a residência dos bispos, melhorar a pregação e organizar a formação do clero.",
      "Esses planos se relacionam, mas não devem ser confundidos. Uma definição dogmática declara uma verdade da fé; uma norma disciplinar regula a vida eclesial em determinado contexto e pode ser reformada pela autoridade competente. Conhecer essa diferença impede tratar toda medida histórica como doutrina imutável ou reduzir o Concílio a uma reação política.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Seminários, catequese e reforma da vida clerical', paragraphs: [
        "A determinação de estabelecer seminários procurou oferecer formação espiritual, intelectual e pastoral mais consistente aos futuros sacerdotes. A renovação também envolveu catecismos, missões populares, reforma de ordens religiosas e novas iniciativas educativas. A aplicação foi desigual e dependeu das condições de cada diocese e reino.",
        "O período posterior ao Concílio é conhecido como Reforma Católica, embora a expressão Contrarreforma também apareça na historiografia. A primeira destaca a renovação interna; a segunda enfatiza a resposta ao protestantismo. As duas perspectivas iluminam aspectos diferentes, e uma leitura abrangente considera ambas.",
      ], popups: [
        StudyDepthPopup(title: 'Seminário', body: "Instituição destinada à formação dos candidatos ao sacerdócio. A disciplina tridentina fortaleceu a formação organizada do clero diocesano, com estudo, vida espiritual e preparação pastoral.", reference: 'Concílio de Trento, Sessão XXIII, Decreto de Reforma, cân. 18'),
      ]),
    ]),
  ]),
  'm-historia-missoes-modernas': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Evangelização, colonização e defesa da dignidade humana', paragraphs: [
      "As missões modernas ocorreram em meio à expansão marítima e à formação de impérios coloniais. Missionários dependiam, em muitos lugares, de rotas, autoridades e estruturas criadas pela colonização, mas não formavam um bloco uniforme. Houve defensores dos povos submetidos, agentes que denunciaram abusos, iniciativas de educação e tradução, e também participação e silêncio diante de injustiças.",
      "O estudo precisa dar atenção aos povos evangelizados como sujeitos da história, e não apenas como destinatários passivos. Línguas, costumes, lideranças locais e formas de resistência influenciaram a recepção do cristianismo. A avaliação moral deve distinguir o anúncio do Evangelho, a imposição de estruturas coloniais e os atos concretos de cada agente.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Francisco de Vitória, Las Casas e a liberdade dos povos', paragraphs: [
        "Debates teológicos e jurídicos dos séculos XVI e XVII procuraram responder se os povos indígenas possuíam verdadeira autoridade sobre suas terras e comunidades e quais limites deveriam ser impostos à conquista. Autores como Francisco de Vitória questionaram títulos que justificavam a dominação, enquanto Bartolomé de las Casas denunciou violências contra populações indígenas.",
        "Esses testemunhos não significam que toda a ação eclesial tenha sido coerente com os princípios defendidos. Eles mostram que a tradição católica também gerou instrumentos críticos contra a exploração e que a dignidade humana deve ser aplicada inclusive quando isso contraria interesses políticos e econômicos.",
      ], popups: [
        StudyDepthPopup(title: 'Inculturação', body: "É o processo pelo qual o Evangelho se enraíza numa cultura e nela encontra expressões legítimas, sem perder sua identidade. Não equivale a aceitar indiscriminadamente toda prática cultural.", reference: 'Ad Gentes, 22; Evangelii Gaudium, 115–118'),
      ]),
    ]),
  ]),
  'm-historia-social': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Princípios permanentes da doutrina social católica', paragraphs: [
      "A doutrina social da Igreja não é um sistema partidário nem uma proposta técnica única para organizar a economia. Ela oferece princípios morais para avaliar relações de trabalho, propriedade, autoridade, participação, desenvolvimento e paz. A dignidade da pessoa humana é seu fundamento; o bem comum, a solidariedade e a subsidiariedade orientam a vida social e as instituições.",
      "Esses princípios precisam ser considerados em conjunto. A solidariedade pede compromisso real com os vulneráveis; a subsidiariedade impede que instâncias superiores retirem responsabilidades que podem ser exercidas por pessoas e comunidades menores; o destino universal dos bens recorda que a propriedade possui função social. Nenhum deles autoriza tratar o ser humano como instrumento do Estado, do mercado ou de uma ideologia.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'Julgar os totalitarismos à luz da dignidade humana', paragraphs: [
        "A Igreja rejeita sistemas que negam a transcendência da pessoa, suprimem a liberdade religiosa ou submetem toda a vida social a um poder absoluto. O exame histórico precisa estudar documentos e decisões concretas, distinguindo regimes, períodos e responsabilidades. Também deve reconhecer cristãos que resistiram e aqueles que falharam em proteger os perseguidos.",
        "A doutrina social chama a construir uma ordem política na qual a autoridade seja limitada pelo direito, o bem comum seja buscado e a consciência possa agir livremente. A crítica a um totalitarismo não exige idealizar os adversários nem ignorar injustiças cometidas por outros sistemas.",
      ], popups: [
        StudyDepthPopup(title: 'Subsidiariedade', body: "Princípio segundo o qual uma instância superior não deve retirar de pessoas, famílias e comunidades menores aquilo que elas podem realizar por si, mas deve apoiá-las quando necessário.", reference: 'Quadragesimo Anno, 79–80; CIC 1883–1885'),
      ]),
    ]),
  ]),
  'm-historia-vaticano-documentos': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Ler os documentos conciliares em seu gênero e contexto', paragraphs: [
      "Os dezesseis documentos do Vaticano II não possuem todos o mesmo gênero nem a mesma função. As constituições apresentam ensinamentos fundamentais; os decretos orientam áreas específicas da vida e da missão; as declarações abordam questões particulares em relação à doutrina católica. A autoridade e o peso de cada passagem devem ser compreendidos a partir do texto, do contexto e da intenção dos padres conciliares.",
      "Uma leitura cuidadosa começa pelo parágrafo integral, observa as referências bíblicas e patrísticas, identifica a questão pastoral ou doutrinal e acompanha os documentos posteriores que receberam ou desenvolveram o ensinamento. Não é adequado atribuir ao Concílio uma interpretação local sem verificar o que os textos realmente dizem.",
    ], subLessons: [
      StudyDepthSubLesson(title: 'As quatro constituições e seus eixos', paragraphs: [
        "Sacrosanctum Concilium trata da liturgia e de sua renovação; Lumen Gentium desenvolve o mistério da Igreja, o Povo de Deus, a hierarquia, os leigos e a vocação universal à santidade; Dei Verbum apresenta a doutrina católica sobre a Revelação, a Escritura e a Tradição; Gaudium et Spes reflete sobre a presença da Igreja no mundo contemporâneo.",
        "Essas constituições devem ser lidas em conjunto. A Igreja que celebra é a mesma que escuta a Palavra, vive em comunhão e se dirige ao mundo para anunciar Cristo. Separar uma constituição das outras pode produzir uma compreensão parcial do Concílio e de sua intenção pastoral.",
      ], popups: [
        StudyDepthPopup(title: 'Constituição dogmática e pastoral', body: "O gênero de um documento indica sua finalidade e seu modo de ensinar. Dei Verbum e Lumen Gentium são constituições dogmáticas; Gaudium et Spes é pastoral. Essa distinção não significa que uma seja doutrinal e a outra não possua ensinamentos de fé.", reference: 'Vaticano II, coleção dos 16 documentos'),
      ]),
    ]),
  ]),
};


/// Terceira camada editorial das aulas: leitura guiada, contexto e aplicações.
/// Cada entrada acrescenta um capítulo, uma subaula e uma explicação referenciada.
const Map<String, StudyLessonDepth> additionalStudyLessonDepth = {
  'm-credo-l1': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'O Credo como mapa da história da salvação', paragraphs: [
      "A ordem do Credo acompanha a própria história da salvação. Primeiro, a Igreja confessa o Pai, origem da criação; depois, o Filho, que entrou na história humana para nos salvar; em seguida, o Espírito Santo, que santifica e conduz a Igreja. A profissão termina olhando para a comunhão dos santos, o perdão, a ressurreição e a vida eterna. Não se trata de uma sequência de assuntos independentes, mas de uma única obra do Deus trino.",
      "Ao estudar cada artigo, convém perguntar o que a afirmação revela sobre Deus, como se relaciona com a pessoa de Cristo e que consequência traz para a vida cristã. A fé não exige que o fiel compreenda plenamente o mistério, mas pede que procure entendê-lo com honestidade, evitando transformar palavras sagradas em fórmulas repetidas sem atenção."
    ], subLessons: [
      StudyDepthSubLesson(title: 'Professar a fé dentro da comunidade', paragraphs: [
        "A profissão individual nunca é isolada da Igreja. O cristão diz creio, mas aprende a crer com uma comunidade que recebeu o Evangelho dos apóstolos. Na liturgia, a voz de cada pessoa se une à de gerações anteriores e à dos fiéis espalhados pelo mundo. Essa dimensão eclesial não elimina a responsabilidade pessoal; oferece a ela uma memória, uma linguagem e uma companhia.",
        "A catequese deve conduzir da memorização à compreensão. É útil relacionar cada artigo com passagens bíblicas, explicações do Catecismo e questões reais da existência: sofrimento, liberdade, perdão, morte e esperança."
      ], popups: [
        StudyDepthPopup(title: 'Símbolo da fé', body: "Símbolo é uma profissão breve e comum que reúne os elementos essenciais da fé recebida. Sua função é preservar a unidade da confissão cristã e servir à catequese e à liturgia, sem pretender esgotar o mistério de Deus.", reference: 'CIC 185–197; Rito do Batismo; Credo Niceno-Constantinopolitano')
      ])
    ])
  ]),
  'm-credo-l2': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Como os sacramentos acompanham a vida inteira', paragraphs: [
      "A vida sacramental não é uma coleção de cerimônias desconectadas. O Batismo inaugura a existência cristã; a Confirmação fortalece a participação na missão; a Eucaristia alimenta a comunhão; a Penitência restaura quem caiu; a Unção sustenta na enfermidade; a Ordem e o Matrimônio configuram vocações de serviço. A graça de Cristo alcança diferentes momentos da vida e forma um povo unido.",
      "A celebração sacramental possui uma dimensão pessoal e outra comunitária. Ninguém recebe a graça para viver fechado em si mesmo: cada sacramento incorpora ou aprofunda a relação com a Igreja e envia o fiel a uma vida de caridade. Por isso, a preparação, a participação litúrgica e a vida posterior à celebração são partes de um mesmo caminho."
    ], subLessons: [
      StudyDepthSubLesson(title: 'Preparação, celebração e fruto espiritual', paragraphs: [
        "A preparação ajuda a compreender o sinal, a professar a fé e a aproximar-se com liberdade. A celebração segue os livros litúrgicos da Igreja, porque os sacramentos não são propriedade de quem preside ou organiza. Depois, os frutos devem aparecer na oração, na conversão, na unidade e no serviço.",
        "A eficácia do sacramento vem de Cristo, mas a pessoa pode acolher a graça com maior ou menor abertura. Isso explica por que a Igreja recomenda formação, disposição interior e participação consciente, sem transformar os sacramentos em prêmio por perfeição moral."
      ], popups: [
        StudyDepthPopup(title: 'Economia sacramental', body: "É o modo pelo qual Cristo comunica sua obra salvadora à Igreja por sinais sensíveis. A liturgia sacramental une gesto, palavra, fé e ação do Espírito, fazendo a Igreja participar do mistério pascal.", reference: 'CIC 1076; 1113–1134; Sacrosanctum Concilium 5–7')
      ])
    ])
  ]),
  'm-credo-l3': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Reconciliação, cura e continuidade da conversão', paragraphs: [
      "O perdão sacramental não encerra a conversão como se o fiel tivesse concluído definitivamente seu caminho. A absolvição reconcilia com Deus e com a Igreja, mas a vida cristã continua exigindo vigilância, reparação e crescimento nas virtudes. A pessoa aprende a reconhecer padrões de pecado, procurar ajuda quando necessário e reconstruir a confiança com aqueles que foram feridos.",
      "A Unção dos Enfermos revela outra dimensão da misericórdia: Deus permanece próximo quando a saúde, a autonomia e as certezas humanas ficam abaladas. A Igreja não promete que todo sofrimento desaparecerá, mas pede a graça de enfrentar a provação unidos a Cristo, com esperança, cuidado e dignidade."
    ], subLessons: [
      StudyDepthSubLesson(title: 'Acompanhamento espiritual e responsabilidade', paragraphs: [
        "A confissão não deve ser confundida com uma conversa informal nem usada para obter conselhos sobre todas as áreas da vida. O sacramento tem uma estrutura própria: contrição, confissão, absolvição e satisfação. O acompanhamento espiritual pode ajudar a discernir hábitos e decisões, respeitando a liberdade e a consciência do fiel.",
        "No cuidado dos enfermos, a comunidade deve evitar tanto o abandono quanto a pressão religiosa. É necessário escutar a pessoa, respeitar suas condições, chamar o sacerdote quando ela desejar ou quando houver necessidade pastoral e manter o cuidado médico e familiar."
      ], popups: [
        StudyDepthPopup(title: 'Satisfação sacramental', body: "A penitência recebida após a confissão não compra o perdão. É um sinal de conversão e uma resposta concreta à graça, orientada à reparação possível dos danos e ao fortalecimento contra o pecado.", reference: 'CIC 1459–1460; 1491')
      ])
    ])
  ]),
  'm-credo-l4': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Vocação, sacramento e serviço da comunhão', paragraphs: [
      "Ordem e Matrimônio são chamados sacramentos a serviço da comunhão porque edificam o povo de Deus por caminhos diferentes. O ministro ordenado serve à Palavra, aos sacramentos e à condução pastoral; os esposos testemunham a aliança fiel de Cristo e da Igreja e constroem uma comunidade familiar aberta à vida e à educação dos filhos. Nenhuma vocação existe para conferir superioridade.",
      "A vocação cristã precisa ser discernida com liberdade, oração, formação e responsabilidade. O desejo pessoal é importante, mas não basta: é necessário reconhecer dons, deveres, condições concretas e a confirmação da Igreja. O discernimento não elimina dificuldades; ajuda a assumir compromissos reais e a perseverar neles."
    ], subLessons: [
      StudyDepthSubLesson(title: 'A autoridade cristã tem forma de serviço', paragraphs: [
        "O Evangelho apresenta Jesus lavando os pés dos discípulos e ensinando que quem exerce autoridade deve servir. Essa lógica vale para os ministros ordenados e para a vida familiar. Liderar, ensinar e decidir na comunidade não significa dominar, mas procurar o bem daqueles que foram confiados ao próprio cuidado.",
        "A missão dos esposos também é eclesial. A fidelidade, a educação dos filhos, a hospitalidade e a solidariedade tornam a família um lugar concreto de testemunho. A Igreja deve acompanhar famílias reais, inclusive as que atravessam crises, com verdade, prudência e misericórdia."
      ], popups: [
        StudyDepthPopup(title: 'Sacramentos de serviço', body: "Ordem e Matrimônio são orientados à salvação dos outros. Contribuem para a edificação do povo de Deus e para a missão eclesial, cada um segundo sua natureza sacramental e sua vocação própria.", reference: 'CIC 1534–1535; Lumen Gentium 11')
      ])
    ])
  ]),
  'm-mandamentos-l1': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A lei moral na aliança e na liberdade', paragraphs: [
      "A Lei bíblica deve ser lida dentro da relação de aliança. Deus liberta, chama e ensina seu povo a viver de modo coerente com o dom recebido. Os mandamentos não são uma tentativa de comprar o favor divino; são caminhos que protegem a comunhão e educam a liberdade. Essa perspectiva impede reduzir a moral católica a uma lista de proibições sem ligação com o amor.",
      "A lei moral também exige interpretação prudente. O fiel deve conhecer o sentido do preceito, distinguir o princípio permanente das circunstâncias históricas e examinar como suas escolhas afetam outras pessoas. A consciência não cria o bem e o mal por preferência; procura reconhecer a verdade moral e aplicá-la a situações concretas."
    ], subLessons: [
      StudyDepthSubLesson(title: 'A letra, o espírito e a formação da consciência', paragraphs: [
        "O estudo dos mandamentos começa pelo texto bíblico e continua com a leitura de Jesus, que revela sua profundidade no Sermão da Montanha. A intenção, os desejos e as disposições interiores importam porque a ação exterior nasce do coração. Isso não significa ignorar os atos concretos, mas compreender sua raiz.",
        "A formação moral inclui Escritura, Catecismo, oração, virtudes, exame de consciência e diálogo com pessoas prudentes. Uma consciência bem formada não é aquela que nunca sente dúvida, mas aquela que procura a verdade e aceita corrigir seus juízos."
      ], popups: [
        StudyDepthPopup(title: 'Consciência bem formada', body: "A consciência é o juízo da razão pelo qual a pessoa reconhece a qualidade moral de um ato concreto. Ela deve ser educada pela Palavra de Deus, pela oração, pelo ensinamento da Igreja e pela prudência.", reference: 'CIC 1776–1785')
      ])
    ])
  ]),
  'm-mandamentos-l2': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A medida cristã do amor', paragraphs: [
      "O mandamento novo não substitui o amor a Deus e ao próximo por uma emoção intensa. Jesus oferece a própria vida como medida: amar é procurar o bem do outro, permanecer fiel, servir e perdoar sem chamar o mal de bem. A cruz mostra que a caridade pode custar, mas a Ressurreição impede que ela seja entendida como derrota ou passividade.",
      "O amor cristão precisa tornar-se concreto nas relações familiares, no trabalho, na comunidade e na vida social. Não se limita às pessoas de quem gostamos. Inclui o respeito ao adversário, o cuidado com os vulneráveis, a recusa da vingança e a construção da justiça. Por isso, a caridade precisa caminhar com a verdade e com a prudência."
    ], subLessons: [
      StudyDepthSubLesson(title: 'Correção fraterna e perdão', paragraphs: [
        "Perdoar não significa negar o dano nem impedir que a justiça proteja quem foi ferido. A reconciliação exige verdade, arrependimento e, quando possível, reparação. Em algumas situações, limites e medidas de proteção são necessários. A caridade não obriga a permanecer em situações abusivas ou perigosas.",
        "A correção fraterna deve começar pela humildade e pela verificação dos fatos. Seu objetivo é recuperar o irmão, não humilhá-lo. A pessoa que corrige também precisa estar disposta a reconhecer seus próprios erros e a escutar."
      ], popups: [
        StudyDepthPopup(title: 'Caridade e verdade', body: "A caridade cristã procura o bem integral da pessoa. Por isso, não é conivência com o mal nem dureza que destrói; exige verdade, misericórdia, justiça e prudência.", reference: 'Mt 18,15–17; Ef 4,15; CIC 1822–1829')
      ])
    ])
  ]),
  'm-mandamentos-l3': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Discernir antes de agir', paragraphs: [
      "A consciência moral não funciona como uma voz infalível que dispensa estudo. Ela formula um juízo prático, e esse juízo pode errar quando a pessoa desconhece princípios, se deixa levar por preconceitos ou evita deliberadamente a verdade. Por isso, a consciência deve ser formada e examinada com paciência, sem escrúpulo paralisante e sem autoconfiança irresponsável.",
      "O exame de consciência é um exercício de memória diante de Deus. Não consiste em produzir culpa artificial, mas em reconhecer graças recebidas, escolhas concretas, omissões e danos causados. A oração ajuda a olhar a própria vida sem máscaras e a escolher um passo real de conversão."
    ], subLessons: [
      StudyDepthSubLesson(title: 'Prudência: escolher os meios adequados', paragraphs: [
        "A prudência permite discernir o que convém fazer em circunstâncias específicas. Ela considera o fim bom, os meios disponíveis, as consequências previsíveis e os deveres envolvidos. Não é medo de decidir, mas inteligência prática a serviço do bem.",
        "Uma decisão prudente pode exigir tempo, conselho e informação. Em situações complexas, a pessoa deve evitar julgamentos precipitados e procurar orientação competente, mantendo a responsabilidade própria e o respeito à dignidade de todos os envolvidos."
      ], popups: [
        StudyDepthPopup(title: 'Juízo da consciência', body: "É a conclusão prática pela qual a razão reconhece se uma ação concreta deve ser realizada ou evitada. O juízo precisa considerar a lei moral, os fatos e as circunstâncias.", reference: 'CIC 1777–1782; 1806')
      ])
    ])
  ]),
  'm-mandamentos-l4': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A conversão como caminho de vida', paragraphs: [
      "A doutrina católica distingue a gravidade objetiva de um ato e a responsabilidade subjetiva da pessoa. Conhecimento, liberdade, intenção e circunstâncias influenciam a imputabilidade, mas não transformam o mal em bem. Essa distinção serve para ensinar com rigor e, ao mesmo tempo, evitar que se pretenda conhecer o interior de outra pessoa.",
      "O anúncio cristão nunca termina na denúncia do pecado. Jesus chama à conversão e oferece misericórdia, mas também envia a uma vida transformada. A esperança do perdão não autoriza adiar indefinidamente a mudança; ela permite começar de novo, procurar os sacramentos, reparar danos e crescer com perseverança."
    ], subLessons: [
      StudyDepthSubLesson(title: 'A luta contra hábitos e ocasiões de pecado', paragraphs: [
        "A conversão costuma exigir decisões pequenas e constantes: afastar-se de ocasiões que favorecem o pecado, pedir ajuda, reorganizar o uso do tempo, reparar uma injustiça e cultivar virtudes opostas ao hábito destrutivo. A graça não substitui a colaboração humana; torna possível uma liberdade renovada.",
        "O acompanhamento espiritual e, em determinadas situações, a ajuda profissional podem auxiliar no enfrentamento de padrões persistentes. A pessoa não deve confundir fraqueza, sofrimento psíquico e culpa moral; cada realidade exige discernimento cuidadoso."
      ], popups: [
        StudyDepthPopup(title: 'Pecado mortal e venial', body: "A tradição distingue pecados mortais, que rompem a caridade quando há matéria grave, pleno conhecimento e consentimento deliberado, e pecados veniais, que a ferem sem destruí-la. A avaliação da responsabilidade pessoal requer prudência.", reference: 'CIC 1854–1864')
      ])
    ])
  ]),
  'm-maria-l1': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Maria dentro do mistério de Cristo', paragraphs: [
      "A leitura católica dos textos marianos começa pela identidade de Jesus. Maria é importante porque o Filho eterno assumiu dela a verdadeira humanidade e porque sua resposta de fé participa concretamente da história da salvação. Os Evangelhos não a apresentam como origem da divindade de Cristo nem como personagem independente de sua missão.",
      "A anunciação, a visitação, Caná, a cruz e a oração com os discípulos mostram diferentes dimensões de sua vocação. Ela acolhe a Palavra, serve, intercede, permanece junto ao Filho e participa da espera da Igreja. Cada passagem precisa ser lida em seu contexto, sem transformar detalhes narrativos em afirmações que o texto não faz."
    ], subLessons: [
      StudyDepthSubLesson(title: 'A fé de Maria e a fé da Igreja', paragraphs: [
        "Maria responde com liberdade à iniciativa divina. Seu fiat não é resignação passiva: é acolhida consciente de uma missão que envolve riscos, deslocamento e perseverança. Sua fé cresce no caminho e permanece mesmo quando não compreende tudo imediatamente.",
        "A Igreja contempla em Maria uma imagem da própria vocação: ouvir a Palavra, acolher Cristo, permanecer fiel e servir. A devoção mariana é saudável quando conduz ao Evangelho e não ocupa o lugar da adoração devida somente a Deus."
      ], popups: [
        StudyDepthPopup(title: 'Fiat de Maria', body: "Fiat é a palavra latina tradicional para o sim de Maria na anunciação. Expressa sua acolhida livre da Palavra e sua disponibilidade para a missão recebida de Deus.", reference: 'Lc 1,26–38; Lumen Gentium 56')
      ])
    ])
  ]),
  'm-maria-l2': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Os dogmas marianos e a cristologia', paragraphs: [
      "Os dogmas marianos não são privilégios isolados que afastam Maria da humanidade. Cada definição protege uma verdade sobre Cristo e sobre a salvação. A maternidade divina afirma a unidade pessoal de Jesus; a virgindade perpétua testemunha a singularidade de sua missão; a Imaculada Conceição manifesta a ação preventiva da graça de Cristo; a Assunção aponta para a esperança da ressurreição.",
      "Compreender um dogma exige distinguir o conteúdo definido, sua formulação histórica e as explicações teológicas que o acompanham. Nem toda imagem devocional possui o mesmo estatuto de uma definição dogmática. A formação deve apresentar as fontes bíblicas, a Tradição e os documentos do Magistério, sem reduzir os dogmas a slogans."
    ], subLessons: [
      StudyDepthSubLesson(title: 'Graça recebida, não independência de Cristo', paragraphs: [
        "A Imaculada Conceição não significa que Maria não precisou de Salvador. A definição afirma que, em vista dos méritos de Jesus Cristo, ela foi preservada do pecado original desde o primeiro instante de sua concepção. Sua santidade é inteiramente dom da graça.",
        "A Assunção também não coloca Maria fora da condição humana. Ela antecipa, de modo singular, a glorificação prometida aos que pertencem a Cristo. A esperança cristã permanece centrada na Ressurreição de Jesus, primícia dos que morreram."
      ], popups: [
        StudyDepthPopup(title: 'Theotokos', body: "O título Mãe de Deus foi afirmado para proteger a verdade de que Jesus Cristo é uma só Pessoa divina. Maria é mãe segundo a humanidade daquele que é eternamente o Filho de Deus.", reference: 'Concílio de Éfeso (431); CIC 495')
      ])
    ])
  ]),
  'm-maria-l3': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'O Rosário como oração contemplativa', paragraphs: [
      "O Rosário combina a repetição de orações tradicionais com a meditação dos mistérios da vida de Cristo. A repetição não é um mecanismo automático: oferece ritmo e recolhimento para que a mente permaneça diante dos acontecimentos do Evangelho. A oração mariana é cristológica, porque contempla Jesus com Maria e aprende com sua fé.",
      "A prática pode ser acompanhada pela leitura bíblica, por breves silêncios e pela intenção de viver aquilo que se contempla. Não se deve apresentar o Rosário como fórmula mágica nem como substituto da liturgia. Ele é uma forma de piedade popular que encontra seu lugar na vida de oração da Igreja."
    ], subLessons: [
      StudyDepthSubLesson(title: 'Mistérios, Escritura e vida diária', paragraphs: [
        "Os mistérios gozosos, luminosos, dolorosos e gloriosos percorrem momentos centrais da missão de Jesus. Cada conjunto convida a observar a Palavra, reconhecer a ação de Deus e relacionar a contemplação com a vida concreta: serviço, anúncio do Reino, sofrimento, esperança e glória.",
        "A oração pode ser feita individualmente ou em comunidade. Quando há crianças ou iniciantes, é válido explicar brevemente cada mistério e manter um ritmo que favoreça a atenção, sem transformar a oração em uma aula longa nem apressá-la como obrigação."
      ], popups: [
        StudyDepthPopup(title: 'Oração vocal e mental', body: "No Rosário, a oração vocal sustenta a contemplação. As palavras pronunciadas ajudam a permanecer no mistério de Cristo, enquanto a atenção interior procura acolher o sentido do Evangelho.", reference: 'João Paulo II, Rosarium Virginis Mariae 12–18')
      ])
    ])
  ]),
  'm-maria-l4': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Aparecida: devoção, memória e identidade brasileira', paragraphs: [
      "A devoção a Nossa Senhora Aparecida tem origem na memória da imagem encontrada por pescadores no rio Paraíba do Sul, em 1717. A narrativa histórica deve distinguir os registros disponíveis, a tradição devocional e o desenvolvimento posterior do santuário. A devoção cresceu entre diferentes grupos sociais e tornou-se um dos sinais mais conhecidos da religiosidade católica no Brasil.",
      "A imagem negra foi acolhida por comunidades que lhe atribuíram significado religioso e afetivo. O estudo histórico deve evitar interpretações simplificadoras e observar o contexto colonial, as práticas populares, a atuação eclesial e a expansão do santuário. A devoção é legitimamente mariana quando conduz à confiança em Deus e à vida cristã."
    ], subLessons: [
      StudyDepthSubLesson(title: 'Piedade popular e evangelização', paragraphs: [
        "A piedade popular transmite a fé por peregrinações, promessas, cantos, imagens e festas. Essas expressões podem ser ocasião de evangelização e solidariedade, mas precisam ser acompanhadas pela catequese e pela participação sacramental. A imagem não é uma divindade: remete à pessoa venerada e, em última instância, a Deus.",
        "O reconhecimento de Maria como padroeira do Brasil é parte da recepção eclesial da devoção. A história da invocação mostra como uma prática local pode ganhar alcance nacional, preservando a necessidade de discernimento doutrinal e pastoral."
      ], popups: [
        StudyDepthPopup(title: 'Veneração e adoração', body: "A adoração pertence somente a Deus. A veneração prestada a Maria e aos santos é de natureza diferente e deve conduzir à imitação da fé e à união com Cristo.", reference: 'Lumen Gentium 66–67; CIC 971')
      ])
    ])
  ]),
  'm-sacramentos-batismo': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'O Batismo na missão e na identidade do cristão', paragraphs: [
      "O Batismo incorpora a pessoa à Igreja e a faz participar da missão de Cristo. A partir dele, o fiel recebe uma dignidade comum a todos os batizados, que antecede distinções de função, estado de vida ou ministério. Essa igualdade fundamental não apaga diferenças de vocação; torna-as serviços dentro de um mesmo Corpo.",
      "A vida batismal é alimentada pela Palavra, pela Eucaristia, pela oração e pela caridade. O sacramento não elimina automaticamente tentações ou fragilidades, mas inaugura uma existência nova. O cristão precisa aprender a viver como filho adotivo, rejeitando o pecado e tornando visível a fé em escolhas concretas."
    ], subLessons: [
      StudyDepthSubLesson(title: 'Promessas batismais e renúncia ao pecado', paragraphs: [
        "Na liturgia batismal, a renúncia ao mal e a profissão de fé expressam a direção da nova vida. Renovar essas promessas significa rejeitar práticas que escravizam e escolher novamente a comunhão com Cristo. A renovação não é uma repetição vazia, mas uma decisão que pede coerência cotidiana.",
        "Pais, padrinhos e comunidade têm responsabilidade real quando a pessoa batizada é criança. O compromisso não se limita ao dia da celebração: inclui presença, exemplo, oração e transmissão gradual da fé."
      ], popups: [
        StudyDepthPopup(title: 'Sacerdócio comum', body: "Pelo Batismo, todos os fiéis participam do sacerdócio de Cristo e são chamados a oferecer a própria vida como sacrifício espiritual. Essa participação é distinta do ministério ordenado.", reference: '1Pd 2,4–10; Lumen Gentium 10–11')
      ])
    ])
  ]),
  'm-sacramentos-confirmacao': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'O dom do Espírito e a maturidade da missão', paragraphs: [
      "A Confirmação não deve ser tratada como formatura da catequese ou prêmio por bom comportamento. Ela aperfeiçoa a graça batismal e fortalece o vínculo com a Igreja, concedendo de modo especial o dom do Espírito Santo para o testemunho. A maturidade cristã que dela se espera não é independência da comunidade, mas participação mais responsável na missão.",
      "Os dons do Espírito não são talentos para prestígio pessoal. Sabedoria, entendimento, conselho, fortaleza, ciência, piedade e temor de Deus devem orientar a pessoa para Cristo e para o serviço. O discernimento dos carismas considera a comunhão eclesial, a fidelidade ao Evangelho e os frutos concretos de caridade."
    ], subLessons: [
      StudyDepthSubLesson(title: 'Crismar-se é ser enviado', paragraphs: [
        "A unção com o crisma e a imposição das mãos manifestam a força do Espírito. O confirmado é chamado a professar a fé com coragem, participar da vida litúrgica e assumir responsabilidades possíveis segundo sua idade, formação e vocação.",
        "A preparação para o sacramento deve incluir oração, estudo e experiência concreta de serviço. Depois da celebração, a comunidade precisa oferecer espaços reais de participação, para que a Confirmação não seja o encerramento da vida catequética."
      ], popups: [
        StudyDepthPopup(title: 'Caráter da Confirmação', body: "A Confirmação imprime um caráter espiritual permanente e, por isso, é recebida uma só vez. O selo sacramental configura o cristão para testemunhar Cristo e participar mais plenamente da missão da Igreja.", reference: 'CIC 1302–1305')
      ])
    ])
  ]),
  'm-sacramentos-eucaristia': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A Eucaristia edifica a Igreja', paragraphs: [
      "A Eucaristia não é somente uma devoção individual nem uma refeição simbólica que a comunidade organiza por iniciativa própria. É ação de Cristo e da Igreja, na qual se torna sacramentalmente presente o único sacrifício pascal. Ao receber o Corpo e o Sangue do Senhor, os fiéis são unidos a Cristo e chamados a crescer na comunhão entre si.",
      "A presença real de Cristo exige uma atitude de fé, reverência e conversão. A participação na Missa não termina com a recepção da Comunhão: prolonga-se na vida oferecida, no cuidado dos pobres, na reconciliação e no testemunho. A liturgia forma uma comunidade que aprende a receber de Deus e a partilhar."
    ], subLessons: [
      StudyDepthSubLesson(title: 'Ação de graças e envio', paragraphs: [
        "A palavra Eucaristia significa ação de graças. A oração eucarística reúne louvor ao Pai, memória da Páscoa de Cristo, invocação do Espírito Santo e intercessão pela Igreja e pelo mundo. O rito não é uma encenação da Última Ceia, mas memorial sacramental da entrega de Jesus.",
        "O envio final da Missa recorda que a liturgia tem consequências. O fiel retorna ao cotidiano para viver aquilo que celebrou: construir paz, cumprir seus deveres, servir e reconhecer Cristo nos irmãos."
      ], popups: [
        StudyDepthPopup(title: 'Memorial sacramental', body: "Na liturgia, memorial não é simples recordação psicológica. A Igreja celebra de modo sacramental o mistério pascal de Cristo, que permanece único e irrepetível em sua realização histórica.", reference: 'CIC 1362–1367; Sacrosanctum Concilium 47')
      ])
    ])
  ]),
  'm-sacramentos-reconciliacao': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'O sacramento da reconciliação e a vida eclesial', paragraphs: [
      "O pecado fere a comunhão com Deus e também a comunhão eclesial. Por isso, a reconciliação sacramental não é apenas uma experiência privada de alívio: restaura a relação com o Senhor e com a Igreja. A absolvição é um ato sacramental confiado ao ministério ordenado, no qual Cristo comunica o perdão à pessoa arrependida.",
      "A confissão frequente pode ajudar a formar a consciência, mas não deve ser conduzida por medo ou escrúpulo. O fiel é convidado a examinar a vida com verdade, reconhecer a misericórdia e tomar decisões concretas. A orientação pastoral deve respeitar a dignidade e a liberdade de quem procura o sacramento."
    ], subLessons: [
      StudyDepthSubLesson(title: 'Confidencialidade e liberdade do penitente', paragraphs: [
        "O sigilo sacramental é inviolável. O penitente pode falar com liberdade porque aquilo que é confessado sacramentalmente está protegido de modo absoluto. Essa garantia não é um detalhe administrativo; pertence à natureza do ministério de reconciliação.",
        "A pessoa deve confessar os pecados com sinceridade, sem transformar a confissão em acusação de terceiros ou em relato interminável de detalhes irrelevantes. Quando há dúvida sobre a matéria moral, o sacerdote pode ajudar a esclarecer com prudência."
      ], popups: [
        StudyDepthPopup(title: 'Sigilo sacramental', body: "O confessor não pode revelar, por palavras ou de qualquer outro modo, o que ouviu na confissão. O sigilo protege a liberdade do sacramento e obriga gravemente o ministro.", reference: 'CIC 1467; Código de Direito Canônico, cân. 983–984')
      ])
    ])
  ]),
  'm-sacramentos-uncao': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A Unção dos Enfermos e a dignidade na fragilidade', paragraphs: [
      "O sacramento acompanha uma pessoa que enfrenta doença grave ou fragilidade própria da idade avançada. Não se deve esperar apenas o último instante para chamá-lo, nem interpretá-lo como anúncio de morte iminente. A Igreja pede que o enfermo receba força, paz e coragem, e que possa unir sua provação à paixão de Cristo.",
      "A pastoral da saúde precisa respeitar a pessoa inteira. O sacramento não substitui o tratamento médico, o cuidado familiar ou as decisões conscientes do paciente. Ele integra a atenção espiritual da Igreja e recorda que a dignidade humana permanece intacta quando alguém perde autonomia ou capacidade de trabalhar."
    ], subLessons: [
      StudyDepthSubLesson(title: 'Presença, escuta e cuidado comunitário', paragraphs: [
        "A visita ao enfermo não deve ser uma formalidade rápida. Escutar, ajudar nas necessidades concretas, rezar quando a pessoa desejar e facilitar o acesso aos sacramentos são expressões de caridade. A comunidade pode ainda apoiar familiares e cuidadores, que também vivem cansaço e insegurança.",
        "A Unção pode ser reiterada quando há agravamento da enfermidade ou quando a pessoa enfrenta nova doença grave. O discernimento pastoral considera a condição real do fiel, sem banalizar o sacramento nem restringi-lo indevidamente."
      ], popups: [
        StudyDepthPopup(title: 'Quem pode receber a Unção?', body: "O sacramento pode ser administrado ao fiel que começa a estar em perigo por doença grave ou idade avançada. Não é reservado exclusivamente a quem está prestes a morrer.", reference: 'CIC 1514–1515; Código de Direito Canônico, cân. 1004')
      ])
    ])
  ]),
  'm-sacramentos-ordem': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Os três graus da Ordem e a comunhão episcopal', paragraphs: [
      "O episcopado, o presbiterado e o diaconado não são três carreiras independentes. São graus de um único sacramento, ordenados ao serviço da Palavra, da liturgia e da caridade. O bispo recebe a plenitude da Ordem e preside à Igreja particular em comunhão com os demais bispos e com o bispo de Roma; o presbítero coopera com o bispo; o diácono serve de modo próprio.",
      "O ministério ordenado possui dimensão sacramental e comunitária. A ordenação não cria um proprietário da comunidade, mas configura o ministro para agir a serviço de Cristo e de seu povo. A autoridade deve ser exercida com responsabilidade, escuta, fidelidade doutrinal e cuidado pastoral, nunca como instrumento de prestígio pessoal."
    ], subLessons: [
      StudyDepthSubLesson(title: 'A formação permanente dos ministros', paragraphs: [
        "A formação não termina na ordenação. Estudo teológico, vida espiritual, acompanhamento fraterno e atualização pastoral ajudam o ministro a responder às necessidades reais da comunidade. A santidade pessoal não substitui competência, e competência não dispensa conversão.",
        "Os fiéis também têm responsabilidade na vida da Igreja: participam da missão comum, colaboram com os ministros e ajudam a construir comunhão. A distinção entre sacerdócio comum e ministerial não é oposição, mas ordenação recíproca."
      ], popups: [
        StudyDepthPopup(title: 'Ordem e sucessão apostólica', body: "Pela imposição das mãos e pela oração consecratória, a ordenação transmite o ministério apostólico. A sucessão episcopal expressa continuidade na fé, na comunhão e na missão da Igreja.", reference: 'CIC 1536; 1555–1561; Lumen Gentium 20–21')
      ])
    ])
  ]),
  'm-sacramentos-matrimonio': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A fidelidade conjugal como vocação', paragraphs: [
      "O Matrimônio cristão é uma aliança livre e irrevogável. A fidelidade não significa ausência de conflitos, mas compromisso de buscar o bem do outro mesmo quando a convivência exige renúncia, diálogo e perdão. A unidade matrimonial pede respeito à dignidade de cada cônjuge, responsabilidade compartilhada e rejeição de toda forma de violência ou dominação.",
      "A abertura à vida inclui acolher, gerar e educar filhos, mas a fecundidade familiar também se manifesta em hospitalidade, cuidado, serviço e participação no bem comum. A pastoral da Igreja precisa acompanhar os casais em situações concretas, oferecendo formação e apoio sem reduzir o matrimônio a um ideal abstrato."
    ], subLessons: [
      StudyDepthSubLesson(title: 'O consentimento e a aliança', paragraphs: [
        "O consentimento é o ato humano pelo qual os esposos se entregam e se recebem mutuamente. Deve ser livre e verdadeiro, sem coação ou impedimento que invalide o vínculo. A celebração pública manifesta que a aliança possui dimensão eclesial, e não apenas privada.",
        "A preparação matrimonial deve abordar a fé, a comunicação, a sexualidade, a responsabilidade econômica, a abertura à vida e a resolução de conflitos. O acompanhamento depois da celebração é igualmente importante, porque a vocação se vive ao longo dos anos."
      ], popups: [
        StudyDepthPopup(title: 'Indissolubilidade', body: "A indissolubilidade expressa a permanência da aliança matrimonial válida entre batizados. Não significa negar a existência de situações dolorosas ou a necessidade de proteção; significa que o vínculo sacramental não pode ser dissolvido por simples vontade humana.", reference: 'Mt 19,3–9; CIC 1614–1640')
      ])
    ])
  ]),
  'm-historia-apostolica': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A missão apostólica e as primeiras comunidades', paragraphs: [
      "A expansão da Igreja no século I deve ser acompanhada por suas fontes: Atos dos Apóstolos, cartas paulinas e outros escritos do Novo Testamento. Esses textos possuem intenção teológica, mas também preservam informações sobre pessoas, comunidades, conflitos, viagens e decisões. O historiador precisa distinguir o que cada gênero permite afirmar e evitar transformar silêncio documental em certeza.",
      "Antioquia, Jerusalém, Éfeso, Corinto e Roma aparecem como centros relevantes de uma rede de comunidades. A missão avançou por rotas comerciais, relações familiares e viagens. A diversidade cultural exigiu discernimento: como acolher gentios sem exigir que assumissem toda a legislação ritual judaica? O debate mostra que a unidade apostólica foi construída por decisões e diálogo."
    ], subLessons: [
      StudyDepthSubLesson(title: 'A coleta para Jerusalém e a comunhão entre Igrejas', paragraphs: [
        "Paulo organizou uma coleta em favor dos pobres de Jerusalém. O gesto não foi apenas assistência financeira: expressou comunhão entre comunidades de origens diferentes e recordou que a missão cristã produz responsabilidade concreta pelos necessitados.",
        "A coleta também revela como a Igreja primitiva articulava evangelização, relações entre comunidades e cuidado material. A unidade não era apenas uma ideia doutrinal; precisava manifestar-se em partilha, reconhecimento mútuo e ajuda."
      ], popups: [
        StudyDepthPopup(title: 'Comunhão eclesial', body: "A comunhão é participação na mesma fé, nos sacramentos e na vida do único Corpo de Cristo. Desde as primeiras comunidades, ela se expressa na oração, na missão, na ajuda aos pobres e na unidade apostólica.", reference: 'At 2,42–47; 1Cor 16,1–4; 2Cor 8–9; CIC 813–822')
      ])
    ])
  ]),
  'm-historia-perseguicoes': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A resposta cristã às perseguições', paragraphs: [
      "As comunidades antigas precisaram discernir como permanecer fiéis sem transformar a fé em hostilidade contra as autoridades ou os vizinhos. Os mártires eram lembrados como testemunhas de Cristo, mas a Igreja também precisou tratar pastoralmente os que haviam cedido. A história mostra tensões entre coragem, prudência, disciplina e misericórdia.",
      "Os relatos de martírio devem ser analisados segundo sua proximidade dos fatos, seu gênero literário e sua recepção litúrgica. Uma ata judicial contemporânea não tem a mesma natureza de uma narrativa edificante escrita posteriormente. A crítica histórica não destrói a memória da fé; ajuda a reconhecer o que os documentos efetivamente testemunham."
    ], subLessons: [
      StudyDepthSubLesson(title: 'A reconciliação dos lapsi e a disciplina penitencial', paragraphs: [
        "A questão dos lapsi levou bispos e comunidades a debater como acolher cristãos que haviam negado a fé durante as perseguições. O rigor buscava proteger a seriedade da profissão cristã; a misericórdia recordava que o arrependimento e o perdão continuavam possíveis.",
        "Essas controvérsias contribuíram para o desenvolvimento da disciplina penitencial e da compreensão da autoridade episcopal. Não se deve projetar sobre os séculos antigos todas as formas atuais de confissão, mas reconhecer a continuidade da preocupação com conversão, perdão e comunhão."
      ], popups: [
        StudyDepthPopup(title: 'Lapsi', body: "Lapsi significa literalmente os que caíram. Na história da Igreja antiga, designa especialmente cristãos que cederam durante perseguições, por sacrifício aos deuses ou outras formas de renúncia pública.", reference: 'Cipriano de Cartago, De lapsis; cartas de Cipriano; CIC 1434–1439')
      ])
    ])
  ]),
  'm-historia-imperio': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Liberdade cristã e transformação do Império', paragraphs: [
      "A mudança do século IV não deve ser resumida como se o cristianismo tivesse passado de perseguido a religião oficial num único ato. O acordo de tolerância de 313, a proteção imperial, as disputas internas e as decisões de imperadores posteriores formaram um processo. A liberdade pública permitiu construir igrejas e organizar a vida eclesial, mas também aproximou bispos e autoridades de estruturas de poder.",
      "A relação entre Igreja e Império produziu oportunidades e riscos. O apoio político facilitou a reunião de concílios e a assistência social, mas podia criar dependência e interferência. A história precisa examinar tanto a liberdade recuperada quanto as novas tensões, evitando a ideia de que todo apoio imperial foi puramente benéfico ou de que todo desenvolvimento foi corrupção."
    ], subLessons: [
      StudyDepthSubLesson(title: 'De comunidade perseguida a instituição pública', paragraphs: [
        "A construção de basílicas, a organização de dioceses e a presença de bispos em decisões públicas alteraram a visibilidade do cristianismo. A liturgia ganhou espaços maiores, a assistência aos pobres foi ampliada e a teologia passou a dialogar com questões imperiais.",
        "Quando o cristianismo recebeu privilégios e depois se tornou religião favorecida, surgiram desafios à liberdade religiosa e à consciência. A relação entre poder temporal e autoridade espiritual continuou sendo objeto de discernimento durante séculos."
      ], popups: [
        StudyDepthPopup(title: 'Édito de Tessalônica', body: "Em 380, o imperador Teodósio I promulgou uma medida que favoreceu a fé cristã nicena como norma religiosa imperial. O ato marca uma etapa importante da relação entre cristianismo e Estado, mas não resume sozinho a transformação do século IV.", reference: 'Códice Teodosiano 16.1.2; história do cristianismo antigo')
      ])
    ])
  ]),
  'm-historia-primado': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'O ministério de Pedro na comunhão da Igreja', paragraphs: [
      "A compreensão católica do primado de Pedro parte do testemunho do Novo Testamento e do desenvolvimento histórico da comunhão entre as Igrejas. Os textos evangélicos atribuem a Pedro uma missão particular, mas mostram também sua fragilidade e a correção recebida de Jesus. O primado deve ser lido no conjunto do colégio apostólico, não como autonomia desligada dos demais.",
      "Nos primeiros séculos, a Igreja de Roma adquiriu relevância por sua ligação com Pedro e Paulo, por sua posição na capital imperial e por sua atuação em controvérsias. A forma jurídica e teológica do primado desenvolveu-se ao longo do tempo. É preciso distinguir a convicção antiga sobre a importância de Roma das formulações posteriores sobre jurisdição e infalibilidade."
    ], subLessons: [
      StudyDepthSubLesson(title: 'Primado e colegialidade episcopal', paragraphs: [
        "A doutrina católica afirma que o bispo de Roma exerce um ministério próprio em favor da unidade, enquanto os bispos governam suas Igrejas particulares em comunhão entre si e com ele. A colegialidade não elimina o primado, e o primado não transforma os bispos em representantes sem responsabilidade própria.",
        "O diálogo teológico atual procura explicar como primado, sinodalidade e autoridade episcopal podem ser compreendidos de modo coerente com a tradição apostólica e com a história das Igrejas orientais."
      ], popups: [
        StudyDepthPopup(title: 'Sede de Roma', body: "A expressão designa a Igreja local presidida pelo bispo de Roma. Seu papel na comunhão antiga foi sendo explicitado por testemunhos, apelos, concílios e formulações magisteriais.", reference: 'CIC 880–896; Lumen Gentium 18–23')
      ])
    ])
  ]),
  'm-historia-concilios': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Como estudar os concílios antigos', paragraphs: [
      "Os concílios ecumênicos surgiram diante de questões que afetavam a confissão comum da fé e a comunhão das Igrejas. Suas decisões não podem ser entendidas sem conhecer o vocabulário teológico, as controvérsias, os participantes, os documentos e a recepção posterior. A história conciliar inclui debates intensos, traduções difíceis e tensões entre autoridades e comunidades.",
      "As fórmulas conciliares não pretendem explicar Deus como se fosse um objeto controlável. Elas delimitam a fé recebida e excluem interpretações incompatíveis com o Evangelho. Para interpretá-las, é necessário conhecer o erro que procuravam corrigir, a verdade que desejavam proteger e a continuidade com a Escritura e a Tradição."
    ], subLessons: [
      StudyDepthSubLesson(title: 'Definição doutrinal e recepção', paragraphs: [
        "Uma decisão conciliar não vive apenas no momento da assembleia. Ela precisa ser recebida pelas Igrejas, ensinada, celebrada e integrada na linguagem da fé. A recepção pode enfrentar resistência e exigir esclarecimentos posteriores, como ocorreu em diferentes controvérsias cristológicas.",
        "Estudar a recepção impede confundir uma ata conciliar com a totalidade da vida da Igreja. A formulação oficial, os debates preparatórios, as interpretações teológicas e a recepção pastoral são dimensões relacionadas, mas distintas."
      ], popups: [
        StudyDepthPopup(title: 'Recepção conciliar', body: "É o processo pelo qual as Igrejas reconhecem, acolhem e transmitem as decisões de um concílio. Inclui discernimento teológico, comunhão episcopal, vida litúrgica e ensino ao longo do tempo.", reference: 'CIC 884; Dei Verbum 8; tradição dos concílios ecumênicos')
      ])
    ])
  ]),
  'm-historia-padres': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Ler os Padres em seus contextos', paragraphs: [
      "Os escritos patrísticos foram produzidos em contextos linguísticos e culturais diferentes. Um sermão, uma carta pastoral, um tratado contra uma heresia e um comentário bíblico não devem ser lidos como se fossem o mesmo gênero. A identificação da obra e da passagem é indispensável para não atribuir a um Padre uma frase que circula sem fonte.",
      "Os Padres ajudam a reconhecer como a Igreja antiga leu a Escritura, celebrou a liturgia e respondeu a desafios. Eles não substituem a Bíblia nem são uniformes em todos os assuntos. A leitura crítica identifica convergências, diferenças legítimas e o modo como o Magistério posterior recebeu seus testemunhos."
    ], subLessons: [
      StudyDepthSubLesson(title: 'Citação, paráfrase e síntese teológica', paragraphs: [
        "Uma citação literal precisa corresponder ao texto original e trazer referência verificável. Uma paráfrase resume o pensamento de um autor sem reproduzir suas palavras. Uma síntese teológica articula ideias de várias fontes e deve ser identificada como elaboração do redator, nunca atribuída falsamente a um santo.",
        "Esse cuidado é especialmente importante em materiais digitais, nos quais frases sem origem circulam rapidamente. A honestidade documental fortalece a confiança e permite que o leitor continue o estudo por conta própria."
      ], popups: [
        StudyDepthPopup(title: 'Patrística', body: "É o campo de estudo dos Padres da Igreja, de seus escritos e do contexto em que testemunharam a fé. Considera obras, línguas, escolas de interpretação e recepção eclesial.", reference: 'Dei Verbum 8; CIC 688; estudos patrísticos')
      ])
    ])
  ]),
  'm-historia-medieval': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Pluralidade, poder e reforma na cristandade medieval', paragraphs: [
      "A Idade Média abrange muitos séculos e sociedades diferentes. A experiência da Igreja na Península Ibérica não foi idêntica à do Sacro Império, da Itália, da Escandinávia ou do Mediterrâneo oriental. Mosteiros, bispados, escolas, universidades, confrarias e movimentos populares formaram uma paisagem eclesial plural, atravessada por tensões políticas e transformações sociais.",
      "A reforma medieval procurou responder a problemas concretos, entre eles a simonia, o controle laico de cargos e a formação insuficiente do clero. Houve iniciativas locais e movimentos amplos, com resultados variados. O estudo deve reconhecer renovação espiritual e produção intelectual, sem idealizar a sociedade medieval ou reduzi-la a um período de ignorância."
    ], subLessons: [
      StudyDepthSubLesson(title: 'A relação entre Igreja e poder temporal', paragraphs: [
        "Bispos e abades podiam exercer funções religiosas e também responsabilidades políticas ou econômicas, especialmente onde a organização civil era frágil. Essa sobreposição criou conflitos sobre nomeações, impostos, terras e autoridade espiritual.",
        "A distinção entre poder espiritual e temporal desenvolveu-se historicamente. As soluções medievais não devem ser avaliadas com categorias atuais sem considerar as instituições de cada época, mas podem ser analisadas à luz da liberdade da Igreja e da dignidade das pessoas."
      ], popups: [
        StudyDepthPopup(title: 'Reforma gregoriana', body: "Expressão historiográfica para um conjunto de reformas dos séculos XI e XII que procurou fortalecer a disciplina clerical e a liberdade da Igreja diante de interferências políticas.", reference: 'Fontes da reforma do século XI; Dictatus Papae (1075), em seu contexto')
      ])
    ])
  ]),
  'm-historia-cruzadas': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Cruzadas em perspectiva histórica e moral', paragraphs: [
      "As cruzadas envolveram expedições distintas, realizadas em contextos políticos, sociais e religiosos específicos. A convocação de 1095 relacionou-se à situação do Oriente cristão, à peregrinação e à espiritualidade penitencial, mas participantes também podiam agir por interesses dinásticos, prestígio, busca de terras ou oportunidade econômica. Não existe uma única motivação que explique todos os episódios.",
      "O estudo católico responsável não deve ocultar massacres, ataques a judeus, violências contra cristãos orientais, abusos militares e o saque de Constantinopla em 1204. Tampouco deve atribuir a todos os participantes as mesmas intenções. A análise distingue objetivos declarados, decisões concretas e consequências para as populações."
    ], subLessons: [
      StudyDepthSubLesson(title: 'Memória, arrependimento e diálogo', paragraphs: [
        "A memória das cruzadas influencia as relações entre cristãos e muçulmanos até hoje. O reconhecimento de danos históricos é necessário para um diálogo honesto, mas não exige transportar culpa coletiva para pessoas atuais. A responsabilidade deve ser atribuída com base em atos, decisões e fontes.",
        "A Igreja pode estudar criticamente seu passado e reconhecer pecados cometidos por seus membros. Isso não diminui a verdade do Evangelho; confirma a necessidade de conversão e de fidelidade ao ensinamento de Cristo."
      ], popups: [
        StudyDepthPopup(title: 'Purificação da memória', body: "É o reconhecimento honesto das culpas e feridas do passado, com atenção ao contexto histórico e sem ocultar responsabilidades. A memória purificada serve à verdade, à conversão e à reconciliação.", reference: 'Comissão Teológica Internacional, Memória e Reconciliação (2000)')
      ])
    ])
  ]),
  'm-historia-oriente': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Diversidade das tradições cristãs orientais', paragraphs: [
      "O cristianismo oriental não é uma única realidade. Há Igrejas católicas orientais em plena comunhão com Roma, Igrejas ortodoxas bizantinas e antigas Igrejas orientais com histórias, liturgias e tradições teológicas próprias. Suas diferenças não podem ser reduzidas a costumes exóticos: expressam séculos de oração, reflexão e organização eclesial.",
      "A separação entre Oriente e Ocidente foi gradual e envolveu controvérsias teológicas, disputas de autoridade, rivalidades políticas e diferenças linguísticas. O ano de 1054 é um marco simbólico, não uma explicação completa. O saque de Constantinopla em 1204 aprofundou uma ruptura já existente e deixou uma memória dolorosa."
    ], subLessons: [
      StudyDepthSubLesson(title: 'Unidade sem uniformidade', paragraphs: [
        "A comunhão católica não exige que todas as Igrejas tenham o mesmo rito, disciplina ou linguagem teológica. As Igrejas orientais católicas preservam patrimônios próprios, e a Igreja reconhece a legitimidade dessas tradições. A unidade é comunhão na mesma fé e nos sacramentos, não uniformização cultural.",
        "O diálogo com as Igrejas ortodoxas precisa abordar primado, sinodalidade e história com precisão, sem caricaturar posições. O objetivo é recuperar a plena comunhão respeitando a legítima diversidade."
      ], popups: [
        StudyDepthPopup(title: 'Igreja sui iuris', body: "É uma Igreja autônoma em disciplina, liturgia e patrimônio espiritual, reconhecida pela autoridade suprema da Igreja. As Igrejas católicas orientais são exemplos de Igrejas sui iuris em plena comunhão católica.", reference: 'Código dos Cânones das Igrejas Orientais; Orientalium Ecclesiarum 2–6')
      ])
    ])
  ]),
  'm-historia-reformas': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Reforma, divisões e renovação católica', paragraphs: [
      "As rupturas do século XVI nasceram de um conjunto de fatores religiosos, políticos, econômicos e culturais. Debates sobre autoridade, justificação, sacramentos, Escritura e disciplina eclesial estavam ligados a mudanças na imprensa, nos poderes territoriais e na vida urbana. Não é correto explicar a Reforma apenas pela personalidade de um reformador ou por uma única causa.",
      "A resposta católica incluiu o Concílio de Trento, reformas de ordens religiosas, renovação da catequese, novas iniciativas missionárias e revisão da formação clerical. O termo Reforma Católica destaca a renovação interna; Contrarreforma ressalta a resposta ao protestantismo. As duas perspectivas podem ser úteis, desde que não simplifiquem as diferenças regionais."
    ], subLessons: [
      StudyDepthSubLesson(title: 'A unidade perdida e o diálogo posterior', paragraphs: [
        "As divisões confessionais tiveram consequências duradouras para comunidades, famílias, universidades e governos. Houve conflitos e perseguições de diferentes lados, além de experiências de renovação espiritual. A avaliação histórica deve nomear responsabilidades concretas e evitar tratar povos inteiros como culpados.",
        "O movimento ecumênico contemporâneo busca superar hostilidades, estudar as causas das separações e reconhecer elementos de santificação e verdade presentes em outras comunidades cristãs, sem abandonar a convicção católica sobre a unidade da Igreja."
      ], popups: [
        StudyDepthPopup(title: 'Diálogo ecumênico', body: "É o esforço de cristãos de diferentes tradições para crescer na compreensão mútua e caminhar para a unidade querida por Cristo, por meio de oração, diálogo teológico e cooperação.", reference: 'Unitatis Redintegratio 1–4; CIC 820–822')
      ])
    ])
  ]),
  'm-historia-trento': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A aplicação das decisões tridentinas', paragraphs: [
      "O Concílio de Trento ocorreu em várias etapas entre 1545 e 1563. Suas decisões precisaram ser recebidas por dioceses e reinos com condições muito diferentes. A publicação de catecismos, a formação em seminários, a visita pastoral e a residência episcopal ajudaram a transformar decisões conciliares em práticas. A aplicação, porém, foi desigual e levou décadas.",
      "Trento é importante tanto pelas definições doutrinais quanto pelas reformas disciplinares. Não se deve confundir o que o Concílio definiu sobre fé e sacramentos com normas prudenciais próprias daquele contexto. Uma norma disciplinar pode mudar legitimamente; uma definição doutrinal exige outro tipo de autoridade e recepção."
    ], subLessons: [
      StudyDepthSubLesson(title: 'Catequese, liturgia e formação do clero', paragraphs: [
        "A renovação tridentina procurou fortalecer a pregação, a instrução do povo, a formação intelectual e espiritual dos sacerdotes e a dignidade da liturgia. Os catecismos ajudaram a organizar o ensino da fé, mas não substituíram a homilia, a vida sacramental e a educação cristã dentro das famílias.",
        "A recepção de Trento também variou conforme a relação entre bispos, autoridades civis, universidades e ordens religiosas. O estudo local permite perceber tanto os frutos quanto os limites das reformas."
      ], popups: [
        StudyDepthPopup(title: 'Seminário diocesano', body: "É uma instituição destinada à formação dos candidatos ao sacerdócio. A disciplina tridentina promoveu uma formação mais estável, integrando estudo, vida espiritual e preparação pastoral.", reference: 'Concílio de Trento, Sessão XXIII, Decreto de Reforma, cân. 18')
      ])
    ])
  ]),
  'm-historia-missoes-medievais': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Evangelização, língua e formação comunitária', paragraphs: [
      "A evangelização medieval ganhou profundidade quando o anúncio cristão passou a ser compreendido nas línguas locais. A missão de Cirilo e Metódio entre os povos eslavos tornou-se exemplo de tradução bíblica e litúrgica, adaptação cultural e formação de comunidades. O uso de uma língua local exigia discernimento e, em alguns momentos, gerou resistência de autoridades eclesiásticas ou políticas.",
      "A conversão de um governante podia abrir caminho, mas não significava que todo o povo estivesse formado na fé. A criação de comunidades estáveis dependia de ministros, catequese, liturgia, transmissão da Escritura e vida familiar. Esses processos eram graduais e podiam conviver com coerções políticas ou conflitos."
    ], subLessons: [
      StudyDepthSubLesson(title: 'A inculturação exige fidelidade e escuta', paragraphs: [
        "A cultura local não deve ser tratada como obstáculo que precisa ser apagado. Línguas, música, arte e formas de organização podem expressar a fé, desde que sejam discernidas à luz do Evangelho. A inculturação não é simples adaptação estética: envolve a transformação de uma cultura pelo encontro com Cristo.",
        "O missionário precisa aprender a escutar e reconhecer a iniciativa das comunidades locais. A história mostra experiências de tradução e diálogo, mas também ocasiões em que a evangelização foi confundida com dominação ou assimilação."
      ], popups: [
        StudyDepthPopup(title: 'Cirilo e Metódio', body: "Irmãos missionários do século IX, associados à evangelização dos povos eslavos e à tradução de textos litúrgicos. Seu legado tornou-se referência para a diversidade linguística na missão da Igreja.", reference: 'João Paulo II, Slavorum Apostoli; Ad Gentes 19–22')
      ])
    ])
  ]),
  'm-historia-missoes-modernas': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Missão e encontro entre culturas', paragraphs: [
      "As missões dos séculos XV a XVIII ocorreram no contexto da expansão marítima e dos impérios coloniais. Missionários, autoridades civis, comerciantes e povos indígenas tinham interesses e responsabilidades distintos. Em algumas situações, missionários denunciaram abusos e defenderam a dignidade dos povos; em outras, estruturas eclesiais participaram ou se beneficiaram de relações coloniais.",
      "O estudo precisa reconhecer os povos evangelizados como sujeitos da história. Eles interpretaram, acolheram, adaptaram ou resistiram ao cristianismo de maneiras diferentes. A missão não pode ser confundida com conquista territorial: o anúncio do Evangelho exige liberdade, respeito à consciência e atenção às culturas."
    ], subLessons: [
      StudyDepthSubLesson(title: 'A defesa dos povos indígenas', paragraphs: [
        "Autores como Francisco de Vitória e Bartolomé de las Casas questionaram argumentos usados para justificar a dominação dos povos indígenas. Seus escritos participaram de debates sobre autoridade, guerra, propriedade, evangelização e direitos naturais. A existência desses debates não apaga violências praticadas nem garante que suas posições tenham sido aplicadas de modo consistente.",
        "A história missionária deve estudar documentos, decisões e práticas concretas, sem apresentar uma narrativa de heroísmo uniforme ou de condenação indiferenciada. O critério cristão é a dignidade humana e a liberdade da fé."
      ], popups: [
        StudyDepthPopup(title: 'Liberdade do ato de fé', body: "A fé é uma resposta livre a Deus. Ninguém deve ser forçado a abraçar o cristianismo contra a própria consciência; o anúncio deve respeitar a dignidade e a liberdade da pessoa.", reference: 'Dignitatis Humanae 2–4; Ad Gentes 13')
      ])
    ])
  ]),
  'm-historia-social': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A doutrina social diante das transformações modernas', paragraphs: [
      "A doutrina social da Igreja se desenvolveu em diálogo com a industrialização, a urbanização, os movimentos operários, as guerras e as transformações políticas. Rerum Novarum, de Leão XIII, abordou a condição dos trabalhadores e a questão social. Documentos posteriores aprofundaram o destino universal dos bens, a dignidade do trabalho, a solidariedade, a subsidiariedade e a participação.",
      "A Igreja não oferece uma fórmula partidária única para resolver todos os problemas econômicos. Seu ensinamento apresenta princípios morais e critérios de discernimento. A aplicação exige conhecimento dos fatos, análise das instituições e prudência diante de políticas concretas, evitando tanto a idolatria do mercado quanto a concentração totalitária do poder."
    ], subLessons: [
      StudyDepthSubLesson(title: 'Trabalho, propriedade e bem comum', paragraphs: [
        "O trabalho possui dimensão pessoal e social: permite sustentar a família, desenvolver capacidades e contribuir para a comunidade. A propriedade privada é reconhecida, mas não é absoluta; os bens da criação têm destinação universal e devem servir à dignidade de todos.",
        "O bem comum inclui condições sociais que permitem às pessoas e aos grupos alcançar sua realização. Ele não se reduz à soma de interesses privados nem autoriza sacrificar direitos fundamentais em nome de um projeto coletivo."
      ], popups: [
        StudyDepthPopup(title: 'Destino universal dos bens', body: "A terra e seus recursos foram destinados por Deus a todos. A propriedade privada é legítima, mas deve ser exercida de modo responsável, considerando a função social dos bens e as necessidades do próximo.", reference: 'CIC 2402–2406; Gaudium et Spes 69')
      ])
    ])
  ]),
  'm-historia-contemporanea': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'A Igreja diante do mundo contemporâneo', paragraphs: [
      "Os séculos XIX e XX trouxeram industrialização, secularização, nacionalismos, guerras mundiais, totalitarismos, migrações e novas formas de comunicação. A Igreja respondeu por meio de ensinamentos sociais, iniciativas pastorais, missões, movimentos leigos e reflexão teológica. Suas respostas foram plurais e, em algumas situações, marcadas por atrasos, conflitos e decisões que hoje exigem avaliação crítica.",
      "O Concílio Vaticano II ocorreu num contexto de renovação e de busca de diálogo com o mundo moderno. Não deve ser interpretado como ruptura sem continuidade nem reduzido a uma mudança estética. Seus documentos tratam da identidade da Igreja, da Revelação, da liturgia, da missão, da liberdade religiosa e das relações com a sociedade."
    ], subLessons: [
      StudyDepthSubLesson(title: 'Continuidade, reforma e recepção', paragraphs: [
        "A renovação conciliar exige ler os documentos completos e considerar sua recepção ao longo do tempo. Reformas litúrgicas, pastorais e disciplinares precisam ser avaliadas à luz do propósito do Concílio e da tradição viva da Igreja.",
        "A história posterior inclui interpretações diferentes, aplicações locais e debates teológicos. Distinguir o texto conciliar de suas recepções evita atribuir ao Concílio toda mudança posterior ou responsabilizá-lo por práticas que não correspondem ao que ensinou."
      ], popups: [
        StudyDepthPopup(title: 'Aggiornamento', body: "Termo associado ao desejo de atualização pastoral do Vaticano II. Não significa substituir o Evangelho por modas culturais, mas anunciar a mesma fé de modo inteligível e missionário em novas condições históricas.", reference: 'João XXIII, discurso de abertura do Vaticano II; Gaudium et Spes')
      ])
    ])
  ]),
  'm-historia-vaticano-documentos': StudyLessonDepth(chapters: [
    StudyDepthChapter(title: 'Método de leitura dos documentos conciliares', paragraphs: [
      "Uma leitura fiel começa por localizar o documento, identificar seu gênero, conhecer o contexto em que foi elaborado e ler os parágrafos na sequência. As notas e referências remetem a fontes bíblicas, patrísticas e magisteriais que ajudam a compreender a argumentação. Recortar uma frase sem o parágrafo anterior e posterior pode alterar o sentido.",
      "Também é importante distinguir ensinamento doutrinal, orientação pastoral, norma disciplinar e descrição de uma situação histórica. Os documentos possuem autoridade e finalidades próprias, mas não são todos do mesmo gênero. Uma interpretação responsável apresenta o texto, explica o contexto e reconhece os limites de sua própria síntese."
    ], subLessons: [
      StudyDepthSubLesson(title: 'Ler em conjunto, não por frases isoladas', paragraphs: [
        "As quatro constituições dialogam entre si. Sacrosanctum Concilium trata da liturgia; Lumen Gentium, do mistério da Igreja; Dei Verbum, da Revelação; Gaudium et Spes, da relação da Igreja com o mundo contemporâneo. Decretos e declarações desenvolvem aspectos específicos e devem ser lidos nesse horizonte.",
        "Quando houver uma questão controversa, o leitor deve consultar o texto oficial, verificar o contexto e comparar com o Catecismo e documentos posteriores. Isso evita conclusões apressadas baseadas em frases de segunda mão."
      ], popups: [
        StudyDepthPopup(title: 'Gênero de um documento', body: "O gênero indica a finalidade e a forma de um texto magisterial. Constituições, decretos e declarações possuem funções distintas; conhecer essa diferença ajuda a interpretar corretamente o alcance de cada passagem.", reference: 'Vaticano II, coleção dos 16 documentos; CIC 85–100')
      ])
    ])
  ])
};

StudyLessonDepth? studyDepthForLesson(String lessonId) {
  final original = studyLessonDepth[lessonId];
  final supplement = supplementalStudyLessonDepth[lessonId];
  final additional = additionalStudyLessonDepth[lessonId];
  final chapters = <StudyDepthChapter>[
    ...?original?.chapters,
    ...?supplement?.chapters,
    ...?additional?.chapters,
  ];
  if (chapters.isEmpty) return null;
  return StudyLessonDepth(chapters: chapters);
}
