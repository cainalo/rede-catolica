import 'package:flutter_test/flutter_test.dart';
import 'package:rede_catolica/data/store.dart';
import 'package:rede_catolica/models/models.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  test('progresso da trilha é a fração de aulas concluídas', () {
    const track = StudyTrack(
      id: 't',
      title: 'Teste',
      description: 'd',
      lessons: [
        Lesson(id: 'a', title: 'A', minutes: 10),
        Lesson(id: 'b', title: 'B', minutes: 10),
      ],
    );
    expect(track.progress({}), 0);
    expect(track.progress({'a'}), 0.5);
    expect(track.progress({'a', 'b'}), 1.0);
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
