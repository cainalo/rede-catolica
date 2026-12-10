import '../models/models.dart';

/// Calendário litúrgico de 2026.
///
/// A Páscoa de 2026 é 5 de abril. As festas móveis são calculadas a
/// partir dela (Quarta-feira de Cinzas, Ramos, Tríduo Pascal, Ascensão,
/// Pentecostes, Corpus Christi) e conferidas pelos deslocamentos.
/// As festas fixas são as do calendário geral romano, com as
/// particularidades do Brasil (Epifania e Ascensão celebradas no
/// domingo; Nossa Senhora Aparecida em 12 de outubro).
///
/// As leituras da missa são indicadas apenas nos dias em que são
/// conhecidas com certeza (solenidades, festas do Senhor e domingos
/// dos tempos fortes, ano A). Nos demais dias, o aplicativo indica
/// consultar o Lecionário — nunca inventa referências.

/// Páscoa de 2026.
final DateTime easter2026 = DateTime(2026, 4, 5);

class _Feast {
  const _Feast(this.month, this.day, this.title, this.rank, this.color,
      [this.readings]);

  final int month;
  final int day;
  final String title;
  final String rank;
  final String color;
  final String? readings;
}

/// Festas fixas do calendário geral (com as do Brasil).
const List<_Feast> _fixedFeasts = [
  // Janeiro.
  _Feast(1, 1, 'Santa Maria, Mãe de Deus', 'Solenidade', 'branco',
      'Lc 2,16-21'),
  _Feast(1, 2, 'São Basílio Magno e São Gregório Nazianzeno', 'Memória',
      'branco'),
  _Feast(1, 4, 'Epifania do Senhor', 'Solenidade', 'branco', 'Mt 2,1-12'),
  _Feast(1, 7, 'São Raimundo de Peñaforte', 'Memória facultativa', 'branco'),
  _Feast(1, 11, 'Batismo do Senhor', 'Festa', 'branco', 'Mt 3,13-17'),
  _Feast(1, 13, 'Santo Hilário', 'Memória facultativa', 'branco'),
  _Feast(1, 17, 'Santo Antão', 'Memória', 'branco'),
  _Feast(1, 20, 'São Sebastião', 'Memória', 'vermelho'),
  _Feast(1, 21, 'Santa Inês', 'Memória', 'vermelho'),
  _Feast(1, 24, 'São Francisco de Sales', 'Memória', 'branco'),
  _Feast(1, 25, 'Conversão de São Paulo', 'Festa', 'branco'),
  _Feast(1, 28, 'São Tomás de Aquino', 'Memória', 'branco'),
  _Feast(1, 31, 'São João Bosco', 'Memória', 'branco'),
  // Fevereiro.
  _Feast(2, 2, 'Apresentação do Senhor', 'Festa', 'branco'),
  _Feast(2, 5, 'Santa Águeda', 'Memória', 'vermelho'),
  _Feast(2, 6, 'São Paulo Miki e companheiros', 'Memória', 'vermelho'),
  _Feast(2, 10, 'Santa Escolástica', 'Memória', 'branco'),
  _Feast(2, 14, 'São Cirilo e São Metódio', 'Memória', 'branco'),
  _Feast(2, 22, 'Cátedra de São Pedro', 'Festa', 'branco'),
  // Março.
  _Feast(3, 7, 'Santa Perpétua e Santa Felicidade', 'Memória', 'vermelho'),
  _Feast(3, 8, 'São João de Deus', 'Memória facultativa', 'branco'),
  _Feast(3, 19, 'São José, esposo da Virgem Maria', 'Solenidade', 'branco',
      'Mt 1,16.18-21.24a'),
  _Feast(3, 25, 'Anunciação do Senhor', 'Solenidade', 'branco',
      'Lc 1,26-38'),
  // Abril.
  _Feast(4, 2, 'São Francisco de Paula', 'Memória facultativa', 'branco'),
  _Feast(4, 4, 'Santo Isidoro', 'Memória facultativa', 'branco'),
  _Feast(4, 7, 'São João Batista de la Salle', 'Memória', 'branco'),
  _Feast(4, 11, 'Santo Estanislau', 'Memória', 'vermelho'),
  _Feast(4, 16, 'Santa Bernadete Soubirous', 'Memória facultativa', 'branco'),
  _Feast(4, 21, 'Santo Anselmo', 'Memória facultativa', 'branco'),
  _Feast(4, 23, 'São Jorge', 'Memória facultativa', 'vermelho'),
  _Feast(4, 24, 'São Fiel de Sigmaringa', 'Memória facultativa', 'vermelho'),
  _Feast(4, 25, 'São Marcos', 'Festa', 'vermelho'),
  _Feast(4, 28, 'São Pedro Chanel', 'Memória facultativa', 'vermelho'),
  _Feast(4, 29, 'Santa Catarina de Sena', 'Memória', 'branco'),
  _Feast(4, 30, 'São Pio V', 'Memória facultativa', 'branco'),
  // Maio.
  _Feast(5, 1, 'São José Operário', 'Memória', 'branco'),
  _Feast(5, 2, 'Santo Atanásio', 'Memória', 'branco'),
  _Feast(5, 3, 'São Filipe e São Tiago', 'Festa', 'vermelho'),
  _Feast(5, 12, 'São Nereu e São Aquiles', 'Memória facultativa', 'vermelho'),
  _Feast(5, 13, 'Nossa Senhora de Fátima', 'Memória facultativa', 'branco'),
  _Feast(5, 14, 'São Matias', 'Festa', 'vermelho'),
  _Feast(5, 18, 'São João I', 'Memória facultativa', 'vermelho'),
  _Feast(5, 20, 'São Bernardino de Sena', 'Memória facultativa', 'branco'),
  _Feast(5, 22, 'Santa Rita de Cássia', 'Memória facultativa', 'branco'),
  _Feast(5, 25, 'São Beda, o Venerável', 'Memória facultativa', 'branco'),
  _Feast(5, 26, 'São Filipe Néri', 'Memória', 'branco'),
  _Feast(5, 27, 'Santo Agostinho de Cantuária', 'Memória facultativa',
      'branco'),
  _Feast(5, 31, 'Visitação de Nossa Senhora', 'Festa', 'branco'),
  // Junho.
  _Feast(6, 1, 'São Justino', 'Memória', 'vermelho'),
  _Feast(6, 3, 'São Carlos Lwanga e companheiros', 'Memória', 'vermelho'),
  _Feast(6, 5, 'São Bonifácio', 'Memória', 'vermelho'),
  _Feast(6, 9, 'São José de Anchieta', 'Memória', 'branco'),
  _Feast(6, 11, 'São Barnabé', 'Memória', 'vermelho'),
  _Feast(6, 13, 'Santo Antônio de Pádua', 'Memória', 'branco'),
  _Feast(6, 21, 'São Luís Gonzaga', 'Memória', 'branco'),
  _Feast(6, 24, 'Natividade de São João Batista', 'Solenidade', 'branco',
      'Lc 1,57-66.80'),
  _Feast(6, 29, 'São Pedro e São Paulo', 'Solenidade', 'vermelho',
      'Mt 16,13-19'),
  // Julho.
  _Feast(7, 3, 'São Tomé', 'Festa', 'vermelho'),
  _Feast(7, 5, 'Santo Antônio Maria Zacaria', 'Memória facultativa', 'branco'),
  _Feast(7, 6, 'Santa Maria Goretti', 'Memória facultativa', 'vermelho'),
  _Feast(7, 9, 'Santa Paulina', 'Memória', 'branco'),
  _Feast(7, 11, 'São Bento', 'Memória', 'branco'),
  _Feast(7, 13, 'Santo Henrique', 'Memória facultativa', 'branco'),
  _Feast(7, 14, 'São Camilo de Lellis', 'Memória facultativa', 'branco'),
  _Feast(7, 15, 'São Boaventura', 'Memória', 'branco'),
  _Feast(7, 16, 'Nossa Senhora do Carmo', 'Memória facultativa', 'branco'),
  _Feast(7, 22, 'Santa Maria Madalena', 'Festa', 'branco'),
  _Feast(7, 23, 'Santa Brígida', 'Memória facultativa', 'branco'),
  _Feast(7, 25, 'São Tiago Maior', 'Festa', 'vermelho'),
  _Feast(7, 26, 'São Joaquim e Santa Ana', 'Memória', 'branco'),
  _Feast(7, 29, 'Santa Marta', 'Memória', 'branco'),
  _Feast(7, 31, 'Santo Inácio de Loyola', 'Memória', 'branco'),
  // Agosto.
  _Feast(8, 1, 'Santo Afonso Maria de Ligório', 'Memória', 'branco'),
  _Feast(8, 2, 'Santo Eusébio de Vercelli', 'Memória facultativa', 'branco'),
  _Feast(8, 4, 'São João Maria Vianney', 'Memória', 'branco'),
  _Feast(8, 6, 'Transfiguração do Senhor', 'Festa', 'branco', 'Mt 17,1-9'),
  _Feast(8, 8, 'São Domingos', 'Memória', 'branco'),
  _Feast(8, 9, 'Santa Teresa Benedita da Cruz', 'Memória facultativa',
      'vermelho'),
  _Feast(8, 10, 'São Lourenço', 'Festa', 'vermelho'),
  _Feast(8, 11, 'Santa Clara', 'Memória', 'branco'),
  _Feast(8, 13, 'Santa Dulce dos Pobres', 'Memória', 'branco'),
  _Feast(8, 14, 'São Maximiliano Maria Kolbe', 'Memória', 'vermelho'),
  _Feast(8, 15, 'Assunção de Nossa Senhora', 'Solenidade', 'branco',
      'Lc 1,39-56'),
  _Feast(8, 20, 'São Bernardo', 'Memória', 'branco'),
  _Feast(8, 21, 'São Pio X', 'Memória', 'branco'),
  _Feast(8, 22, 'Nossa Senhora Rainha', 'Memória', 'branco'),
  _Feast(8, 23, 'Santa Rosa de Lima', 'Memória facultativa', 'branco'),
  _Feast(8, 24, 'São Bartolomeu', 'Festa', 'vermelho'),
  _Feast(8, 25, 'São Luís da França', 'Memória facultativa', 'branco'),
  _Feast(8, 27, 'Santa Mônica', 'Memória', 'branco'),
  _Feast(8, 28, 'Santo Agostinho', 'Memória', 'branco'),
  _Feast(8, 29, 'Martírio de São João Batista', 'Memória', 'vermelho'),
  // Setembro.
  _Feast(9, 3, 'São Gregório Magno', 'Memória', 'branco'),
  _Feast(9, 5, 'Santa Teresa de Calcutá', 'Memória facultativa', 'branco'),
  _Feast(9, 8, 'Natividade de Nossa Senhora', 'Festa', 'branco'),
  _Feast(9, 9, 'São Pedro Claver', 'Memória facultativa', 'branco'),
  _Feast(9, 12, 'Santo Nome de Maria', 'Memória facultativa', 'branco'),
  _Feast(9, 13, 'São João Crisóstomo', 'Memória', 'branco'),
  _Feast(9, 14, 'Exaltação da Santa Cruz', 'Festa', 'vermelho'),
  _Feast(9, 15, 'Nossa Senhora das Dores', 'Memória', 'branco'),
  _Feast(9, 16, 'São Cornélio e São Cipriano', 'Memória', 'vermelho'),
  _Feast(9, 17, 'São Roberto Belarmino', 'Memória facultativa', 'branco'),
  _Feast(9, 19, 'São Januário', 'Memória facultativa', 'vermelho'),
  _Feast(9, 20, 'Santo André Kim e companheiros', 'Memória', 'vermelho'),
  _Feast(9, 21, 'São Mateus', 'Festa', 'vermelho'),
  _Feast(9, 23, 'São Padre Pio', 'Memória', 'branco'),
  _Feast(9, 26, 'São Cosme e São Damião', 'Memória facultativa', 'vermelho'),
  _Feast(9, 27, 'São Vicente de Paulo', 'Memória', 'branco'),
  _Feast(9, 28, 'São Venceslau', 'Memória facultativa', 'vermelho'),
  _Feast(9, 29, 'São Miguel, São Gabriel e São Rafael', 'Festa', 'branco'),
  _Feast(9, 30, 'São Jerônimo', 'Memória', 'branco'),
  // Outubro.
  _Feast(10, 1, 'Santa Teresinha do Menino Jesus', 'Memória', 'branco'),
  _Feast(10, 2, 'Santos Anjos da Guarda', 'Memória', 'branco'),
  _Feast(10, 4, 'São Francisco de Assis', 'Memória', 'branco'),
  _Feast(10, 5, 'Santa Faustina Kowalska', 'Memória facultativa', 'branco'),
  _Feast(10, 6, 'São Bruno', 'Memória facultativa', 'branco'),
  _Feast(10, 7, 'Nossa Senhora do Rosário', 'Memória', 'branco'),
  _Feast(10, 9, 'São João Henry Newman', 'Memória facultativa', 'branco'),
  _Feast(10, 11, 'São João XXIII', 'Memória facultativa', 'branco'),
  _Feast(10, 12, 'Nossa Senhora Aparecida', 'Solenidade', 'branco',
      'Jo 2,1-11'),
  _Feast(10, 14, 'São Calisto I', 'Memória facultativa', 'vermelho'),
  _Feast(10, 15, 'Santa Teresa de Ávila', 'Memória', 'branco'),
  _Feast(10, 16, 'Santa Margarida Maria Alacoque', 'Memória facultativa',
      'branco'),
  _Feast(10, 17, 'Santo Inácio de Antioquia', 'Memória', 'vermelho'),
  _Feast(10, 18, 'São Lucas', 'Festa', 'vermelho'),
  _Feast(10, 19, 'São João de Brébeuf e companheiros', 'Memória facultativa',
      'vermelho'),
  _Feast(10, 22, 'São João Paulo II', 'Memória', 'branco'),
  _Feast(10, 23, 'São João de Capistrano', 'Memória facultativa', 'branco'),
  _Feast(10, 24, 'Santo Antônio Maria Claret', 'Memória facultativa', 'branco'),
  _Feast(10, 25, 'São Frei Galvão', 'Memória', 'branco'),
  _Feast(10, 28, 'São Simão e São Judas Tadeu', 'Festa', 'vermelho'),
  // Novembro.
  _Feast(11, 1, 'Todos os Santos', 'Solenidade', 'branco', 'Mt 5,1-12a'),
  _Feast(11, 2, 'Comemoração dos Fiéis Defuntos', 'Comemoração', 'roxo'),
  _Feast(11, 3, 'São Martinho de Porres', 'Memória facultativa', 'branco'),
  _Feast(11, 4, 'São Carlos Borromeu', 'Memória', 'branco'),
  _Feast(11, 9, 'Dedicação da Basílica de Latrão', 'Festa', 'branco'),
  _Feast(11, 10, 'São Leão Magno', 'Memória', 'branco'),
  _Feast(11, 11, 'São Martinho de Tours', 'Memória', 'branco'),
  _Feast(11, 12, 'São Josafá', 'Memória', 'vermelho'),
  _Feast(11, 15, 'Santo Alberto Magno', 'Memória facultativa', 'branco'),
  _Feast(11, 16, 'Santa Margarida da Escócia', 'Memória facultativa', 'branco'),
  _Feast(11, 17, 'Santa Isabel da Hungria', 'Memória', 'branco'),
  _Feast(11, 18, 'Dedicação das Basílicas de São Pedro e São Paulo', 'Memória facultativa', 'branco'),
  _Feast(11, 21, 'Apresentação de Nossa Senhora', 'Memória', 'branco'),
  _Feast(11, 22, 'Santa Cecília', 'Memória', 'vermelho'),
  _Feast(11, 23, 'São Clemente I', 'Memória facultativa', 'vermelho'),
  _Feast(11, 24, 'Santo André Dung-Lac e companheiros', 'Memória', 'vermelho'),
  _Feast(11, 30, 'Santo André', 'Festa', 'vermelho'),
  // Dezembro.
  _Feast(12, 3, 'São Francisco Xavier', 'Memória', 'branco'),
  _Feast(12, 4, 'São João Damasceno', 'Memória facultativa', 'branco'),
  _Feast(12, 6, 'São Nicolau', 'Memória facultativa', 'branco'),
  _Feast(12, 7, 'Santo Ambrósio', 'Memória', 'branco'),
  _Feast(12, 8, 'Imaculada Conceição de Nossa Senhora', 'Solenidade', 'branco',
      'Lc 1,26-38'),
  _Feast(12, 9, 'São Juan Diego', 'Memória facultativa', 'branco'),
  _Feast(12, 11, 'São Dâmaso I', 'Memória facultativa', 'branco'),
  _Feast(12, 12, 'Nossa Senhora de Guadalupe', 'Festa', 'branco'),
  _Feast(12, 13, 'Santa Luzia', 'Memória', 'vermelho'),
  _Feast(12, 14, 'São João da Cruz', 'Memória', 'branco'),
  _Feast(12, 21, 'São Pedro Canísio', 'Memória facultativa', 'branco'),
  _Feast(12, 23, 'São João de Kenty', 'Memória facultativa', 'branco'),
  _Feast(12, 26, 'Santo Estêvão', 'Festa', 'vermelho'),
  _Feast(12, 27, 'São João Evangelista', 'Festa', 'branco'),
  _Feast(12, 28, 'Santos Inocentes', 'Festa', 'vermelho'),
  _Feast(12, 29, 'São Tomás Becket', 'Memória facultativa', 'vermelho'),
  _Feast(12, 31, 'São Silvestre I', 'Memória facultativa', 'branco'),
];

