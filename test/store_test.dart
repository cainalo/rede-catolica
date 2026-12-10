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

    test('preferências de leitura: fonte e modo noturno', () async {
      SharedPreferences.setMockInitialValues({});
      final store = await LocalStore.load();

      expect(store.fontScale, 1.0);
      expect(store.nightMode, isFalse);
      await store.setFontScale(1.2);
      expect(store.fontScale, 1.2);
      await store.setFontScale(2.0);
      expect(store.fontScale, 1.4);
      await store.setNightMode(true);
      expect(store.nightMode, isTrue);
    });
  });
}
