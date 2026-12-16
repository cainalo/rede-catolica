import 'package:flutter_test/flutter_test.dart';
import 'package:rede_catolica/data/daily_liturgy_service.dart';

void main() {
  group('modelo da liturgia diária', () {
    test('preserva leituras alternativas, salmo, extras e orações', () {
      final liturgy = DailyLiturgy.fromJson({
        'data': '16/12/2026',
        'liturgia': 'Quarta-feira da 3ª Semana do Advento',
        'cor': 'Roxo',
        'leituras': {
          'primeiraLeitura': [
            {
              'referencia': 'Is 45,6b-8.18.21b-25',
              'titulo': 'Leitura do Livro do Profeta Isaías',
              'texto': 'Texto integral da primeira leitura.',
            },
            {
              'referencia': 'Is 45,6b-8',
              'titulo': 'Forma breve',
              'texto': 'Texto da forma breve.',
            },
          ],
          'salmo': [
            {
              'referencia': 'Sl 84',
              'refrao': 'Enviai o vosso Espírito, Senhor.',
              'texto': 'Versículos do salmo.',
            },
          ],
          'segundaLeitura': [],
          'evangelho': [
            {
              'referencia': 'Lc 7,19-23',
              'titulo': 'Proclamação do Evangelho',
              'texto': 'Texto integral do Evangelho.',
            },
          ],
          'extras': [
            {
              'tipo': 'Leitura própria',
              'referencia': 'Ap 1,1-8',
              'titulo': 'Leitura extra',
              'texto': 'Texto adicional.',
            },
          ],
        },
        'oracoes': {
          'coleta': 'Oração da coleta.',
          'oferendas': 'Oração sobre as oferendas.',
          'comunhao': 'Oração depois da comunhão.',
          'extras': [
            {'titulo': 'Oração própria', 'texto': 'Texto da oração extra.'},
          ],
        },
        'antifonas': {
          'entrada': 'Antífona de entrada.',
          'comunhao': 'Antífona da comunhão.',
        },
      });

      expect(liturgy.date, '16/12/2026');
      expect(liturgy.title, contains('Advento'));
      expect(liturgy.readings['primeiraLeitura'], hasLength(2));
      expect(liturgy.readings['primeiraLeitura']![1].title, 'Forma breve');
      expect(liturgy.readings['salmo']!.single.refrain, contains('Espírito'));
      expect(liturgy.readings['evangelho']!.single.reference, 'Lc 7,19-23');
      expect(liturgy.readings['extras'], hasLength(1));
      expect(liturgy.prayers['coleta'], 'Oração da coleta.');
      expect(liturgy.prayerExtras, hasLength(1));
      expect(liturgy.antiphons['entrada'], 'Antífona de entrada.');
      expect(liturgy.fromCache, isFalse);
    });

    test('aceita respostas sem segunda leitura ou orações extras', () {
      final liturgy = DailyLiturgy.fromJson({
        'data': '02/01/2027',
        'liturgia': 'Dia de Natal',
        'cor': 'Branco',
        'leituras': {
          'primeiraLeitura': [],
          'salmo': [],
          'evangelho': [],
        },
      }, fromCache: true);

      expect(liturgy.readings['segundaLeitura'], isEmpty);
      expect(liturgy.prayerExtras, isEmpty);
      expect(liturgy.prayers['coleta'], isEmpty);
      expect(liturgy.fromCache, isTrue);
    });
  });
}
