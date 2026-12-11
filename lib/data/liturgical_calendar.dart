import '../models/models.dart';

/// Calendário litúrgico do Brasil. As datas móveis são calculadas pelo
/// computus gregoriano e pelas regras de transferência adotadas no país.
/// O ano litúrgico muda no primeiro domingo do Advento.
DateTime easterSundayFor(int year) {
  if (year < 1583 || year > 4099) {
    throw ArgumentError.value(year, 'year', 'Use um ano entre 1583 e 4099.');
  }
  final a = year % 19;
  final b = year ~/ 100;
  final c = year % 100;
  final d = b ~/ 4;
  final e = b % 4;
  final f = (b + 8) ~/ 25;
  final g = (b - f + 1) ~/ 3;
  final h = (19 * a + b - d - g + 15) % 30;
  final i = c ~/ 4;
  final k = c % 4;
  final l = (32 + 2 * e + 2 * i - h - k) % 7;
  final m = (a + 11 * h + 22 * l) ~/ 451;
  final month = (h + l - 7 * m + 114) ~/ 31;
  final day = ((h + l - 7 * m + 114) % 31) + 1;
  return DateTime(year, month, day);
}

/// Constantes públicas mantidas para compatibilidade com versões anteriores.
final DateTime easter2026 = easterSundayFor(2026);
final DateTime easter2027 = easterSundayFor(2027);

DateTime _firstSundayInWindow(DateTime start, DateTime end) {
  for (var date = start;
      !date.isAfter(end);
      date = date.add(const Duration(days: 1))) {
    if (date.weekday == DateTime.sunday) return date;
  }
  throw StateError('A janela informada não contém um domingo.');
}

DateTime _epiphanyFor(int year) =>
    _firstSundayInWindow(DateTime(year, 1, 2), DateTime(year, 1, 8));

DateTime _baptismOfLordFor(int year) {
  final epiphany = _epiphanyFor(year);
  if (epiphany.day >= 7) {
    return epiphany.add(const Duration(days: 1));
  }
  return epiphany.add(const Duration(days: 7));
}

DateTime _firstSundayOfAdvent(int year) => _firstSundayInWindow(
      DateTime(year, 11, 27),
      DateTime(year, 12, 3),
    );

DateTime _holyFamilyDate(int year) {
  final christmas = DateTime(year, 12, 25);
  if (christmas.weekday == DateTime.sunday) return DateTime(year, 12, 30);
  for (var day = 26; day <= 31; day++) {
    final candidate = DateTime(year, 12, day);
    if (candidate.weekday == DateTime.sunday) return candidate;
  }
  return DateTime(year, 12, 26);
}

String _sundayCycleFor(DateTime date) {
  final advent = _firstSundayOfAdvent(date.year);
  final liturgicalYear = date.isBefore(advent) ? date.year - 1 : date.year;
  switch ((liturgicalYear + 1) % 3) {
    case 0: return 'C';
    case 1: return 'A';
    default: return 'B';
  }
}

String _cycleReading(String cycle, {
  required String a,
  required String b,
  required String c,
}) {
  switch (cycle) {
    case 'A': return a;
    case 'B': return b;
    default: return c;
  }
}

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

/// Festas fixas do calendário geral (com as celebrações próprias do Brasil).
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


