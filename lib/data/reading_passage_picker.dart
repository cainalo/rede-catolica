import 'dart:math';

import '../data/bible_canon.dart';
import '../data/bible_text.dart';
import '../models/models.dart';

/// Uma unidade bíblica selecionada a partir de um versículo-âncora.
class BiblePassageSelection {
  const BiblePassageSelection({
    required this.book,
    required this.chapter,
    required this.anchorVerse,
    required this.startVerse,
    required this.endVerse,
    required this.sectionTitle,
    required this.verses,
  });

  final BibleBook book;
  final BibleChapter chapter;
  final int anchorVerse;
  final int startVerse;
  final int endVerse;
  final String? sectionTitle;
  final List<BibleVerse> verses;

  String get reference =>
      '${book.name} ${chapter.chapter},${startVerse}' +
      (endVerse == startVerse ? '' : '–$endVerse');

  String get title => sectionTitle ?? 'Passagem para leitura orante';
}

/// Resolve o trecho completo ao redor de um versículo sorteado.
///
/// Prioridade:
/// 1. Títulos de seção preservados do USFM da edição bíblica.
/// 2. Inícios de parágrafo/estrofe da mesma fonte.
/// 3. Capítulo inteiro, quando a edição não fornece divisões internas.
///
/// Nenhum limite é inventado pelo aplicativo.
BiblePassageSelection? passageAroundVerse({
  required BibleBook book,
  required BibleChapter chapter,
  required int anchorVerse,
}) {
  if (chapter.verses.isEmpty) return null;

  final anchorIndex = chapter.verses.indexWhere((verse) {
    final end = verse.endNumber ?? verse.number;
    return anchorVerse >= verse.number && anchorVerse <= end;
  });
  if (anchorIndex < 0) return null;

  final verses = chapter.verses;
  final sectionStarts = <int>[
    for (var i = 0; i < verses.length; i++)
      if (verses[i].sectionTitle != null &&
          verses[i].sectionTitle!.trim().isNotEmpty)
        i,
  ];
  final paragraphStarts = <int>[
    for (var i = 0; i < verses.length; i++)
      if (verses[i].paragraphStart) i,
  ];

  final boundaries = sectionStarts.isNotEmpty
      ? sectionStarts
      : paragraphStarts;
  var startIndex = 0;
  var endIndex = verses.length - 1;

  if (boundaries.isNotEmpty) {
    for (final index in boundaries) {
      if (index <= anchorIndex) {
        startIndex = index;
      } else {
        endIndex = index - 1;
        break;
      }
    }
  }

  final selected = List<BibleVerse>.unmodifiable(
    verses.sublist(startIndex, endIndex + 1),
  );
  final first = selected.first;
  final last = selected.last;

  return BiblePassageSelection(
    book: book,
    chapter: chapter,
    anchorVerse: anchorVerse,
    startVerse: first.number,
    endVerse: last.endNumber ?? last.number,
    sectionTitle: first.sectionTitle,
    verses: selected,
  );
}

/// Sorteia uniformemente entre os números de versículos disponíveis:
/// todos os 73 livros, ou apenas os quatro Evangelhos.
///
/// A unidade aberta é a seção/perícope da fonte que contém o versículo-âncora,
/// e não necessariamente um versículo isolado.
BiblePassageSelection? pickRandomBiblePassage({
  required bool gospelOnly,
  required Random random,
  List<BibleChapter>? chapters,
}) {
  const gospelIds = {'mat', 'mrk', 'luk', 'jhn'};
  final corpus = chapters ?? bibleChapters;
  final candidates = <({BibleChapter chapter, int verseNumber})>[];

  for (final chapter in corpus) {
    if (gospelOnly && !gospelIds.contains(chapter.bookId)) continue;
    for (final verse in chapter.verses) {
      final end = verse.endNumber ?? verse.number;
      for (var number = verse.number; number <= end; number++) {
        candidates.add((chapter: chapter, verseNumber: number));
      }
    }
  }

  if (candidates.isEmpty) return null;
  final anchor = candidates[random.nextInt(candidates.length)];
  final book = bibleCanon.firstWhere(
    (item) => item.id == anchor.chapter.bookId,
  );

  return passageAroundVerse(
    book: book,
    chapter: anchor.chapter,
    anchorVerse: anchor.verseNumber,
  );
}
