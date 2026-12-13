import 'package:flutter/material.dart';

import '../data/bible_canon.dart';
import '../data/bible_text.dart';
import '../data/gospel_commentary.dart';
import '../data/store.dart';
import '../data/study_topics.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../utils/share.dart';
import '../widgets/floating_header.dart';
import '../widgets/cathedral_decor.dart';
import 'topic_detail_screen.dart';
import 'bible_book_overview_screen.dart';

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
  final Set<int> _selectedVerses = <int>{};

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

  void _openStudyTopic(StudyTopic topic) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => TopicDetailScreen(
          topic: topic,
          store: widget.store,
        ),
      ),
    );
  }

  void _toggleVerseSelection(int verseNumber) {
    setState(() {
      if (!_selectedVerses.add(verseNumber)) {
        _selectedVerses.remove(verseNumber);
      }
    });
  }

  void _showSelectedCommentaries() {
    if (_selectedVerses.isEmpty) return;
    final selected = _selectedVerses.toList()..sort();
    final notes = biblicalCommentariesFor(
      widget.book.id,
      widget.chapter,
      startVerse: selected.first,
      endVerse: selected.last,
    );
    final passage = _chapter?.verses
            .where((verse) => _selectedVerses.contains(verse.number))
            .map((verse) => '${verse.label} ${verse.text}')
            .join(' ') ??
        '';

    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.card,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(24)),
      ),
      builder: (context) => SafeArea(
        child: SizedBox(
          height: MediaQuery.of(context).size.height * 0.78,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(20, 18, 20, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 38,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppTheme.border,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                const SizedBox(height: 14),
                Text(
                  'Comentário do trecho selecionado',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 4),
                Text(
                  '${widget.book.name} ${widget.chapter},${selected.first}–${selected.last}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppTheme.crimson,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                Expanded(
                  child: ListView(
                    children: [
                      if (passage.isNotEmpty)
                        Container(
                          padding: const EdgeInsets.all(15),
                          decoration: BoxDecoration(
                            color: AppTheme.cream,
                            borderRadius: BorderRadius.circular(16),
                          ),
                          child: Text(
                            passage,
                            textAlign: TextAlign.justify,
                            style: const TextStyle(
                              fontFamily: 'Georgia',
                              fontSize: 15,
                              height: 1.55,
                              color: AppTheme.ink,
                            ),
                          ),
                        ),
                      const SizedBox(height: 14),
                      if (notes.isEmpty)
                        const Padding(
                          padding: EdgeInsets.all(18),
                          child: Text(
                            'Ainda não há comentário cadastrado que corresponda a estes versículos. A seleção ficou disponível, mas não será exibida uma explicação inventada.',
                            textAlign: TextAlign.center,
                            style: TextStyle(height: 1.55),
                          ),
                        )
                      else
                        for (final note in notes)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Container(
                              padding: const EdgeInsets.all(16),
                              decoration: BoxDecoration(
                                color: AppTheme.paper,
                                borderRadius: BorderRadius.circular(18),
                                border: Border.all(
                                  color: AppTheme.gold.withValues(alpha: 0.38),
                                ),
                              ),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    note.author == null
                                        ? 'COMENTÁRIO BÍBLICO'
                                        : 'TRADIÇÃO PATRÍSTICA · ${note.author!.toUpperCase()}',
                                    style: const TextStyle(
                                      color: AppTheme.goldDeep,
                                      fontSize: 10,
                                      fontWeight: FontWeight.w800,
                                      letterSpacing: 1,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    note.title,
                                    style: Theme.of(context).textTheme.titleMedium,
                                  ),
                                  const SizedBox(height: 8),
                                  Text(
                                    note.body,
                                    textAlign: TextAlign.justify,
                                    style: const TextStyle(height: 1.6),
                                  ),
                                  const SizedBox(height: 9),
                                  Text(
                                    note.sourceReference == null
                                        ? 'Referências: ${note.sources}'
                                        : note.sourceReference!,
                                    style: const TextStyle(
                                      color: AppTheme.muted,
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
                  ),
                ),
                const SizedBox(height: 8),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.of(context).pop();
                      setState(() => _selectedVerses.clear());
                    },
                    child: const Text('Fechar e limpar seleção'),
                  ),
                ),
              ],
            ),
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
    final chapterCommentaries = biblicalCommentariesFor(
      widget.book.id,
      widget.chapter,
    );
    final displayedVerses = chapter?.verses.where((verse) {
          if (widget.startVerse != null &&
              verse.number < widget.startVerse!) {
            return false;
          }
          if (widget.endVerse != null &&
              verse.number > widget.endVerse!) {
            return false;
          }
          return true;
        }).toList() ??
        <BibleVerse>[];
    final included = _includedChapters;
    final index = included.indexOf(widget.chapter);
    final prev = index > 0 ? included[index - 1] : null;
    final next =
        index >= 0 && index < included.length - 1 ? included[index + 1] : null;
    final bg = _nightMode ? AppTheme.nightBackground : AppTheme.paper;
    final textColor = _nightMode ? AppTheme.nightText : AppTheme.ink;
    final mutedColor = _nightMode ? AppTheme.nightMuted : AppTheme.muted;
    return Scaffold(
      backgroundColor: bg,
      body: Stack(
        children: [
          if (!_nightMode) const CathedralBackdrop(),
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
                '${widget.book.name} ${widget.chapter}${widget.startVerse != null ? ', a partir do versículo ${widget.startVerse}' : ''}',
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
              const SizedBox(height: 8),
              TextButton.icon(
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute(
                    builder: (_) => BibleBookOverviewScreen(
                      book: widget.book,
                      store: widget.store,
                    ),
                  ),
                ),
                icon: const Icon(Icons.auto_stories_outlined, size: 16),
                label: const Text('Conhecer este livro'),
              ),
              const SizedBox(height: 8),
              Text(
                'Toque nos versículos para selecionar um trecho. Mantenha pressionado para marcar, anotar ou compartilhar.',
                textAlign: TextAlign.center,
                style: TextStyle(fontSize: 12, height: 1.4, color: mutedColor),
              ),
              const SizedBox(height: 7),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.chat_bubble_outline_rounded,
                    size: 12, color: _nightMode ? AppTheme.goldSoft : AppTheme.goldDeep),
                  const SizedBox(width: 5),
                  Text('Comentário disponível',
                    style: TextStyle(fontSize: 10, color: mutedColor)),
                ],
              ),
              const SizedBox(height: 18),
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
                for (final verse in displayedVerses) ...[
                  if (verse.sectionTitle != null)
                    Padding(
                      padding: const EdgeInsets.only(top: 16, bottom: 8),
                      child: Text(
                        verse.sectionTitle!,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: mutedColor,
                          fontFamily: 'Georgia',
                          fontSize: 15,
                          fontWeight: FontWeight.w700,
                          height: 1.35,
                        ),
                      ),
                    ),
                  Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 760),
                      child: _VerseTile(
                        verse: verse,
                        hasCommentary: chapterCommentaries.any((note) =>
                            note.startVerse <= (verse.endNumber ?? verse.number) &&
                            note.endVerse >= verse.number),
                        fontScale: _fontScale,
                        nightMode: _nightMode,
                        bookmarked:
                            _bookmarks.contains(_verseKey(verse.number)),
                        highlighted:
                            _highlights.contains(_verseKey(verse.number)),
                        selected: _selectedVerses.contains(verse.number),
                        note: _notes[_verseKey(verse.number)],
                        onTap: () => _toggleVerseSelection(verse.number),
                        onLongPress: () => _verseActions(verse),
                        onKeywordTap: _openStudyTopic,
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
      bottomNavigationBar: _selectedVerses.isEmpty
          ? null
          : SafeArea(
              top: false,
              child: Container(
                padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
                decoration: BoxDecoration(
                  color: AppTheme.card,
                  border: Border(top: BorderSide(color: AppTheme.border)),
                ),
                child: Row(
                  children: [
                    Text(
                      '${_selectedVerses.length} selecionado(s)',
                      style: const TextStyle(
                        color: AppTheme.crimson,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(width: 8),
                    TextButton(
                      onPressed: () => setState(_selectedVerses.clear),
                      child: const Text('Limpar'),
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: _showSelectedCommentaries,
                        icon: const Icon(Icons.auto_stories_rounded, size: 18),
                        label: const Text('Ver comentários'),
                      ),
                    ),
                  ],
                ),
              ),
            ),
    );
  }
}