/// Festas móveis calculadas para qualquer ano civil.
List<_Feast> _movableFeastsFor(int year) {
  final easter = easterSundayFor(year);
  DateTime at(int offset) => easter.add(Duration(days: offset));
  final advent1 = _firstSundayOfAdvent(year);
  final epiphany = _epiphanyFor(year);
  final baptism = _baptismOfLordFor(year);
  final saintsPeterPaul = _firstSundayInWindow(DateTime(year, 6, 28), DateTime(year, 7, 4));
  final assumption = _firstSundayInWindow(DateTime(year, 8, 15), DateTime(year, 8, 21));
  final allSaints = _firstSundayInWindow(DateTime(year, 11, 1), DateTime(year, 11, 7));
  final family = _holyFamilyDate(year);
  final easterCycle = _sundayCycleFor(easter);
  final adventCycle = _sundayCycleFor(advent1);
  _Feast on(DateTime date, String title, String rank, String color, [String? readings]) =>
      _Feast(date.month, date.day, title, rank, color, readings);

  return [
    on(epiphany, 'Epifania do Senhor', 'Solenidade', 'branco', 'Mt 2,1-12'),
    on(baptism, 'Batismo do Senhor', 'Festa', 'branco',
      _cycleReading(easterCycle, a: 'Mt 3,13-17', b: 'Mc 1,7-11', c: 'Lc 3,15-16.21-22')),
    on(at(-46), 'Quarta-feira de Cinzas', 'Dia de jejum', 'roxo'),
    on(at(-42), '1º Domingo da Quaresma', 'Domingo', 'roxo',
      _cycleReading(easterCycle, a: 'Mt 4,1-11', b: 'Mc 1,12-15', c: 'Lc 4,1-13')),
    on(at(-35), '2º Domingo da Quaresma', 'Domingo', 'roxo',
      _cycleReading(easterCycle, a: 'Mt 17,1-9', b: 'Mc 9,2-10', c: 'Lc 9,28b-36')),
    on(at(-28), '3º Domingo da Quaresma', 'Domingo', 'roxo',
      _cycleReading(easterCycle, a: 'Jo 4,5-42', b: 'Jo 2,13-25', c: 'Lc 13,1-9')),
    on(at(-21), '4º Domingo da Quaresma', 'Domingo', 'rosa',
      _cycleReading(easterCycle, a: 'Jo 9,1-41', b: 'Jo 3,14-21', c: 'Lc 15,1-3.11-32')),
    on(at(-14), '5º Domingo da Quaresma', 'Domingo', 'roxo',
      _cycleReading(easterCycle, a: 'Jo 11,1-45', b: 'Jo 12,20-33', c: 'Jo 8,1-11')),
    on(at(-7), 'Domingo de Ramos', 'Domingo', 'vermelho',
      _cycleReading(easterCycle, a: 'Mt 26,14–27,66', b: 'Mc 14,1–15,47', c: 'Lc 22,14–23,56')),
    on(at(-3), 'Quinta-feira Santa', 'Tríduo Pascal', 'branco', 'Jo 13,1-15'),
    on(at(-2), 'Sexta-feira Santa', 'Tríduo Pascal', 'vermelho', 'Jo 18,1–19,42'),
    on(at(-1), 'Sábado Santo', 'Tríduo Pascal', 'branco'),
    on(easter, 'Páscoa do Senhor', 'Solenidade', 'branco', 'Jo 20,1-9'),
    on(at(7), '2º Domingo da Páscoa', 'Domingo', 'branco', 'Jo 20,19-31'),
    on(at(14), '3º Domingo da Páscoa', 'Domingo', 'branco',
      _cycleReading(easterCycle, a: 'Lc 24,13-35', b: 'Lc 24,35-48', c: 'Jo 21,1-19')),
    on(at(21), '4º Domingo da Páscoa', 'Domingo', 'branco',
      _cycleReading(easterCycle, a: 'Jo 10,1-10', b: 'Jo 10,11-18', c: 'Jo 10,27-30')),
    on(at(28), '5º Domingo da Páscoa', 'Domingo', 'branco',
      _cycleReading(easterCycle, a: 'Jo 14,1-12', b: 'Jo 15,1-8', c: 'Jo 13,31-33a.34-35')),
    on(at(35), '6º Domingo da Páscoa', 'Domingo', 'branco',
      _cycleReading(easterCycle, a: 'Jo 14,15-21', b: 'Jo 15,9-17', c: 'Jo 14,23-29')),
    // No Brasil, a Ascensão é celebrada no 7º Domingo da Páscoa.
    on(at(42), 'Ascensão do Senhor', 'Solenidade', 'branco',
      _cycleReading(easterCycle, a: 'Mt 28,16-20', b: 'Mc 16,15-20', c: 'Lc 24,46-53')),
    on(at(49), 'Pentecostes', 'Solenidade', 'vermelho', 'Jo 20,19-23'),
    on(at(56), 'Santíssima Trindade', 'Solenidade', 'branco',
      _cycleReading(easterCycle, a: 'Jo 3,16-18', b: 'Mt 28,16-20', c: 'Jo 16,12-15')),
    on(at(60), 'Corpus Christi', 'Solenidade', 'branco',
      _cycleReading(easterCycle, a: 'Jo 6,51-58', b: 'Mc 14,12-16.22-26', c: 'Lc 9,11b-17')),
    on(at(68), 'Sagrado Coração de Jesus', 'Solenidade', 'branco',
      _cycleReading(easterCycle, a: 'Mt 11,25-30', b: 'Jo 19,31-37', c: 'Lc 15,3-7')),
    on(saintsPeterPaul, 'São Pedro e São Paulo', 'Solenidade', 'vermelho', 'Mt 16,13-19'),
    on(assumption, 'Assunção de Nossa Senhora', 'Solenidade', 'branco', 'Lc 1,39-56'),
    on(allSaints, 'Todos os Santos', 'Solenidade', 'branco', 'Mt 5,1-12a'),
    on(advent1.subtract(const Duration(days: 7)), 'Cristo Rei do Universo', 'Solenidade', 'branco',
      _cycleReading(adventCycle, a: 'Mt 25,31-46', b: 'Jo 18,33b-37', c: 'Lc 23,35-43')),
    on(advent1, '1º Domingo do Advento', 'Domingo', 'roxo',
      _cycleReading(adventCycle, a: 'Mt 24,37-44', b: 'Mc 13,33-37', c: 'Lc 21,25-28.34-36')),
    on(advent1.add(const Duration(days: 7)), '2º Domingo do Advento', 'Domingo', 'roxo',
      _cycleReading(adventCycle, a: 'Mt 3,1-12', b: 'Mc 1,1-8', c: 'Lc 3,1-6')),
    on(advent1.add(const Duration(days: 14)), '3º Domingo do Advento', 'Domingo', 'rosa',
      _cycleReading(adventCycle, a: 'Mt 11,2-11', b: 'Jo 1,6-8.19-28', c: 'Lc 3,10-18')),
    on(advent1.add(const Duration(days: 21)), '4º Domingo do Advento', 'Domingo', 'roxo',
      _cycleReading(adventCycle, a: 'Mt 1,18-24', b: 'Lc 1,26-38', c: 'Lc 1,39-45')),
    on(DateTime(year, 12, 25), 'Natal do Senhor', 'Solenidade', 'branco', 'Jo 1,1-18'),
    on(family, 'Sagrada Família', 'Festa', 'branco',
      _cycleReading(_sundayCycleFor(family), a: 'Mt 2,13-15.19-23', b: 'Lc 2,22-40', c: 'Lc 2,41-52')),
  ];
}

