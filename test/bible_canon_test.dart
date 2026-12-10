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

  group('cobertura real do texto incluído', () {
    test('21 capítulos integrais, 632 versículos', () {
      expect(bibleChapters.length, 21);
      expect(bibleTextCoverage.length, 21);
      var verses = 0;
      for (final chapter in bibleChapters) {
        expect(
          bibleTextCoverage,
          contains('${chapter.bookId}:${chapter.chapter}'),
        );
        expect(chapter.verses, isNotEmpty);
        verses += chapter.verses.length;
        // Versículos numerados em sequência, a partir do 1.
        for (var i = 0; i < chapter.verses.length; i++) {
          expect(chapter.verses[i].number, i + 1);
          expect(chapter.verses[i].text.trim(), isNotEmpty);
        }
      }
      expect(verses, 632);
    });

    test('inclui os capítulos mais lidos', () {
      for (final key in ['gen:1', 'psa:23', 'psa:91', 'jhn:3', 'rom:8']) {
        expect(bibleTextCoverage, contains(key));
      }
    });

    test('nenhum deuterocanônico tem texto incluído ainda', () {
      for (final chapter in bibleChapters) {
        expect(bibleBookById(chapter.bookId).deuterocanonical, isFalse,
            reason: chapter.bookId);
      }
    });
  });
}
