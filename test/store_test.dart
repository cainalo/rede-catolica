import 'package:flutter_test/flutter_test.dart';
import 'package:rede_catolica/data/store.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('persistência v4 (fase 3 ampliada)', () {
    test('última lição e última leitura bíblica', () async {
      SharedPreferences.setMockInitialValues({});
      final store = await LocalStore.load();

      expect(store.lastLesson, isNull);
      expect(store.lastBible, isNull);
      await store.setLastLesson('m-credo-l1');
      await store.setLastBible('jhn', 3);
      expect(store.lastLesson, 'm-credo-l1');
      expect(store.lastBible, 'jhn:3');
    });

    test('favoritos de santos', () async {
      SharedPreferences.setMockInitialValues({});
      final store = await LocalStore.load();

      expect(store.favoriteSaints, isEmpty);
      await store.toggleFavoriteSaint('dulce');
      expect(store.favoriteSaints, contains('dulce'));
      await store.toggleFavoriteSaint('dulce');
      expect(store.favoriteSaints, isEmpty);
    });

    test('marcadores, destaques e anotações da Bíblia', () async {
      SharedPreferences.setMockInitialValues({});
      final store = await LocalStore.load();

      await store.toggleBibleBookmark('psa:23:1');
      expect(store.bibleBookmarks, contains('psa:23:1'));
      await store.toggleBibleHighlight('psa:23:1');
      expect(store.bibleHighlights, contains('psa:23:1'));
      await store.setBibleNote('psa:23:1', 'O Senhor é meu pastor.');
      expect(store.bibleNotes['psa:23:1'], 'O Senhor é meu pastor.');
      await store.setBibleNote('psa:23:1', '');
      expect(store.bibleNotes, isEmpty);
    });

    test('preferências de leitura acompanham o tema do aplicativo e persistem', () async {
      SharedPreferences.setMockInitialValues({});
      final store = await LocalStore.load();

      expect(store.fontScale, 1.0);
      await store.setFontScale(1.2);
      expect(store.fontScale, 1.2);
      await store.setFontScale(2.0);
      expect(store.fontScale, 1.4);
      expect(store.bibleFontFamily, 'serif');
      await store.setBibleFontFamily('sans');
      expect(store.bibleFontFamily, 'sans');
      expect(store.bibleTextAlignment, 'justify');
      await store.setBibleTextAlignment('left');
      expect(store.bibleTextAlignment, 'left');
      expect(store.liturgicalAccents, isTrue);
      await store.setLiturgicalAccents(false);
      expect(store.liturgicalAccents, isFalse);
    });
  });

  group('Jornada pessoal', () {
    test('registra as três trilhas, pontos e bônus diário', () async {
      SharedPreferences.setMockInitialValues({});
      final store = await LocalStore.load();
      final day = DateTime(2026, 12, 12);
      expect(await store.recordJourneyActivity(kind: 'word', sourceId: 'lectio-1', at: day), isTrue);
      expect(await store.recordJourneyActivity(kind: 'prayer', sourceId: 'rosary', at: day), isTrue);
      expect(await store.recordJourneyActivity(kind: 'study', sourceId: 'lesson-1', at: day), isTrue);
      expect(store.journeyKindsForDay(day), containsAll(['word', 'prayer', 'study']));
      expect(store.journeyXpAt(day), 45);
      expect(store.journeyXp, 45);
      expect(store.journeyLevel, 1);
      expect(store.journeyDaysWithAllPaths, 1);
    });

    test('não permite repetir pontos da mesma trilha no mesmo dia', () async {
      SharedPreferences.setMockInitialValues({});
      final store = await LocalStore.load();
      final day = DateTime(2026, 12, 12);
      expect(await store.recordJourneyActivity(kind: 'word', sourceId: 'lectio-1', at: day), isTrue);
      expect(await store.recordJourneyActivity(kind: 'word', sourceId: 'lectio-2', at: day), isFalse);
      expect(store.journeyXpAt(day), 10);
      expect(store.journeyDaysForKind('word'), 1);
    });

    test('mantém o histórico e calcula o recorde de dias consecutivos', () async {
      SharedPreferences.setMockInitialValues({});
      final store = await LocalStore.load();
      for (var offset = 0; offset < 4; offset++) {
        final day = DateTime(2026, 12, 8 + offset);
        await store.recordJourneyActivity(kind: 'study', sourceId: 'lesson-$offset', at: day);
      }
      expect(store.journeyActiveDays, 4);
      expect(store.journeyBestStreak, 4);
      expect(store.journeyDaysForKind('study'), 4);
      expect(store.journeyDaysInLastWeek(DateTime(2026, 12, 11)), 4);
    });
  });



  group('avaliação dos cursos', () {
    test('registra aprovação e conserva a melhor nota', () async {
      SharedPreferences.setMockInitialValues({});
      final store = await LocalStore.load();
      expect(store.courseBestScore('m-credo'), 0);
      expect(store.courseCompleted('m-credo'), isFalse);
      expect(await store.recordCourseAssessment('m-credo', 3, totalQuestions: 5), isFalse);
      expect(store.courseCompleted('m-credo'), isFalse);
      expect(await store.recordCourseAssessment('m-credo', 4, totalQuestions: 5), isTrue);
      expect(store.courseCompleted('m-credo'), isTrue);
      expect(store.courseBestScore('m-credo'), 4);
      await store.recordCourseAssessment('m-credo', 2, totalQuestions: 5);
      expect(store.courseBestScore('m-credo'), 4);
    });
  });


}
