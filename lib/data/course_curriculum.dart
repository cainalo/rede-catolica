/// Plano pedagógico dos cursos: objetivos, unidades, fontes e avaliação.
class CourseUnit {
  const CourseUnit({
    required this.title,
    required this.description,
    required this.lessonIds,
  });
  final String title;
  final String description;
  final List<String> lessonIds;
}

class CourseQuestion {
  const CourseQuestion({
    required this.prompt,
    required this.options,
    required this.correctIndex,
    required this.explanation,
    required this.reference,
  });
  final String prompt;
  final List<String> options;
  final int correctIndex;
  final String explanation;
  final String reference;
}

class CourseCurriculum {
  const CourseCurriculum({
    required this.id,
    required this.level,
    required this.audience,
    required this.objectives,
    required this.units,
    required this.sources,
    required this.assessment,
    this.prerequisites = const <String>[],
    this.studyMethod = const <String>[],
    this.finalActivity = '',
    this.completionCriteria = 'Concluir todas as aulas e obter aprovação na avaliação final.',
  });
  final String id;
  final String level;
  final String audience;
  final List<String> objectives;
  final List<CourseUnit> units;
  final List<String> sources;
  final List<CourseQuestion> assessment;
  final List<String> prerequisites;
  final List<String> studyMethod;
  final String finalActivity;
  final String completionCriteria;
}

