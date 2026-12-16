import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

import '../data/bible_canon.dart';
import '../data/prayer_content.dart';
import '../data/prayer_editorial.dart';
import '../data/store.dart';
import '../data/study_topics.dart';
import '../theme/app_theme.dart';
import '../utils/share.dart';
import '../widgets/cathedral_decor.dart';
import '../widgets/floating_header.dart';
import 'bible_reader_screen.dart';
import 'topic_detail_screen.dart';

/// Página de oração em formato editorial e imersivo.
/// O texto permanece legível sobre a pintura, com versões, contexto,
/// referências bíblicas e ligações diretas aos temas de formação.
class PrayerReaderScreen extends StatefulWidget {
  const PrayerReaderScreen({
    super.key,
    required this.store,
    required this.prayerId,
  });

  final LocalStore store;
  final String prayerId;

  @override
  State<PrayerReaderScreen> createState() => _PrayerReaderScreenState();
}

class _PrayerReaderScreenState extends State<PrayerReaderScreen> {
  late bool _favorite;
  bool _showLatin = false;
  bool _journeyPrayerDone = false;

  @override
  void initState() {
    super.initState();
    _favorite = widget.store.favoritePrayers.contains(widget.prayerId);
    _journeyPrayerDone = widget.store.journeyKindCompletedToday('prayer');
  }

  Future<void> _toggleFavorite() async {
    await widget.store.toggleFavoritePrayer(widget.prayerId);
    if (mounted) setState(() => _favorite = !_favorite);
  }

  Future<void> _recordPrayer() async {
    await widget.store.recordJourneyActivity(
      kind: 'prayer',
      sourceId: widget.prayerId,
    );
    if (mounted) setState(() => _journeyPrayerDone = true);
  }

