import 'dart:math';

import 'package:flutter/material.dart';

import '../data/bible_canon.dart';
import '../data/bible_text.dart';
import '../data/store.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_entrance.dart';
import '../widgets/cathedral_decor.dart';
import '../widgets/floating_header.dart';
import '../widgets/motion.dart';
import 'bible_reader_screen.dart';
import 'bible_book_overview_screen.dart';

/// Tela da Bíblia: o cânone católico completo (73 livros).
///
/// Os 73 livros aparecem agrupados por Testamento e por grupo.
/// O texto integral offline é gerado a partir da Bíblia Portuguesa Mundial,
/// de domínio público, cuja edição-fonte é identificada como rascunho em
/// revisão pela eBible.org. A busca percorre o corpus completo.
class BibleScreen extends StatefulWidget {
  const BibleScreen({super.key, required this.store});

  final LocalStore store;

  @override
  State<BibleScreen> createState() => _BibleScreenState();
}

class _BibleScreenState extends State<BibleScreen> {
  String _query = '';

  void _openRandomReading({required bool gospelOnly}) {
    final gospelIds = const {'mat', 'mrk', 'luk', 'jhn'};
    final pool = bibleChapters
        .where((chapter) => !gospelOnly || gospelIds.contains(chapter.bookId))
        .toList();
    if (pool.isEmpty) return;
    final chapter = pool[Random().nextInt(pool.length)];
    final book = bibleBookById(chapter.bookId);
    _openChapter(book, chapter.chapter);
  }

  BibleChapter? _chapterData(String bookId, int chapterNumber) {
    for (final chapter in bibleChapters) {
      if (chapter.bookId == bookId && chapter.chapter == chapterNumber) {
        return chapter;
      }
    }
    return null;
  }

  int _verseCount(String bookId, int chapterNumber) {
    final chapter = _chapterData(bookId, chapterNumber);
    if (chapter == null || chapter.verses.isEmpty) return 1;
    return chapter.verses.fold<int>(
      1,
      (maxVerse, verse) =>
          maxVerse > (verse.endNumber ?? verse.number)
              ? maxVerse
              : (verse.endNumber ?? verse.number),
    );
  }

