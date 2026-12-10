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

      // Ascensão: Páscoa + 39 dias; Pentecostes: + 49.
      expect(
        liturgicalDayFor(DateTime(2026, 5, 14)).title,
        contains('Ascensão'),
      );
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
      // São Pedro e São Paulo.
      expect(liturgicalDayFor(DateTime(2026, 6, 29)).title,
          contains('Pedro'));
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
      expect(june.any((d) => d.date.day == 29), isTrue);
      expect(june.every((d) => d.rank.isNotEmpty), isTrue);
    });
  });
}
