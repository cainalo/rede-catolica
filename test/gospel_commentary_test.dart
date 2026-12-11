import 'package:flutter_test/flutter_test.dart';

import 'package:rede_catolica/data/gospel_commentary.dart';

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

}
