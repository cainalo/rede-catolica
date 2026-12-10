import 'package:flutter_test/flutter_test.dart';
import 'package:rede_catolica/services/daily_liturgy_service.dart';

void main() {
  group('DailyLiturgy.fromJson', () {
    test('reads the references for all ordinary Mass reading categories', () {
      final liturgy = DailyLiturgy.fromJson({
        'data': '10/12/2026',
        'liturgia': '2ª Semana do Advento | Quinta-feira',
        'cor': 'Roxo',
        'leituras': {
          'primeiraLeitura': [
            {'referencia': 'Is 41,13-20', 'texto': 'texto omitido'},
          ],
          'salmo': [
            {'referencia': 'Sl 144(145),1.9-11.12-13ab'},
          ],
          'segundaLeitura': <Map<String, String>>[],
          'evangelho': [
            {'referencia': 'Mt 11,11-15'},
          ],
        },
      });

      expect(liturgy.date, '10/12/2026');
      expect(liturgy.celebration, contains('Advento'));
      expect(liturgy.color, 'Roxo');
      expect(
        liturgy.readings.map((reading) => reading.reference),
        ['Is 41,13-20', 'Sl 144(145),1.9-11.12-13ab', 'Mt 11,11-15'],
      );
      expect(
        liturgy.readings.map((reading) => reading.label),
        ['1ª leitura', 'Salmo', 'Evangelho'],
      );
    });

    test('tolerates missing optional readings', () {
      final liturgy = DailyLiturgy.fromJson({
        'data': '01/01/2027',
        'liturgia': 'Santa Maria, Mãe de Deus',
        'cor': 'Branco',
      });

      expect(liturgy.readings, isEmpty);
    });

    test('supports alternate readings returned as an array', () {
      final liturgy = DailyLiturgy.fromJson({
        'leituras': {
          'primeiraLeitura': [
            {'referencia': 'Gn 1,1-2,2 (forma longa)'},
            {'referencia': 'Gn 1,1.26-31 (forma breve)'},
          ],
        },
      });

      expect(liturgy.readings, hasLength(2));
    });
  });
}