/// Solenidades fixas que coincidem com celebrações de precedência superior
/// são transferidas para o próximo dia liturgicamente disponível.
List<_Feast> _fixedFeastsFor(int year) {
  const transferredInBrazil = {
    'Epifania do Senhor', 'Batismo do Senhor', 'São Pedro e São Paulo',
    'Assunção de Nossa Senhora', 'Todos os Santos',
  };
  final easter = easterSundayFor(year);
  final regular = <_Feast>[];
  final transferred = <_Feast>[];

  for (final feast in _fixedFeasts) {
    if (transferredInBrazil.contains(feast.title)) continue;
    var date = DateTime(year, feast.month, feast.day);
    var isTransferred = false;
    if (feast.rank == 'Solenidade') {
      final easterConflict =
          !date.isBefore(easter.subtract(const Duration(days: 7))) &&
              !date.isAfter(easter.add(const Duration(days: 7)));
      final season = seasonFor(date);
      final sundayConflict = date.weekday == DateTime.sunday &&
          (season == 'Advento' || season == 'Quaresma' || season == 'Tempo Pascal');
      if (easterConflict) {
        date = easter.add(const Duration(days: 8));
        isTransferred = true;
      } else if (sundayConflict) {
        date = date.add(const Duration(days: 1));
        isTransferred = true;
      }
    }
    final adjusted = _Feast(date.month, date.day, feast.title, feast.rank,
        feast.color, feast.readings);
    if (isTransferred) {
      transferred.add(adjusted);
    } else {
      regular.add(adjusted);
    }
  }
  return [...regular, ...transferred];
}


