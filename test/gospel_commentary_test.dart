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

  test('não retorna comentário para livros sem notas', () {
    expect(gospelCommentariesFor('gen', 1), isEmpty);
  });
  test('notas patrísticas identificam autor e obra de origem', () {
    final patristic = gospelCommentaries.where((note) => note.author != null);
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
