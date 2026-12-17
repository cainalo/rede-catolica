import 'package:flutter/material.dart';

import '../data/store.dart';
import '../data/study_deep_content.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/cathedral_decor.dart';

/// Cada tema é apresentado diretamente em formato de slides.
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
  late bool _favorite;

  @override
  void initState() {
    super.initState();
    _favorite = widget.store.favoriteLessons.contains(widget.lesson.id);
    widget.store.setLastLesson(widget.lesson.id);
  }

  Lesson? get _nextLesson {
    final lessons = widget.track.lessons;
    final index = lessons.indexWhere((item) => item.id == widget.lesson.id);
    if (index < 0 || index + 1 >= lessons.length) return null;
    return lessons[index + 1];
  }

  Future<void> _toggleFavorite() async {
    await widget.store.toggleFavoriteLesson(widget.lesson.id);
    if (mounted) setState(() => _favorite = !_favorite);
  }

  void _openNextTopic() {
    final next = _nextLesson;
    if (next == null) {
      widget.onProgressChanged();
      Navigator.of(context).pop();
      return;
    }

    Navigator.of(context).pushReplacement(MaterialPageRoute(
      builder: (_) => LessonReaderScreen(
        store: widget.store,
        track: widget.track,
        lesson: next,
        onProgressChanged: widget.onProgressChanged,
      ),
    ));
  }

  List<_StudySlideData> _createSlides() {
    final lesson = widget.lesson;
    final cover = lesson.cover ??
        widget.track.cover ??
        'assets/images/capa-palavra.webp';
    final secondCover = widget.track.cover ?? cover;
    final slides = <_StudySlideData>[
      _StudySlideData(
        kind: _StudySlideKind.cover,
        image: cover,
        label: 'ESTUDO TEMÁTICO',
        title: lesson.title,
        paragraphs: const [],
      ),
    ];

    for (var index = 0; index < lesson.body.length; index++) {
      slides.add(_StudySlideData(
        kind: _StudySlideKind.content,
        image: index.isEven ? cover : secondCover,
        label: 'IDEIA ${(index + 1).toString().padLeft(2, '0')}',
        title: lesson.title,
        paragraphs: [lesson.body[index]],
      ));
    }

    final deepDive = studyDepthForLesson(lesson.id);
    if (deepDive != null) {
      for (var chapterIndex = 0;
          chapterIndex < deepDive.chapters.length;
          chapterIndex++) {
        final chapter = deepDive.chapters[chapterIndex];
        slides.add(_StudySlideData(
          kind: _StudySlideKind.content,
          image: chapterIndex.isEven ? secondCover : cover,
          label: 'APROFUNDAMENTO',
          title: chapter.title,
          paragraphs: chapter.paragraphs,
        ));

        for (final subLesson in chapter.subLessons) {
          slides.add(_StudySlideData(
            kind: _StudySlideKind.content,
            image: cover,
            label: 'EM DETALHE',
            title: subLesson.title,
            paragraphs: subLesson.paragraphs,
          ));

          for (final popup in subLesson.popups) {
            slides.add(_StudySlideData(
              kind: _StudySlideKind.content,
              image: secondCover,
              label: 'NOTA DE APROFUNDAMENTO',
              title: popup.title,
              paragraphs: [popup.body],
              reference: popup.reference,
            ));
          }
        }
      }
    }

    for (var index = 0; index < lesson.quotes.length; index++) {
      final quote = lesson.quotes[index];
      slides.add(_StudySlideData(
        kind: _StudySlideKind.quote,
        image: index.isEven ? secondCover : cover,
        label: 'PALAVRA PARA CONTEMPLAR',
        title: '',
        paragraphs: [quote.text],
        reference: quote.reference,
      ));
    }

    for (var index = 0; index < lesson.questions.length; index++) {
      slides.add(_StudySlideData(
        kind: _StudySlideKind.reflection,
        image: index.isEven ? cover : secondCover,
        label: 'PARA REFLETIR',
        title: lesson.questions[index],
        paragraphs: const [],
      ));
    }

    return slides;
  }

  @override
  Widget build(BuildContext context) {
    final slides = _createSlides();

    return _StudySlideDeck(
      key: ValueKey(widget.lesson.id),
      trackTitle: widget.track.title,
      lessonTitle: widget.lesson.title,
      slides: slides,
      favorite: _favorite,
      onFavorite: _toggleFavorite,
      onClose: () {
        widget.onProgressChanged();
        Navigator.of(context).pop();
      },
      onNextTopic: _openNextTopic,
      hasNextTopic: _nextLesson != null,
    );
  }
}

