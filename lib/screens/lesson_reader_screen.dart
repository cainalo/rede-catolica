import 'package:flutter/material.dart';

import '../data/store.dart';
import '../data/study_topics.dart';
import '../data/study_deep_content.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/cathedral_decor.dart';
import '../widgets/floating_header.dart';
import 'topic_detail_screen.dart';
import '../widgets/immersive_reading.dart';

/// Leitura de uma lição do estudo completo.
///
/// Texto em parágrafos justificados, título centralizado em serifada,
/// cartões de citação com referência e perguntas para reflexão.
/// Ações: marcar como concluída, favoritar e avançar para a próxima
/// lição. O cabeçalho é flutuante e translúcido, com voltar e favoritar.
class LessonReaderScreen extends StatefulWidget {
  const LessonReaderScreen({
    super.key,
    required this.store,
    required this.track,
    required this.lesson,
    required this.onProgressChanged,
  });

  final LocalStore store;
  final StudyTrack track;
  final Lesson lesson;
  final VoidCallback onProgressChanged;

  @override
  State<LessonReaderScreen> createState() => _LessonReaderScreenState();
}

class _LessonReaderScreenState extends State<LessonReaderScreen> {
  late bool _done;
  late bool _favorite;

  @override
  void initState() {
    super.initState();
    _done = widget.store.doneLessons.contains(widget.lesson.id);
    _favorite =
        widget.store.favoriteLessons.contains(widget.lesson.id);
    widget.store.setLastLesson(widget.lesson.id);
  }

  Lesson? get _nextLesson {
    final lessons = widget.track.lessons;
    final i = lessons.indexWhere((l) => l.id == widget.lesson.id);
    if (i < 0 || i + 1 >= lessons.length) return null;
    return lessons[i + 1];
  }

  Future<void> _toggleDone() async {
    await widget.store.toggleLesson(widget.lesson.id);
    if (!_done) {
      await widget.store.recordJourneyActivity(kind: 'study', sourceId: widget.lesson.id);
    }
    setState(() => _done = !_done);
    widget.onProgressChanged();
  }

  Future<void> _toggleFavorite() async {
    await widget.store.toggleFavoriteLesson(widget.lesson.id);
    setState(() => _favorite = !_favorite);
  }

  void _showDepthPopup(StudyDepthPopup popup) {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: AppTheme.card,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      builder: (context) => SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(24, 26, 24, 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Center(child: CathedralRule(width: 72)),
              SizedBox(height: 20),
              Text(
                'EXPLICAÇÃO COMPLEMENTAR',
                style: TextStyle(
                  color: AppTheme.goldDeep,
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.4,
                ),
              ),
              SizedBox(height: 8),
              Text(
                popup.title,
                style: TextStyle(
                  fontFamily: 'Georgia',
                  fontWeight: FontWeight.w700,
                  fontSize: 24,
                  color: AppTheme.ink,
                  height: 1.2,
                ),
              ),
              SizedBox(height: 15),
              Text(
                popup.body,
                textAlign: TextAlign.justify,
                style: TextStyle(fontSize: 15, height: 1.75, color: AppTheme.ink),
              ),
              SizedBox(height: 18),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(13),
                decoration: BoxDecoration(
                  color: AppTheme.cream,
                  borderRadius: BorderRadius.circular(14),
                  border: Border.all(color: AppTheme.border),
                ),
                child: Text(
                  popup.reference,
                  style: TextStyle(
                    fontSize: 12,
                    height: 1.5,
                    color: AppTheme.muted,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openRelatedTopic(String topicId) {
    final topic = studyTopics.firstWhere((item) => item.id == topicId);
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => TopicDetailScreen(topic: topic, store: widget.store),
    ));
  }

  void _showLessonSlides() {
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: const Color(0xFF111014),
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
      ),
      builder: (_) => _LessonSlidePresentation(
        lesson: widget.lesson,
        trackTitle: widget.track.title,
        cover: widget.lesson.cover ?? widget.track.cover ?? 'assets/images/capa-palavra.webp',
        secondaryCover: widget.track.cover ?? widget.lesson.cover ?? 'assets/images/capa-igreja.webp',
      ),
    );
  }

