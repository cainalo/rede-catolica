/// Obras de arte sacra em domínio público, escolhidas individualmente
/// para acompanhar cada mistério do Rosário.
class RosaryArtwork {
  const RosaryArtwork({
    required this.title,
    required this.artist,
    required this.imageUrl,
    required this.sourceUrl,
  });

  final String title;
  final String artist;
  final String imageUrl;
  final String sourceUrl;
}

const Map<String, List<RosaryArtwork>> rosaryArtworks = {
  'gozosos': [
    RosaryArtwork(title: 'A Anunciação', artist: 'Fra Angelico', imageUrl: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/f/fe/Angelico%2C_prado.jpg/1280px-Angelico%2C_prado.jpg', sourceUrl: 'https://commons.wikimedia.org/wiki/File:Angelico,_prado.jpg'),
    RosaryArtwork(title: 'A Visitação', artist: 'Domenico Ghirlandaio', imageUrl: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/d/dc/La_Visitation_avec_Marie-Jacobie_et_Marie-Salom%C3%A9_-_Domenico_Ghirlandaio_-_Mus%C3%A9e_du_Louvre_Peintures_INV_297_%3B_MR_240.jpg/1280px-La_Visitation_avec_Marie-Jacobie_et_Marie-Salom%C3%A9_-_Domenico_Ghirlandaio_-_Mus%C3%A9e_du_Louvre_Peintures_INV_297_%3B_MR_240.jpg', sourceUrl: 'https://commons.wikimedia.org/wiki/File:La_Visitation_avec_Marie-Jacobie_et_Marie-Salom%C3%A9_-_Domenico_Ghirlandaio_-_Mus%C3%A9e_du_Louvre_Peintures_INV_297;_MR_240.jpg'),
    RosaryArtwork(title: 'A Adoração dos Pastores', artist: 'Bartolomé Esteban Murillo', imageUrl: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/1/18/Adoration_of_the_Shepherds%2C_Murillo_%28Prado_Museum%29.jpg/1280px-Adoration_of_the_Shepherds%2C_Murillo_%28Prado_Museum%29.jpg', sourceUrl: 'https://commons.wikimedia.org/wiki/File:Adoration_of_the_Shepherds,_Murillo_(Prado_Museum).jpg'),
    RosaryArtwork(title: 'A Apresentação no Templo', artist: 'Fra Bartolommeo', imageUrl: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/2/20/Fra_Bartolommeo_-_The_Scene_of_Christ_in_the_Temple_-_Google_Art_Project.jpg/1280px-Fra_Bartolommeo_-_The_Scene_of_Christ_in_the_Temple_-_Google_Art_Project.jpg', sourceUrl: 'https://commons.wikimedia.org/wiki/File:Fra_Bartolommeo_-_The_Scene_of_Christ_in_the_Temple_-_Google_Art_Project.jpg'),
    RosaryArtwork(title: 'Jesus entre os Doutores', artist: 'William Holman Hunt', imageUrl: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/f/f0/William_Holman_Hunt_-_The_Finding_of_the_Saviour_in_the_Temple_-_Google_Art_Project.jpg/1280px-William_Holman_Hunt_-_The_Finding_of_the_Saviour_in_the_Temple_-_Google_Art_Project.jpg', sourceUrl: 'https://commons.wikimedia.org/wiki/File:William_Holman_Hunt_-_The_Finding_of_the_Saviour_in_the_Temple_-_Google_Art_Project.jpg'),
  ],
  'luminosos': [
    RosaryArtwork(title: 'O Batismo de Cristo', artist: 'Piero della Francesca', imageUrl: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/9/92/Piero_della_Francesca_-_Battesimo_di_Cristo_%28National_Gallery%2C_London%29.jpg/960px-Piero_della_Francesca_-_Battesimo_di_Cristo_%28National_Gallery%2C_London%29.jpg', sourceUrl: 'https://commons.wikimedia.org/wiki/File:Piero_della_Francesca_-_Battesimo_di_Cristo_(National_Gallery,_London).jpg'),
    RosaryArtwork(title: 'As Bodas de Caná', artist: 'Gerard David', imageUrl: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/7/7f/Gerard_David_-_The_Marriage_at_Cana.jpg/1280px-Gerard_David_-_The_Marriage_at_Cana.jpg', sourceUrl: 'https://commons.wikimedia.org/wiki/File:Gerard_David_-_The_Marriage_at_Cana.jpg'),
    RosaryArtwork(title: 'O Sermão da Montanha', artist: 'Carl Bloch', imageUrl: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/9/96/Bloch-SermonOnTheMount.jpg/960px-Bloch-SermonOnTheMount.jpg', sourceUrl: 'https://commons.wikimedia.org/wiki/File:Bloch-SermonOnTheMount.jpg'),
    RosaryArtwork(title: 'A Transfiguração', artist: 'Rafael', imageUrl: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/5/51/Transfiguration_Raphael.jpg/960px-Transfiguration_Raphael.jpg', sourceUrl: 'https://commons.wikimedia.org/wiki/File:Transfiguration_Raphael.jpg'),
    RosaryArtwork(title: 'A Última Ceia', artist: 'Juan de Juanes', imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/f/f6/La_%C3%9Altima_Cena_%28Juan_de_Juanes%29_%28restaurada%29.jpg', sourceUrl: 'https://commons.wikimedia.org/wiki/File:La_%C3%9Altima_Cena_(Juan_de_Juanes)_(restaurada).jpg'),
  ],
  'dolorosos': [
    RosaryArtwork(title: 'Cristo no Getsêmani', artist: 'Carl Heinrich Bloch', imageUrl: 'https://upload.wikimedia.org/wikipedia/commons/5/54/Carl_Heinrich_Bloch_-_Gethsemane.jpg', sourceUrl: 'https://commons.wikimedia.org/wiki/File:Carl_Heinrich_Bloch_-_Gethsemane.jpg'),
    RosaryArtwork(title: 'A Flagelação de Cristo', artist: 'Caravaggio', imageUrl: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/a/ad/The_Flagellation_of_Christ-Caravaggio_%281607%29.jpg/960px-The_Flagellation_of_Christ-Caravaggio_%281607%29.jpg', sourceUrl: 'https://commons.wikimedia.org/wiki/File:The_Flagellation_of_Christ-Caravaggio_(1607).jpg'),
    RosaryArtwork(title: 'A Coroação de Espinhos', artist: 'Caravaggio', imageUrl: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/7/7d/The_Crowning_with_Thorns-Caravaggio_%281602%29.jpg/1280px-The_Crowning_with_Thorns-Caravaggio_%281602%29.jpg', sourceUrl: 'https://commons.wikimedia.org/wiki/File:The_Crowning_with_Thorns-Caravaggio_(1602).jpg'),
    RosaryArtwork(title: 'Cristo a Caminho do Calvário', artist: 'Rafael', imageUrl: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/c/cb/Christ_Falling_on_the_Way_to_Calvary_-_Raphael.jpg/960px-Christ_Falling_on_the_Way_to_Calvary_-_Raphael.jpg', sourceUrl: 'https://commons.wikimedia.org/wiki/File:Christ_Falling_on_the_Way_to_Calvary_-_Raphael.jpg'),
    RosaryArtwork(title: 'Cristo Crucificado', artist: 'Diego Velázquez', imageUrl: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/d/d7/Cristo_crucificado.jpg/960px-Cristo_crucificado.jpg', sourceUrl: 'https://commons.wikimedia.org/wiki/File:Cristo_crucificado.jpg'),
  ],
  'gloriosos': [
    RosaryArtwork(title: 'A Ressurreição', artist: 'Matthias Grünewald', imageUrl: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/6/68/Grunewald_Resurrection_Isenheim.jpg/960px-Grunewald_Resurrection_Isenheim.jpg', sourceUrl: 'https://commons.wikimedia.org/wiki/File:Grunewald_Resurrection_Isenheim.jpg'),
    RosaryArtwork(title: 'A Ascensão de Cristo', artist: 'Pietro Perugino', imageUrl: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/6/67/Pietro_Perugino_cat48c.jpg/960px-Pietro_Perugino_cat48c.jpg', sourceUrl: 'https://commons.wikimedia.org/wiki/File:Pietro_Perugino_cat48c.jpg'),
    RosaryArtwork(title: 'Pentecostes', artist: 'El Greco', imageUrl: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/d/d3/Pentecost%C3%A9s_%28El_Greco%2C_c._1600%29_Prado.jpg/500px-Pentecost%C3%A9s_%28El_Greco%2C_c._1600%29_Prado.jpg', sourceUrl: 'https://commons.wikimedia.org/wiki/File:Pentecost%C3%A9s_(El_Greco,_c._1600)_Prado.jpg'),
    RosaryArtwork(title: 'A Assunção da Virgem', artist: 'Bartolomé Esteban Murillo', imageUrl: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/7/7c/Bartolome_Murillo_-_Assumption_of_the_Virgin.jpg/960px-Bartolome_Murillo_-_Assumption_of_the_Virgin.jpg', sourceUrl: 'https://commons.wikimedia.org/wiki/File:Bartolome_Murillo_-_Assumption_of_the_Virgin.jpg'),
    RosaryArtwork(title: 'A Coroação da Virgem', artist: 'Diego Velázquez', imageUrl: 'https://thumb.wikimedia.org/wikipedia/commons/thumb/b/b5/Diego_Vel%C3%A1zquez_-_Coronation_of_the_Virgin_-_Prado.jpg/960px-Diego_Vel%C3%A1zquez_-_Coronation_of_the_Virgin_-_Prado.jpg', sourceUrl: 'https://commons.wikimedia.org/wiki/File:Diego_Vel%C3%A1zquez_-_Coronation_of_the_Virgin_-_Prado.jpg'),
  ],
};

RosaryArtwork rosaryArtworkFor(String setId, int mysteryIndex) {
  final artworks = rosaryArtworks[setId] ?? rosaryArtworks['gozosos']!;
  return artworks[mysteryIndex.clamp(0, 4).toInt()];
}