/// Tempo litúrgico de uma data, calculado para o respectivo ano civil.
String seasonFor(DateTime date) {
  final d = DateTime(date.year, date.month, date.day);
  final easter = easterSundayFor(d.year);
  final baptism = _baptismOfLordFor(d.year);
  final ashWednesday = easter.subtract(const Duration(days: 46));
  final pentecost = easter.add(const Duration(days: 49));
  final advent1 = _firstSundayOfAdvent(d.year);

  if (!d.isAfter(baptism) || !d.isBefore(DateTime(d.year, 12, 25))) {
    return 'Tempo do Natal';
  }
  if (!d.isBefore(ashWednesday) && d.isBefore(easter)) return 'Quaresma';
  if (!d.isBefore(easter) && !d.isAfter(pentecost)) return 'Tempo Pascal';
  if (!d.isBefore(advent1)) return 'Advento';
  return 'Tempo Comum';
}

bool _isSolemnityOnDate(DateTime date) {
  final all = [..._movableFeastsFor(date.year), ..._fixedFeastsFor(date.year)];
  return all.any((feast) =>
      feast.month == date.month &&
      feast.day == date.day &&
      feast.rank == 'Solenidade');
}

/// Jejum e abstinência do dia, quando houver.
String? fastingFor(DateTime date) {
  final d = DateTime(date.year, date.month, date.day);
  final easter = easterSundayFor(d.year);
  final ashWednesday = easter.subtract(const Duration(days: 46));
  final goodFriday = easter.subtract(const Duration(days: 2));
  if (d == ashWednesday || d == goodFriday) {
    return 'Jejum e abstinência de carne';
  }
  if (d.weekday != DateTime.friday) return null;
  if (_isSolemnityOnDate(d)) return null;
  if (seasonFor(d) == 'Quaresma') return 'Abstinência de carne';
  return 'Abstinência de carne ou outra penitência';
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

/// Informação litúrgica de um dia, respeitando o ano civil e a precedência
/// das celebrações móveis sobre as memórias e festas fixas.
LiturgicalDay liturgicalDayFor(DateTime date) {
  final d = DateTime(date.year, date.month, date.day);
  final season = seasonFor(d);
  final movable = _movableFeastsFor(d.year);
  final fixed = _fixedFeastsFor(d.year);

  // As celebrações dominicais próprias são definidas na lista móvel.
  for (final feast in movable) {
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

  for (final feast in fixed) {
    if (feast.month != d.month || feast.day != d.day) continue;

    // Um domingo do Tempo Comum ou do Natal prevalece sobre festas e
    // memórias de santos. As solenidades continuam tendo precedência.
    if (d.weekday == DateTime.sunday && feast.rank != 'Solenidade') {
      continue;
    }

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

/// Dias com celebração ou domingo em um mês, para qualquer ano suportado.
List<LiturgicalDay> feastsOfMonth(int year, int month) {
  final days = <LiturgicalDay>[];
  final last = DateTime(year, month + 1, 0).day;
  for (var day = 1; day <= last; day++) {
    final info = liturgicalDayFor(DateTime(year, month, day));
    if (info.rank.isNotEmpty) days.add(info);
  }
  return days;
}
