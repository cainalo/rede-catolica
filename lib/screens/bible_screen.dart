import 'dart:math';

import 'package:flutter/material.dart';

import '../data/bible_canon.dart';
import '../data/bible_text.dart';
import '../data/store.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_entrance.dart';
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
      shape: const RoundedRectangleBorder(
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
                  const Text(
                    'Escolher trecho bíblico',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Georgia',
                      fontSize: 22,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Selecione o livro, o capítulo e o intervalo de versículos.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppTheme.muted, height: 1.5),
                  ),
                  const SizedBox(height: 18),
                  DropdownButtonFormField<String>(
                    value: selectedBook.id,
                    isExpanded: true,
                    decoration: const InputDecoration(labelText: 'Livro'),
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
                  const SizedBox(height: 12),
                  DropdownButtonFormField<int>(
                    value: selectedChapter,
                    isExpanded: true,
                    decoration: const InputDecoration(labelText: 'Capítulo'),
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
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: DropdownButtonFormField<int>(
                          value: startVerse,
                          isExpanded: true,
                          decoration: const InputDecoration(labelText: 'Do versículo'),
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
                      const SizedBox(width: 12),
                      Expanded(
                        child: DropdownButtonFormField<int>(
                          value: endVerse,
                          isExpanded: true,
                          decoration: const InputDecoration(labelText: 'Até o versículo'),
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
                  const SizedBox(height: 18),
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
                    icon: const Icon(Icons.menu_book),
                    label: const Text('Abrir este trecho'),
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
      shape: const RoundedRectangleBorder(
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
                const SizedBox(height: 4),
                Text(
                  '${book.chapters} capítulos · ${book.testament == 'AT' ? 'Antigo Testamento' : 'Novo Testamento'}${book.deuterocanonical ? ' · deuterocanônico' : ''}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: AppTheme.muted),
                ),
                const SizedBox(height: 12),
                OutlinedButton.icon(
                  onPressed: () {
                    Navigator.of(context).pop();
                    _openBookOverview(book);
                  },
                  icon: const Icon(Icons.auto_stories_outlined, size: 18),
                  label: const Text('Conhecer este livro'),
                ),
                const SizedBox(height: 12),
                if (included.isEmpty)
                  const Text(
                    'Este livro ainda não tem texto integral incluído. O texto completo depende de fonte pública verificável — estamos ampliando a cobertura a cada fase.',
                    textAlign: TextAlign.center,
                    style: TextStyle(height: 1.6),
                  )
                else ...[
                  const Text(
                    'Capítulos com texto incluído:',
                    style: TextStyle(fontWeight: FontWeight.w700),
                  ),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    alignment: WrapAlignment.center,
                    children: [
                      for (final chapter in included)
                        ActionChip(
                          label: Text('$chapter'),
                          backgroundColor: AppTheme.crimson,
                          labelStyle: const TextStyle(color: Colors.white),
                          onPressed: () {
                            Navigator.of(context).pop();
                            _openChapter(book, chapter);
                          },
                        ),
                    ],
                  ),
                ],
                const SizedBox(height: 8),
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
        const SectionTitle(title: 'Bíblia'),
        const Padding(
          padding: EdgeInsets.fromLTRB(24, 0, 24, 8),
          child: Text(
            '73 livros do cânone católico, com texto bíblico armazenado no aplicativo para leitura offline. Edição incluída: Bíblia Portuguesa Mundial (BPM), tradução de domínio público em revisão.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 13, height: 1.55, color: AppTheme.muted),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: AppTheme.wine,
              borderRadius: BorderRadius.circular(22),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'OS QUATRO EVANGELHOS',
                  style: TextStyle(
                    color: AppTheme.goldSoft,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.3,
                  ),
                ),
                const SizedBox(height: 7),
                const Text(
                  'Quatro testemunhos, um só Cristo.',
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Georgia',
                    fontSize: 19,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  spacing: 7,
                  runSpacing: 7,
                  children: [
                    for (final id in ['mat', 'mrk', 'luk', 'jhn'])
                      ActionChip(
                        label: Text(bibleBookById(id).name),
                        backgroundColor: AppTheme.card,
                        labelStyle: const TextStyle(
                          color: AppTheme.wine,
                          fontWeight: FontWeight.w700,
                        ),
                        onPressed: () => _openChapterPicker(bibleBookById(id)),
                      ),
                  ],
                ),
              ],
            ),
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
                    avatar: const Icon(Icons.tune, size: 17),
                    label: const Text('Escolher trecho'),
                    onPressed: _openPassagePicker,
                  ),
                  ActionChip(
                    avatar: const Icon(Icons.auto_awesome, size: 17),
                    label: const Text('Evangelho ao acaso'),
                    onPressed: () => _openRandomReading(gospelOnly: true),
                  ),
                  ActionChip(
                    avatar: const Icon(Icons.shuffle, size: 17),
                    label: const Text('Leitura ao acaso'),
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
              prefixIcon: const Icon(Icons.search, color: AppTheme.crimson),
              filled: true,
              fillColor: AppTheme.card,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: const BorderSide(color: Color(0xFFE7DCC3)),
              ),
            ),
            onChanged: (value) => setState(() => _query = value),
          ),
        ),
        if (_query.trim().isNotEmpty) ...[
          const SizedBox(height: 8),
          if (results.isEmpty)
            const Padding(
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
          const SizedBox(height: 8),
          const Padding(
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
          const SizedBox(height: 12),
          const Padding(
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
          const SizedBox(height: 16),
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
                      style: const TextStyle(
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
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          subtitle: Text(
            chapter == null
                ? '${book.group} · ${book.chapters} capítulos${book.deuterocanonical ? ' · deuterocanônico' : ''}'
                : 'Bíblia Portuguesa Mundial · texto integral',
          ),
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
                        style: const TextStyle(
                          color: AppTheme.goldDeep,
                          fontWeight: FontWeight.w700,
                          fontSize: 12,
                        ),
                      ),
                    )
                  : const Icon(
                      Icons.chevron_right,
                      color: AppTheme.muted,
                    ))
              : const Icon(Icons.chevron_right, color: AppTheme.muted),
          onTap: onTap,
        ),
      ),
    );
  }
}