const Map<String, CourseCurriculum> courseCurricula = {
  'm-credo': CourseCurriculum(
    id: 'm-credo',
    level: 'Formação fundamental · profissão de fé',
    audience: 'Iniciantes e pessoas que desejam revisar os fundamentos da fé católica.',
    prerequisites: ['Não exige formação prévia; recomenda-se acompanhar o Credo Niceno-Constantinopolitano.'],
    studyMethod: ['Leia cada aula com o Catecismo aberto nas referências indicadas.', 'Anote como cada artigo do Credo se relaciona com a vida de oração e os sacramentos.', 'Retome as perguntas de reflexão antes de avançar.'],
    finalActivity: 'Redija uma síntese do Credo em três partes: o que creio sobre Deus, sobre Cristo e sobre a Igreja e a vida sacramental.',
    completionCriteria: 'Concluir as quatro unidades, rever as fontes do Catecismo e alcançar ao menos quatro respostas corretas na avaliação.',
    objectives: [
      'Compreender o Credo como síntese da fé apostólica e da Revelação.',
      'Reconhecer a unidade dos sete sacramentos e sua relação com Cristo.',
      'Distinguir os sacramentos da iniciação, da cura e do serviço da comunhão.',
      'Relacionar a fé professada com a vida sacramental e a vocação cristã.',
    ],
    units: [
      CourseUnit(title: 'A profissão de fé', description: 'O conteúdo do Credo, a Revelação e a resposta de fé da Igreja.', lessonIds: ['m-credo-l1']),
      CourseUnit(title: 'A vida sacramental', description: 'Os sacramentos como sinais eficazes da graça de Cristo.', lessonIds: ['m-credo-l2']),
      CourseUnit(title: 'A graça que cura', description: 'Reconciliação, conversão e cuidado de quem sofre.', lessonIds: ['m-credo-l3']),
      CourseUnit(title: 'A serviço da comunhão', description: 'Ordem e Matrimônio como vocações para o bem da Igreja e do mundo.', lessonIds: ['m-credo-l4']),
    ],
    sources: [
      'Catecismo da Igreja Católica, 26–184 (profissão de fé).',
      'Catecismo da Igreja Católica, 1113–1134 e 1210–1690 (sacramentos).',
      'Concílio Vaticano II, Dei Verbum, 2–10 (Revelação e fé).',
      'Concílio Vaticano II, Lumen Gentium, 10–11 (sacerdócio comum e sacramentos).',
    ],
    assessment: [
      CourseQuestion(prompt: 'O que a Igreja professa ao rezar o Credo?', options: ['Uma opinião religiosa individual.', 'A fé recebida dos apóstolos e transmitida pela Igreja.', 'Um resumo de normas disciplinares.', 'Uma oração reservada ao clero.'], correctIndex: 1, explanation: 'O Credo é a síntese da fé apostólica e exprime a resposta eclesial à Revelação de Deus.', reference: 'CIC 185–197; DV 5–10.'),
      CourseQuestion(prompt: 'Quantos sacramentos a Igreja reconhece?', options: ['Cinco.', 'Seis.', 'Sete.', 'Oito.'], correctIndex: 2, explanation: 'A Igreja reconhece sete sacramentos instituídos por Cristo e confiados à Igreja.', reference: 'CIC 1113; 1210.'),
      CourseQuestion(prompt: 'Quais são os sacramentos da iniciação cristã?', options: ['Batismo, Confirmação e Eucaristia.', 'Penitência, Unção e Ordem.', 'Batismo, Matrimônio e Eucaristia.', 'Confirmação, Penitência e Unção.'], correctIndex: 0, explanation: 'Batismo, Confirmação e Eucaristia introduzem e amadurecem a vida cristã.', reference: 'CIC 1212.'),
      CourseQuestion(prompt: 'Qual é a finalidade central dos sacramentos?', options: ['Premiar quem já é perfeito.', 'Substituir a fé e a conversão.', 'Ser apenas recordações simbólicas.', 'Comunicar a graça de Cristo por sinais eficazes.'], correctIndex: 3, explanation: 'Os sacramentos são sinais eficazes da graça, instituídos por Cristo e confiados à Igreja.', reference: 'CIC 1127–1131.'),
      CourseQuestion(prompt: 'Por que Ordem e Matrimônio são chamados sacramentos do serviço da comunhão?', options: ['Porque conferem privilégios sociais.', 'Porque orientam a vida para o serviço da Igreja e do próximo.', 'Porque só podem ser recebidos por pessoas consagradas.', 'Porque dispensam a vida comunitária.'], correctIndex: 1, explanation: 'Ambos configuram vocações a serviço da comunhão e da missão, de modos distintos.', reference: 'CIC 1534–1535.'),
    ],
  ),
  'm-mandamentos': CourseCurriculum(
    id: 'm-mandamentos',
    level: 'Formação fundamental · vida moral',
    audience: 'Quem deseja compreender a moral cristã e formar a consciência.',
    prerequisites: ['Conhecimento básico do Credo e da vida cristã.'],
    studyMethod: ['Leia os mandamentos à luz do amor a Deus e ao próximo.', 'Compare os temas com o Sermão da Montanha e as referências do Catecismo.', 'Use as perguntas para examinar situações concretas sem reduzir a moral a uma lista de proibições.'],
    finalActivity: 'Escolha uma situação moral concreta e apresente uma análise com princípios, virtudes, responsabilidade e busca do bem.',
    completionCriteria: 'Concluir as quatro unidades, estudar as referências bíblicas e alcançar ao menos quatro respostas corretas na avaliação.',
    objectives: [
      'Ler os Dez Mandamentos dentro da aliança e da libertação realizada por Deus.',
      'Entender o mandamento do amor como centro e plenitude da vida moral.',
      'Conhecer a consciência, sua formação e o discernimento responsável.',
      'Distinguir pecado, responsabilidade, arrependimento e reconciliação.',
    ],
    units: [
      CourseUnit(title: 'A Lei da aliança', description: 'Os Mandamentos como caminho de liberdade e fidelidade a Deus.', lessonIds: ['m-mandamentos-l1']),
      CourseUnit(title: 'O amor como plenitude', description: 'O ensinamento de Jesus e a caridade como princípio da vida moral.', lessonIds: ['m-mandamentos-l2']),
      CourseUnit(title: 'A consciência cristã', description: 'Prudência, formação, discernimento e exame de consciência.', lessonIds: ['m-mandamentos-l3']),
      CourseUnit(title: 'Pecado e misericórdia', description: 'A gravidade do pecado, a conversão e o recomeço na graça.', lessonIds: ['m-mandamentos-l4']),
    ],
    sources: [
      'Catecismo da Igreja Católica, 1749–1802 (liberdade e consciência).',
      'Catecismo da Igreja Católica, 2052–2557 (os Dez Mandamentos).',
      'Catecismo da Igreja Católica, 1846–1876 (pecado e misericórdia).',
      'Evangelho segundo Mateus, capítulos 5–7 (Sermão da Montanha).',
    ],
    assessment: [
      CourseQuestion(prompt: 'Em que contexto bíblico aparecem os Dez Mandamentos?', options: ['Como código independente da história de Israel.', 'Depois da monarquia de Davi.', 'Na aliança com o povo libertado do Egito.', 'Como regra exclusiva para sacerdotes.'], correctIndex: 2, explanation: 'O Decálogo começa recordando a libertação: a Lei é resposta à iniciativa salvadora de Deus.', reference: 'Ex 20,1–17; Dt 5,6–21; CIC 2056.'),
      CourseQuestion(prompt: 'Como Jesus apresenta a relação entre Lei e amor?', options: ['O amor cumpre e leva a Lei à sua plenitude.', 'O amor torna desnecessária toda responsabilidade moral.', 'A Lei vale apenas para o Antigo Testamento.', 'O amor é apenas um sentimento privado.'], correctIndex: 0, explanation: 'Jesus une o amor a Deus e ao próximo e ensina que toda a Lei depende desses mandamentos.', reference: 'Mt 22,34–40; CIC 2055.'),
      CourseQuestion(prompt: 'O que é a consciência moral?', options: ['A preferência pessoal que nunca pode errar.', 'O sentimento de culpa.', 'Uma regra externa que substitui a liberdade.', 'O juízo da razão pelo qual a pessoa reconhece a qualidade moral de um ato concreto.'], correctIndex: 3, explanation: 'A consciência formula um juízo prático sobre o bem e o mal; deve ser formada e buscar a verdade.', reference: 'CIC 1776–1785.'),
      CourseQuestion(prompt: 'Qual é o caminho adequado diante do pecado?', options: ['Negar a responsabilidade.', 'Reconhecer o mal, arrepender-se e acolher a misericórdia de Deus.', 'Desesperar da possibilidade de perdão.', 'Afirmar que toda escolha é moralmente equivalente.'], correctIndex: 1, explanation: 'A conversão cristã reconhece o pecado e se abre ao perdão e à transformação da graça.', reference: 'CIC 1846–1848; 1422–1424.'),
      CourseQuestion(prompt: 'Por que a liberdade precisa da verdade e da formação?', options: ['Para eliminar a responsabilidade pessoal.', 'Para tornar todas as decisões equivalentes.', 'Para orientar escolhas ao bem verdadeiro, evitando o erro e a escravidão do pecado.', 'Para substituir a prudência por obediência cega.'], correctIndex: 2, explanation: 'A liberdade encontra sua perfeição quando é ordenada a Deus e ao bem; a consciência precisa de formação.', reference: 'CIC 1730–1742; 1783–1785.'),
    ],
  ),
  'm-maria': CourseCurriculum(
    id: 'm-maria',
    level: 'Formação fundamental · mariologia',
    audience: 'Quem deseja compreender a missão de Maria na história da salvação e a devoção católica.',
    prerequisites: ['Leitura introdutória dos Evangelhos; não exige conhecimento teológico especializado.'],
    studyMethod: ['Comece pelas passagens evangélicas indicadas em cada aula.', 'Relacione os títulos marianos com a cristologia e a doutrina da Igreja.', 'Diferencie dogma, devoção legítima e costumes locais.'],
    finalActivity: 'Prepare uma síntese que relacione Maria, Cristo, a Igreja e a esperança cristã usando ao menos três referências do curso.',
    completionCriteria: 'Concluir as quatro unidades, consultar as fontes conciliares e alcançar ao menos quatro respostas corretas na avaliação.',
    objectives: [
      'Identificar os principais textos bíblicos sobre Maria e sua relação com Cristo.',
      'Compreender os quatro dogmas marianos em seu fundamento cristológico.',
      'Distinguir veneração dos santos e adoração devida somente a Deus.',
      'Conhecer o Rosário e a história da devoção a Nossa Senhora Aparecida.',
    ],
    units: [
      CourseUnit(title: 'Maria na história da salvação', description: 'A anunciação, a visitação, Caná, a cruz e a comunidade apostólica.', lessonIds: ['m-maria-l1']),
      CourseUnit(title: 'Os dogmas marianos', description: 'Maternidade divina, virgindade perpétua, Imaculada Conceição e Assunção.', lessonIds: ['m-maria-l2']),
      CourseUnit(title: 'O Rosário e a devoção', description: 'A contemplação dos mistérios de Cristo com Maria e as formas legítimas de piedade.', lessonIds: ['m-maria-l3']),
      CourseUnit(title: 'Nossa Senhora Aparecida', description: 'A origem documentada da devoção e sua recepção no Brasil.', lessonIds: ['m-maria-l4']),
    ],
    sources: [
      'Catecismo da Igreja Católica, 484–511 (Maria na vida de Cristo).',
      'Catecismo da Igreja Católica, 963–975 (Maria na vida da Igreja).',
      'Concílio Vaticano II, Lumen Gentium, capítulo VIII, 52–69.',
      'São João Paulo II, Rosarium Virginis Mariae, 1–25.',
    ],
    assessment: [
      CourseQuestion(prompt: 'Por que Maria é chamada Mãe de Deus?', options: ['Porque é origem da divindade eterna.', 'Porque aquele que nasceu dela segundo a humanidade é verdadeiramente o Filho eterno de Deus.', 'Porque ocupa o lugar da Trindade.', 'Porque sua natureza é divina.'], correctIndex: 1, explanation: 'O título Theotokos protege a verdade de que Jesus Cristo é uma só Pessoa divina, verdadeiro Deus e verdadeiro homem.', reference: 'CIC 495; LG 53.'),
      CourseQuestion(prompt: 'O que afirma o dogma da Imaculada Conceição?', options: ['Que Maria não precisou de Cristo.', 'Que Maria não teve uma vida humana.', 'Que Maria foi preservada do pecado original desde o primeiro instante de sua concepção, por graça de Cristo.', 'Que Maria ressuscitou antes de Jesus.'], correctIndex: 2, explanation: 'A preservação de Maria é fruto singular da graça redentora de Cristo.', reference: 'CIC 490–493.'),
      CourseQuestion(prompt: 'Qual é a finalidade própria do Rosário?', options: ['Contemplar os mistérios de Cristo com Maria.', 'Substituir a liturgia e os sacramentos.', 'Ser uma prática mágica para obter resultados.', 'Evitar a leitura dos Evangelhos.'], correctIndex: 0, explanation: 'O Rosário é uma oração cristológica de contemplação dos mistérios da vida de Jesus.', reference: 'Rosarium Virginis Mariae, 1–3; CIC 971.'),
      CourseQuestion(prompt: 'Qual distinção a fé católica faz na devoção mariana?', options: ['Maria recebe a mesma adoração devida a Deus.', 'Os santos são adorados como deuses menores.', 'A devoção mariana dispensa a mediação de Cristo.', 'A adoração é devida somente a Deus; a Maria se presta veneração singular.'], correctIndex: 3, explanation: 'A veneração a Maria é diferente essencialmente da adoração, e sua missão depende inteiramente de Cristo.', reference: 'CIC 971; LG 66.'),
      CourseQuestion(prompt: 'Qual é a origem da devoção a Nossa Senhora Aparecida segundo a tradição histórica brasileira?', options: ['Uma aparição oficialmente reconhecida no século XX.', 'A imagem encontrada por pescadores no rio Paraíba do Sul, em 1717.', 'Uma devoção trazida por missionários franceses no século XVI.', 'Uma imagem esculpida por Aleijadinho.'], correctIndex: 1, explanation: 'A memória da imagem encontrada por pescadores em 1717 está na origem da devoção de Aparecida.', reference: 'Santuário Nacional de Aparecida; tradição histórica local.'),
    ],
  ),
  'm-sacramentos': CourseCurriculum(
    id: 'm-sacramentos',
    level: 'Formação aprofundada · teologia sacramental',
    audience: 'Catequistas, agentes pastorais e fiéis que desejam estudar os sete sacramentos.',
    prerequisites: ['Conhecimento introdutório do Credo e da vida litúrgica da Igreja.'],
    studyMethod: ['Estude os sacramentos em sua relação com o mistério pascal de Cristo.', 'Para cada sacramento, identifique sinal, ministro, efeitos e disposição do fiel.', 'Consulte os números do Catecismo e os documentos litúrgicos citados.'],
    finalActivity: 'Construa um quadro comparativo dos sete sacramentos, agrupando-os em iniciação cristã, cura e serviço da comunhão.',
    completionCriteria: 'Concluir as sete aulas, revisar a síntese dos sete sacramentos e alcançar ao menos quatro respostas corretas na avaliação.',
    objectives: [
      'Explicar o fundamento cristológico e eclesial da economia sacramental.',
      'Distinguir iniciação cristã, sacramentos de cura e serviço da comunhão.',
      'Descrever sinais, ministros, efeitos e disposições fundamentais de cada sacramento.',
      'Relacionar celebração sacramental, vida litúrgica e missão cristã.',
    ],
    units: [
      CourseUnit(title: 'Iniciação cristã', description: 'O nascimento, o fortalecimento e o alimento da vida cristã.', lessonIds: ['m-sacramentos-batismo','m-sacramentos-confirmacao','m-sacramentos-eucaristia']),
      CourseUnit(title: 'Sacramentos de cura', description: 'A misericórdia de Cristo diante do pecado, da doença e da fragilidade.', lessonIds: ['m-sacramentos-reconciliacao','m-sacramentos-uncao']),
      CourseUnit(title: 'Serviço da comunhão', description: 'A vocação ministerial e a aliança matrimonial a serviço do povo de Deus.', lessonIds: ['m-sacramentos-ordem','m-sacramentos-matrimonio']),
    ],
    sources: [
      'Catecismo da Igreja Católica, 1113–1134 (economia sacramental).',
      'Catecismo da Igreja Católica, 1210–1419 (iniciação cristã).',
      'Catecismo da Igreja Católica, 1420–1532 (sacramentos de cura).',
      'Catecismo da Igreja Católica, 1533–1666 (serviço da comunhão).',
      'Concílio Vaticano II, Sacrosanctum Concilium, 5–14.',
    ],
    assessment: [
      CourseQuestion(prompt: 'Qual é a relação entre Cristo e os sacramentos?', options: ['Os sacramentos são invenções independentes da Igreja.', 'Cristo age nos sacramentos e comunica sua graça por sinais visíveis.', 'Os sacramentos são apenas símbolos de uma lembrança.', 'Os sacramentos substituem a fé.'], correctIndex: 1, explanation: 'Cristo age nos sacramentos e neles comunica a graça; a Igreja celebra aquilo que recebeu do Senhor.', reference: 'CIC 1114–1122.'),
      CourseQuestion(prompt: 'Qual é a sequência da iniciação cristã?', options: ['Penitência, Unção, Ordem.', 'Matrimônio, Batismo, Eucaristia.', 'Batismo, Confirmação e Eucaristia.', 'Confirmação, Ordem e Unção.'], correctIndex: 2, explanation: 'Os três sacramentos formam a unidade da iniciação cristã.', reference: 'CIC 1212.'),
      CourseQuestion(prompt: 'O que acontece na Eucaristia?', options: ['O sacrifício de Cristo é tornado sacramentalmente presente; Cristo está realmente presente sob as espécies do pão e do vinho.', 'Cristo é sacrificado novamente de modo sangrento.', 'O pão e o vinho são apenas recordações subjetivas.', 'A assembleia substitui a ação de Cristo.'], correctIndex: 0, explanation: 'A Missa torna presente sacramentalmente o único sacrifício da cruz e contém a presença real de Cristo.', reference: 'CIC 1362–1377.'),
      CourseQuestion(prompt: 'Quais são os sacramentos de cura?', options: ['Batismo e Confirmação.', 'Ordem e Matrimônio.', 'Eucaristia e Batismo.', 'Penitência e Unção dos Enfermos.'], correctIndex: 3, explanation: 'A Penitência cura a ferida do pecado; a Unção fortalece o fiel na doença e na fragilidade.', reference: 'CIC 1420–1532.'),
      CourseQuestion(prompt: 'Por que Ordem e Matrimônio pertencem ao serviço da comunhão?', options: ['Porque são títulos honoríficos.', 'Porque configuram vocações e missões para a edificação do povo de Deus.', 'Porque garantem superioridade espiritual.', 'Porque eliminam a necessidade de comunidade.'], correctIndex: 1, explanation: 'Esses sacramentos orientam a vida dos fiéis para a edificação e o serviço da comunhão eclesial.', reference: 'CIC 1534–1535.'),
    ],
  ),
  'm-historia': CourseCurriculum(
    id: 'm-historia',
    level: 'Formação aprofundada · história eclesiástica',
    audience: 'Leitores que desejam compreender o desenvolvimento histórico da Igreja sem simplificações.',
    prerequisites: ['Interesse pela história e familiaridade básica com os Evangelhos e Atos dos Apóstolos.'],
    studyMethod: ['Localize cada período em sua cronologia e contexto político-cultural.', 'Diferencie fontes contemporâneas, testemunhos posteriores e interpretações historiográficas.', 'Leia os documentos conciliares em seu texto e contexto, evitando anacronismos.'],
    finalActivity: 'Elabore uma linha do tempo comentada com pelo menos dez marcos, relacionando acontecimentos, fontes primárias, concílios e documentos do Magistério. Para cada marco, indique o contexto e o que a fonte permite concluir.',
    completionCriteria: 'Concluir as dezesseis aulas, consultar as fontes primárias indicadas e alcançar ao menos quatro respostas corretas na avaliação.',
    objectives: [
      'Situar os principais períodos da história da Igreja em seus contextos.',
      'Reconhecer a importância dos mártires, Padres, monges, concílios e movimentos de reforma.',
      'Distinguir acontecimentos históricos, interpretações e tradições posteriores.',
      'Compreender o Concílio Vaticano II em seus documentos e sua recepção.',
    ],
    units: [
      CourseUnit(title: 'A Igreja apostólica', description: 'Pentecostes, missão, ministérios e expansão inicial do Evangelho.', lessonIds: ['m-historia-apostolica']),
      CourseUnit(title: 'Testemunho e perseguição', description: 'Mártires, crises imperiais e reconciliação dos lapsi.', lessonIds: ['m-historia-perseguicoes']),
      CourseUnit(title: 'Da perseguição à liberdade', description: 'Constantino, tolerância, liberdade pública e religião imperial.', lessonIds: ['m-historia-imperio']),
      CourseUnit(title: 'Roma e o ministério de Pedro', description: 'Sucessão apostólica, comunhão episcopal e desenvolvimento do primado.', lessonIds: ['m-historia-primado']),
      CourseUnit(title: 'A fé formulada', description: 'Concílios antigos, controvérsias trinitárias e cristológicas.', lessonIds: ['m-historia-concilios']),
      CourseUnit(title: 'Padres e monaquismo', description: 'Patrística, vida monástica e transmissão da cultura.', lessonIds: ['m-historia-padres']),
      CourseUnit(title: 'Missões na Alta Idade Média', description: 'Povos, línguas, culturas e evangelização medieval.', lessonIds: ['m-historia-missoes-medievais']),
      CourseUnit(title: 'Cristandade medieval', description: 'Mosteiros, universidades, poder e movimentos de reforma.', lessonIds: ['m-historia-medieval']),
      CourseUnit(title: 'Cruzadas e peregrinações', description: 'Contexto medieval, relações entre religiões e purificação da memória.', lessonIds: ['m-historia-cruzadas']),
      CourseUnit(title: 'Oriente e Ocidente', description: 'Tradições orientais, tensões e separação da comunhão.', lessonIds: ['m-historia-oriente']),
      CourseUnit(title: 'Rupturas e Reforma', description: 'Cismas, Reforma protestante e controvérsias do século XVI.', lessonIds: ['m-historia-reformas']),
      CourseUnit(title: 'O Concílio de Trento', description: 'Definições doutrinais, disciplina e renovação pastoral.', lessonIds: ['m-historia-trento']),
      CourseUnit(title: 'Missões modernas', description: 'Evangelização global, povos indígenas e inculturação.', lessonIds: ['m-historia-missoes-modernas']),
      CourseUnit(title: 'Doutrina social e mundo moderno', description: 'Questão operária, guerras, totalitarismos e bem comum.', lessonIds: ['m-historia-social']),
      CourseUnit(title: 'Igreja contemporânea', description: 'Desafios dos séculos XIX e XX e contexto do Vaticano II.', lessonIds: ['m-historia-contemporanea']),
      CourseUnit(title: 'Documentos do Vaticano II', description: 'Leitura orientada das constituições, decretos e declarações.', lessonIds: ['m-historia-vaticano-documentos']),
    ],
    sources: [
      'Catecismo da Igreja Católica, 748–870 (mistério e missão da Igreja).',
      'Concílio Vaticano II, Lumen Gentium.',
      'Concílio Vaticano II, Dei Verbum.',
      'Concílio Vaticano II, Gaudium et Spes.',
      'Documentos dos concílios ecumênicos e fontes patrísticas indicadas em cada aula.',
      'Eusébio de Cesareia, História Eclesiástica; Inácio de Antioquia, Cartas; Irineu de Lião, Contra as Heresias.',
      'Leão XIII, Rerum Novarum; Pio XI, Quadragesimo Anno; João XXIII, Pacem in Terris.',
      'Concílio Vaticano II, Ad Gentes, Dignitatis Humanae, Nostra Aetate, Unitatis Redintegratio e Gaudium et Spes.',
    ],
    assessment: [
      CourseQuestion(prompt: 'Qual acontecimento marca o início público da missão apostólica em Atos?', options: ['A conversão de Constantino.', 'A queda de Jerusalém em 70.', 'Pentecostes e a vinda do Espírito Santo.', 'O Concílio de Niceia.'], correctIndex: 2, explanation: 'Atos dos Apóstolos apresenta Pentecostes como manifestação do Espírito e início do anúncio público da Igreja.', reference: 'At 2; CIC 731–732.'),
      CourseQuestion(prompt: 'Como devem ser compreendidas as perseguições antigas?', options: ['Como um fenômeno uniforme e contínuo por três séculos.', 'Como episódios variados, com contextos e intensidades diferentes.', 'Como uma política idêntica de todos os imperadores.', 'Como eventos sem relação com o testemunho cristão.'], correctIndex: 1, explanation: 'As perseguições tiveram contextos regionais e períodos distintos; não foram uma campanha contínua e uniforme.', reference: 'Fontes patrísticas antigas; história do cristianismo primitivo.'),
      CourseQuestion(prompt: 'Qual foi um objetivo central dos primeiros concílios ecumênicos?', options: ['Definir a fé recebida e responder a controvérsias doutrinais.', 'Criar um novo Evangelho.', 'Substituir a Escritura por decisões políticas.', 'Eliminar a diversidade de línguas litúrgicas.'], correctIndex: 0, explanation: 'Os concílios formularam a fé da Igreja diante de controvérsias, especialmente sobre a identidade de Cristo e a Trindade.', reference: 'Niceia I (325); Constantinopla I (381); Éfeso (431); Calcedônia (451).'),
      CourseQuestion(prompt: 'Qual é a importância histórica dos Padres da Igreja?', options: ['Foram autores medievais sem relação com a Igreja antiga.', 'Eram todos bispos de Roma.', 'Seus textos não são usados na teologia.', 'Testemunham a interpretação antiga da Escritura, a doutrina e a vida eclesial.'], correctIndex: 3, explanation: 'Os Padres são testemunhas privilegiadas da Tradição antiga e ajudam a compreender a recepção da fé.', reference: 'CIC 688; 688–690; Dei Verbum 8.'),
      CourseQuestion(prompt: 'Como o Concílio Vaticano II deve ser lido?', options: ['Como fundação de uma nova Igreja sem continuidade.', 'Somente como mudanças disciplinares.', 'A partir de seus documentos, em continuidade com a Tradição viva da Igreja.', 'Como evento sem importância doutrinal ou pastoral.'], correctIndex: 2, explanation: 'A interpretação católica exige leitura dos textos conciliares e de sua continuidade com a Tradição.', reference: 'Dei Verbum 10; Lumen Gentium; Sacrosanctum Concilium.'),
    ],
  ),
};

CourseCurriculum courseCurriculumFor(String id) {
  final curriculum = courseCurricula[id];
  if (curriculum == null) {
    throw ArgumentError.value(id, 'id', 'Curso não cadastrado.');
  }
  return curriculum;
}
