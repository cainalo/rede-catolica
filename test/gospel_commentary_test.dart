import 'package:flutter_test/flutter_test.dart';

import 'package:rede_catolica/data/gospel_commentary.dart';
import 'package:rede_catolica/data/bible_canon.dart';

void main() {
  test('há comentários internos para os quatro Evangelhos', () {
    for (final bookId in ['mat', 'mrk', 'luk', 'jhn']) {
      expect(
        biblicalCommentaries.any((note) => note.bookId == bookId),
        isTrue,
        reason: 'O Evangelho $bookId precisa ter notas locais.',
      );
    }
  });

  test('o filtro respeita o intervalo de versículos selecionado', () {
    final notes = biblicalCommentariesFor(
      'mat',
      1,
      startVerse: 20,
      endVerse: 25,
    );

    expect(notes, isNotEmpty);
    expect(
      notes.every((note) =>
          note.startVerse <= 25 && note.endVerse >= 20),
      isTrue,
    );
  });

  test('tem comentários para livros históricos, poéticos, proféticos e cartas', () {
    for (final bookId in [
      'gen', 'exo', 'tob', 'jdt', 'psa', 'isa', 'dan', '2ma',
      'rom', '1co', 'act', 'jas', 'heb', 'rev',
    ]) {
      expect(
        biblicalCommentaries.any((note) => note.bookId == bookId),
        isTrue,
        reason: 'Falta comentário local para $bookId',
      );
    }
    expect(biblicalCommentariesFor('gen', 1), isNotEmpty);
    expect(biblicalCommentariesFor('jdt', 8), isNotEmpty);
    expect(biblicalCommentariesFor('rev', 21), isNotEmpty);
    for (final bookId in [
      '1ma', 'bar', 'lam', 'pro', 'ecc', 'sng', 'amo', 'hab', 'zep',
      'hag', 'php', 'col', '2th', '1ti', '2pe', '1jn', '2jn', '3jn',
      'jud', 'ezr', '2ch', '2ki',
    ]) {
      expect(
        biblicalCommentaries.any((note) => note.bookId == bookId),
        isTrue,
        reason: 'Falta uma nota inicial para $bookId',
      );
    }
    expect(biblicalCommentaries.length, greaterThan(70));
  });
  test('notas patrísticas identificam autor e obra de origem', () {
    final patristic = biblicalCommentaries.where((note) => note.author != null);
    expect(patristic.length, greaterThanOrEqualTo(4));
    for (final note in patristic) {
      expect(note.sourceReference, isNotEmpty, reason: note.title);
      expect(note.body, isNotEmpty, reason: note.title);
    }
    expect(
      patristic.map((note) => note.author).toSet(),
      containsAll(['São João Crisóstomo', 'Santo Agostinho']),
    );
  });

  test('todos os 73 livros do cânone têm ao menos uma nota local', () {
    expect(bibleCanon, hasLength(73));
    for (final book in bibleCanon) {
      expect(
        biblicalCommentaries.any((note) => note.bookId == book.id),
        isTrue,
        reason: 'Falta uma nota inicial para um dos livros do cânone.',
      );
    }
    expect(biblicalCommentaries, hasLength(170));
  });

  test('novas notas do Antigo Testamento respeitam os intervalos selecionados', () {
    final abraham = biblicalCommentariesFor(
      'gen', 15, startVerse: 2, endVerse: 6,
    );
    expect(abraham, hasLength(1));
    expect(abraham.single.title, 'Abraão crê na promessa');

    final exodus = biblicalCommentariesFor(
      'exo', 14, startVerse: 21, endVerse: 31,
    );
    expect(exodus, hasLength(1));

    final prophets = [
      ('isa', 7, 14),
      ('jer', 18, 11),
      ('eze', 37, 10),
      ('joe', 2, 18),
      ('mic', 5, 4),
    ];
    for (final (book, chapter, verse) in prophets) {
      expect(
        biblicalCommentariesFor(
          book, chapter, startVerse: verse, endVerse: verse,
        ),
        isNotEmpty,
      );
    }
  });

  test('os livros que antes não tinham comentários agora estão cobertos', () {
    for (final bookId in [
      'num', '1ch', 'est', 'job', 'joe', 'oba', 'nah',
      '2co', 'gal', '1th', '2ti', 'tit', 'phm',
    ]) {
      expect(
        biblicalCommentaries.any((note) => note.bookId == bookId),
        isTrue,
        reason: 'Um livro que antes estava sem nota agora deve ter cobertura.',
      );
    }
  });


  test('a expansão acrescenta 26 novas perícopes com filtro funcional', () {
    final expectedPericopes = [
      ('gen', 9, 8, 17),
      ('exo', 19, 3, 8),
      ('deu', 18, 15, 22),
      ('rut', 2, 8, 13),
      ('1sa', 16, 1, 13),
      ('1ki', 19, 9, 18),
      ('tob', 12, 6, 15),
      ('1ma', 4, 36, 59),
      ('bar', 4, 1, 4),
      ('psa', 42, 2, 12),
      ('isa', 53, 1, 12),
      ('mic', 7, 18, 20),
      ('mat', 6, 25, 34),
      ('mrk', 12, 28, 34),
      ('luk', 18, 9, 14),
      ('jhn', 14, 1, 11),
      ('act', 10, 34, 48),
      ('rom', 6, 3, 11),
      ('1co', 15, 12, 28),
      ('2co', 8, 1, 15),
      ('eph', 5, 21, 33),
      ('heb', 11, 1, 16),
      ('jas', 1, 2, 18),
      ('1pe', 3, 8, 17),
      ('php', 4, 4, 9),
      ('rev', 5, 1, 14),
    ];

    for (final (bookId, chapter, startVerse, endVerse) in expectedPericopes) {
      final exactNotes = biblicalCommentaries.where((note) =>
          note.bookId == bookId &&
          note.chapter == chapter &&
          note.startVerse == startVerse &&
          note.endVerse == endVerse);
      expect(
        exactNotes,
        hasLength(1),
        reason: 'A perícope $bookId $chapter,$startVerse-$endVerse deve ter uma nota.',
      );

      final selected = biblicalCommentariesFor(
        bookId,
        chapter,
        startVerse: startVerse,
        endVerse: startVerse,
      );
      expect(
        selected,
        contains(exactNotes.single),
        reason: 'A busca deve encontrar a nota de $bookId $chapter,$startVerse.',
      );
    }

    expect(biblicalCommentaries, hasLength(170));
  });

}
