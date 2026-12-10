import 'package:flutter/material.dart';

import '../data/bible_canon.dart';
import '../data/bible_text.dart';
import '../data/gospel_commentary.dart';
import '../data/store.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../utils/share.dart';
import '../widgets/floating_header.dart';
import '../widgets/motion.dart';

/// Leitura de um capítulo bíblico com texto integral incluído.
///
/// Ferramentas de leitura: tamanho da fonte, modo noturno, marcar
/// versículo, destacar, anotar e compartilhar. O capítulo aberto fica
/// salvo para "continuar de onde parei" na tela Hoje. A tradução é a
/// Bíblia Portuguesa Mundial (domínio público).
class BibleReaderScreen extends StatefulWidget {
  const BibleReaderScreen({
    super.key,
    required this.store,
    required this.book,
    required this.chapter,
    this.startVerse,
    this.endVerse,
  });

  final LocalStore store;
  final BibleBook book;
  final int chapter;
  final int? startVerse;
  final int? endVerse;

  @override
  State<BibleReaderScreen> createState() => _BibleReaderScreenState();
}

class _BibleReaderScreenState extends State<BibleReaderScreen> {
  late double _fontScale;
  late bool _nightMode;
  late Set<String> _bookmarks;
  late Set<String> _highlights;
  late Map<String, String> _notes;

  @override
  void initState() {
    super.initState();
    _fontScale = widget.store.fontScale;
    _nightMode = widget.store.nightMode;
    _bookmarks = widget.store.bibleBookmarks;
    _highlights = widget.store.bibleHighlights;
    _notes = widget.store.bibleNotes;
    widget.store.setLastBible(widget.book.id, widget.chapter);
  }

  BibleChapter? get _chapter {
    for (final c in bibleChapters) {
      if (c.bookId == widget.book.id && c.chapter == widget.chapter) {
        return c;
      }
    }
    return null;
  }

  List<int> get _includedChapters {
    final list = <int>[];
    for (var i = 1; i <= widget.book.chapters; i++) {
      if (bibleTextCoverage.contains('${widget.book.id}:$i')) list.add(i);
    }
    return list;
  }

  String _verseKey(int verse) => '${widget.book.id}:${widget.chapter}:$verse';

  Future<void> _toggleBookmark(String key) async {
    await widget.store.toggleBibleBookmark(key);
    setState(() => _bookmarks = widget.store.bibleBookmarks);
  }

  Future<void> _toggleHighlight(String key) async {
    await widget.store.toggleBibleHighlight(key);
    setState(() => _highlights = widget.store.bibleHighlights);
  }