  void _openPassagePicker() {
    BibleBook selectedBook = bibleBookById('mat');
    var selectedChapter = 1;
    var startVerse = 1;
    var endVerse = _verseCount(selectedBook.id, selectedChapter);

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(22)),
      ),
      builder: (sheetContext) => StatefulBuilder(
        builder: (context, setModalState) {
          final chapterCount = selectedBook.chapters;
          final verseCount = _verseCount(selectedBook.id, selectedChapter);
          final verseChoices = List<int>.generate(verseCount, (index) => index + 1);
          return SafeArea(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(
                20,
                22,
                20,
                20 + MediaQuery.of(context).viewInsets.bottom,
              ),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Escolher trecho bíblico',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Georgia',
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Selecione o livro, o capítulo e o intervalo de versículos.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppTheme.muted, height: 1.5),
                  ),
                  SizedBox(height: 18),
                  DropdownButtonFormField<String>(
                    value: selectedBook.id,
                    isExpanded: true,
                    decoration: InputDecoration(labelText: 'Livro'),
                    items: [
                      for (final book in bibleCanon)
                        DropdownMenuItem(
                          value: book.id,
                          child: Text(book.name),
                        ),
                    ],
                    onChanged: (id) {
                      if (id == null) return;
                      setModalState(() {
                        selectedBook = bibleBookById(id);
                        selectedChapter = 1;
                        startVerse = 1;
                        endVerse = _verseCount(selectedBook.id, selectedChapter);
                      });
                    },
                  ),
                  SizedBox(height: 12),
                  DropdownButtonFormField<int>(
                    value: selectedChapter,
                    isExpanded: true,
                    decoration: InputDecoration(labelText: 'Capítulo'),
                    items: [
                      for (var chapter = 1; chapter <= chapterCount; chapter++)
                        DropdownMenuItem(
                          value: chapter,
                          child: Text('Capítulo $chapter'),
                        ),
                    ],
                    onChanged: (value) {
                      if (value == null) return;
                      setModalState(() {
                        selectedChapter = value;
                        startVerse = 1;
                        endVerse = _verseCount(selectedBook.id, selectedChapter);
                      });
                    },
                  ),
                  SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<int>(
                          value: startVerse,
                          isExpanded: true,
                          decoration: InputDecoration(labelText: 'Do versículo'),
                          items: [
                            for (final verse in verseChoices)
                              DropdownMenuItem(value: verse, child: Text('$verse')),
                          ],
                          onChanged: (value) {
                            if (value == null) return;
                            setModalState(() {
                              startVerse = value;
                              if (endVerse < startVerse) endVerse = startVerse;
                            });
                          },
                        ),
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: DropdownButtonFormField<int>(
                          value: endVerse,
                          isExpanded: true,
                          decoration: InputDecoration(labelText: 'Até o versículo'),
                          items: [
                            for (final verse in verseChoices.where((v) => v >= startVerse))
                              DropdownMenuItem(value: verse, child: Text('$verse')),
                          ],
                          onChanged: (value) {
                            if (value != null) setModalState(() => endVerse = value);
                          },
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 18),
                  FilledButton.icon(
                    onPressed: () {
                      final book = selectedBook;
                      final chapter = selectedChapter;
                      final first = startVerse;
                      final last = endVerse;
                      Navigator.of(sheetContext).pop();
                      _openChapter(
                        book,
                        chapter,
                        startVerse: first,
                        endVerse: last,
                      );
                    },
                    icon: Icon(Icons.menu_book),
                    label: Text('Abrir este trecho'),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }

  List<BibleChapter> _searchResults() {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return const [];
    return bibleChapters
        .where((c) => c.verses.any((v) => v.text.toLowerCase().contains(q)))
        .toList();
  }

  BibleBook _bookOf(BibleChapter chapter) =>
      bibleBookById(chapter.bookId);

  void _openChapter(
    BibleBook book,
    int chapter, {
    int? startVerse,
    int? endVerse,
  }) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BibleReaderScreen(
          store: widget.store,
          book: book,
          chapter: chapter,
          startVerse: startVerse,
          endVerse: endVerse,
        ),
      ),
    );
  }

  void _openBookOverview(BibleBook book) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BibleBookOverviewScreen(
          book: book,
          store: widget.store,
        ),
      ),
    );
  }

  void _openChapterPicker(BibleBook book) {
    final included = <int>[];
    for (var i = 1; i <= book.chapters; i++) {
      if (bibleTextCoverage.contains('${book.id}:$i')) included.add(i);
    }
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppTheme.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) {
        return SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  book.name,
                  style: Theme.of(context).textTheme.headlineSmall,
                ),
                SizedBox(height: 4),
                Text(
                  '${book.chapters} capítulos · ${book.testament == 'AT' ? 'Antigo Testamento' : 'Novo Testamento'}${book.deuterocanonical ? ' · deuterocanônico' : ''}',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppTheme.muted),
                ),
                SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.of(context).pop();
                    _openBookOverview(book);
                  },
                  icon: Icon(Icons.auto_stories_outlined, size: 18),
                  label: Text('Conhecer este livro'),
                ),
                SizedBox(height: 12),
                if (included.isEmpty)
                  Text(
                    'Leitura indisponível.',
                    textAlign: TextAlign.center,
                    style: TextStyle(height: 1.6),
                  )
                else ...[
                  Text(
                    'Capítulos com texto incluído:',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    alignment: WrapAlignment.center,
                    children: [
                      for (final chapter in included)
                        ActionChip(
                          label: Text('$chapter'),
                          backgroundColor: AppTheme.crimson,
                          labelStyle: TextStyle(color: Colors.white),
                          onPressed: () {
                            Navigator.of(context).pop();
                            _openChapter(book, chapter);
                          },
                        ),
                    ],
                  ),
                ],
                SizedBox(height: 8),
              ],
            ),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final results = _searchResults();
    final atBooks =
        bibleCanon.where((b) => b.testament == 'AT').toList();
    final ntBooks =
        bibleCanon.where((b) => b.testament == 'NT').toList();

    return ListView(
      padding: const EdgeInsets.only(
        top: FloatingHeader.topPadding,
        bottom: 120,
      ),
      children: [
        SectionTitle(title: 'Bíblia'),
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'A PALAVRA REVELADA',
                style: TextStyle(
                  color: AppTheme.accent,
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 7),
              Text(
                'Uma história de salvação',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 5),
              Text(
                'Leia, guarde e medite os 73 livros do cânone católico.',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(20, 22, 20, 9),
          child: SectionLabel('OS QUATRO EVANGELHOS'),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: GridView.count(
            crossAxisCount: 2,
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            crossAxisSpacing: 9,
            mainAxisSpacing: 9,
            childAspectRatio: 2.65,
            children: [
              _GospelTile(
                title: bibleBookById('mat').name,
                number: '01',
                onTap: () => _openChapterPicker(bibleBookById('mat')),
              ),
              _GospelTile(
                title: bibleBookById('mrk').name,
                number: '02',
                onTap: () => _openChapterPicker(bibleBookById('mrk')),
              ),
              _GospelTile(
                title: bibleBookById('luk').name,
                number: '03',
                onTap: () => _openChapterPicker(bibleBookById('luk')),
              ),
              _GospelTile(
                title: bibleBookById('jhn').name,
                number: '04',
                onTap: () => _openChapterPicker(bibleBookById('jhn')),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(12),
              child: Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: [
                  ActionChip(
                    avatar: Icon(Icons.tune, size: 17),
                    label: Text('Escolher trecho'),
                    onPressed: _openPassagePicker,
                  ),
                  ActionChip(
                    avatar: Icon(Icons.auto_awesome, size: 17),
                    label: Text('Evangelho ao acaso'),
                    onPressed: () => _openRandomReading(gospelOnly: true),
                  ),
                  ActionChip(
                    avatar: Icon(Icons.shuffle, size: 17),
                    label: Text('Leitura ao acaso'),
                    onPressed: () => _openRandomReading(gospelOnly: false),
                  ),
                ],
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Buscar na Bíblia inteira…',
              prefixIcon: Icon(Icons.search, color: AppTheme.goldSoft),
              filled: true,
              fillColor: AppTheme.card,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppTheme.border),
              ),
            ),
            onChanged: (value) => setState(() => _query = value),
          ),
        ),
        if (_query.trim().isNotEmpty) ...[
          SizedBox(height: 8),
          if (results.isEmpty)
            Padding(
              padding: EdgeInsets.all(24),
              child: Text(
                'Nenhum trecho encontrado na Bíblia.',
                textAlign: TextAlign.center,
                style: TextStyle(height: 1.6),
              ),
            )
          else
            for (final chapter in results)
              _BookTile(
                book: _bookOf(chapter),
                chapter: chapter.chapter,
                onTap: () => _openChapter(_bookOf(chapter), chapter.chapter),
              ),
        ] else ...[
          SizedBox(height: 8),
          Padding(
            padding: EdgeInsets.fromLTRB(20, 8, 20, 4),
            child: SectionLabel('ANTIGO TESTAMENTO · 46 LIVROS'),
          ),
          for (var i = 0; i < atBooks.length; i++)
            AnimatedEntrance(
              index: i,
              child: _BookTile(
                book: atBooks[i],
                onTap: () => _openChapterPicker(atBooks[i]),
              ),
            ),
          SizedBox(height: 12),
          Padding(
            padding: EdgeInsets.fromLTRB(20, 8, 20, 4),
            child: SectionLabel('NOVO TESTAMENTO · 27 LIVROS'),
          ),
          for (var i = 0; i < ntBooks.length; i++)
            AnimatedEntrance(
              index: i,
              child: _BookTile(
                book: ntBooks[i],
                onTap: () => _openChapterPicker(ntBooks[i]),
              ),
            ),
          SizedBox(height: 16),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: Column(
              children: [
                for (final quote in saintsOnScripture)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(
                      '“${quote.text}”\n— ${quote.reference}',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontFamily: 'Georgia',
                        fontStyle: FontStyle.italic,
                        height: 1.6,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}

class _BookTile extends StatelessWidget {
  const _BookTile({required this.book, this.chapter, required this.onTap});

  final BibleBook book;
  final int? chapter;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final includedCount = List.generate(book.chapters, (i) => i + 1)
        .where((c) => bibleTextCoverage.contains('${book.id}:$c'))
        .length;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Card(
        margin: EdgeInsets.zero,
        child: ListTile(
          title: Text(
            chapter == null
                ? book.name
                : '${book.name} ${chapter!}',
            style: TextStyle(fontWeight: FontWeight.w600),
          ),
          subtitle: chapter == null
              ? Text(
                  '${book.group} · ${book.chapters} capítulos${book.deuterocanonical ? ' · deuterocanônico' : ''}',
                )
              : null,
          trailing: chapter == null
              ? (includedCount > 0
                  ? Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 10,
                        vertical: 4,
                      ),
                      decoration: BoxDecoration(
                        color: AppTheme.gold.withValues(alpha: 0.2),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Text(
                        includedCount == book.chapters ? 'Completo' : '$includedCount/${book.chapters}',
                        style: TextStyle(
                          color: AppTheme.goldDeep,
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ),
                    )
                  : Icon(
                      Icons.chevron_right,
                      color: AppTheme.muted,
                    ))
              : Icon(Icons.chevron_right, color: AppTheme.muted),
          onTap: onTap,
        ),
      ),
    );
  }
}

class _GospelTile extends StatelessWidget {
  const _GospelTile({
    required this.title,
    required this.number,
    required this.onTap,
  });

  final String title;
  final String number;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
        color: AppTheme.card,
        borderRadius: BorderRadius.circular(15),
        child: InkWell(
          borderRadius: BorderRadius.circular(15),
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(15),
              border: Border.all(
                color: AppTheme.accent.withValues(alpha: 0.27),
                width: 0.8,
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.menu_book_rounded, color: AppTheme.accent, size: 19),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 12.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
                Text(
                  number,
                  style: TextStyle(
                    color: AppTheme.accent.withValues(alpha: 0.72),
                    fontSize: 10,
                    fontWeight: FontWeight.w900,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
}
