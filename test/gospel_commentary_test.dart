import 'package:flutter_test/flutter_test.dart';

import 'package:rede_catolica/data/gospel_commentary.dart';
import 'package:rede_catolica/data/bible_canon.dart';
import 'package:rede_catolica/data/bible_text.dart';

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
    expect(biblicalCommentaries, hasLength(245));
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

    expect(biblicalCommentaries, hasLength(245));
  });


  test('a versão 1.8.0 acrescenta 30 novas perícopes com referências', () {
    final expectedPericopes = [
      ('gen', 18, 16, 33),
      ('exo', 33, 12, 23),
      ('deu', 10, 12, 22),
      ('job', 38, 1, 18),
      ('psa', 27, 1, 14),
      ('pro', 4, 20, 27),
      ('sir', 15, 14, 20),
      ('wis', 11, 21, 26),
      ('tob', 8, 4, 9),
      ('2ma', 7, 1, 42),
      ('isa', 6, 1, 8),
      ('jer', 20, 7, 13),
      ('eze', 34, 1, 16),
      ('dan', 3, 24, 90),
      ('jon', 3, 1, 10),
      ('mic', 4, 1, 5),
      ('zec', 4, 1, 10),
      ('mal', 1, 6, 14),
      ('act', 9, 1, 19),
      ('rom', 12, 1, 21),
      ('1co', 12, 12, 27),
      ('2co', 12, 7, 10),
      ('gal', 3, 23, 29),
      ('eph', 4, 1, 16),
      ('php', 3, 7, 16),
      ('col', 3, 1, 17),
      ('heb', 12, 1, 13),
      ('jas', 5, 7, 20),
      ('1pe', 5, 6, 11),
      ('rev', 12, 1, 17),
    ];
    for (final (bookId, chapter, startVerse, endVerse) in expectedPericopes) {
      final exactNotes = biblicalCommentaries.where((note) =>
          note.bookId == bookId &&
          note.chapter == chapter &&
          note.startVerse == startVerse &&
          note.endVerse == endVerse);
      expect(exactNotes, hasLength(1),
          reason: 'Falta a nota de $bookId $chapter,$startVerse-$endVerse.');
      expect(exactNotes.single.body, isNotEmpty);
      expect(exactNotes.single.sources, isNotEmpty);
      expect(
        biblicalCommentariesFor(bookId, chapter,
          startVerse: startVerse, endVerse: endVerse),
        contains(exactNotes.single),
      );
    }
    expect(biblicalCommentaries, hasLength(245));
  });


  test('a versão 1.10.0 acrescenta 20 novas perícopes com fontes e filtro funcional', () {
    final expectedPericopes = [
      ('gen', 24, 1, 27), ('exo', 16, 1, 15), ('num', 14, 1, 10),
      ('deu', 4, 1, 8), ('1sa', 17, 32, 50), ('1ki', 3, 5, 14),
      ('psa', 46, 1, 12), ('pro', 9, 1, 6), ('isa', 40, 1, 11),
      ('dan', 6, 11, 24), ('mat', 18, 21, 35), ('mrk', 10, 46, 52),
      ('luk', 19, 1, 10), ('jhn', 15, 1, 17), ('act', 4, 32, 37),
      ('rom', 8, 31, 39), ('1co', 11, 17, 22), ('eph', 6, 10, 20),
      ('heb', 10, 19, 25), ('rev', 7, 9, 17),
    ];
    for (final (bookId, chapter, startVerse, endVerse) in expectedPericopes) {
      final exactNotes = biblicalCommentaries.where((note) =>
          note.bookId == bookId && note.chapter == chapter &&
          note.startVerse == startVerse && note.endVerse == endVerse);
      expect(exactNotes, hasLength(1),
          reason: 'Falta a nota de $bookId $chapter,$startVerse-$endVerse.');
      expect(exactNotes.single.body, isNotEmpty);
      expect(exactNotes.single.sources, isNotEmpty);
      expect(
        biblicalCommentariesFor(bookId, chapter,
          startVerse: startVerse, endVerse: endVerse),
        contains(exactNotes.single),
      );
    }
    expect(biblicalCommentaries, hasLength(245));
  });


  test('a versão 1.17.0 amplia 25 livros com uma segunda perícope desenvolvida', () {
    final expectedPericopes = [
      ('1ch', 29, 10, 19), ('1jn', 4, 7, 12), ('1th', 5, 12, 24),
      ('1ti', 3, 14, 16), ('2ch', 20, 1, 22), ('2jn', 1, 12, 13),
      ('2ki', 5, 1, 15), ('2pe', 1, 16, 21), ('2sa', 12, 1, 13),
      ('2th', 3, 6, 13), ('2ti', 1, 6, 14), ('amo', 7, 10, 17),
      ('est', 4, 13, 17), ('ezr', 3, 10, 13), ('hab', 2, 1, 4),
      ('hag', 1, 2, 11), ('jdg', 4, 4, 10), ('jos', 24, 14, 24),
      ('lam', 3, 19, 26), ('neh', 2, 11, 20), ('oba', 1, 10, 15),
      ('phm', 1, 4, 7), ('sng', 2, 8, 14), ('tit', 3, 3, 8),
      ('zep', 3, 14, 17),
    ];

    for (final (bookId, chapterNumber, firstVerse, lastVerse)
        in expectedPericopes) {
      final matches = biblicalCommentaries.where((note) =>
          note.bookId == bookId &&
          note.chapter == chapterNumber &&
          note.startVerse == firstVerse &&
          note.endVerse == lastVerse);
      expect(matches, hasLength(1),
          reason: 'Falta o comentário $bookId $chapterNumber,$firstVerse-$lastVerse.');

      final note = matches.single;
      expect(note.body.trim().length, greaterThan(450), reason: note.title);
      expect(note.sources.trim(), isNotEmpty, reason: note.title);

      final chapter = bibleChapters.firstWhere(
        (item) => item.bookId == bookId && item.chapter == chapterNumber,
        orElse: () => throw StateError(
          'Capítulo ausente para ${note.bookId} ${note.chapter}.',
        ),
      );
      final maxVerse = chapter.verses.fold<int>(
        0,
        (max, verse) => max > (verse.endNumber ?? verse.number)
            ? max
            : (verse.endNumber ?? verse.number),
      );
      expect(lastVerse, lessThanOrEqualTo(maxVerse),
          reason: 'O intervalo ultrapassa o capítulo de ${note.title}.');
      expect(
        chapter.verses.any((verse) =>
            verse.number <= lastVerse &&
            (verse.endNumber ?? verse.number) >= firstVerse),
        isTrue,
        reason: 'O comentário não intersecta nenhum versículo de ${note.title}.',
      );
    }

    expect(biblicalCommentaries, hasLength(245));
  });

}