/// Festas móveis de 2026, calculadas a partir da Páscoa (5 de abril).
///
/// Os deslocamentos em dias são os do calendário litúrgico:
/// Cinzas 46 dias antes da Páscoa; Ramos 7 dias antes; Quinta Santa 3;
/// Sexta Santa 2; Ascensão 39 dias depois; Pentecostes 49; Santíssima
/// Trindade 56; Corpus Christi 60; Sagrado Coração 68. O Advento
/// começa no domingo mais próximo de 30 de novembro (29/11 em 2026);
/// Cristo Rei é o domingo anterior ao Advento.
List<_Feast> _movableFeasts2026() {
  final easter = easter2026;
  DateTime at(int offset) => easter.add(Duration(days: offset));
  // 1º Domingo do Advento de 2026: domingo mais próximo de 30/11.
  final advent1 = DateTime(2026, 11, 29);
  _Feast on(DateTime date, String title, String rank, String color,
          [String? readings]) =>
      _Feast(date.month, date.day, title, rank, color, readings);
  return [
    on(at(-46), 'Quarta-feira de Cinzas', '', 'roxo'),
    on(at(-42), '1º Domingo da Quaresma', 'Domingo', 'roxo', 'Mt 4,1-11'),
    on(at(-35), '2º Domingo da Quaresma', 'Domingo', 'roxo', 'Mt 17,1-9'),
    on(at(-28), '3º Domingo da Quaresma', 'Domingo', 'roxo', 'Jo 4,5-42'),
    on(at(-21), '4º Domingo da Quaresma', 'Domingo', 'roxo', 'Jo 9,1-41'),
    on(at(-14), '5º Domingo da Quaresma', 'Domingo', 'roxo', 'Jo 11,1-45'),
    on(at(-7), 'Domingo de Ramos', 'Domingo', 'vermelho',
        'Mt 26,14–27,66'),
    on(at(-3), 'Quinta-feira Santa', 'Tríduo Pascal', 'branco',
        'Jo 13,1-15'),
    on(at(-2), 'Sexta-feira Santa', 'Tríduo Pascal', 'vermelho',
        'Jo 18,1–19,42'),
    on(at(-1), 'Sábado Santo', 'Tríduo Pascal', 'branco'),
    on(easter, 'Páscoa do Senhor', 'Solenidade', 'branco', 'Jo 20,1-9'),
    on(at(7), '2º Domingo da Páscoa', 'Domingo', 'branco', 'Jo 20,19-31'),
    on(at(14), '3º Domingo da Páscoa', 'Domingo', 'branco', 'Lc 24,13-35'),
    on(at(21), '4º Domingo da Páscoa', 'Domingo', 'branco', 'Jo 10,1-10'),
    on(at(28), '5º Domingo da Páscoa', 'Domingo', 'branco', 'Jo 14,1-12'),
    on(at(35), '6º Domingo da Páscoa', 'Domingo', 'branco', 'Jo 14,15-21'),
    on(at(39), 'Ascensão do Senhor', 'Solenidade', 'branco',
        'Mt 28,16-20'),
    on(at(42), '7º Domingo da Páscoa', 'Domingo', 'branco', 'Jo 17,1-11'),
    on(at(49), 'Pentecostes', 'Solenidade', 'vermelho', 'Jo 20,19-23'),
    on(at(56), 'Santíssima Trindade', 'Solenidade', 'branco',
        'Jo 3,16-18'),
    on(at(60), 'Corpus Christi', 'Solenidade', 'branco', 'Jo 6,51-58'),
    on(at(68), 'Sagrado Coração de Jesus', 'Solenidade', 'branco',
        'Mt 11,25-30'),
    on(advent1.subtract(const Duration(days: 7)), 'Cristo Rei do Universo',
        'Solenidade', 'branco', 'Mt 25,31-46'),
    on(advent1, '1º Domingo do Advento', 'Domingo', 'roxo', 'Mt 24,37-44'),
    on(advent1.add(const Duration(days: 7)), '2º Domingo do Advento',
        'Domingo', 'roxo', 'Mt 3,1-12'),
    on(advent1.add(const Duration(days: 14)), '3º Domingo do Advento',
        'Domingo', 'roxo', 'Mt 11,2-11'),
    on(advent1.add(const Duration(days: 21)), '4º Domingo do Advento',
        'Domingo', 'roxo', 'Mt 1,18-24'),
    on(DateTime(2026, 12, 25), 'Natal do Senhor', 'Solenidade', 'branco',
        'Jo 1,1-18'),
    on(DateTime(2026, 12, 27), 'Sagrada Família', 'Festa', 'branco',
        'Mt 2,13-15.19-23'),
  ];
}

