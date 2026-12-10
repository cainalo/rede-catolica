import 'package:flutter_test/flutter_test.dart';
import 'package:rede_catolica/data/prayer_content.dart';

void main() {
  group('orações clássicas', () {
    test('tem ao menos 10 orações com texto integral', () {
      expect(classicPrayers.length, greaterThanOrEqualTo(10));
      final ids = <String>{};
      for (final prayer in classicPrayers) {
        expect(ids.add(prayer.id), isTrue, reason: prayer.id);
        expect(prayer.title, isNotEmpty);
        expect(prayer.body.trim().length, greaterThan(40),
            reason: prayer.id);
      }
    });

    test('inclui as orações fundamentais', () {
      final ids = classicPrayers.map((p) => p.id).toSet();
      for (final id in [
        'pai-nosso',
        'ave-maria',
        'gloria',
        'credo',
        'salve-rainha',
        'ato-contricao',
        'anjo-guarda',
        'vinde-espirito',
        'credo-niceno',
        'angelus',
        'magnificat',
        'benedictus',
        'nunc-dimittis',
        'veni-creator',
        'anima-christi',
        'memorare',
      ]) {
        expect(ids, contains(id));
      }
    });

    test('ao menos 14 orações têm a versão oficial em latim', () {
      final withLatin =
          classicPrayers.where((p) => p.latin != null).toList();
      expect(withLatin.length, greaterThanOrEqualTo(14));
      for (final prayer in withLatin) {
        expect(prayer.latin!.trim().length, greaterThan(40),
            reason: prayer.id);
      }
    });

    test('os textos latinos começam com as palavras certas', () {
      final byId = {for (final p in classicPrayers) p.id: p};
      expect(byId['pai-nosso']!.latin, startsWith('Pater noster'));
      expect(byId['ave-maria']!.latin, startsWith('Ave Maria'));
      expect(byId['gloria']!.latin, startsWith('Gloria Patri'));
      expect(byId['salve-rainha']!.latin, startsWith('Salve, Regina'));
      expect(byId['angelus']!.latin, startsWith('Angelus Domini'));
      expect(byId['magnificat']!.latin, startsWith('Magnificat anima mea'));
      expect(byId['benedictus']!.latin, startsWith('Benedictus Dominus'));
      expect(byId['nunc-dimittis']!.latin, startsWith('Nunc dimittis'));
      expect(byId['veni-creator']!.latin, startsWith('Veni, Creator'));
      expect(byId['anima-christi']!.latin, startsWith('Anima Christi'));
      expect(byId['memorare']!.latin, startsWith('Memorare, o piissima'));
    });

    test('Pai Nosso e Ave Maria têm a referência bíblica', () {
      final paiNosso =
          classicPrayers.firstWhere((p) => p.id == 'pai-nosso');
      expect(paiNosso.reference, 'Mt 6,9-13');
      expect(paiNosso.body, contains('Pai nosso, que estais nos céus'));
      final aveMaria =
          classicPrayers.firstWhere((p) => p.id == 'ave-maria');
      expect(aveMaria.reference, 'Lc 1,28.42');
      expect(aveMaria.body, contains('Ave Maria, cheia de graça'));
    });
  });

  group('terço completo', () {
    test('tem 4 conjuntos com 5 mistérios cada (20 mistérios)', () {
      expect(rosarySets.length, 4);
      expect(
        rosarySets.map((s) => s.id).toSet(),
        {'gozosos', 'luminosos', 'dolorosos', 'gloriosos'},
      );
      var total = 0;
      for (final set in rosarySets) {
        expect(set.mysteries.length, 5, reason: set.id);
        expect(set.days, isNotEmpty);
        total += set.mysteries.length;
        for (final mystery in set.mysteries) {
          expect(mystery.title, isNotEmpty);
          expect(mystery.scripture, isNotEmpty);
          expect(mystery.meditation.trim().length, greaterThan(40));
        }
      }
      expect(total, 20);
    });

    test('conjunto do dia segue a tradição (por dia da semana)', () {
      // Segunda e sábado: Gozosos; quinta: Luminosos;
      // terça e sexta: Dolorosos; quarta e domingo: Gloriosos.
      expect(rosarySetFor(DateTime(2026, 12, 7)).id, 'gozosos'); // segunda
      expect(rosarySetFor(DateTime(2026, 12, 10)).id, 'luminosos'); // quinta
      expect(rosarySetFor(DateTime(2026, 12, 8)).id, 'dolorosos'); // terça
      expect(rosarySetFor(DateTime(2026, 12, 9)).id, 'gloriosos'); // quarta
      expect(rosarySetFor(DateTime(2026, 12, 13)).id, 'gloriosos'); // domingo
      expect(rosarySetFor(DateTime(2026, 12, 12)).id, 'gozosos'); // sábado
    });

    test('passos de como rezar o terço estão completos', () {
      expect(rosarySteps.length, 7);
      expect(rosarySteps.first, contains('Credo'));
      expect(rosarySteps.last, contains('Salve Rainha'));
    });
  });

  group('novena ao Espírito Santo', () {
    test('tem 9 dias, um por dom e fruto do Espírito', () {
      expect(pentecostNovena.length, 9);
      for (var i = 0; i < pentecostNovena.length; i++) {
        final day = pentecostNovena[i];
        expect(day.day, i + 1);
        expect(day.title, isNotEmpty);
        expect(day.body.trim().length, greaterThan(100));
        expect(day.scripture, isNotEmpty);
      }
      expect(
        pentecostNovena.take(7).map((d) => d.scripture).toSet(),
        {'Is 11,2'},
      );
      expect(pentecostNovena[7].scripture, 'Gl 5,22-23');
      expect(pentecostNovena[8].scripture, 'At 2,1-4');
    });
  });

  group('Liturgia das Horas', () {
    test('tem as 5 horas com horário, descrição e estrutura', () {
      expect(liturgyHours.length, 5);
      for (final hour in liturgyHours) {
        expect(hour.name, isNotEmpty);
        expect(hour.time, isNotEmpty);
        expect(hour.description.trim().length, greaterThan(40));
        expect(hour.structure, contains('salmos'));
      }
      expect(
        liturgyHours.map((h) => h.name),
        containsAll([
          'Ofício das Leituras',
          'Laudes',
          'Vésperas',
          'Completas',
        ]),
      );
    });
  });

  group('oração do dia', () {
    test('tem uma oração para cada dia da semana', () {
      expect(dailyPrayers.length, 7);
      final weekdays = dailyPrayers.map((d) => d.weekday).toSet();
      expect(weekdays, {1, 2, 3, 4, 5, 6, 7});
      final prayerIds = classicPrayers.map((p) => p.id).toSet();
      for (final daily in dailyPrayers) {
        expect(daily.title, isNotEmpty);
        expect(daily.intro.trim().length, greaterThan(20));
        expect(prayerIds, contains(daily.prayerId),
            reason: 'oração ${daily.prayerId} existe');
      }
    });

    test('dailyPrayerFor devolve a oração do dia certo', () {
      // 2026-12-10 é quinta-feira: adoração.
      final thursday = dailyPrayerFor(DateTime(2026, 12, 10));
      expect(thursday.weekday, DateTime.thursday);
      expect(thursday.prayerId, 'adoracao');
      // 2026-12-13 é domingo: oração da manhã.
      final sunday = dailyPrayerFor(DateTime(2026, 12, 13));
      expect(sunday.weekday, DateTime.sunday);
      expect(sunday.prayerId, 'oracao-manha');
    });
  });
}
