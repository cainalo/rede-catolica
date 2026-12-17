/// Organização temática dos estudos: núcleos de assuntos e fontes.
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

class CourseCurriculum {
  const CourseCurriculum({
    required this.id,
    required this.level,
    required this.units,
    required this.sources,
  });

  final String id;
  final String level;
  final List<CourseUnit> units;
  final List<String> sources;
}
const Map<String, CourseCurriculum> courseCurricula = {
  'm-credo': CourseCurriculum(
    id: 'm-credo',
    level: 'Formação fundamental · profissão de fé',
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
  ),
  'm-mandamentos': CourseCurriculum(
    id: 'm-mandamentos',
    level: 'Formação fundamental · vida moral',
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
  ),
  'm-maria': CourseCurriculum(
    id: 'm-maria',
    level: 'Formação fundamental · mariologia',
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
  ),
  'm-sacramentos': CourseCurriculum(
    id: 'm-sacramentos',
    level: 'Formação aprofundada · teologia sacramental',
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
  ),
  'm-historia': CourseCurriculum(
    id: 'm-historia',
    level: 'Formação aprofundada · história eclesiástica',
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
      'Documentos dos concílios ecumênicos e fontes patrísticas indicadas em cada tema.',
      'Eusébio de Cesareia, História Eclesiástica; Inácio de Antioquia, Cartas; Irineu de Lião, Contra as Heresias.',
      'Leão XIII, Rerum Novarum; Pio XI, Quadragesimo Anno; João XXIII, Pacem in Terris.',
      'Concílio Vaticano II, Ad Gentes, Dignitatis Humanae, Nostra Aetate, Unitatis Redintegratio e Gaudium et Spes.',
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
