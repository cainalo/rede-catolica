import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';

import '../data/store.dart';
import '../data/study_deep_content.dart';
import '../data/study_visuals.dart';
import '../models/models.dart';
import '../widgets/cathedral_decor.dart';
import '../widgets/motion.dart';

/// Cada tema é apresentado como uma sequência editorial, com composições
/// diferentes e texto integralmente acomodado na área visível do slide.
class LessonReaderScreen extends StatefulWidget {
  const LessonReaderScreen({
    super.key,
    required this.store,
    required this.track,
    required this.lesson,
  });

  final LocalStore store;
  final StudyTrack track;
  final Lesson lesson;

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
      Navigator.of(context).pop();
      return;
    }

    Navigator.of(context).pushReplacement(MaterialPageRoute(
      builder: (_) => LessonReaderScreen(
        store: widget.store,
        track: widget.track,
        lesson: next,
      ),
    ));
  }

  List<_StudySlideData> _createSlides() {
    final lesson = widget.lesson;
    final fallbackImage = lesson.cover ??
        widget.track.cover ??
        'assets/images/capa-palavra.webp';
    final slides = <_StudySlideData>[];
    var visualIndex = 0;

    StudyVisual nextVisual() => studyVisualFor(lesson.id, visualIndex++);

    void addTextBlock({
      required String label,
      required String? title,
      required String text,
      _StudySlideKind kind = _StudySlideKind.content,
      String? reference,
    }) {
      final chunks = _splitForSlides(text);
      for (var chunkIndex = 0; chunkIndex < chunks.length; chunkIndex++) {
        final continues = chunkIndex > 0;
        slides.add(_StudySlideData(
          kind: kind,
          layout: _layoutFor(kind, slides.length),
          visual: nextVisual(),
          fallbackImage: fallbackImage,
          label: continues ? 'CONTINUAÇÃO' : label,
          title: continues ? null : title,
          body: chunks[chunkIndex],
          reference: chunkIndex == chunks.length - 1 ? reference : null,
        ));
      }
    }

    slides.add(_StudySlideData(
      kind: _StudySlideKind.cover,
      layout: _StudySlideLayout.fullBleed,
      visual: nextVisual(),
      fallbackImage: fallbackImage,
      label: 'ESTUDO TEMÁTICO',
      title: lesson.title,
    ));

    for (var index = 0; index < lesson.body.length; index++) {
      addTextBlock(
        label: index == 0 ? 'PONTO DE PARTIDA' : 'IDEIA PARA EXPLORAR',
        title: index == 0 ? lesson.title : null,
        text: lesson.body[index],
      );
    }

    final deepDive = studyDepthForLesson(lesson.id);
    if (deepDive != null) {
      for (final chapter in deepDive.chapters) {
        for (var paragraphIndex = 0;
            paragraphIndex < chapter.paragraphs.length;
            paragraphIndex++) {
          addTextBlock(
            label: 'APROFUNDAMENTO',
            title: paragraphIndex == 0 ? chapter.title : null,
            text: chapter.paragraphs[paragraphIndex],
          );
        }

        for (final subLesson in chapter.subLessons) {
          for (var paragraphIndex = 0;
              paragraphIndex < subLesson.paragraphs.length;
              paragraphIndex++) {
            addTextBlock(
              label: 'EM DETALHE',
              title: paragraphIndex == 0 ? subLesson.title : null,
              text: subLesson.paragraphs[paragraphIndex],
            );
          }

          for (final popup in subLesson.popups) {
            addTextBlock(
              label: 'NOTA DE APROFUNDAMENTO',
              title: popup.title,
              text: popup.body,
              kind: _StudySlideKind.note,
              reference: popup.reference,
            );
          }
        }
      }
    }

    for (final quote in lesson.quotes) {
      addTextBlock(
        label: 'PALAVRA PARA CONTEMPLAR',
        title: null,
        text: quote.text,
        kind: _StudySlideKind.quote,
        reference: quote.reference,
      );
    }

    for (final question in lesson.questions) {
      slides.add(_StudySlideData(
        kind: _StudySlideKind.reflection,
        layout: _layoutFor(_StudySlideKind.reflection, slides.length),
        visual: nextVisual(),
        fallbackImage: fallbackImage,
        label: 'PARA REFLETIR',
        title: question,
      ));
    }

    return slides;
  }

  List<String> _splitForSlides(String source, {int maxCharacters = 245}) {
    final text = source.trim();
    if (text.length <= maxCharacters) return [text];

    final chunks = <String>[];
    final sentences = text.split(RegExp(r'(?<=[.!?;])\s+'));
    var buffer = StringBuffer();

    void flush() {
      final value = buffer.toString().trim();
      if (value.isNotEmpty) chunks.add(value);
      buffer = StringBuffer();
    }

    for (final sentence in sentences) {
      if (sentence.length > maxCharacters) {
        flush();
        final words = sentence.split(RegExp(r'\s+'));
        for (final word in words) {
          final current = buffer.toString();
          final extra = current.isEmpty ? word.length : word.length + 1;
          if (current.length + extra > maxCharacters) flush();
          if (buffer.isNotEmpty) buffer.write(' ');
          buffer.write(word);
        }
        flush();
        continue;
      }

      final current = buffer.toString();
      final extra = current.isEmpty ? sentence.length : sentence.length + 1;
      if (current.length + extra > maxCharacters) flush();
      if (buffer.isNotEmpty) buffer.write(' ');
      buffer.write(sentence);
    }

    flush();
    return chunks.isEmpty ? [text] : chunks;
  }

  _StudySlideLayout _layoutFor(_StudySlideKind kind, int index) {
    if (kind == _StudySlideKind.cover) return _StudySlideLayout.fullBleed;
    if (kind == _StudySlideKind.quote) {
      return const [
        _StudySlideLayout.fullBleed,
        _StudySlideLayout.left,
        _StudySlideLayout.bottom,
        _StudySlideLayout.center,
      ][index % 4];
    }
    if (kind == _StudySlideKind.reflection) {
      return const [
        _StudySlideLayout.fullBleed,
        _StudySlideLayout.right,
        _StudySlideLayout.inset,
      ][index % 3];
    }
    if (kind == _StudySlideKind.note) {
      return const [
        _StudySlideLayout.inset,
        _StudySlideLayout.top,
        _StudySlideLayout.right,
      ][index % 3];
    }
    return const [
      _StudySlideLayout.top,
      _StudySlideLayout.left,
      _StudySlideLayout.bottom,
      _StudySlideLayout.right,
      _StudySlideLayout.center,
      _StudySlideLayout.inset,
      _StudySlideLayout.fullBleed,
    ][index % 7];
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
      onClose: () => Navigator.of(context).pop(),
      onNextTopic: _openNextTopic,
      hasNextTopic: _nextLesson != null,
    );
  }
}

