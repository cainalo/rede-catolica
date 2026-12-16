import 'package:flutter_test/flutter_test.dart';
import 'package:rede_catolica/data/study_topics.dart';
import 'package:rede_catolica/data/topic_deepening.dart';

void main() {
  test('temas possuem IDs únicos e verbetes completos', () {
    final ids = <String>{};
    for (final topic in studyTopics) {
      expect(ids.add(topic.id), isTrue, reason: topic.id);
      expect(topic.term, isNotEmpty);
      expect(topic.summary.length, greaterThan(50), reason: topic.term);
      expect(topic.keywords, isNotEmpty, reason: topic.term);
      expect(topic.sections, isNotEmpty, reason: topic.term);
      expect(topic.bibleReferences, isNotEmpty, reason: topic.term);
      expect(topic.churchReferences, isNotEmpty, reason: topic.term);
      for (final reference in topic.bibleReferences) {
        expect(reference.bookId, isNotEmpty);
        expect(reference.chapter, greaterThan(0));
        expect(reference.startVerse, greaterThan(0));
        expect(reference.endVerse, greaterThanOrEqualTo(reference.startVerse));
      }
    }
  });


  test('todos os temas têm subaulas de aprofundamento e notas explicativas', () {
    expect(topicDeepening.length, studyTopics.length);
    expect(supplementalTopicDeepening.length, studyTopics.length);
    expect(additionalTopicDeepening.length, studyTopics.length);
    expect(studyTopics.length, 32);
    for (final topic in studyTopics) {
      final depth = topicDeepeningFor(topic.id);
      expect(depth, isNotNull, reason: topic.term);
      expect(depth!.subLessons, hasLength(greaterThanOrEqualTo(4)), reason: topic.term);
      expect(additionalTopicDeepening.containsKey(topic.id), isTrue,
          reason: 'camada aprofundada ausente: ${topic.term}');
      for (final subLesson in depth.subLessons) {
        expect(subLesson.paragraphs, hasLength(greaterThanOrEqualTo(2)), reason: subLesson.title);
        expect(subLesson.note.body.length, greaterThan(60), reason: subLesson.title);
        expect(subLesson.note.reference, isNotEmpty, reason: subLesson.title);
      }
      final completeText = [
        topic.term,
        topic.summary,
        for (final section in topic.sections) ...[
          section.title,
          ...section.paragraphs,
        ],
        for (final subLesson in depth.subLessons) ...[
          subLesson.title,
          ...subLesson.paragraphs,
          subLesson.note.title,
          subLesson.note.body,
        ],
      ].join(' ');
      final wordCount = completeText
          .split(RegExp(r'\s+'))
          .where((word) => word.isNotEmpty)
          .length;
      expect(wordCount, greaterThanOrEqualTo(500),
          reason: 'tema curto demais: ${topic.term} ($wordCount palavras)');
    }
  });

  test('termos ficam acessíveis por palavras-chave', () {
    expect(
      studyTopics.any((topic) => topic.keywords.contains('aliança')),
      isTrue,
    );
    expect(
      studyTopics.any((topic) => topic.keywords.contains('ressurreição')),
      isTrue,
    );
    expect(
      studyTopics.any((topic) => topic.keywords.contains('eucaristia')),
      isTrue,
    );
    for (final term in [
      'Justificação', 'Liturgia', 'Mandamentos', 'Maria', 'Purgatório',
      'Reino de Deus', 'Sacramentos', 'Santidade', 'Vida eterna',
      'Discernimento', 'Tradição apostólica', 'Direito Canônico',
      'Estrutura da Santa Missa', 'Preceitos da Igreja',
    ]) {
      expect(
        studyTopics.any((topic) => topic.term == term),
        isTrue,
        reason: term,
      );
    }
    expect(studyTopics.length, greaterThanOrEqualTo(26));
  });
}
