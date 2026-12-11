import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:rede_catolica/data/bible_canon.dart';
import 'package:rede_catolica/data/reading_passage_picker.dart';
import 'package:rede_catolica/models/models.dart';

void main() {
  group('sorteio de passagem para Lectio Divina', () {
    test('um versículo dentro da seção abre desde o título e termina antes do próximo', () {
      const book = BibleBook(
        id: 'mat',
        name: 'Mateus',
        testament: 'NT',
        group: 'Evangelhos',
        chapters: 28,
      );
      const chapter = BibleChapter(
        bookId: 'mat',
        chapter: 13,
        verses: [
          BibleVerse(
            1,
            'Jesus saiu de casa e sentou-se à beira-mar.',
            sectionTitle: 'A parábola do semeador',
            paragraphStart: true,
          ),
          BibleVerse(2, 'Uma grande multidão se reuniu junto dele.'),
          BibleVerse(3, 'Ele falou de muitas coisas em parábolas.'),
          BibleVerse(4, 'Enquanto semeava, uma parte caiu à beira do caminho.'),
          BibleVerse(
            5,
            'Outra parte caiu em terreno pedregoso.',
            sectionTitle: 'A explicação da parábola',
            paragraphStart: true,
          ),
          BibleVerse(6, 'O sol nasceu e as plantas foram queimadas.'),
          BibleVerse(7, 'Outra parte caiu entre espinhos.'),
        ],
      );

      final passage = passageAroundVerse(
        book: book,
        chapter: chapter,
        anchorVerse: 7,
      );

      expect(passage, isNotNull);
      expect(passage!.startVerse, 5);
      expect(passage.endVerse, 7);
      expect(passage.sectionTitle, 'A explicação da parábola');
      expect(passage.verses.map((verse) => verse.number), [5, 6, 7]);
    });

    test('quando não há títulos, usa as quebras de parágrafo da fonte', () {
      const book = BibleBook(
        id: 'psa',
        name: 'Salmos',
        testament: 'AT',
        group: 'Sapienciais',
        chapters: 150,
      );
      const chapter = BibleChapter(
        bookId: 'psa',
        chapter: 23,
        verses: [
          BibleVerse(1, 'O Senhor é meu pastor.', paragraphStart: true),
          BibleVerse(2, 'Nada me faltará.'),
          BibleVerse(3, 'Ele me conduz por caminhos retos.', paragraphStart: true),
          BibleVerse(4, 'Mesmo que eu atravesse o vale escuro.'),
          BibleVerse(5, 'Preparas uma mesa para mim.'),
        ],
      );

      final passage = passageAroundVerse(
        book: book,
        chapter: chapter,
        anchorVerse: 4,
      );

      expect(passage!.startVerse, 3);
      expect(passage.endVerse, 5);
      expect(passage.sectionTitle, isNull);
    });

    test('sem títulos ou parágrafos, usa o capítulo inteiro', () {
      const book = BibleBook(
        id: 'gen',
        name: 'Gênesis',
        testament: 'AT',
        group: 'Pentateuco',
        chapters: 50,
      );
      const chapter = BibleChapter(
        bookId: 'gen',
        chapter: 1,
        verses: [
          BibleVerse(1, 'No princípio, Deus criou o céu e a terra.'),
          BibleVerse(2, 'A terra estava vazia e sem forma.'),
          BibleVerse(3, 'Deus disse: Faça-se a luz.'),
        ],
      );

      final passage = passageAroundVerse(
        book: book,
        chapter: chapter,
        anchorVerse: 2,
      );

      expect(passage!.startVerse, 1);
      expect(passage.endVerse, 3);
      expect(passage.verses.length, 3);
    });

    test('Evangelho ao acaso restringe o conjunto aos quatro Evangelhos', () {
      const chapters = [
        BibleChapter(
          bookId: 'gen',
          chapter: 1,
          verses: [BibleVerse(1, 'Texto de Gênesis.')],
        ),
        BibleChapter(
          bookId: 'mat',
          chapter: 1,
          verses: [BibleVerse(1, 'Texto de Mateus.')],
        ),
      ];

      final passage = pickRandomBiblePassage(
        gospelOnly: true,
        random: Random(4),
        chapters: chapters,
      );

      expect(passage, isNotNull);
      expect({'mat', 'mrk', 'luk', 'jhn'}, contains(passage!.book.id));
    });

    test('toda a Bíblia permite qualquer livro do conjunto recebido', () {
      const chapters = [
        BibleChapter(
          bookId: 'gen',
          chapter: 1,
          verses: [BibleVerse(1, 'Texto de Gênesis.')],
        ),
      ];

      final passage = pickRandomBiblePassage(
        gospelOnly: false,
        random: Random(4),
        chapters: chapters,
      );

      expect(passage, isNotNull);
      expect(passage!.book, bibleBookById('gen'));
    });
  });
}