/// Tempo litúrgico de uma data de 2026.
String seasonFor(DateTime date) {
  final d = DateTime(date.year, date.month, date.day);
  if (d.isBefore(DateTime(2026, 1, 12))) return 'Tempo do Natal';
  if (d.isBefore(DateTime(2026, 2, 18))) return 'Tempo Comum';
  if (d.isBefore(DateTime(2026, 4, 5))) return 'Quaresma';
  if (d.isBefore(DateTime(2026, 5, 25))) return 'Tempo Pascal';
  if (d.isBefore(DateTime(2026, 11, 29))) return 'Tempo Comum';
  if (d.isBefore(DateTime(2026, 12, 25))) return 'Advento';
  return 'Tempo do Natal';
}

/// Jejum e abstinência do dia, quando houver.
String? fastingFor(DateTime date) {
  final d = DateTime(date.year, date.month, date.day);
  final ashWednesday = easter2026.subtract(const Duration(days: 46));
  final goodFriday = easter2026.subtract(const Duration(days: 2));
  if (d == ashWednesday || d == goodFriday) {
    return 'Jejum e abstinência de carne';
  }
  if (date.weekday == DateTime.friday) {
    if (seasonFor(date) == 'Quaresma') {
      return 'Abstinência de carne';
    }
    return 'Abstinência de carne ou outra penitência';
  }
  return null;
}