List<InlineSpan> _keywordSpans(
  String text,
  ValueChanged<StudyTopic> onKeywordTap,
  double fontScale,
) {
  final topicByKeyword = <String, StudyTopic>{};
  for (final topic in studyTopics) {
    for (final keyword in topic.keywords) {
      topicByKeyword[keyword.toLowerCase()] = topic;
    }
  }
  final keywords = topicByKeyword.keys.toList()
    ..sort((a, b) => b.length.compareTo(a.length));
  if (keywords.isEmpty) return [TextSpan(text: text)];
  final pattern = RegExp(
    '(^|[^A-Za-zÀ-ÿ])(${keywords.map(RegExp.escape).join('|')})(?=\$|[^A-Za-zÀ-ÿ])',
    caseSensitive: false,
  );  final matches = pattern.allMatches(text);
  if (matches.isEmpty) return [TextSpan(text: text)];
  final spans = <InlineSpan>[];
  var cursor = 0;
  for (final match in matches) {
    final prefix = match.group(1) ?? '';
    final word = match.group(2) ?? '';
    final wordStart = match.start + prefix.length;
    if (wordStart > cursor) {
      spans.add(TextSpan(text: text.substring(cursor, wordStart)));
    }
    final topic = topicByKeyword[word.toLowerCase()];
    if (topic == null) {
      spans.add(TextSpan(text: word));
    } else {
      spans.add(
        WidgetSpan(
          alignment: PlaceholderAlignment.baseline,
          baseline: TextBaseline.alphabetic,
          child: GestureDetector(
            onTap: () => onKeywordTap(topic),
            child: Text(
              word,
              style: TextStyle(
                fontFamily: 'Georgia',
                fontSize: 17 * fontScale,
                height: 1.82,
                color: AppTheme.crimson,
                decoration: TextDecoration.underline,
                decorationColor: AppTheme.goldDeep,
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      );
    }
    cursor = wordStart + word.length;
  }
  if (cursor < text.length) spans.add(TextSpan(text: text.substring(cursor)));
  return spans;
}

class _VerseTile extends StatelessWidget {
  const _VerseTile({
    required this.verse,
    required this.hasCommentary,
    required this.fontScale,
    required this.nightMode,
    required this.bookmarked,
    required this.highlighted,
    required this.selected,
    this.note,
    required this.onTap,
    required this.onLongPress,
    required this.onKeywordTap,
  });

  final BibleVerse verse;
  final bool hasCommentary;
  final double fontScale;
  final bool nightMode;
  final bool bookmarked;
  final bool highlighted;
  final bool selected;
  final String? note;
  final VoidCallback onTap;
  final VoidCallback onLongPress;
  final ValueChanged<StudyTopic> onKeywordTap;

  @override
  Widget build(BuildContext context) {
    final textColor = nightMode ? AppTheme.nightText : AppTheme.ink;
    return GestureDetector(
      onTap: onTap,
      onLongPress: onLongPress,
      child: Container(
        margin: const EdgeInsets.only(bottom: 6),
        padding: const EdgeInsets.symmetric(vertical: 9, horizontal: 10),
        decoration: BoxDecoration(
          color: selected
              ? AppTheme.gold.withValues(alpha: nightMode ? 0.38 : 0.34)
              : highlighted
                  ? AppTheme.gold.withValues(alpha: nightMode ? 0.3 : 0.25)
                  : null,
          borderRadius: BorderRadius.circular(11),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: RichText(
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
                  ..._keywordSpans(verse.text, onKeywordTap, fontScale),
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
                ),
                if (hasCommentary)
                  Padding(
                    padding: const EdgeInsets.only(left: 7, top: 4),
                    child: Tooltip(
                      message: 'Este versículo possui comentário bíblico',
                      child: Container(
                        key: ValueKey('commentary-marker-${verse.number}'),
                        width: 22,
                        height: 22,
                        decoration: BoxDecoration(
                          color: (nightMode ? AppTheme.goldSoft : AppTheme.gold)
                              .withValues(alpha: nightMode ? 0.16 : 0.13),
                          borderRadius: BorderRadius.circular(7),
                          border: Border.all(
                            color: (nightMode ? AppTheme.goldSoft : AppTheme.goldDeep)
                                .withValues(alpha: 0.42),
                            width: 0.7,
                          ),
                        ),
                        child: Icon(
                          Icons.chat_bubble_outline_rounded,
                          size: 12,
                          color: nightMode ? AppTheme.goldSoft : AppTheme.goldDeep,
                        ),
                      ),
                    ),
                  ),
              ],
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
