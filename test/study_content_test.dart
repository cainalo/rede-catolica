import 'package:flutter_test/flutter_test.dart';
import 'package:rede_catolica/data/store.dart';
import 'package:rede_catolica/data/study_content.dart';
import 'package:rede_catolica/data/study_deep_content.dart';
import 'package:rede_catolica/data/course_curriculum.dart';
import 'package:rede_catolica/models/models.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  group('estudo completo', () {
    test('tem cinco módulos de formação católica com 4 a 8 lições', () {
      expect(studyModules.length, 5);
      expect(
        studyModules.map((m) => m.id).toSet(),
        {'m-credo', 'm-mandamentos', 'm-maria', 'm-sacramentos', 'm-historia'},
      );
      for (final module in studyModules) {
        expect(
          module.lessons.length,
          inInclusiveRange(4, module.id == 'm-historia' ? 16 : 8),
          reason: 'módulo ${module.id}',
        );
        expect(module.title, isNotEmpty);
        expect(module.description, isNotEmpty);
        if (module.cover != null) {
          expect(module.cover, startsWith('assets/images/'));
        }
      }
    });

    test('módulos possuem estrutura temática definida', () {
      final sacraments = studyModules.firstWhere((m) => m.id == 'm-sacramentos');
      expect(sacraments.lessons.length, 7);
      final history = studyModules.firstWhere((m) => m.id == 'm-historia');
      expect(history.lessons.length, 16);
      final maria = studyModules.firstWhere((m) => m.id == 'm-maria');
      expect(maria.lessons.length, 4);
      expect(maria.lessons.map((l) => l.id).toSet(), {
        'm-maria-l1',
        'm-maria-l2',
        'm-maria-l3',
        'm-maria-l4',
      });
    });

    test('ids de lições são únicos', () {
      final ids = <String>{};
      for (final module in studyModules) {
        for (final lesson in module.lessons) {
          expect(ids.add(lesson.id), isTrue, reason: lesson.id);
        }
      }
      expect(ids.length, greaterThan(20));
    });

    test('toda lição tem texto, citações com referência e perguntas', () {
      for (final module in studyModules) {
        for (final lesson in module.lessons) {
          expect(lesson.body.length, greaterThanOrEqualTo(3),
              reason: lesson.id);
          expect(lesson.body.every((p) => p.trim().length > 40), isTrue,
              reason: lesson.id);
          expect(lesson.quotes, isNotEmpty, reason: lesson.id);
          for (final quote in lesson.quotes) {
            expect(quote.text.trim(), isNotEmpty);
            expect(quote.reference.trim(), isNotEmpty);
          }
          expect(lesson.questions.length, greaterThanOrEqualTo(3),
              reason: lesson.id);
          expect(lesson.minutes, inInclusiveRange(8, 25),
              reason: lesson.id);
        }
      }
    });


    test('todas as aulas têm capítulos, subaulas e notas de aprofundamento', () {
      var lessonCount = 0;
      for (final module in studyModules) {
        for (final lesson in module.lessons) {
          lessonCount++;
          final depth = studyDepthForLesson(lesson.id);
          expect(depth, isNotNull, reason: lesson.id);
          expect(additionalStudyLessonDepth.containsKey(lesson.id), isTrue,
              reason: 'camada aprofundada ausente: ${lesson.id}');
          expect(depth!.chapters.length, greaterThanOrEqualTo(4), reason: lesson.id);
          for (final chapter in depth.chapters) {
            expect(chapter.paragraphs, hasLength(greaterThanOrEqualTo(2)), reason: lesson.id);
            expect(chapter.subLessons, isNotEmpty, reason: chapter.title);
            for (final subLesson in chapter.subLessons) {
              expect(subLesson.paragraphs, isNotEmpty, reason: subLesson.title);
              expect(subLesson.popups, isNotEmpty, reason: subLesson.title);
              for (final popup in subLesson.popups) {
                expect(popup.body.length, greaterThan(60), reason: popup.title);
                expect(popup.reference, isNotEmpty, reason: popup.title);
              }
            }
          }
          final newLayer = additionalStudyLessonDepth[lesson.id]!;
          expect(newLayer.chapters, hasLength(1), reason: lesson.id);
          for (final chapter in newLayer.chapters) {
            expect(chapter.paragraphs, hasLength(greaterThanOrEqualTo(2)),
                reason: chapter.title);
            for (final subLesson in chapter.subLessons) {
              expect(subLesson.paragraphs,
                  hasLength(greaterThanOrEqualTo(2)), reason: subLesson.title);
            }
          }
          final completeText = [
            ...lesson.body,
            for (final chapter in depth.chapters) ...[
              chapter.title,
              ...chapter.paragraphs,
              for (final subLesson in chapter.subLessons) ...[
                subLesson.title,
                ...subLesson.paragraphs,
                for (final popup in subLesson.popups) ...[
                  popup.title,
                  popup.body,
                  popup.reference,
                ],
              ],
            ],
          ].join(' ');
          final wordCount = completeText
              .split(RegExp(r'\s+'))
              .where((word) => word.isNotEmpty)
              .length;
          expect(wordCount, greaterThanOrEqualTo(700),
              reason: 'aula curta demais: ${lesson.id} ($wordCount palavras)');
        }
      }
      expect(lessonCount, 35);
    });

    test('citações usam referências conhecidas (Bíblia, CIC, documentos)', () {
      final refs = studyModules
          .expand((m) => m.lessons)
          .expand((l) => l.quotes)
          .map((q) => q.reference)
          .toList();
      expect(refs.length, greaterThan(20));
      // Ao menos uma citação bíblica, uma do Catecismo e uma de documento.
      expect(refs.any((r) => RegExp(r'^[A-Za-zÀ-ú]+ \d+').hasMatch(r)),
          isTrue);
      expect(refs.any((r) => r.startsWith('CIC')), isTrue);
      expect(
        refs.any((r) =>
            r.contains('Sacrosanctum') ||
            r.contains('Lumen Gentium') ||
            r.contains('João Paulo II')),
        isTrue,
      );
    });

    test('progresso do módulo usa as lições do estudo completo', () {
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
      expect(track.totalMinutes, 20);
    });
  });

  group('favoritos de lições (store)', () {
    test('favoritar e desfavoritar persiste', () async {
      SharedPreferences.setMockInitialValues({});
      final store = await LocalStore.load();

      expect(store.favoriteLessons, isEmpty);
      await store.toggleFavoriteLesson('m-credo-l1');
      expect(store.favoriteLessons, contains('m-credo-l1'));
      await store.toggleFavoriteLesson('m-credo-l1');
      expect(store.favoriteLessons, isEmpty);
    });

    test('concluir lição do estudo completo persiste', () async {
      SharedPreferences.setMockInitialValues({});
      final store = await LocalStore.load();

      await store.toggleLesson('m-credo-l2');
      expect(store.doneLessons, contains('m-credo-l2'));
    });
  });

  group('currículo dos cursos', () {
    test('todos os cinco cursos têm ementa, unidades e avaliação final', () {
      expect(courseCurricula.length, studyModules.length);
      for (final track in studyModules) {
        final curriculum = courseCurriculumFor(track.id);
        expect(curriculum.objectives, hasLength(greaterThanOrEqualTo(3)));
        expect(curriculum.units, isNotEmpty);
        expect(curriculum.assessment, hasLength(5));
        expect(curriculum.sources, isNotEmpty);
        expect(curriculum.prerequisites, isNotEmpty, reason: track.id);
        expect(curriculum.studyMethod, hasLength(greaterThanOrEqualTo(3)), reason: track.id);
        expect(curriculum.finalActivity, isNotEmpty, reason: track.id);
        expect(curriculum.completionCriteria, isNotEmpty, reason: track.id);
        final assigned = curriculum.units.expand((unit) => unit.lessonIds).toList();
        expect(assigned.toSet().length, assigned.length);
        expect(assigned.toSet(), track.lessons.map((lesson) => lesson.id).toSet());
        for (final question in curriculum.assessment) {
          expect(question.options, hasLength(4));
          expect(question.correctIndex, inInclusiveRange(0, 3));
          expect(question.explanation, isNotEmpty);
          expect(question.reference, isNotEmpty);
        }
      }
    });
  });


}