enum _StudySlideKind { cover, content, quote, reflection, note }

enum _StudySlideLayout {
  fullBleed,
  top,
  bottom,
  left,
  right,
  center,
  inset,
}

class _StudySlideData {
  const _StudySlideData({
    required this.kind,
    required this.layout,
    required this.visual,
    required this.fallbackImage,
    required this.label,
    this.title,
    this.body,
    this.reference,
  });

  final _StudySlideKind kind;
  final _StudySlideLayout layout;
  final StudyVisual visual;
  final String fallbackImage;
  final String label;
  final String? title;
  final String? body;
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
      duration: MediaQuery.of(context).disableAnimations
          ? Duration.zero
          : Motion.component,
      curve: Motion.standard,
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
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 10, 20, 14),
                  child: Row(
                    children: [
                      AnimatedSwitcher(
                        duration: MediaQuery.of(context).disableAnimations
                            ? Duration.zero
                            : Motion.micro,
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
  const _StudyDeckSlide({required this.data});

  final _StudySlideData data;

  static const _gold = Color(0xFFE6C88D);
  static const _paper = Color(0xFFF4EFE8);
  static const _muted = Color(0xFFC9BFAF);

  Widget _networkImage({BoxFit fit = BoxFit.cover}) {
    return CachedNetworkImage(
      imageUrl: data.visual.url,
      fit: fit,
      fadeInDuration: const Duration(milliseconds: 240),
      placeholder: (_, __) => const ColoredBox(
        color: Color(0xFF211A20),
        child: Center(
          child: SizedBox(
            width: 22,
            height: 22,
            child: CircularProgressIndicator(
              strokeWidth: 1.5,
              color: _gold,
            ),
          ),
        ),
      ),
      errorWidget: (_, __, ___) => Image.asset(
        data.fallbackImage,
        fit: fit,
      ),
    );
  }

  Widget _photo({
    required double height,
    double? width,
    BorderRadius radius = const BorderRadius.all(Radius.circular(20)),
  }) {
    return ClipRRect(
      borderRadius: radius,
      child: SizedBox(
        height: height,
        width: width,
        child: Stack(
          fit: StackFit.expand,
          children: [
            _networkImage(),
            Align(
              alignment: Alignment.bottomCenter,
              child: Container(
                padding: const EdgeInsets.fromLTRB(8, 17, 8, 6),
                decoration: const BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, Color(0xCC08070A)],
                  ),
                ),
                child: Text(
                  data.visual.caption,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 8,
                    height: 1.2,
                    fontWeight: FontWeight.w600,
                    shadows: [Shadow(color: Colors.black, blurRadius: 5)],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<TextSpan> _highlightedSpans(
    String value,
    TextStyle baseStyle,
  ) {
    final highlights = RegExp(
      r'\b(Cristo|Igreja|Maria|Espírito Santo|sacramentos|graça|fé|aliança|oração|ressurreição|Eucaristia|liberdade|misericórdia)\b',
      caseSensitive: false,
    );
    final matches = highlights.allMatches(value).take(5).toList();
    if (matches.isEmpty) return [TextSpan(text: value, style: baseStyle)];

    final spans = <TextSpan>[];
    var start = 0;
    for (final match in matches) {
      if (match.start > start) {
        spans.add(TextSpan(
          text: value.substring(start, match.start),
          style: baseStyle,
        ));
      }
      spans.add(TextSpan(
        text: value.substring(match.start, match.end),
        style: baseStyle.copyWith(
          color: _gold,
          fontWeight: FontWeight.w800,
          fontStyle: match.group(0)!.toLowerCase() == 'fé'
              ? FontStyle.italic
              : FontStyle.normal,
        ),
      ));
      start = match.end;
    }
    if (start < value.length) {
      spans.add(TextSpan(text: value.substring(start), style: baseStyle));
    }
    return spans;
  }

  Widget _editorialText({
    required double fontSize,
    required bool centered,
    required Color color,
  }) {
    final title = data.title;
    final body = data.body;
    final alignment = centered ? TextAlign.center : TextAlign.left;

    return LayoutBuilder(
      builder: (context, constraints) {
        final content = Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: centered
              ? CrossAxisAlignment.center
              : CrossAxisAlignment.start,
          children: [
            Text(
              data.label.toUpperCase(),
              textAlign: alignment,
              style: const TextStyle(
                color: _gold,
                fontSize: 9,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.55,
              ),
            ),
            if (title != null && title.isNotEmpty) ...[
              const SizedBox(height: 10),
              Text(
                title,
                textAlign: alignment,
                style: TextStyle(
                  color: color,
                  fontFamily: 'Georgia',
                  fontSize: fontSize + 5,
                  height: 1.13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
            if (body != null && body.isNotEmpty) ...[
              SizedBox(height: title == null ? 12 : 14),
              Text.rich(
                TextSpan(
                  children: _highlightedSpans(
                    body,
                    TextStyle(
                      color: color,
                      fontFamily: 'Georgia',
                      fontSize: fontSize,
                      height: 1.48,
                      fontWeight: data.kind == _StudySlideKind.quote
                          ? FontWeight.w500
                          : FontWeight.w400,
                      fontStyle: data.kind == _StudySlideKind.quote
                          ? FontStyle.italic
                          : FontStyle.normal,
                    ),
                  ),
                ),
                textAlign: centered ? TextAlign.center : TextAlign.justify,
                softWrap: true,
              ),
            ],
            if (data.reference != null) ...[
              const SizedBox(height: 13),
              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 11,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: const Color(0x2DE6C88D),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(color: const Color(0x66E6C88D)),
                ),
                child: Text(
                  data.reference!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: _gold,
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.3,
                  ),
                ),
              ),
            ],
          ],
        );

        return SizedBox.expand(
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: centered ? Alignment.center : Alignment.topLeft,
            child: SizedBox(
              width: constraints.maxWidth,
              child: content,
            ),
          ),
        );
      },
    );
  }

  Widget _fullBleed() {
    final isCover = data.kind == _StudySlideKind.cover;
    final isQuote = data.kind == _StudySlideKind.quote;
    final isReflection = data.kind == _StudySlideKind.reflection;

    return Stack(
      fit: StackFit.expand,
      children: [
        _networkImage(),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: isCover
                  ? const [
                      Color(0x1809070C),
                      Color(0x7509070C),
                      Color(0xF009070C),
                    ]
                  : const [
                      Color(0x6509070C),
                      Color(0xD909070C),
                      Color(0xF509070C),
                    ],
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(24, 26, 24, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                data.label.toUpperCase(),
                style: const TextStyle(
                  color: _gold,
                  fontSize: 9,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.65,
                ),
              ),
              const Spacer(),
              if (isQuote)
                const Icon(
                  Icons.format_quote_rounded,
                  color: _gold,
                  size: 40,
                ),
              if (isReflection)
                const Icon(Icons.spa_rounded, color: _gold, size: 34),
              Expanded(
                flex: 7,
                child: _editorialText(
                  fontSize: isQuote ? 21 : 16,
                  centered: isQuote || isReflection,
                  color: Colors.white,
                ),
              ),
              if (isCover) ...[
                Container(width: 55, height: 1.2, color: _gold),
                const SizedBox(height: 10),
                const Text(
                  'REDE CATÓLICA',
                  style: TextStyle(
                    color: Colors.white70,
                    fontSize: 9,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.6,
                  ),
                ),
              ] else
                Text(
                  data.visual.caption,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white60,
                    fontSize: 8,
                    fontWeight: FontWeight.w600,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _topOrBottom({required bool imageFirst, required double height}) {
    final imageHeight = (height * 0.29).clamp(128.0, 205.0);
    final photo = _photo(height: imageHeight);
    final text = Expanded(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(18, 19, 18, 16),
        child: _editorialText(
          fontSize: data.kind == _StudySlideKind.quote ? 18 : 15.5,
          centered: data.kind == _StudySlideKind.quote,
          color: _paper,
        ),
      ),
    );
    return Column(
      children: imageFirst ? [photo, text] : [text, photo],
    );
  }

  Widget _side({required bool imageFirst, required Size size}) {
    final imageWidth = (size.width * 0.38).clamp(112.0, 178.0);
    final image = SizedBox(
      width: imageWidth,
      height: size.height,
      child: _photo(
        height: size.height,
        width: imageWidth,
        radius: BorderRadius.circular(18),
      ),
    );
    final text = Expanded(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 16, 14, 12),
        child: _editorialText(
          fontSize: size.width < 350 ? 13.5 : 14.5,
          centered: data.kind == _StudySlideKind.quote,
          color: _paper,
        ),
      ),
    );
    return Row(
      children: imageFirst
          ? [image, const SizedBox(width: 12), text]
          : [text, const SizedBox(width: 12), image],
    );
  }

  Widget _centerImage({required double height}) {
    final photoHeight = (height * 0.25).clamp(112.0, 170.0);
    return Column(
      children: [
        Expanded(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 21, 22, 12),
            child: _editorialText(
              fontSize: 15.5,
              centered: false,
              color: _paper,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(38, 0, 38, 8),
          child: _photo(
            height: photoHeight,
            radius: BorderRadius.circular(16),
          ),
        ),
      ],
    );
  }

  Widget _inset({required Size size}) {
    final imageWidth = size.width * 0.43;
    final imageHeight = size.height * 0.31;
    return Stack(
      children: [
        Positioned(
          top: 0,
          right: 0,
          width: imageWidth,
          height: imageHeight,
          child: _photo(
            height: imageHeight,
            radius: BorderRadius.circular(19),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(
            top: imageHeight * 0.66,
            left: 19,
            right: 19,
            bottom: 16,
          ),
          child: _editorialText(
            fontSize: 15,
            centered: false,
            color: _paper,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(14, 5, 14, 8),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: LayoutBuilder(
          builder: (context, constraints) {
            final size = constraints.biggest;
            final content = switch (data.layout) {
              _StudySlideLayout.fullBleed => _fullBleed(),
              _StudySlideLayout.top => _topOrBottom(
                  imageFirst: true,
                  height: size.height,
                ),
              _StudySlideLayout.bottom => _topOrBottom(
                  imageFirst: false,
                  height: size.height,
                ),
              _StudySlideLayout.left => _side(
                  imageFirst: true,
                  size: size,
                ),
              _StudySlideLayout.right => _side(
                  imageFirst: false,
                  size: size,
                ),
              _StudySlideLayout.center => _centerImage(height: size.height),
              _StudySlideLayout.inset => _inset(size: size),
            };

            return Container(
              width: size.width,
              height: size.height,
              decoration: BoxDecoration(
                color: const Color(0xFF211F22),
                border: Border.all(color: const Color(0x557C6240)),
              ),
              child: content,
            );
          },
        ),
      ),
    );
  }
}
