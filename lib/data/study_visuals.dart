/// Galerias curatoriais com pinturas históricas e fotografias de igrejas.
/// As obras bidimensionais listadas como domínio público são reproduções de
/// obras fora de copyright. Fotografias CC BY/CC BY-SA exibem crédito no slide.
class StudyVisual {
  const StudyVisual({
    required this.url,
    required this.caption,
    required this.sourceUrl,
  });

  final String url;
  final String caption;
  final String sourceUrl;
}

const _creation = StudyVisual(
  url: 'https://commons.wikimedia.org/wiki/Special:FilePath/Sistine_Chapel_ceiling%2C_Creation_of_Adam.jpg?width=1280',
  caption: 'Michelangelo · A criação de Adão · domínio público',
  sourceUrl: 'https://commons.wikimedia.org/wiki/File:Sistine_Chapel_ceiling,_Creation_of_Adam.jpg',
);

const _lastSupper = StudyVisual(
  url: 'https://commons.wikimedia.org/wiki/Special:FilePath/Last_Supper_by_Leonardo_da_Vinci.jpg?width=1280',
  caption: 'Leonardo da Vinci · A Última Ceia · domínio público',
  sourceUrl: 'https://commons.wikimedia.org/wiki/File:Last_Supper_by_Leonardo_da_Vinci.jpg',
);

const _peterBasilica = StudyVisual(
  url: 'https://commons.wikimedia.org/wiki/Special:FilePath/Inside-saint-peter%27s-basilica.jpg?width=1100',
  caption: 'Jakub T. Jankiewicz · Basílica de São Pedro · CC BY 3.0',
  sourceUrl: 'https://commons.wikimedia.org/wiki/File:Inside-saint-peter%27s-basilica.jpg',
);

const _paulConversion = StudyVisual(
  url: 'https://commons.wikimedia.org/wiki/Special:FilePath/CaravaggioConversionPaul01.jpg?width=1100',
  caption: 'Caravaggio · Conversão de São Paulo · domínio público',
  sourceUrl: 'https://commons.wikimedia.org/wiki/File:CaravaggioConversionPaul01.jpg',
);

const _annunciation = StudyVisual(
  url: 'https://commons.wikimedia.org/wiki/Special:FilePath/Fra_Angelico_-_The_Annunciation.jpg?width=1200',
  caption: 'Fra Angelico · A Anunciação · domínio público',
  sourceUrl: 'https://commons.wikimedia.org/wiki/File:Fra_Angelico_-_The_Annunciation.jpg',
);

const _assumption = StudyVisual(
  url: 'https://commons.wikimedia.org/wiki/Special:FilePath/Assumption_of_the_Virgin_%E2%80%93_Titian.jpg?width=1100',
  caption: 'Ticiano · Assunção da Virgem · domínio público',
  sourceUrl: 'https://commons.wikimedia.org/wiki/File:Assumption_of_the_Virgin_%E2%80%93_Titian.jpg',
);

const _coronation = StudyVisual(
  url: 'https://commons.wikimedia.org/wiki/Special:FilePath/Fra_Angelico_%E2%80%94_Coronation_of_the_Virgin.jpg?width=1100',
  caption: 'Fra Angelico · Coroação da Virgem · CC0 / domínio público',
  sourceUrl: 'https://commons.wikimedia.org/wiki/File:Fra_Angelico_%E2%80%94_Coronation_of_the_Virgin.jpg',
);

const _baptism = StudyVisual(
  url: 'https://commons.wikimedia.org/wiki/Special:FilePath/Pietro_Perugino_-_The_Baptism_of_Christ_-_WGA17320.jpg?width=1200',
  caption: 'Pietro Perugino · Batismo de Cristo · domínio público',
  sourceUrl: 'https://commons.wikimedia.org/wiki/File:Pietro_Perugino_-_The_Baptism_of_Christ_-_WGA17320.jpg',
);

const _mosesIcon = StudyVisual(
  url: 'https://commons.wikimedia.org/wiki/Special:FilePath/Moisei_St.Catherin_Sinai.jpg?width=1000',
  caption: 'Ícone bizantino · Moisés com as Tábuas da Lei · domínio público',
  sourceUrl: 'https://commons.wikimedia.org/wiki/File:Moisei_St.Catherin_Sinai.jpg',
);

const _mosesDoré = StudyVisual(
  url: 'https://commons.wikimedia.org/wiki/Special:FilePath/Moses_radiant.jpg?width=1000',
  caption: 'Gustave Doré · Moisés apresenta a Lei · domínio público',
  sourceUrl: 'https://commons.wikimedia.org/wiki/File:Moses_radiant.jpg',
);

const _sermonMount = StudyVisual(
  url: 'https://commons.wikimedia.org/wiki/Special:FilePath/Bloch-SermonOnTheMount.jpg?width=1200',
  caption: 'Carl Bloch · Sermão da Montanha · domínio público',
  sourceUrl: 'https://commons.wikimedia.org/wiki/File:Bloch-SermonOnTheMount.jpg',
);

const _pentecost = StudyVisual(
  url: 'https://commons.wikimedia.org/wiki/Special:FilePath/Pentecost_mosaic.jpg?width=1200',
  caption: 'Pete Unseth · Mosaico de Pentecostes · CC BY-SA 4.0',
  sourceUrl: 'https://commons.wikimedia.org/wiki/File:Pentecost_mosaic.jpg',
);

const _councilTrent = StudyVisual(
  url: 'https://commons.wikimedia.org/wiki/Special:FilePath/Council_of_Trent.JPG?width=1100',
  caption: 'Concílio de Trento · pintura histórica · domínio público',
  sourceUrl: 'https://commons.wikimedia.org/wiki/File:Council_of_Trent.JPG',
);

const _nicea = StudyVisual(
  url: 'https://commons.wikimedia.org/wiki/Special:FilePath/Nicea.jpg?width=1100',
  caption: 'Afresco do Concílio de Niceia · Salão Sistino, Vaticano · 1590',
  sourceUrl: 'https://commons.wikimedia.org/wiki/File:Nicea.jpg',
);

const Map<String, List<StudyVisual>> _visualsByStudy = {
  'm-credo': [_creation, _lastSupper, _peterBasilica, _baptism, _paulConversion],
  'm-mandamentos': [_mosesIcon, _mosesDoré, _sermonMount, _creation, _paulConversion],
  'm-maria': [_annunciation, _coronation, _assumption, _pentecost, _peterBasilica],
  'm-sacramentos': [_baptism, _lastSupper, _annunciation, _peterBasilica, _creation],
  'm-historia': [_pentecost, _peterBasilica, _nicea, _councilTrent, _paulConversion],
};

/// Retorna uma imagem diferente para cada posição do mesmo tema.
/// A rotação tem semente estável por tema, evitando que slides vizinhos
/// repitam sempre a mesma fotografia ou pintura.
StudyVisual studyVisualFor(String lessonId, int slideIndex) {
  final studyId = lessonId.split('-').take(2).join('-');
  final gallery = _visualsByStudy[studyId] ??
      const [_creation, _lastSupper, _peterBasilica, _annunciation];
  final seed = lessonId.codeUnits.fold<int>(0, (sum, unit) => sum + unit) %
      gallery.length;
  return gallery[(seed + slideIndex) % gallery.length];
}