enum _StudySlideKind { cover, content, quote, reflection }

class _StudySlideData {
  const _StudySlideData({
    required this.kind,
    required this.image,
    required this.label,
    required this.title,
    required this.paragraphs,
    this.reference,
  });

  final _StudySlideKind kind;
  final String image;
  final String label;
  final String title;
  final List<String> paragraphs;
  final String? reference;
}

class _StudySlideDeck extends StatefulWidget {
  const _StudySlideDeck({
    super.key,
    required this.trackTitle,
    required this.lessonTitle,
    required this.slides,
    required this.favorite,
    required this.onFavorite,
    required this.onClose,
    required this.onNextTopic,
    required this.hasNextTopic,
  });

  final String trackTitle;
  final String lessonTitle;
  final List<_StudySlideData> slides;
  final bool favorite;
  final VoidCallback onFavorite;
  final VoidCallback onClose;
  final VoidCallback onNextTopic;
  final bool hasNextTopic;

  @override
  State<_StudySlideDeck> createState() => _StudySlideDeckState();
}

class _StudySlideDeckState extends State<_StudySlideDeck> {
  late final PageController _controller;
  int _page = 0;

  int get _count => widget.slides.length;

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
    final target = (_page + delta).clamp(0, _count - 1).toInt();
    _controller.animateToPage(
      target,
      duration: const Duration(milliseconds: 430),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF100F12),
      body: Stack(
        children: [
          const CathedralBackdrop(),
          SafeArea(
            child: Column(
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(12, 4, 12, 8),
                  child: Row(
                    children: [
                      IconButton(
                        tooltip: 'Voltar ao estudo',
                        onPressed: widget.onClose,
                        icon: const Icon(
                          Icons.close_rounded,
                          color: Colors.white70,
                        ),
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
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
                            const SizedBox(height: 3),
                            Text(
                              widget.lessonTitle,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: const TextStyle(
                                color: Color(0xFFF1ECE4),
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],
                        ),
                      ),
                      IconButton(
                        tooltip: widget.favorite
                            ? 'Remover dos favoritos'
                            : 'Adicionar aos favoritos',
                        onPressed: widget.onFavorite,
                        icon: Icon(
                          widget.favorite
                              ? Icons.bookmark_rounded
                              : Icons.bookmark_border_rounded,
                          color: widget.favorite
                              ? const Color(0xFFE6C88D)
                              : Colors.white70,
                        ),
                      ),
                    ],
                  ),
                ),
                Expanded(
                  child: PageView.builder(
                    controller: _controller,
                    itemCount: _count,
                    physics: const BouncingScrollPhysics(),
                    onPageChanged: (value) => setState(() => _page = value),
                    itemBuilder: (context, index) => _StudyDeckSlide(
                      data: widget.slides[index],
                      index: index,
                      total: _count,
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 14),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 180),
                            child: Text(
                              '${(_page + 1).toString().padLeft(2, '0')} / ${_count.toString().padLeft(2, '0')}',
                              key: ValueKey(_page),
                              style: const TextStyle(
                                color: Colors.white70,
                                fontSize: 10,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.8,
                              ),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(8),
                              child: LinearProgressIndicator(
                                value: (_page + 1) / _count,
                                minHeight: 3,
                                backgroundColor: Colors.white12,
                                color: const Color(0xFFE6C88D),
                              ),
                            ),
                          ),
                          const SizedBox(width: 8),
                          IconButton(
                            tooltip: 'Slide anterior',
                            onPressed: _page > 0 ? () => _move(-1) : null,
                            icon: const Icon(
                              Icons.arrow_back_ios_new_rounded,
                              size: 17,
                            ),
                            color: Colors.white,
                            disabledColor: Colors.white24,
                          ),
                          const SizedBox(width: 2),
                          FilledButton(
                            onPressed: _page < _count - 1
                                ? () => _move(1)
                                : widget.onNextTopic,
                            style: FilledButton.styleFrom(
                              backgroundColor: const Color(0xFF78404A),
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 16,
                                vertical: 12,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                                side: const BorderSide(
                                  color: Color(0x99E6C88D),
                                ),
                              ),
                            ),
                            child: Text(
                              _page < _count - 1
                                  ? 'Avançar'
                                  : widget.hasNextTopic
                                      ? 'Próximo tema'
                                      : 'Voltar ao estudo',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                              ),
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
        ],
      ),
    );
  }
}

