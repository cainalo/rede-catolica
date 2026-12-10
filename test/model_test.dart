import 'package:flutter_test/flutter_test.dart';
import 'package:rede_catolica/models/models.dart';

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

  test('post copyWith muda apenas curtidas', () {
    const post = Post(
      id: 'p',
      author: 'A',
      community: 'C',
      timeAgo: 'agora',
      text: 't',
      likes: 3,
      comments: 0,
    );
    final liked = post.copyWith(likes: 4);
    expect(liked.likes, 4);
    expect(liked.author, 'A');
  });
}