  void _openLesson(Lesson lesson) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => LessonReaderScreen(
          store: widget.store,
          track: widget.track,
          lesson: lesson,
          onProgressChanged: widget.onProgressChanged,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lesson = widget.lesson;
    final next = _nextLesson;
    final deepDive = studyDepthForLesson(lesson.id);
    final searchable = '${lesson.title} ${lesson.body.join(' ')}'.toLowerCase();
    final relatedTopics = studyTopics.where((topic) {
      final termMatch = topic.term.length > 3 &&
          searchable.contains(topic.term.toLowerCase());
      final keywordMatch = topic.keywords.any((keyword) =>
          keyword.length > 4 && searchable.contains(keyword.toLowerCase()));
      return termMatch || keywordMatch;
    }).take(6).toList(growable: false);
    final cover = lesson.cover ?? widget.track.cover ?? 'assets/images/capa-palavra.webp';
    return Scaffold(
      body: Stack(
        children: [
          const CathedralBackdrop(),
          ListView(
            padding: const EdgeInsets.only(bottom: 32),
            children: [
              SizedBox(
                height: 356,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      cover,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) =>
                          const ColoredBox(color: AppTheme.darkCard),
                    ),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0x5209070C),
                            Color(0x1709070C),
                            Color(0xE909080B),
                          ],
                          stops: [0, 0.35, 1],
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: IgnorePointer(
                        child: CustomPaint(painter: _LessonHeroOrnament()),
                      ),
                    ),
                    Positioned(
                      left: 23,
                      right: 23,
                      bottom: 25,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.track.title.toUpperCase(),
                            style: const TextStyle(
                              color: Color(0xFFF0D49A),
                              fontSize: 9,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1.6,
                              shadows: [Shadow(color: Colors.black, blurRadius: 9)],
                            ),
                          ),
                          const SizedBox(height: 9),
                          Text(
                            lesson.title,
                            style: const TextStyle(
                              fontFamily: 'Georgia',
                              fontSize: 29,
                              height: 1.12,
                              fontWeight: FontWeight.w600,
                              color: Colors.white,
                              shadows: [Shadow(color: Colors.black, blurRadius: 15)],
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              const Icon(Icons.menu_book_rounded,
                                  size: 14, color: Color(0xFFE8C98D)),
                              const SizedBox(width: 6),
                              Text(
                                '${lesson.minutes} MIN DE ESTUDO',
                                style: const TextStyle(
                                  color: Color(0xFFF1E7D7),
                                  fontSize: 9,
                                  fontWeight: FontWeight.w800,
                                  letterSpacing: 1.1,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 17, 20, 7),
                child: Row(
                  children: [
                    const Icon(Icons.slideshow_rounded,
                        color: AppTheme.goldDeep, size: 19),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Uma forma visual de acompanhar esta aula',
                        style: TextStyle(
                          color: AppTheme.muted,
                          fontSize: 11.5,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: _showLessonSlides,
                      child: const Text('Ver em slides'),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 13),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 22),
                child: Row(
                  children: [
                    Container(
                      width: 4,
                      height: 36,
                      decoration: BoxDecoration(
                        color: AppTheme.accent,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                    const SizedBox(width: 11),
                    Expanded(
                      child: Text(
                        'LEITURA DA AULA',
                        style: TextStyle(
                          color: AppTheme.goldDeep,
                          fontSize: 9.5,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.5,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 13),
              for (var i = 0; i < lesson.body.length; i++)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: Center(
                    child: ConstrainedBox(
                      constraints: const BoxConstraints(maxWidth: 720),
                      child: Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: JustifiedLastLineText(
                        lesson.body[i],
                        style: TextStyle(
                          fontFamily: 'Georgia',
                          fontSize: 16.5,
                          height: 1.82,
                          color: AppTheme.lightModeEnabled ? AppTheme.ink : Colors.white.withValues(alpha: 0.95),
                        ),
                      ),
                      ),
                    ),
                  ),
                ),
              if (deepDive != null) ...[
                SizedBox(height: 14),
                Center(
                  child: Text(
                    'CAPÍTULOS DA AULA',
                    style: TextStyle(
                      color: AppTheme.goldDeep,
                      fontSize: 10,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.4,
                    ),
                  ),
                ),
                SizedBox(height: 12),
                for (var chapterIndex = 0;
                    chapterIndex < deepDive.chapters.length;
                    chapterIndex++)
                  Container(
                    margin: const EdgeInsets.only(bottom: 16),
                    decoration: BoxDecoration(
                      color: AppTheme.card.withValues(alpha: 0.94),
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: AppTheme.gold.withValues(alpha: 0.45)),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.wine.withValues(alpha: 0.07),
                          blurRadius: 16,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(17, 17, 17, 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Container(
                                width: 30,
                                height: 30,
                                alignment: Alignment.center,
                                decoration: BoxDecoration(
                                  color: AppTheme.wine,
                                  borderRadius: BorderRadius.circular(10),
                                  border: Border.all(color: AppTheme.gold.withValues(alpha: 0.6)),
                                ),
                                child: Text(
                                  '${chapterIndex + 1}',
                                  style: TextStyle(
                                    color: AppTheme.goldSoft,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                              SizedBox(width: 11),
                              Expanded(
                                child: Text(
                                  deepDive.chapters[chapterIndex].title,
                                  style: TextStyle(
                                    fontFamily: 'Georgia',
                                    fontSize: 19,
                                    height: 1.25,
                                    color: AppTheme.ink,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          SizedBox(height: 15),
                          for (final paragraph in deepDive.chapters[chapterIndex].paragraphs)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 13),
                              child: Text(
                                paragraph,
                                textAlign: TextAlign.justify,
                                style: TextStyle(
                                  fontFamily: 'Georgia',
                                  fontSize: 15,
                                  height: 1.75,
                                  color: AppTheme.ink,
                                ),
                              ),
                            ),
                          for (final subLesson in deepDive.chapters[chapterIndex].subLessons)
                            Container(
                              margin: const EdgeInsets.only(bottom: 8),
                              decoration: BoxDecoration(
                                color: AppTheme.cream.withValues(alpha: 0.76),
                                borderRadius: BorderRadius.circular(16),
                                border: Border.all(color: AppTheme.border),
                              ),
                              child: Material(
                                type: MaterialType.transparency,
                                child: Theme(
                                  data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                                  child: ExpansionTile(
                                  tilePadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
                                  childrenPadding: const EdgeInsets.fromLTRB(14, 0, 14, 15),
                                  leading: Icon(Icons.menu_book_rounded, color: AppTheme.crimson, size: 20),
                                  title: Text(
                                    subLesson.title,
                                    style: TextStyle(
                                      fontFamily: 'Georgia',
                                      fontSize: 15,
                                      fontWeight: FontWeight.w700,
                                      color: AppTheme.ink,
                                    ),
                                  ),
                                  children: [
                                    for (final paragraph in subLesson.paragraphs)
                                      Padding(
                                        padding: const EdgeInsets.only(bottom: 11),
                                        child: Text(
                                          paragraph,
                                          textAlign: TextAlign.justify,
                                          style: TextStyle(
                                            fontSize: 14,
                                            height: 1.7,
                                            color: AppTheme.ink,
                                          ),
                                        ),
                                      ),
                                    for (final popup in subLesson.popups)
                                      Align(
                                        alignment: Alignment.centerLeft,
                                        child: Padding(
                                          padding: const EdgeInsets.only(top: 2),
                                          child: OutlinedButton.icon(
                                            onPressed: () => _showDepthPopup(popup),
                                            icon: Icon(Icons.auto_stories_rounded, size: 16),
                                            label: Text(popup.title),
                                            style: OutlinedButton.styleFrom(
                                              foregroundColor: AppTheme.crimson,
                                              side: BorderSide(color: AppTheme.gold.withValues(alpha: 0.7)),
                                            ),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
              ],
              if (lesson.quotes.isNotEmpty) ...[
                SizedBox(height: 8),
                Text(
                  'Palavra para guardar',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                SizedBox(height: 10),
                for (final quote in lesson.quotes)
                  Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: AppTheme.wine,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: AppTheme.gold.withValues(alpha: 0.38),
                        width: 0.9,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.wine.withValues(alpha: 0.12),
                          blurRadius: 16,
                          offset: Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Text(
                          quote.text,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontFamily: 'Georgia',
                            fontSize: 18,
                            fontStyle: FontStyle.italic,
                            color: AppTheme.lightModeEnabled ? AppTheme.ink : Colors.white,
                            height: 1.5,
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          quote.reference,
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.6,
                            color: AppTheme.goldSoft,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
              if (lesson.questions.isNotEmpty) ...[
                SizedBox(height: 8),
                Text(
                  'Para refletir',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                SizedBox(height: 10),
                for (final question in lesson.questions)
                  Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        question,
                        textAlign: TextAlign.center,
                        style: TextStyle(height: 1.5),
                      ),
                    ),
                  ),
              ],
              if (relatedTopics.isNotEmpty) ...[
                const SizedBox(height: 18),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 22),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'CONTINUE EXPLORANDO',
                        style: TextStyle(
                          color: AppTheme.goldDeep,
                          fontSize: 9.5,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.45,
                        ),
                      ),
                      const SizedBox(height: 11),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: [
                          for (final topic in relatedTopics)
                            ActionChip(
                              avatar: const Icon(Icons.auto_stories_rounded, size: 15),
                              label: Text(topic.term),
                              onPressed: () => _openRelatedTopic(topic.id),
                            ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
              SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  key: ValueKey('lesson-completion-button'),
                  onPressed: _toggleDone,
                  icon: Icon(
                    _done ? Icons.check_circle : Icons.check_circle_outline,
                  ),
                  label: Text(
                    _done
                        ? 'Concluída — tocar para desfazer'
                        : 'Marcar como concluída',
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
              if (next != null) ...[
                SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => _openLesson(next),
                    icon: Icon(Icons.arrow_forward),
                    label: Text('Próxima lição: ${next.title}'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
              ],
            ],
          ),
          FloatingHeader(
            leading: FloatingHeaderButton(
              icon: Icons.arrow_back,
              tooltip: 'Voltar',
              onPressed: () => Navigator.of(context).pop(),
            ),
            trailing: FloatingHeaderButton(
              icon: _favorite ? Icons.bookmark : Icons.bookmark_border,
              tooltip: _favorite ? 'Remover dos favoritos' : 'Favoritar',
              color: _favorite ? AppTheme.goldDeep : AppTheme.crimson,
              onPressed: _toggleFavorite,
            ),
          ),
        ],
      ),
    );
  }
}

class _LessonHeroOrnament extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0x66E0C28A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.9;
    for (var i = 0; i < 4; i++) {
      canvas.save();
      canvas.translate(i.isOdd ? size.width - 13 : 13, i >= 2 ? size.height - 13 : 13);
      canvas.scale(i.isOdd ? -1 : 1, i >= 2 ? -1 : 1);
      final path = Path()
        ..moveTo(0, 42)
        ..cubicTo(0, 18, 11, 2, 37, 0)
        ..cubicTo(54, -1, 61, 13, 48, 24)
        ..cubicTo(41, 31, 30, 25, 34, 17);
      canvas.drawPath(path, paint);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _LessonHeroOrnament oldDelegate) => false;
}

class _LessonSlidePresentation extends StatefulWidget {
  const _LessonSlidePresentation({
    required this.lesson,
    required this.trackTitle,
    required this.cover,
    required this.secondaryCover,
  });

  final Lesson lesson;
  final String trackTitle;
  final String cover;
  final String secondaryCover;

  @override
  State<_LessonSlidePresentation> createState() => _LessonSlidePresentationState();
}

class _LessonSlidePresentationState extends State<_LessonSlidePresentation> {
  late final PageController _controller;
  int _page = 0;

  int get _slideCount =>
      1 +
      widget.lesson.body.length +
      widget.lesson.quotes.length +
      widget.lesson.questions.length;

  @override
  void initState() {
    super.initState();
    _controller = PageController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _move(int delta) {
    final next = (_page + delta).clamp(0, _slideCount - 1).toInt();
    _controller.animateToPage(
      next,
      duration: const Duration(milliseconds: 360),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SizedBox(
        height: MediaQuery.sizeOf(context).height * 0.88,
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 13, 20, 8),
              child: Row(
                children: [
                  const Icon(Icons.auto_stories_rounded,
                      color: Color(0xFFE6C88D), size: 19),
                  const SizedBox(width: 9),
                  Expanded(
                    child: Text(
                      widget.trackTitle.toUpperCase(),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Color(0xFFE6C88D),
                        fontSize: 9,
                        letterSpacing: 1.4,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  ),
                  IconButton(
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded, color: Colors.white70),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView.builder(
                controller: _controller,
                itemCount: _slideCount,
                onPageChanged: (value) => setState(() => _page = value),
                itemBuilder: (context, index) {
                  if (index == 0) {
                    return _LessonSlideCover(
                      cover: widget.cover,
                      title: widget.lesson.title,
                      minutes: widget.lesson.minutes,
                    );
                  }
                  if (index <= widget.lesson.body.length) {
                    final cover = index.isEven
                        ? widget.secondaryCover
                        : widget.cover;
                    return _LessonSlideBody(
                      cover: cover,
                      index: index,
                      total: widget.lesson.body.length,
                      text: widget.lesson.body[index - 1],
                    );
                  }
                  final quoteIndex = index - widget.lesson.body.length - 1;
                  if (quoteIndex < widget.lesson.quotes.length) {
                    final quote = widget.lesson.quotes[quoteIndex];
                    return _LessonSlideQuote(
                      cover: widget.secondaryCover,
                      quote: quote.text,
                      reference: quote.reference,
                    );
                  }
                  final questionIndex = quoteIndex - widget.lesson.quotes.length;
                  return _LessonSlideQuestion(
                    cover: questionIndex.isEven
                        ? widget.cover
                        : widget.secondaryCover,
                    number: questionIndex + 1,
                    total: widget.lesson.questions.length,
                    question: widget.lesson.questions[questionIndex],
                  );
                },
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 9, 20, 17),
              child: Row(
                children: [
                  Text(
                    '${_page + 1} / $_slideCount',
                    style: const TextStyle(color: Colors.white70, fontSize: 11),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: (_page + 1) / _slideCount,
                        minHeight: 4,
                        backgroundColor: Colors.white12,
                        color: const Color(0xFFE6C88D),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  IconButton(
                    onPressed: _page > 0 ? () => _move(-1) : null,
                    icon: const Icon(Icons.arrow_back_ios_new_rounded),
                    color: Colors.white,
                  ),
                  FilledButton(
                    onPressed: _page < _slideCount - 1
                        ? () => _move(1)
                        : () => Navigator.of(context).pop(),
                    style: FilledButton.styleFrom(
                      backgroundColor: const Color(0xFF78404A),
                      foregroundColor: Colors.white,
                    ),
                    child: Text(_page < _slideCount - 1 ? 'Avançar' : 'Concluir'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _LessonSlideCover extends StatelessWidget {
  const _LessonSlideCover({
    required this.cover,
    required this.title,
    required this.minutes,
  });

  final String cover;
  final String title;
  final int minutes;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(15, 5, 15, 12),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(19),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(cover, fit: BoxFit.cover),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0x26000000), Color(0xEF09080B)],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 26, 24, 30),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    const Text(
                      'AULA VISUAL · REDE CATÓLICA',
                      style: TextStyle(
                        color: Color(0xFFE6C88D),
                        fontSize: 9,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.35,
                      ),
                    ),
                    const SizedBox(height: 15),
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontFamily: 'Georgia',
                        fontSize: 30,
                        height: 1.14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(height: 14),
                    Text(
                      '$minutes MIN DE ESTUDO',
                      style: const TextStyle(
                        color: Color(0xFFE6C88D),
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.15,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
}

class _LessonSlideBody extends StatelessWidget {
  const _LessonSlideBody({
    required this.cover,
    required this.index,
    required this.total,
    required this.text,
  });

  final String cover;
  final int index;
  final int total;
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(15, 5, 15, 12),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(19),
          child: ColoredBox(
            color: const Color(0xFF211F22),
            child: Column(
              children: [
                SizedBox(
                  height: 166,
                  width: double.infinity,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(cover, fit: BoxFit.cover),
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Color(0x16000000), Color(0xA909080B)],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 18,
                        bottom: 15,
                        child: Text(
                          'IDEIA ${index.toString().padLeft(2, '0')} · ${total.toString().padLeft(2, '0')}',
                          style: const TextStyle(
                            color: Color(0xFFF0D49A),
                            fontSize: 9,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.3,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(23, 22, 23, 23),
                    child: SingleChildScrollView(
                      child: Text(
                        text,
                        style: const TextStyle(
                          color: Color(0xFFF4EFE8),
                          fontFamily: 'Georgia',
                          fontSize: 18,
                          height: 1.72,
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      );
}

class _LessonSlideQuote extends StatelessWidget {
  const _LessonSlideQuote({
    required this.cover,
    required this.quote,
    required this.reference,
  });

  final String cover;
  final String quote;
  final String reference;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(15, 5, 15, 12),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(19),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(cover, fit: BoxFit.cover),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Color(0x3A09080B), Color(0xEE09080B)],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(27, 28, 27, 30),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(Icons.format_quote_rounded,
                        color: Color(0xFFE6C88D), size: 43),
                    const SizedBox(height: 21),
                    Text(
                      quote,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontFamily: 'Georgia',
                        fontSize: 21,
                        height: 1.55,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                    const SizedBox(height: 21),
                    Text(
                      reference.toUpperCase(),
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Color(0xFFE6C88D),
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.15,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
}


class _LessonSlideQuestion extends StatelessWidget {
  const _LessonSlideQuestion({
    required this.cover,
    required this.number,
    required this.total,
    required this.question,
  });

  final String cover;
  final int number;
  final int total;
  final String question;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.fromLTRB(15, 5, 15, 12),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(19),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(cover, fit: BoxFit.cover),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0x8A09080B),
                      Color(0xF209080B),
                    ],
                  ),
                ),
              ),
              Positioned(
                top: 22,
                left: 22,
                child: Text(
                  'PARA LEVAR COM VOCÊ  ·  $number/$total',
                  style: const TextStyle(
                    color: Color(0xFFE6C88D),
                    fontSize: 9,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.25,
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(28, 56, 28, 36),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    const Icon(
                      Icons.lightbulb_outline_rounded,
                      color: Color(0xFFE6C88D),
                      size: 38,
                    ),
                    const SizedBox(height: 22),
                    Text(
                      question,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        fontFamily: 'Georgia',
                        fontSize: 22,
                        height: 1.48,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 24),
                    Container(
                      width: 52,
                      height: 1,
                      color: const Color(0x99E6C88D),
                    ),
                    const SizedBox(height: 14),
                    const Text(
                      'Reserve um instante para pensar antes de avançar.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: Color(0xFFD8D0C5),
                        fontSize: 11,
                        height: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
}
