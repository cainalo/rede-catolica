import 'package:flutter_test/flutter_test.dart';
import 'package:rede_catolica/data/liturgical_calendar.dart';

void main() {
  group('calendário litúrgico 2026', () {
    test('festas móveis calculadas a partir da Páscoa (5 de abril)', () {
      expect(easter2026, DateTime(2026, 4, 5));

      // Cinzas: Páscoa − 46 dias.
      final ash = liturgicalDayFor(DateTime(2026, 2, 18));
      expect(ash.title, contains('Cinzas'));

      // Ramos: domingo anterior à Páscoa.
      final palms = liturgicalDayFor(DateTime(2026, 3, 29));
      expect(palms.title, contains('Ramos'));

      // Quinta e Sexta Santa.
      expect(
        liturgicalDayFor(DateTime(2026, 4, 2)).title,
        contains('Quinta'),
      );
      expect(
        liturgicalDayFor(DateTime(2026, 4, 3)).title,
        contains('Sexta'),
      );

      // Páscoa.
      final easter = liturgicalDayFor(DateTime(2026, 4, 5));
      expect(easter.title, contains('Páscoa'));
      expect(easter.color, 'branco');

      // Ascensão no 7º Domingo da Páscoa no Brasil; Pentecostes: + 49.
      expect(
        liturgicalDayFor(DateTime(2026, 5, 17)).title,
        contains('Ascensão'),
      );
      expect(liturgicalDayFor(DateTime(2026, 5, 14)).title, 'São Matias');
      expect(
        liturgicalDayFor(DateTime(2026, 5, 24)).title,
        contains('Pentecostes'),
      );

      // Corpus Christi: Páscoa + 60 dias.
      expect(
        liturgicalDayFor(DateTime(2026, 6, 4)).title,
        contains('Corpus Christi'),
      );
    });

    test('festas fixas conhecidas', () {
      // Epifania (domingo), Natal e Nossa Senhora Aparecida.
      final epiphany = liturgicalDayFor(DateTime(2026, 1, 4));
      expect(epiphany.title, contains('Epifania'));
      expect(liturgicalDayFor(DateTime(2026, 12, 25)).title,
          contains('Natal'));
      expect(liturgicalDayFor(DateTime(2026, 10, 12)).title,
          contains('Aparecida'));
      // São Pedro e São Paulo é transferido para o domingo da janela brasileira.
      expect(liturgicalDayFor(DateTime(2026, 6, 28)).title,
          contains('Pedro'));
      expect(liturgicalDayFor(DateTime(2026, 8, 16)).title,
          contains('Assunção'));
    });

    test('o domingo do Tempo Comum prevalece sobre memória de santo', () {
      expect(
        liturgicalDayFor(DateTime(2026, 10, 4)).title,
        'Domingo do Tempo Comum',
      );
    });

    test('Advento começa em 29 de novembro', () {
      final firstAdvent = liturgicalDayFor(DateTime(2026, 11, 29));
      expect(firstAdvent.season, 'Advento');
      expect(firstAdvent.color, 'roxo');
      expect(seasonFor(DateTime(2026, 11, 28)), 'Tempo Comum');
    });

    test('tempos litúrgicos ao longo do ano', () {
      expect(seasonFor(DateTime(2026, 1, 1)), 'Tempo do Natal');
      expect(seasonFor(DateTime(2026, 2, 20)), 'Quaresma');
      expect(seasonFor(DateTime(2026, 4, 20)), 'Tempo Pascal');
      expect(seasonFor(DateTime(2026, 7, 1)), 'Tempo Comum');
      expect(seasonFor(DateTime(2026, 12, 10)), 'Advento');
      expect(seasonFor(DateTime(2026, 12, 27)), 'Tempo do Natal');
    });

    test('jejum e abstinência', () {
      // Quarta de Cinzas e Sexta Santa: jejum e abstinência.
      expect(fastingFor(DateTime(2026, 2, 18)),
          'Jejum e abstinência de carne');
      expect(fastingFor(DateTime(2026, 4, 3)),
          'Jejum e abstinência de carne');
      // Sexta da Quaresma: abstinência.
      expect(fastingFor(DateTime(2026, 3, 6)), 'Abstinência de carne');
      // Sexta fora da Quaresma: abstinência ou outra penitência.
      expect(fastingFor(DateTime(2026, 7, 3)),
          'Abstinência de carne ou outra penitência');
      // Um dia comum não tem jejum.
      expect(fastingFor(DateTime(2026, 7, 1)), isNull);
    });

    test('feastsOfMonth lista as festas do mês', () {
      final june = feastsOfMonth(2026, 6);
      expect(june, isNotEmpty);
      expect(june.any((d) => d.date.day == 28), isTrue);
      expect(june.every((d) => d.rank.isNotEmpty), isTrue);
    });
  });

  group('calendário litúrgico 2027', () {
    test('computus gregoriano e principais datas móveis', () {
      expect(easterSundayFor(2027), DateTime(2027, 3, 28));
      expect(easter2027, DateTime(2027, 3, 28));
      expect(liturgicalDayFor(DateTime(2027, 2, 10)).title, 'Quarta-feira de Cinzas');
      expect(liturgicalDayFor(DateTime(2027, 3, 21)).title, 'Domingo de Ramos');
      expect(liturgicalDayFor(DateTime(2027, 3, 25)).title, 'Quinta-feira Santa');
      expect(liturgicalDayFor(DateTime(2027, 3, 26)).title, 'Sexta-feira Santa');
      expect(liturgicalDayFor(DateTime(2027, 3, 28)).title, 'Páscoa do Senhor');
      expect(liturgicalDayFor(DateTime(2027, 5, 9)).title, 'Ascensão do Senhor');
      expect(liturgicalDayFor(DateTime(2027, 5, 16)).title, 'Pentecostes');
      expect(liturgicalDayFor(DateTime(2027, 5, 27)).title, 'Corpus Christi');
      expect(liturgicalDayFor(DateTime(2027, 6, 4)).title, 'Sagrado Coração de Jesus');
      expect(liturgicalDayFor(DateTime(2027, 11, 21)).title, 'Cristo Rei do Universo');
      expect(liturgicalDayFor(DateTime(2027, 11, 28)).title, '1º Domingo do Advento');
      expect(liturgicalDayFor(DateTime(2027, 12, 25)).title, 'Natal do Senhor');
      expect(liturgicalDayFor(DateTime(2027, 12, 26)).title, 'Sagrada Família');
    });

    test('transferências nacionais do calendário brasileiro', () {
      expect(liturgicalDayFor(DateTime(2027, 1, 3)).title, 'Epifania do Senhor');
      expect(liturgicalDayFor(DateTime(2027, 1, 10)).title, 'Batismo do Senhor');
      expect(liturgicalDayFor(DateTime(2027, 5, 6)).title, 'Tempo Pascal');
      expect(liturgicalDayFor(DateTime(2027, 7, 4)).title, 'São Pedro e São Paulo');
      expect(liturgicalDayFor(DateTime(2027, 8, 15)).title, 'Assunção de Nossa Senhora');
      expect(liturgicalDayFor(DateTime(2027, 11, 7)).title, 'Todos os Santos');
      expect(feastsOfMonth(2027, 11).any(
        (day) => day.date == DateTime(2027, 11, 7),
      ), isTrue);
    });

    test('as leituras dominicais acompanham o ciclo A, B e C', () {
      expect(liturgicalDayFor(DateTime(2026, 4, 19)).readings, 'Lc 24,13-35');
      expect(liturgicalDayFor(DateTime(2027, 4, 11)).readings, 'Lc 24,35-48');
      expect(liturgicalDayFor(DateTime(2028, 4, 30)).readings, 'Jo 21,1-19');
    });

    test('a Anunciação é transferida quando coincide com o Tríduo Pascal', () {
      final annunciation = liturgicalDayFor(DateTime(2027, 4, 5));
      expect(annunciation.title, 'Anunciação do Senhor');
      expect(annunciation.rank, 'Solenidade');
      expect(annunciation.season, 'Tempo Pascal');
    });

    test('tempos litúrgicos e penitência acompanham o ano correto', () {
      expect(seasonFor(DateTime(2027, 1, 1)), 'Tempo do Natal');
      expect(seasonFor(DateTime(2027, 1, 11)), 'Tempo Comum');
      expect(seasonFor(DateTime(2027, 2, 10)), 'Quaresma');
      expect(seasonFor(DateTime(2027, 3, 28)), 'Tempo Pascal');
      expect(seasonFor(DateTime(2027, 5, 17)), 'Tempo Comum');
      expect(seasonFor(DateTime(2027, 11, 28)), 'Advento');
      expect(seasonFor(DateTime(2027, 12, 25)), 'Tempo do Natal');
      expect(fastingFor(DateTime(2027, 2, 10)), 'Jejum e abstinência de carne');
      expect(fastingFor(DateTime(2027, 3, 26)), 'Jejum e abstinência de carne');
      expect(fastingFor(DateTime(2027, 2, 12)), 'Abstinência de carne');
      expect(fastingFor(DateTime(2027, 1, 1)), isNull);
      expect(fastingFor(DateTime(2027, 6, 4)), isNull);
    });

    test('o primeiro domingo do Advento pode cair em dezembro', () {
      expect(liturgicalDayFor(DateTime(2028, 12, 3)).title, '1º Domingo do Advento');
      expect(seasonFor(DateTime(2028, 12, 2)), 'Tempo Comum');
    });

    test('computus rejeita anos fora do intervalo gregoriano suportado', () {
      expect(() => easterSundayFor(1500), throwsArgumentError);
    });
  });
}