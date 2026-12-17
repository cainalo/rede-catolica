import 'package:flutter_test/flutter_test.dart';
import 'package:rede_catolica/data/store.dart';
import 'package:rede_catolica/models/models.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('estudo organiza temas sem estado de conclusão ou duração', () {
    const study = StudyTrack(
      id: 't',
      title: 'Estudo de exemplo',
      description: 'Aprofundamento livre.',
      lessons: [
        Lesson(id: 'tema-a', title: 'Primeiro tema'),
        Lesson(id: 'tema-b', title: 'Segundo tema'),
      ],
    );

    expect(study.title, 'Estudo de exemplo');
    expect(study.lessons.map((theme) => theme.id), ['tema-a', 'tema-b']);
  });

  test('intenção de oração sobrevive a JSON', () {
    final intention = PrayerIntention(
      id: '1',
      text: 'Pela minha família',
      createdAt: DateTime(2026, 12, 10),
    );
    final restored = PrayerIntention.fromJson(intention.toJson());
    expect(restored.id, '1');
    expect(restored.text, 'Pela minha família');
    expect(restored.createdAt, DateTime(2026, 12, 10));
  });

  test('favoritar oração persiste', () async {
    SharedPreferences.setMockInitialValues({});
    final store = await LocalStore.load();

    expect(store.favoritePrayers, isEmpty);
    await store.toggleFavoritePrayer('pai-nosso');
    expect(store.favoritePrayers, contains('pai-nosso'));
    await store.toggleFavoritePrayer('pai-nosso');
    expect(store.favoritePrayers, isEmpty);
  });

  test('contador do terço persiste', () async {
    SharedPreferences.setMockInitialValues({});
    final store = await LocalStore.load();

    expect(store.rosaryCount, 0);
    await store.incrementRosary();
    expect(store.rosaryCount, 1);
    await store.resetRosary();
    expect(store.rosaryCount, 0);
  });
}
