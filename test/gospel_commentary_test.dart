import 'package:flutter_test/flutter_test.dart';

import 'package:rede_catolica/data/gospel_commentary.dart';

void main() {
  test('há comentários internos para os quatro Evangelhos', () {
    for (final bookId in ['mat', 'mrk', 'luk', 'jhn']) {
      expect(
        gospelCommentaries.any((note) => note.bookId == bookId),
        isTrue,
        reason: 'O Evangelho $bookId precisa ter notas locais.',
      );
    }
  });

  test('o filtro respeita o intervalo de versículos selecionado', () {
    final notes = gospelCommentariesFor(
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
}
