import 'package:flutter_test/flutter_test.dart';
import 'package:rede_catolica/data/prayer_content.dart';
import 'package:rede_catolica/data/rosary_sequence.dart';

void main() {
  group('sequência personalizada do terço', () {
    test('mantém a preparação e as três invocações do Ângelus', () {
      final steps = buildRosarySequence(rosarySets.first);

      expect(steps[0].title, 'Sinal da Cruz');
      expect(steps[1].prayerId, 'credo');
      expect(steps[2].prayerId, 'pai-nosso');

      final openingAveMarias = steps
          .where((step) =>
              step.isAveMaria &&
              step.mysteryNumber == null &&
              step.aveMariaTotal == 3)
          .toList();
      expect(openingAveMarias, hasLength(3));
      expect(
        openingAveMarias.map((step) => step.intro).toList(),
        [
          'O anjo anunciou a Maria e ela concebeu do Espírito Santo.',
          'Eis aqui a escrava do Senhor. Faça-se em mim segundo a vossa palavra.',
          'E o Verbo divino se fez carne e habitou entre nós.',
        ],
      );

      final lastOpeningAveMariaIndex = steps.indexOf(openingAveMarias.last);
      expect(steps[lastOpeningAveMariaIndex + 1].prayerId, 'gloria');
      expect(steps[lastOpeningAveMariaIndex + 2].title, 'Ó meu Jesus');
      expect(
        steps[lastOpeningAveMariaIndex + 3].title,
        'Imaculada do Espírito Santo',
      );
      expect(
        steps[lastOpeningAveMariaIndex + 4].type,
        RosaryStepType.mystery,
      );
      expect(
        steps[lastOpeningAveMariaIndex + 5].type,
        RosaryStepType.intentions,
      );
      expect(steps[lastOpeningAveMariaIndex + 6].prayerId, 'pai-nosso');
      expect(steps[lastOpeningAveMariaIndex + 6].mysteryNumber, 1);
    });

    test('apresenta intenções apenas após o primeiro mistério', () {
      final steps = buildRosarySequence(rosarySets.first);
      final intentions = steps
          .where((step) => step.type == RosaryStepType.intentions)
          .toList();

      expect(intentions, hasLength(1));
      final mysteryIndex =
          steps.indexWhere((step) => step.type == RosaryStepType.mystery);
      final intentionsIndex = steps.indexOf(intentions.single);

      expect(intentionsIndex, mysteryIndex + 1);
      expect(steps[intentionsIndex + 1].prayerId, 'pai-nosso');
      expect(steps[intentionsIndex + 2].isAveMaria, isTrue);
    });

    test('contém exatamente cinquenta Ave-Marias nas cinco dezenas', () {
      for (final set in rosarySets) {
        final steps = buildRosarySequence(set);
        final decadeAveMarias = steps
            .where((step) =>
                step.isAveMaria &&
                step.mysteryNumber != null &&
                step.aveMariaTotal == 10)
            .toList();

        expect(decadeAveMarias, hasLength(50), reason: set.id);
        for (var mystery = 1; mystery <= 5; mystery++) {
          final decade = decadeAveMarias
              .where((step) => step.mysteryNumber == mystery)
              .toList();
          expect(decade, hasLength(10), reason: set.id);
          expect(
            decade.map((step) => step.aveMariaNumber).toList(),
            List<int>.generate(10, (index) => index + 1),
          );
        }
      }
    });

    test('cada mistério é apresentado antes do seu Pai-Nosso e das dez Ave-Marias', () {
      final steps = buildRosarySequence(rosarySets.first);

      for (var mystery = 1; mystery <= 5; mystery++) {
        final mysteryIndex = steps.indexWhere((step) =>
            step.type == RosaryStepType.mystery &&
            step.mysteryNumber == mystery);
        if (mystery == 1) {
          expect(steps[mysteryIndex + 1].type, RosaryStepType.intentions);
        }
        final paterIndex = mystery == 1 ? mysteryIndex + 2 : mysteryIndex + 1;
        expect(steps[paterIndex].prayerId, 'pai-nosso');
        expect(steps[paterIndex].mysteryNumber, mystery);

        final decade = steps.where((step) =>
            step.isAveMaria && step.mysteryNumber == mystery).toList();
        expect(steps[paterIndex + 1], decade.first);
        expect(steps[steps.indexOf(decade.last) + 1].prayerId, 'gloria');
      }

      expect(steps.last.title, 'Sinal da Cruz');
      expect(steps[steps.length - 2].title, 'Providência Santíssima');
    });

    test('repete Glória, Ó meu Jesus e Imaculada após cada dezena', () {
      final steps = buildRosarySequence(rosarySets.first);

      for (var mystery = 1; mystery <= 5; mystery++) {
        final aveMarias = steps
            .where((step) =>
                step.isAveMaria && step.mysteryNumber == mystery)
            .toList();
        final lastAveMariaIndex = steps.indexOf(aveMarias.last);

        expect(steps[lastAveMariaIndex + 1].prayerId, 'gloria');
        expect(steps[lastAveMariaIndex + 2].title, 'Ó meu Jesus');
        expect(
          steps[lastAveMariaIndex + 3].title,
          'Imaculada do Espírito Santo',
        );
        if (mystery < 5) {
          expect(
            steps[lastAveMariaIndex + 4].type,
            RosaryStepType.mystery,
          );
        }
      }

      expect(
        steps.where((step) => step.title == 'Ó meu Jesus'),
        hasLength(6),
      );
      expect(
        steps.where((step) => step.title == 'Imaculada do Espírito Santo'),
        hasLength(6),
      );
    });

    test('encerra na ordem indicada depois do quinto mistério', () {
      final steps = buildRosarySequence(rosarySets.first);

      expect(steps[steps.length - 4].title, 'Infinitas graças vos damos');
      expect(steps[steps.length - 3].prayerId, 'salve-rainha');
      expect(steps[steps.length - 2].title, 'Providência Santíssima');
      expect(
        steps[steps.length - 2].portuguese,
        contains('Seja sempre feita a vossa santíssima vontade.'),
      );
      expect(steps.last.title, 'Sinal da Cruz');
    });
  });
}