  void _openBibleReference(TopicBibleReference reference) {
    final book = bibleCanon.firstWhere((item) => item.id == reference.bookId);
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => SizedBox(
        height: MediaQuery.of(sheetContext).size.height * 0.94,
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(top: Radius.circular(25)),
          child: Navigator(
            onGenerateRoute: (_) => MaterialPageRoute<void>(
              builder: (_) => BibleReaderScreen(
                store: widget.store,
                book: book,
                chapter: reference.chapter,
                startVerse: reference.startVerse,
                endVerse: reference.endVerse,
                embedded: true,
                onClose: () => Navigator.of(sheetContext).pop(),
                onOpenFullPage: () {
                  Navigator.of(sheetContext).pop();
                  Navigator.of(context).push(MaterialPageRoute(
                    builder: (_) => BibleReaderScreen(
                      store: widget.store,
                      book: book,
                      chapter: reference.chapter,
                      startVerse: reference.startVerse,
                      endVerse: reference.endVerse,
                    ),
                  ));
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  void _openTopic(String topicId) {
    final topic = studyTopics.firstWhere((item) => item.id == topicId);
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => TopicDetailScreen(topic: topic, store: widget.store),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final prayer = classicPrayerById(widget.prayerId);
    final editorial = prayerEditorialFor(prayer.id);
    final text = _showLatin ? (prayer.latin ?? prayer.body) : prayer.body;
    final paragraphs = text.split(RegExp(r'\n\s*\n'));
    final linkedTopics = studyTopics
        .where((topic) => editorial.topicIds.contains(topic.id))
        .toList(growable: false);
    final textColor = const Color(0xFFF5F0E7);
    final gold = const Color(0xFFE0C28A);

    return Scaffold(
      backgroundColor: const Color(0xFF0D0B0D),
      body: Stack(
        children: [
          Positioned.fill(
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset(
                  editorial.fallbackAsset,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) =>
                      const ColoredBox(color: Color(0xFF171317)),
                ),
                if (editorial.artworkUrl != null)
                  Image.network(
                    editorial.artworkUrl!,
                    fit: BoxFit.cover,
                    loadingBuilder: (context, child, progress) =>
                        progress == null ? child : const SizedBox.expand(),
                    errorBuilder: (_, _, _) => const SizedBox.expand(),
                  ),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0xB809080B),
                        Color(0xA609080B),
                        Color(0xD909080B),
                        Color(0xF209080B),
                      ],
                      stops: [0, 0.28, 0.58, 1],
                    ),
                  ),
                ),
              ],
            ),
          ),
          Positioned.fill(
            child: IgnorePointer(
              child: CustomPaint(painter: _PrayerPageOrnament()),
            ),
          ),
          ListView(
            padding: const EdgeInsets.fromLTRB(
              24,
              FloatingHeader.topPadding + 16,
              24,
              42,
            ),
            children: [
              const SizedBox(height: 10),
              Text(
                prayer.category.toUpperCase(),
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: gold,
                  fontSize: 9.5,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 2.1,
                ),
              ),
              const SizedBox(height: 12),
              Text(
                prayer.title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: 'Georgia',
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 31,
                  height: 1.12,
                  shadows: [
                    Shadow(color: Colors.black, blurRadius: 16),
                  ],
                ),
              ),
              const SizedBox(height: 10),
              Center(child: CathedralRule(width: 118)),
              if (editorial.artworkCaption != null) ...[
                const SizedBox(height: 3),
                Text(
                  editorial.artworkCaption!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.58),
                    fontFamily: 'Georgia',
                    fontSize: 10.5,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              ],
              if (prayer.reference != null) ...[
                const SizedBox(height: 11),
                Text(
                  prayer.reference!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: gold.withValues(alpha: 0.96),
                    fontSize: 11.5,
                    letterSpacing: 0.35,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
              const SizedBox(height: 25),
              if (prayer.latin != null)
                Center(
                  child: Container(
                    padding: const EdgeInsets.all(3),
                    decoration: BoxDecoration(
                      color: const Color(0x68201B1B),
                      border: Border.all(color: gold.withValues(alpha: 0.38)),
                      borderRadius: BorderRadius.circular(30),
                    ),
                    child: SegmentedButton<bool>(
                      segments: const [
                        ButtonSegment(value: false, label: Text('Português')),
                        ButtonSegment(value: true, label: Text('Latim')),
                      ],
                      selected: {_showLatin},
                      onSelectionChanged: (selected) =>
                          setState(() => _showLatin = selected.first),
                      showSelectedIcon: false,
                      style: ButtonStyle(
                        visualDensity: VisualDensity.compact,
                        textStyle: WidgetStatePropertyAll(
                          const TextStyle(fontSize: 12, fontWeight: FontWeight.w700),
                        ),
                        backgroundColor: WidgetStateProperty.resolveWith(
                          (states) => states.contains(WidgetState.selected)
                              ? const Color(0xFF7C2434)
                              : Colors.transparent,
                        ),
                        foregroundColor: WidgetStatePropertyAll(Colors.white),
                        side: WidgetStatePropertyAll(
                          const BorderSide(color: Colors.transparent),
                        ),
                      ),
                    ),
                  ),
                ),
              if (prayer.latin != null) ...[
                const SizedBox(height: 12),
                Text(
                  _showLatin ? 'VERSIO LATINA' : 'ORAÇÃO EM PORTUGUÊS',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: gold.withValues(alpha: 0.72),
                    letterSpacing: 1.7,
                    fontWeight: FontWeight.w800,
                    fontSize: 8.5,
                  ),
                ),
              ],
              const SizedBox(height: 15),
              for (final paragraph in paragraphs.where((p) => p.trim().isNotEmpty))
                Padding(
                  padding: const EdgeInsets.fromLTRB(3, 0, 3, 17),
                  child: _LinkedPrayerParagraph(
                    text: paragraph.trim(),
                    topics: linkedTopics,
                    onOpenTopic: _openTopic,
                    style: TextStyle(
                      fontFamily: 'Georgia',
                      fontSize: _showLatin ? 17 : 18,
                      height: 1.92,
                      color: textColor,
                      shadows: const [
                        Shadow(color: Colors.black87, blurRadius: 8),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 8),
              Center(child: CathedralRule(width: 92)),
              const SizedBox(height: 24),
              _EditorialHeading(title: 'A origem desta oração', gold: gold),
              const SizedBox(height: 10),
              Text(
                editorial.origin,
                textAlign: TextAlign.justify,
                style: TextStyle(
                  color: textColor.withValues(alpha: 0.91),
                  fontSize: 13.5,
                  height: 1.72,
                ),
              ),
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.fromLTRB(16, 14, 16, 15),
                decoration: BoxDecoration(
                  color: const Color(0x7A110F11),
                  border: Border(
                    left: BorderSide(color: gold.withValues(alpha: 0.85), width: 2),
                    top: BorderSide(color: gold.withValues(alpha: 0.22)),
                    bottom: BorderSide(color: gold.withValues(alpha: 0.22)),
                  ),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'PARA MEDITAR',
                      style: TextStyle(
                        color: gold,
                        letterSpacing: 1.6,
                        fontSize: 9,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      editorial.reflection,
                      style: TextStyle(
                        color: textColor,
                        fontFamily: 'Georgia',
                        fontSize: 14,
                        height: 1.65,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
              if (editorial.references.isNotEmpty) ...[
                const SizedBox(height: 26),
                _EditorialHeading(title: 'Na Sagrada Escritura', gold: gold),
                const SizedBox(height: 7),
                Text(
                  'Toque em uma passagem para abri-la no leitor bíblico.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: Colors.white.withValues(alpha: 0.65),
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 12),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  runSpacing: 9,
                  children: [
                    for (final reference in editorial.references)
                      ActionChip(
                        avatar: const Icon(Icons.menu_book_rounded, size: 15),
                        label: Text(reference.label),
                        onPressed: () => _openBibleReference(reference),
                        backgroundColor: const Color(0x8A211B1C),
                        side: BorderSide(color: gold.withValues(alpha: 0.42)),
                        labelStyle: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                        avatarBorder: const CircleBorder(),
                      ),
                  ],
                ),
              ],
              if (linkedTopics.isNotEmpty) ...[
                const SizedBox(height: 27),
                _EditorialHeading(title: 'Temas para aprofundar', gold: gold),
                const SizedBox(height: 12),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  runSpacing: 9,
                  children: [
                    for (final topic in linkedTopics)
                      ActionChip(
                        onPressed: () => _openTopic(topic.id),
                        avatar: const Icon(Icons.auto_stories_rounded, size: 15),
                        label: Text(topic.term),
                        backgroundColor: const Color(0x7A241B20),
                        side: BorderSide(color: gold.withValues(alpha: 0.35)),
                        labelStyle: const TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                  ],
                ),
              ],
              const SizedBox(height: 28),
              Center(
                child: OutlinedButton.icon(
                  onPressed: _journeyPrayerDone ? null : _recordPrayer,
                  icon: Icon(
                    _journeyPrayerDone
                        ? Icons.check_circle_rounded
                        : Icons.volunteer_activism_rounded,
                  ),
                  label: Text(
                    _journeyPrayerDone
                        ? 'Trilha de Oração concluída hoje'
                        : 'Marcar como rezada',
                  ),
                  style: OutlinedButton.styleFrom(
                    foregroundColor: gold,
                    side: BorderSide(color: gold.withValues(alpha: 0.65)),
                    padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 13),
                  ),
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'REDE CATÓLICA · ORAÇÃO E VIDA',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: gold.withValues(alpha: 0.65),
                  fontSize: 8,
                  letterSpacing: 2,
                  fontWeight: FontWeight.w800,
                ),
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
                  icon: Icons.share,
                  tooltip: 'Compartilhar oração',
                  onPressed: () => shareText(
                    context,
                    '${prayer.title}\n\n${prayer.body}',
                  ),
                ),
                const SizedBox(width: 6),
                FloatingHeaderButton(
                  icon: _favorite ? Icons.bookmark : Icons.bookmark_border,
                  tooltip: _favorite ? 'Remover dos favoritos' : 'Favoritar',
                  color: _favorite ? AppTheme.goldDeep : AppTheme.crimson,
                  onPressed: _toggleFavorite,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _EditorialHeading extends StatelessWidget {
  const _EditorialHeading({required this.title, required this.gold});
  final String title;
  final Color gold;

  @override
  Widget build(BuildContext context) => Column(
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Georgia',
              fontWeight: FontWeight.w600,
              fontSize: 20,
              color: Colors.white,
            ),
          ),
          const SizedBox(height: 7),
          Center(child: CathedralRule(width: 64)),
        ],
      );
}

/// Faz termos catequéticos aparecerem como ligações discretas dentro do texto.
class _LinkedPrayerParagraph extends StatefulWidget {
  const _LinkedPrayerParagraph({
    required this.text,
    required this.topics,
    required this.onOpenTopic,
    required this.style,
  });

  final String text;
  final List<StudyTopic> topics;
  final ValueChanged<String> onOpenTopic;
  final TextStyle style;

  @override
  State<_LinkedPrayerParagraph> createState() => _LinkedPrayerParagraphState();
}

class _LinkedPrayerParagraphState extends State<_LinkedPrayerParagraph> {
  final List<TapGestureRecognizer> _recognizers = [];

  @override
  void dispose() {
    for (final recognizer in _recognizers) {
      recognizer.dispose();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    for (final recognizer in _recognizers) {
      recognizer.dispose();
    }
    _recognizers.clear();

    final terms = <({String term, String topicId})>[];
    for (final topic in widget.topics) {
      terms.add((term: topic.term, topicId: topic.id));
      for (final keyword in topic.keywords) {
        if (keyword.toLowerCase() != topic.term.toLowerCase()) {
          terms.add((term: keyword, topicId: topic.id));
        }
      }
    }
    terms.sort((a, b) => b.term.length.compareTo(a.term.length));
    final alternatives = terms.map((item) => RegExp.escape(item.term)).toSet();
    if (alternatives.isEmpty) {
      return Text(widget.text, style: widget.style, textAlign: TextAlign.center);
    }
    final pattern = RegExp(
      '\\b(${alternatives.join('|')})\\b',
      caseSensitive: false,
      unicode: true,
    );
    final spans = <TextSpan>[];
    var cursor = 0;
    for (final match in pattern.allMatches(widget.text)) {
      if (match.start > cursor) {
        spans.add(TextSpan(text: widget.text.substring(cursor, match.start)));
      }
      final matched = match.group(0)!;
      final normalized = matched.toLowerCase();
      final target = terms.firstWhere(
        (item) => item.term.toLowerCase() == normalized,
        orElse: () => terms.firstWhere((item) =>
            item.term.toLowerCase().contains(normalized) ||
            normalized.contains(item.term.toLowerCase())),
      );
      final recognizer = TapGestureRecognizer()
        ..onTap = () => widget.onOpenTopic(target.topicId);
      _recognizers.add(recognizer);
      spans.add(TextSpan(
        text: matched,
        recognizer: recognizer,
        style: TextStyle(
          color: const Color(0xFFF1D49A),
          decoration: TextDecoration.underline,
          decorationColor: const Color(0x88F1D49A),
          fontWeight: FontWeight.w700,
        ),
      ));
      cursor = match.end;
    }
    if (cursor < widget.text.length) {
      spans.add(TextSpan(text: widget.text.substring(cursor)));
    }
    return Text.rich(
      TextSpan(style: widget.style, children: spans),
      textAlign: TextAlign.center,
    );
  }
}

class _PrayerPageOrnament extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0x55D9B77B)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.85;
    void corner(Offset origin, double sx, double sy) {
      canvas.save();
      canvas.translate(origin.dx, origin.dy);
      canvas.scale(sx, sy);
      final path = Path()
        ..moveTo(0, 58)
        ..cubicTo(1, 25, 14, 5, 48, 0)
        ..cubicTo(70, -2, 82, 13, 68, 29)
        ..cubicTo(58, 40, 43, 33, 49, 22)
        ..moveTo(4, 40)
        ..cubicTo(22, 39, 30, 52, 28, 70)
        ..moveTo(26, 8)
        ..cubicTo(30, 20, 24, 29, 12, 31)
        ..moveTo(12, 57)
        ..cubicTo(24, 52, 35, 58, 40, 72);
      canvas.drawPath(path, paint);
      canvas.restore();
    }

    corner(const Offset(13, 112), 0.8, 0.8);
    corner(Offset(size.width - 13, 112), -0.8, 0.8);
    corner(Offset(13, size.height - 18), 0.8, -0.8);
    corner(Offset(size.width - 13, size.height - 18), -0.8, -0.8);

    final rulePaint = Paint()
      ..color = const Color(0x28D9B77B)
      ..strokeWidth = 0.7;
    canvas.drawLine(const Offset(15, 190), Offset(size.width - 15, 190), rulePaint);
  }

  @override
  bool shouldRepaint(covariant _PrayerPageOrnament oldDelegate) => false;
}