  Future<void> _editNote(String key, String current) async {
    final controller = TextEditingController(text: current);
    final result = await showDialog<String>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Anotação'),
        content: TextField(
          controller: controller,
          maxLines: 4,
          decoration: const InputDecoration(
            hintText: 'Escreva sua anotação…',
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: const Text('Cancelar'),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(controller.text),
            child: const Text('Salvar'),
          ),
        ],
      ),
    );
    if (result != null) {
      await widget.store.setBibleNote(key, result);
      setState(() => _notes = widget.store.bibleNotes);
    }
  }

  void _verseActions(BibleVerse verse) {
    final key = _verseKey(verse.number);
    showModalBottomSheet<void>(
      context: context,
      backgroundColor: AppTheme.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              ListTile(
                leading: Icon(
                  _bookmarks.contains(key)
                      ? Icons.bookmark
                      : Icons.bookmark_border,
                  color: AppTheme.crimson,
                ),
                title: Text(
                  _bookmarks.contains(key)
                      ? 'Remover marcador'
                      : 'Marcar versículo',
                ),
                onTap: () {
                  Navigator.of(context).pop();
                  _toggleBookmark(key);
                },
              ),
              ListTile(
                leading: Icon(
                  _highlights.contains(key)
                      ? Icons.highlight
                      : Icons.highlight_outlined,
                  color: AppTheme.goldDeep,
                ),
                title: Text(
                  _highlights.contains(key)
                      ? 'Remover destaque'
                      : 'Destacar versículo',
                ),
                onTap: () {
                  Navigator.of(context).pop();
                  _toggleHighlight(key);
                },
              ),
              ListTile(
                leading: const Icon(Icons.note_add, color: AppTheme.crimson),
                title: Text(
                  _notes.containsKey(key) ? 'Editar anotação' : 'Anotar',
                ),
                onTap: () {
                  Navigator.of(context).pop();
                  _editNote(key, _notes[key] ?? '');
                },
              ),
              ListTile(
                leading: const Icon(Icons.share, color: AppTheme.crimson),
                title: const Text('Compartilhar versículo'),
                onTap: () {
                  Navigator.of(context).pop();
                  shareText(
                    context,
                    '“${verse.text}”\n— ${widget.book.name} ${widget.chapter},${verse.label} (Bíblia Portuguesa Mundial)',
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _goToChapter(int chapter) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => BibleReaderScreen(
          store: widget.store,
          book: widget.book,
          chapter: chapter,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final chapter = _chapter;
    final included = _includedChapters;
    final index = included.indexOf(widget.chapter);
    final prev = index > 0 ? included[index - 1] : null;
    final next =
        index >= 0 && index < included.length - 1 ? included[index + 1] : null;
    final bg = _nightMode ? AppTheme.nightBackground : AppTheme.paper;
    final textColor = _nightMode ? AppTheme.nightText : AppTheme.ink;
    final mutedColor = _nightMode ? AppTheme.nightMuted : AppTheme.muted;
    final isGospel = const ['mat', 'mrk', 'luk', 'jhn'].contains(widget.book.id);
    final displayedVerses = chapter?.verses.where((verse) {
      final verseEnd = verse.endNumber ?? verse.number;
      return (widget.startVerse == null || verseEnd >= widget.startVerse!) &&
          (widget.endVerse == null || verse.number <= widget.endVerse!);
    }).toList() ?? const <BibleVerse>[];
    final commentaries = isGospel
        ? gospelCommentariesFor(
            widget.book.id,
            widget.chapter,
            startVerse: widget.startVerse,
            endVerse: widget.endVerse,
          )
        : const <GospelCommentary>[];

    return Scaffold(
      backgroundColor: bg,
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.fromLTRB(
              24,
              FloatingHeader.topPadding,
              24,
              32,
            ),
            children: [
              const Text(
                'LEITURA BÍBLICA',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppTheme.goldDeep,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.8,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${widget.book.name} ${widget.chapter}${widget.startVerse != null ? ', versículos ${widget.startVerse}–${widget.endVerse}' : ''}',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                      color: textColor,
                    ),
              ),
              const SizedBox(height: 8),
              Center(
                child: Container(
                  height: 2,
                  width: 48,
                  decoration: BoxDecoration(
                    color: AppTheme.gold,
                    borderRadius: BorderRadius.circular(1),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Bíblia Portuguesa Mundial · texto armazenado no aplicativo',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 13, color: mutedColor),
              ),
              const SizedBox(height: 16),
              const SizedBox(height: 24),
              if (chapter == null)
                const Text(
                  'Este capítulo ainda não tem texto integral incluído.',
                  textAlign: TextAlign.center,
                  style: TextStyle(height: 1.6),
                )
              else if (displayedVerses.isEmpty)
                const Text(
                  'Não há versículos dentro do intervalo selecionado.',
                  textAlign: TextAlign.center,
                )
              else
                for (final verse in displayedVerses)
                  Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 760),
                      child: _VerseTile(
                        verse: verse,
                        fontScale: _fontScale,
                        nightMode: _nightMode,
                        bookmarked:
                            _bookmarks.contains(_verseKey(verse.number)),
                        highlighted:
                            _highlights.contains(_verseKey(verse.number)),
                        note: _notes[_verseKey(verse.number)],
                        onTap: () => _verseActions(verse),
                      ),
                    ),
                  ),
              if (commentaries.isNotEmpty) ...[
                const SizedBox(height: 18),
                const SectionTitle(title: 'À luz da tradição'),
                for (final commentary in commentaries)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Container(
                      padding: const EdgeInsets.all(18),
                      decoration: BoxDecoration(
                        color: _nightMode
                            ? AppTheme.nightSurface
                            : AppTheme.card,
                        borderRadius: BorderRadius.circular(22),
                        border: Border.all(
                          color: AppTheme.gold.withValues(alpha: 0.34),
                        ),
                        boxShadow: _nightMode
                            ? const []
                            : [
                                BoxShadow(
                                  color: AppTheme.wine.withValues(alpha: 0.05),
                                  blurRadius: 14,
                                  offset: const Offset(0, 5),
                                ),
                              ],
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'VERSÍCULOS ${commentary.reference}',
                            style: const TextStyle(
                              color: AppTheme.goldDeep,
                              fontSize: 10.5,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.2,
                            ),
                          ),
                          const SizedBox(height: 7),
                          Text(
                            commentary.title,
                            style: TextStyle(
                              fontFamily: 'Georgia',
                              fontSize: 19,
                              height: 1.2,
                              fontWeight: FontWeight.w600,
                              color: textColor,
                            ),
                          ),
                          const SizedBox(height: 9),
                          Text(
                            commentary.body,
                            textAlign: TextAlign.justify,
                            style: TextStyle(
                              fontSize: 14.5,
                              height: 1.65,
                              color: textColor,
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'REFERÊNCIAS: ${commentary.sources}',
                            style: TextStyle(
                              color: mutedColor,
                              fontSize: 11.5,
                              height: 1.4,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
              const SizedBox(height: 24),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  OutlinedButton.icon(
                    onPressed: prev == null
                        ? null
                        : () => _goToChapter(prev),
                    icon: const Icon(Icons.chevron_left, size: 18),
                    label: Text(
                      prev == null
                          ? 'Início'
                          : 'Cap. $prev',
                    ),
                  ),
                  OutlinedButton.icon(
                    onPressed:
                        next == null ? null : () => _goToChapter(next),
                    icon: const Icon(Icons.chevron_right, size: 18),
                    label: Text(
                      next == null ? 'Fim' : 'Cap. $next',
                    ),
                  ),
                ],
              ),
            ],
          ),
          FloatingHeader(
            leading: FloatingHeaderButton(
              icon: Icons.arrow_back,
              tooltip: 'Voltar',
              onPressed: () => Navigator.of(context).pop(),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                FloatingHeaderButton(
                  icon: Icons.text_fields,
                  tooltip: 'Ajustar fonte',
                  onPressed: () async {
                    final nextScale = _fontScale >= 1.4 ? 0.9 : _fontScale + 0.1;
                    await widget.store.setFontScale(nextScale);
                    setState(() => _fontScale = nextScale);
                  },
                ),
                const SizedBox(width: 6),
                FloatingHeaderButton(
                  icon: _nightMode ? Icons.light_mode : Icons.dark_mode,
                  tooltip: _nightMode ? 'Modo claro' : 'Modo noturno',
                  onPressed: () async {
                    await widget.store.setNightMode(!_nightMode);
                    setState(() => _nightMode = !_nightMode);
                  },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _VerseTile extends StatelessWidget {
  const _VerseTile({
    required this.verse,
    required this.fontScale,
    required this.nightMode,
    required this.bookmarked,
    required this.highlighted,
    this.note,
    required this.onTap,
  });

  final BibleVerse verse;
  final double fontScale;
  final bool nightMode;
  final bool bookmarked;
  final bool highlighted;
  final String? note;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final textColor = nightMode ? AppTheme.nightText : AppTheme.ink;
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 10),
        decoration: BoxDecoration(
          color: highlighted
              ? AppTheme.gold.withValues(alpha: nightMode ? 0.3 : 0.25)
              : null,
          borderRadius: BorderRadius.circular(11),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            RichText(
              textAlign: TextAlign.justify,
              text: TextSpan(
                style: TextStyle(
                  fontFamily: 'Georgia',
                  fontSize: 17 * fontScale,
                  height: 1.82,
                  color: textColor,
                ),
                children: [
                  TextSpan(
                    text: '${verse.label} ',
                    style: const TextStyle(
                      fontWeight: FontWeight.w700,
                      color: AppTheme.crimson,
                      fontSize: 13,
                    ),
                  ),
                  TextSpan(text: verse.text),
                  if (bookmarked)
                    const WidgetSpan(
                      alignment: PlaceholderAlignment.middle,
                      child: Padding(
                        padding: EdgeInsets.only(left: 4),
                        child: Icon(
                          Icons.bookmark,
                          size: 16,
                          color: AppTheme.crimson,
                        ),
                      ),
                    ),
                ],
              ),
            ),
            if (note != null && note!.isNotEmpty)
              Padding(
                padding: const EdgeInsets.only(top: 4, left: 4),
                child: Text(
                  'Nota: $note',
                  style: TextStyle(
                    fontSize: 13,
                    fontStyle: FontStyle.italic,
                    color: nightMode ? AppTheme.nightMuted : AppTheme.muted,
                    height: 1.5,
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
