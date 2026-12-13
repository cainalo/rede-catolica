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

StudyLessonDepth? studyDepthForLesson(String lessonId) =>
    studyLessonDepth[lessonId];
