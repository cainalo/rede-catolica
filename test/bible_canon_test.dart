import 'package:flutter_test/flutter_test.dart';
import 'package:rede_catolica/data/bible_canon.dart';
import 'package:rede_catolica/data/bible_text.dart';

void main() {
  group('cânone católico', () {
    test('tem 73 livros: 46 no AT e 27 no NT', () {
      expect(bibleCanon.length, 73);
      expect(bibleCanon.where((b) => b.testament == 'AT').length, 46);
      expect(bibleCanon.where((b) => b.testament == 'NT').length, 27);
    });

    test('ids são únicos e os capítulos são positivos', () {
      final ids = <String>{};
      for (final book in bibleCanon) {
        expect(ids.add(book.id), isTrue, reason: book.id);
        expect(book.chapters, greaterThan(0), reason: book.id);
        expect(book.name, isNotEmpty);
        expect(book.group, isNotEmpty);
      }
    });

    test('os 7 deuterocanônicos estão marcados', () {
      final deut = bibleCanon.where((b) => b.deuterocanonical).toList();
      expect(deut.map((b) => b.id).toSet(), {
        'tob', 'jdt', 'wis', 'sir', 'bar', '1ma', '2ma',
      });
    });

    test('Salmos tem 150 capítulos e Gênesis, 50', () {
      expect(bibleBookById('psa').chapters, 150);
      expect(bibleBookById('gen').chapters, 50);
      expect(bibleBookById('mat').chapters, 28);
      expect(bibleBookById('rev').chapters, 22);
    });
  });

  group('corpus bíblico integral', () {
    test('todos os capítulos dos 73 livros estão disponíveis', () {
      final expected = <String>{
        for (final book in bibleCanon)
          for (var chapter = 1; chapter <= book.chapters; chapter++)
            '${book.id}:$chapter',
      };
      expect(bibleChapters.length, expected.length);
      expect(bibleTextCoverage.toSet(), expected);
      expect(bibleTextCoverage.length, expected.length);
    });

    test('os textos têm conteúdo e numeração consistente, inclusive intervalos', () {
      var textUnits = 0;
      for (final chapter in bibleChapters) {
        expect(
          bibleTextCoverage,
          contains('${chapter.bookId}:${chapter.chapter}'),
        );
        expect(chapter.verses, isNotEmpty);
        var previousEnd = 0;
        for (final verse in chapter.verses) {
          final end = verse.endNumber ?? verse.number;
          expect(verse.number, greaterThan(previousEnd),
              reason: '${chapter.bookId} ${chapter.chapter}:${verse.label}');
          expect(end, greaterThanOrEqualTo(verse.number),
              reason: '${chapter.bookId} ${chapter.chapter}:${verse.label}');
          expect(verse.text.trim(), isNotEmpty);
          previousEnd = end;
          textUnits++;
        }
      }
      // Corpus católico completo: não apenas os 66 livros protocanônicos.
      expect(textUnits, greaterThan(30000));
    });

    test('os sete livros deuterocanônicos têm todos os capítulos', () {
      const ids = {'tob', 'jdt', 'wis', 'sir', 'bar', '1ma', '2ma'};
      for (final id in ids) {
        final book = bibleBookById(id);
        expect(book.deuterocanonical, isTrue, reason: id);
        for (var chapter = 1; chapter <= book.chapters; chapter++) {
          expect(bibleTextCoverage, contains('$id:$chapter'));
        }
      }
    });

    test('Ester e Daniel usam as formas gregas completas', () {
      expect(bibleBookById('est').chapters, 10);
      expect(bibleBookById('dan').chapters, 14);
      for (final id in ['est', 'dan']) {
        final book = bibleBookById(id);
        for (var chapter = 1; chapter <= book.chapters; chapter++) {
          expect(bibleTextCoverage, contains('$id:$chapter'));
        }
      }
    });

    test('preserva títulos de seção e inícios de parágrafo da fonte USFM', () {
      final gospelChapters = bibleChapters
          .where((chapter) => const {'mat', 'mrk', 'luk', 'jhn'}
              .contains(chapter.bookId));
      expect(
        gospelChapters.expand((chapter) => chapter.verses)
            .any((verse) => verse.sectionTitle != null),
        isTrue,
      );
      expect(
        gospelChapters.expand((chapter) => chapter.verses)
            .any((verse) => verse.paragraphStart),
        isTrue,
      );
    });

    test('preserva referências representativas dos dois testamentos', () {
      for (final key in [
        'gen:1', 'psa:23', 'psa:91', 'mat:5', 'jhn:3', 'rom:8',
        'tob:1', 'jdt:1', 'wis:1', 'sir:1', 'bar:1', '1ma:1',
        '2ma:1', 'est:1', 'dan:1',
      ]) {
        expect(bibleTextCoverage, contains(key));
      }
    });
  });
}