class _StudyDeckSlide extends StatelessWidget {
  const _StudyDeckSlide({
    required this.data,
    required this.index,
    required this.total,
  });

  final _StudySlideData data;
  final int index;
  final int total;

  Widget _image(BuildContext context) => Image.asset(
        data.image,
        fit: BoxFit.cover,
        errorBuilder: (_, _, _) => const ColoredBox(
          color: Color(0xFF26101D),
        ),
      );

  @override
  Widget build(BuildContext context) {
    switch (data.kind) {
      case _StudySlideKind.cover:
        return Padding(
          padding: const EdgeInsets.fromLTRB(14, 5, 14, 8),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Stack(
              fit: StackFit.expand,
              children: [
                _image(context),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0x22000000),
                        Color(0x44000000),
                        Color(0xEF09080B),
                      ],
                    ),
                  ),
                ),
                Positioned.fill(
                  child: IgnorePointer(
                    child: CustomPaint(painter: _SlideOrnament()),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(25, 28, 25, 34),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(
                        data.label,
                        style: const TextStyle(
                          color: Color(0xFFE6C88D),
                          fontSize: 9,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.55,
                        ),
                      ),
                      const SizedBox(height: 16),
                      Text(
                        data.title,
                        style: const TextStyle(
                          color: Colors.white,
                          fontFamily: 'Georgia',
                          fontSize: 32,
                          height: 1.13,
                          fontWeight: FontWeight.w600,
                          shadows: [
                            Shadow(color: Colors.black87, blurRadius: 15),
                          ],
                        ),
                      ),
                      const SizedBox(height: 17),
                      Container(
                        width: 58,
                        height: 1.2,
                        color: const Color(0xFFE6C88D),
                      ),
                      const SizedBox(height: 11),
                      Text(
                        'REDE CATÓLICA',
                        style: TextStyle(
                          color: Colors.white.withValues(alpha: 0.78),
                          fontSize: 9,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.6,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );

      case _StudySlideKind.quote:
      case _StudySlideKind.reflection:
        final isQuote = data.kind == _StudySlideKind.quote;
        return Padding(
          padding: const EdgeInsets.fromLTRB(14, 5, 14, 8),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Stack(
              fit: StackFit.expand,
              children: [
                _image(context),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: isQuote
                          ? const [
                              Color(0x7709070C),
                              Color(0xED09080B),
                            ]
                          : const [
                              Color(0x9909070C),
                              Color(0xF609080B),
                            ],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(27, 30, 27, 30),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        data.label,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: Color(0xFFE6C88D),
                          fontSize: 9,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.5,
                        ),
                      ),
                      const SizedBox(height: 25),
                      Icon(
                        isQuote
                            ? Icons.format_quote_rounded
                            : Icons.spa_rounded,
                        color: const Color(0xFFE6C88D),
                        size: isQuote ? 43 : 35,
                      ),
                      const SizedBox(height: 22),
                      Text(
                        isQuote ? data.paragraphs.first : data.title,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontFamily: 'Georgia',
                          fontSize: isQuote ? 22 : 23,
                          height: 1.55,
                          fontStyle: isQuote
                              ? FontStyle.italic
                              : FontStyle.normal,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      if (data.reference != null) ...[
                        const SizedBox(height: 22),
                        Text(
                          data.reference!.toUpperCase(),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Color(0xFFE6C88D),
                            fontSize: 10,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.1,
                          ),
                        ),
                      ],
                      if (!isQuote) ...[
                        const SizedBox(height: 25),
                        Container(
                          width: 52,
                          height: 1,
                          color: const Color(0x99E6C88D),
                        ),
                      ],
                    ],
                  ),
                ),
              ],
            ),
          ),
        );

      case _StudySlideKind.content:
        return Padding(
          padding: const EdgeInsets.fromLTRB(14, 5, 14, 8),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(22),
            child: Container(
              decoration: BoxDecoration(
                color: const Color(0xFF211F22),
                border: Border.all(
                  color: const Color(0x557C6240),
                  width: 0.8,
                ),
              ),
              child: Column(
                children: [
                  SizedBox(
                    height: 156,
                    width: double.infinity,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        _image(context),
                        const DecoratedBox(
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Color(0x08000000),
                                Color(0xC909080B),
                              ],
                            ),
                          ),
                        ),
                        Positioned(
                          left: 19,
                          right: 19,
                          bottom: 14,
                          child: Text(
                            data.label.toUpperCase(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Color(0xFFF0D49A),
                              fontSize: 9,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1.35,
                            ),
                          ),
                        ),
                        Positioned.fill(
                          child: IgnorePointer(
                            child: CustomPaint(painter: _SlideOrnament()),
                          ),
                        ),
                      ],
                    ),
                  ),
                  Expanded(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(22, 20, 22, 24),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            data.title,
                            style: const TextStyle(
                              color: Color(0xFFF4EFE8),
                              fontFamily: 'Georgia',
                              fontSize: 22,
                              height: 1.25,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const SizedBox(height: 16),
                          for (var paragraphIndex = 0;
                              paragraphIndex < data.paragraphs.length;
                              paragraphIndex++)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 14),
                              child: Text(
                                data.paragraphs[paragraphIndex],
                                textAlign: TextAlign.justify,
                                style: const TextStyle(
                                  color: Color(0xFFF0ECE5),
                                  fontFamily: 'Georgia',
                                  fontSize: 16,
                                  height: 1.72,
                                ),
                              ),
                            ),
                          if (data.reference != null) ...[
                            const SizedBox(height: 4),
                            Container(
                              width: double.infinity,
                              padding: const EdgeInsets.all(13),
                              decoration: BoxDecoration(
                                color: const Color(0xFF30252B),
                                borderRadius: BorderRadius.circular(13),
                                border: Border.all(
                                  color: const Color(0x77E6C88D),
                                ),
                              ),
                              child: Text(
                                data.reference!,
                                style: const TextStyle(
                                  color: Color(0xFFE8D7B8),
                                  fontSize: 11,
                                  height: 1.5,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
    }
  }
}

class _SlideOrnament extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0x66E8C98D)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.85;
    for (var corner = 0; corner < 4; corner++) {
      canvas.save();
      canvas.translate(
        corner.isOdd ? size.width - 12 : 12,
        corner >= 2 ? size.height - 12 : 12,
      );
      canvas.scale(corner.isOdd ? -1 : 1, corner >= 2 ? -1 : 1);
      final path = Path()
        ..moveTo(0, 37)
        ..cubicTo(0, 15, 10, 2, 32, 0)
        ..cubicTo(47, -1, 54, 11, 42, 21)
        ..cubicTo(35, 27, 27, 22, 30, 15);
      canvas.drawPath(path, paint);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _SlideOrnament oldDelegate) => false;
}
