import 'package:flutter_test/flutter_test.dart';
import 'package:rede_catolica/data/bible_book_overviews.dart';
import 'package:rede_catolica/data/bible_canon.dart';

void main() {
  test('os 73 livros do cânone católico possuem introdução própria', () {
    expect(bibleCanon.length, 73);
    expect(bibleBookOverviews.length, 73);
    for (final book in bibleCanon) {
      expect(hasBibleBookOverview(book.id), isTrue, reason: book.name);
      final item = bibleBookOverviewFor(book.id);
      expect(item.periodAndSetting, isNotEmpty, reason: book.name);
      expect(item.genre, isNotEmpty, reason: book.name);
      expect(item.purpose, isNotEmpty, reason: book.name);
      expect(item.overview.length, greaterThan(100), reason: book.name);
      expect(item.structure, isNotEmpty, reason: book.name);
      expect(item.catholicReading, isNotEmpty, reason: book.name);
      expect(item.keyReferences, isNotEmpty, reason: book.name);
    }
  });

  test('inclui os livros deuterocanônicos e seus contextos próprios', () {
    for (final id in ['tob', 'jdt', 'wis', 'sir', 'bar', '1ma', '2ma']) {
      expect(bibleBookOverviews.containsKey(id), isTrue, reason: id);
    }
    expect(
      bibleBookOverviewFor('jdt').periodAndSetting,
      contains('helenístico'),
    );
    expect(
      bibleBookOverviewFor('2ma').catholicReading,
      contains('expiação pelos falecidos'),
    );
  });
}