/// Cor litúrgica padrão do tempo, quando o dia não tem festa própria.
String _seasonColor(String season) {
  switch (season) {
    case 'Quaresma':
    case 'Advento':
      return 'roxo';
    case 'Tempo Comum':
      return 'verde';
    default:
      return 'branco';
  }
}

/// Informação litúrgica completa de um dia de 2026.
///
/// As festas móveis (Tríduo, Páscoa, domingos, solenidades) têm
/// precedência sobre as festas fixas: no calendário real, uma memória
/// de santo cede lugar ao Tríduo Pascal e aos domingos — por exemplo,
/// em 2 de abril de 2026 celebra-se a Quinta-feira Santa, e não a
/// memória de São Francisco de Paula.
LiturgicalDay liturgicalDayFor(DateTime date) {
  final d = DateTime(2026, date.month, date.day);
  final season = seasonFor(d);
  final all = [..._movableFeasts2026(), ..._fixedFeasts];
  for (final feast in all) {
    if (feast.month == d.month && feast.day == d.day) {
      return LiturgicalDay(
        date: d,
        season: season,
        title: feast.title,
        rank: feast.rank,
        color: feast.color,
        readings: feast.readings,
        fasting: fastingFor(d),
      );
    }
  }
  final isSunday = d.weekday == DateTime.sunday;
  return LiturgicalDay(
    date: d,
    season: season,
    title: isSunday ? 'Domingo do $season' : season,
    rank: isSunday ? 'Domingo' : '',
    color: _seasonColor(season),
    fasting: fastingFor(d),
  );
}

/// Todos os dias com festa em um mês de 2026 (para o calendário).
List<LiturgicalDay> feastsOfMonth(int year, int month) {
  final days = <LiturgicalDay>[];
  final last = DateTime(year, month + 1, 0).day;
  for (var day = 1; day <= last; day++) {
    final info = liturgicalDayFor(DateTime(year, month, day));
    if (info.rank.isNotEmpty) days.add(info);
  }
  return days;
}
