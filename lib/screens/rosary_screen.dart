import 'dart:math' as math;

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/bible_canon.dart';
import '../data/prayer_content.dart';
import '../data/rosary_sequence.dart';
import '../data/rosary_artwork.dart';
import '../data/store.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/cathedral_decor.dart';
import 'bible_reader_screen.dart';

/// Terço em etapas: a oração muda com uma transição perceptível, enquanto
/// a leitura permanece independente dos controles fixos no rodapé.
class RosaryScreen extends StatefulWidget {
  const RosaryScreen({super.key, required this.store});

  final LocalStore store;


  @override
  State<RosaryScreen> createState() => _RosaryScreenState();
}

class _RosaryScreenState extends State<RosaryScreen> {
  int _stepIndex = 0;
  bool _showLatin = false;
  bool _completed = false;
  bool _registered = false;
  late final TextEditingController _intentionController;

  RosarySet get _todaySet => rosarySetFor(DateTime.now());

  @override
  void initState() {
    super.initState();
    _intentionController = TextEditingController();
  }

  @override
  void dispose() {
    _intentionController.dispose();
    super.dispose();
  }

  List<_RosaryStep> _stepsFor(RosarySet set) {
    return buildRosarySequence(set).asMap().entries.map((entry) {
      final index = entry.key;
      final step = entry.value;
      final mysteryIndex = step.mysteryNumber == null
          ? null
          : step.mysteryNumber! - 1;

      late final _RosaryStepKind kind;
      switch (step.type) {
        case RosaryStepType.prayer:
          kind = _RosaryStepKind.prayer;
        case RosaryStepType.mystery:
          kind = _RosaryStepKind.meditation;
        case RosaryStepType.intentions:
          kind = _RosaryStepKind.intentions;
        case RosaryStepType.devotion:
          kind = _RosaryStepKind.prayer;
        case RosaryStepType.closing:
          kind = _RosaryStepKind.closing;
      }

      return _RosaryStep(
        id: 'rosary-step-' + index.toString(),
        title: step.type == RosaryStepType.mystery
            ? step.mysteryNumber.toString() +
                'º mistério · ' +
                (step.mystery?.title ?? step.title)
            : _rosaryPrayerTitle(step.prayerId, step.title),
        portuguese: step.portuguese,
        latin: step.latin,
        intro: step.intro,
        scripture: step.scripture,
        kind: kind,
        mysteryIndex: mysteryIndex,
        aveNumber: step.aveMariaNumber,
        completedBeads: step.completedBeads,
        prayerId: step.prayerId,
        aveMariaTotal: step.aveMariaTotal,
        artwork: mysteryIndex == null || step.type != RosaryStepType.mystery
            ? null
            : rosaryArtworkFor(set.id, mysteryIndex),
      );
    }).toList(growable: false);
  }

  Future<void> _advance(List<_RosaryStep> steps) async {
    if (_completed) {
      Navigator.of(context).pop();
      return;
    }

    final current = steps[_stepIndex];
    if (current.kind == _RosaryStepKind.intentions) {
      final intention = _intentionController.text.trim();
      if (intention.isNotEmpty) {
        await widget.store.addIntention(intention);
        _intentionController.clear();
      }
    }

    if (_stepIndex < steps.length - 1) {
      HapticFeedback.selectionClick();
      setState(() {
        _stepIndex++;
        _showLatin = false;
      });
      return;
    }
    await _finish();
  }

  void _previous() {
    if (_stepIndex == 0 || _completed) return;
    HapticFeedback.selectionClick();
    setState(() {
      _stepIndex--;
      _showLatin = false;
    });
  }

  Future<void> _finish() async {
    if (!_registered) {
      await widget.store.incrementRosary();
      await widget.store.recordJourneyActivity(
        kind: 'prayer',
        sourceId: 'rosary',
      );
      _registered = true;
    }
    HapticFeedback.heavyImpact();
    setState(() => _completed = true);
  }

  void _openScripture(String reference) {
    final match = RegExp(
      r'^(Mt|Mc|Lc|Jo|At|Ap)\s+(\d+),(\d+)(?:[-–](\d+))?',
    ).firstMatch(reference);
    if (match == null) return;
    const ids = {
      'Mt': 'mat',
      'Mc': 'mrk',
      'Lc': 'luk',
      'Jo': 'jhn',
      'At': 'act',
      'Ap': 'rev',
    };
    final book = bibleCanon.firstWhere(
      (item) => item.id == ids[match.group(1)],
    );
    final chapter = int.parse(match.group(2)!);
    final start = int.parse(match.group(3)!);
    final end = int.tryParse(match.group(4) ?? '') ?? start;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BibleReaderScreen(
          store: widget.store,
          book: book,
          chapter: chapter,
          startVerse: start,
          endVerse: end,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final set = _todaySet;
    final steps = _stepsFor(set);
    final current = steps[_stepIndex];
    final total = steps.length;
    final currentDecade = current.mysteryIndex == null
        ? null
        : current.mysteryIndex! + 1;
    final completeBeads = _completed ||
        (current.kind == _RosaryStepKind.closing &&
            current.completedBeads == 50);
    final displayedText = _showLatin
        ? (current.latin ?? current.portuguese)
        : current.portuguese;

    return Scaffold(
      backgroundColor: AppTheme.paper,
      body: Stack(
        children: [
          const CathedralBackdrop(),
          SafeArea(
            child: Column(
              children: [
                Expanded(
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 390),
                    switchInCurve: Curves.easeOutCubic,
                    switchOutCurve: Curves.easeInCubic,
                    transitionBuilder: (child, animation) {
                      final curved = CurvedAnimation(
                        parent: animation,
                        curve: Curves.easeInOutCubic,
                      );
                      return FadeTransition(
                        opacity: curved,
                        child: SlideTransition(
                          position: Tween<Offset>(
                            begin: const Offset(0.035, 0.025),
                            end: Offset.zero,
                          ).animate(curved),
                          child: ScaleTransition(
                            scale: Tween<double>(
                              begin: 0.985,
                              end: 1,
                            ).animate(curved),
                            child: child,
                          ),
                        ),
                      );
                    },
                    child: _completed
                        ? _RosaryCompleted(
                            key: const ValueKey('rosary-completed'),
                            count: widget.store.rosaryCount,
                            onClose: () => Navigator.of(context).pop(),
                          )
                        : _RosaryStepBody(
                            key: ValueKey(current.id),
                            set: set,
                            current: current,
                            displayedText: displayedText,
                            stepIndex: _stepIndex,
                            currentDecade: currentDecade,
                            completedBeads: current.completedBeads,
                            completeBeads: completeBeads,
                            showLatin: _showLatin,
                            intentionController: _intentionController,
                            onLatinChanged: (value) =>
                                setState(() => _showLatin = value),
                            onOpenScripture: _openScripture,
                            activeBead: current.aveMariaTotal == 10 &&
                                    current.aveNumber != null &&
                                    currentDecade != null
                                ? (currentDecade - 1) * 10 + current.aveNumber!
                                : null,
                          ),
                  ),
                ),
                if (!_completed)
                  _RosaryFixedControls(
                    key: const ValueKey('rosary-fixed-controls'),
                    stepIndex: _stepIndex,
                    totalSteps: total,
                    isLast: _stepIndex == total - 1,
                    isIntentions: current.kind == _RosaryStepKind.intentions,
                    onPrevious: _previous,
                    onNext: () => _advance(steps),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

String _rosaryPrayerTitle(String? prayerId, String fallback) {
  switch (prayerId) {
    case 'credo': return 'Credo';
    case 'pai-nosso': return 'Pai-Nosso';
    case 'ave-maria': return 'Ave-Maria';
    case 'gloria': return 'Glória';
    case 'salve-rainha': return 'Salve-Rainha';
    default: return fallback;
  }
}

enum _RosaryStepKind { prayer, meditation, intentions, closing }

class _RosaryStep {
  const _RosaryStep({
    required this.id,
    required this.title,
    required this.portuguese,
    this.latin,
    this.intro,
    this.scripture,
    this.kind = _RosaryStepKind.prayer,
    this.mysteryIndex,
    this.aveNumber,
    this.completedBeads = 0,
    this.prayerId,
    this.aveMariaTotal,
    this.artwork,
  });

  final String id;
  final String title;
  final String portuguese;
  final String? latin;
  final String? intro;
  final String? scripture;
  final _RosaryStepKind kind;
  final int? mysteryIndex;
  final int? aveNumber;
  final int completedBeads;
  final String? prayerId;
  final int? aveMariaTotal;
  final RosaryArtwork? artwork;
}

class _RosaryStepBody extends StatelessWidget {
  const _RosaryStepBody({
    super.key,
    required this.set,
    required this.current,
    required this.displayedText,
    required this.stepIndex,
    required this.currentDecade,
    required this.completedBeads,
    required this.completeBeads,
    required this.showLatin,
    required this.intentionController,
    required this.onLatinChanged,
    required this.onOpenScripture,
    required this.activeBead,
  });

  final RosarySet set;
  final _RosaryStep current;
  final String displayedText;
  final int stepIndex;
  final int? currentDecade;
  final int completedBeads;
  final bool completeBeads;
  final bool showLatin;
  final TextEditingController intentionController;
  final ValueChanged<bool> onLatinChanged;
  final ValueChanged<String> onOpenScripture;
  final int? activeBead;

  @override
  Widget build(BuildContext context) {
    final isMeditation = current.kind == _RosaryStepKind.meditation;
    final isIntentions = current.kind == _RosaryStepKind.intentions;

    return Stack(
      fit: StackFit.expand,
      children: [
        CustomPaint(
          painter: _RosaryFramePainter(
            stepIndex: stepIndex,
            currentDecade: currentDecade,
            completedBeads: completedBeads,
            activeBead: activeBead,
            allCompleted: completeBeads,
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(22, 17, 22, 18),
          child: Column(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    'TERÇO GUIADO',
                    style: TextStyle(
                      color: AppTheme.goldDeep,
                      fontSize: 8,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.9,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    set.title,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppTheme.goldLight,
                      fontSize: 11,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.35,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 5),
              Expanded(
                child: Center(
                  child: SizedBox(
                    width: double.infinity,
                    child: isMeditation && current.artwork != null
                        ? _RosaryMysteryCard(
                            current: current,
                            artwork: current.artwork!,
                            onOpenScripture: onOpenScripture,
                          )
                        : isIntentions
                            ? _RosaryIntentionsCard(
                                controller: intentionController,
                              )
                            : _RosaryPrayerCard(
                                current: current,
                                displayedText: displayedText,
                                showLatin: showLatin,
                                onLatinChanged: onLatinChanged,
                              ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _RosaryPrayerCard extends StatelessWidget {
  const _RosaryPrayerCard({
    required this.current,
    required this.displayedText,
    required this.showLatin,
    required this.onLatinChanged,
  });

  final _RosaryStep current;
  final String displayedText;
  final bool showLatin;
  final ValueChanged<bool> onLatinChanged;

  @override
  Widget build(BuildContext context) {
    final textSize = displayedText.length > 520
        ? 13.0
        : displayedText.length > 350
            ? 13.7
            : displayedText.length > 220
                ? 14.5
                : 16.0;

    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 8),
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: SizedBox(
            width: 300,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  current.title,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge?.copyWith(
                        fontSize: 21,
                        height: 1.18,
                        color: AppTheme.goldLight,
                        fontWeight: FontWeight.w700,
                      ),
                ),
                if (current.latin != null) ...[
                  const SizedBox(height: 5),
                  InkWell(
                    onTap: () => onLatinChanged(!showLatin),
                    borderRadius: BorderRadius.circular(18),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.translate_rounded, size: 13, color: AppTheme.goldDeep),
                          const SizedBox(width: 5),
                          Text(
                            showLatin ? 'LATIM ATIVO' : 'PORTUGUÊS · TOQUE PARA LATIM',
                            style: TextStyle(color: AppTheme.goldDeep, fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 0.65),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                if (current.intro != null) ...[
                  const SizedBox(height: 13),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 12,
                      vertical: 9,
                    ),
                    decoration: BoxDecoration(
                      color: AppTheme.cream.withValues(alpha: 0.10),
                      borderRadius: BorderRadius.circular(13),
                      border: Border.all(
                        color: AppTheme.gold.withValues(alpha: 0.30),
                      ),
                    ),
                    child: Text(
                      current.intro!,
                      textAlign: TextAlign.justify,
                      style: TextStyle(
                        color: AppTheme.goldLight,
                        fontFamily: 'Georgia',
                        fontSize: 13,
                        height: 1.42,
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ),
                ],
                const SizedBox(height: 15),
                _JustifiedLastLineText(
                  displayedText,
                  style: TextStyle(fontFamily: 'Georgia', fontSize: textSize, height: 1.52, color: AppTheme.cream),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _JustifiedLastLineText extends StatelessWidget {
  const _JustifiedLastLineText(this.value, {required this.style});
  final String value;
  final TextStyle style;

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final painter = TextPainter(
        text: TextSpan(text: value, style: style),
        textDirection: Directionality.of(context),
        textAlign: TextAlign.justify,
      )..layout(maxWidth: constraints.maxWidth);
      final range = painter.getLineBoundary(TextPosition(offset: value.length));
      if (range.start <= 0 || range.start >= value.length) {
        return Text(value, textAlign: TextAlign.center, style: style);
      }
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(value.substring(0, range.start).trimRight(), textAlign: TextAlign.justify, style: style),
          Text(value.substring(range.start).trim(), textAlign: TextAlign.center, style: style),
        ],
      );
    });
  }
}

class _RosaryMysteryCard extends StatelessWidget {
  const _RosaryMysteryCard({
    required this.current,
    required this.artwork,
    required this.onOpenScripture,
  });

  final _RosaryStep current;
  final RosaryArtwork artwork;
  final ValueChanged<String> onOpenScripture;

  @override
  Widget build(BuildContext context) {
    final meditationSize = current.portuguese.length > 390 ? 12.0 : 13.0;

    return LayoutBuilder(
      builder: (context, constraints) => ClipRRect(
        borderRadius: BorderRadius.circular(23),
        child: SizedBox(
          width: constraints.maxWidth,
          height: constraints.maxHeight,
          child: Stack(
            fit: StackFit.expand,
            children: [
              CachedNetworkImage(
                imageUrl: artwork.imageUrl,
                fit: BoxFit.cover,
                memCacheWidth: 960,
                placeholder: (context, url) => Container(
                  color: AppTheme.wine,
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.image_outlined,
                    color: AppTheme.gold.withValues(alpha: 0.55),
                    size: 28,
                  ),
                ),
                errorWidget: (context, url, error) => Container(
                  color: AppTheme.wine,
                  alignment: Alignment.center,
                  child: Icon(
                    Icons.church_rounded,
                    color: AppTheme.gold.withValues(alpha: 0.58),
                    size: 35,
                  ),
                ),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Colors.black.withValues(alpha: 0.44),
                      Colors.black.withValues(alpha: 0.55),
                      Colors.black.withValues(alpha: 0.90),
                    ],
                    stops: const [0, 0.40, 1],
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 17, 16, 13),
                child: Center(
                  child: FittedBox(
                    fit: BoxFit.scaleDown,
                    child: SizedBox(
                      width: constraints.maxWidth - 32,
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            current.title,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontFamily: 'Georgia',
                              fontWeight: FontWeight.w700,
                              fontSize: 22,
                              height: 1.16,
                              shadows: [
                                Shadow(color: Colors.black, blurRadius: 12),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),
                          Text(
                            current.scripture ?? '',
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppTheme.goldLight,
                              fontWeight: FontWeight.w900,
                              fontSize: 11,
                              letterSpacing: 0.5,
                              shadows: const [
                                Shadow(color: Colors.black, blurRadius: 8),
                              ],
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            current.portuguese,
                            textAlign: TextAlign.justify,
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: 'Georgia',
                              fontSize: meditationSize,
                              height: 1.48,
                              shadows: const [
                                Shadow(color: Colors.black, blurRadius: 8),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),
                          Text(
                            'Obra: ' + artwork.artist,
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppTheme.goldLight,
                              fontSize: 9.5,
                              fontWeight: FontWeight.w700,
                              letterSpacing: 0.3,
                            ),
                          ),
                          TextButton.icon(
                            onPressed: current.scripture == null
                                ? null
                                : () => onOpenScripture(current.scripture!),
                            icon: const Icon(
                              Icons.menu_book_rounded,
                              size: 15,
                            ),
                            label: const Text('Ler passagem bíblica'),
                            style: TextButton.styleFrom(
                              foregroundColor: Colors.white,
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 4,
                              ),
                              minimumSize: const Size(0, 30),
                              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                            ),
                          ),
                        ],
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
}

class _RosaryIntentionsCard extends StatelessWidget {
  const _RosaryIntentionsCard({required this.controller});

  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(17, 19, 17, 18),
      decoration: BoxDecoration(
        color: AppTheme.card.withValues(alpha: 0.96),
        borderRadius: BorderRadius.circular(23),
        border: Border.all(color: AppTheme.gold.withValues(alpha: 0.42)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.18),
            blurRadius: 20,
            offset: const Offset(0, 7),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            'Intenções deste terço',
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  color: AppTheme.goldLight,
                  fontSize: 21,
                ),
          ),
          const SizedBox(height: 10),
          Text(
            'Apresente a Deus, em silêncio, as pessoas e necessidades que deseja confiar a este terço.',
            textAlign: TextAlign.justify,
            style: TextStyle(
              color: AppTheme.ink,
              fontFamily: 'Georgia',
              fontSize: 13,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 14),
          TextField(
            controller: controller,
            minLines: 2,
            maxLines: 2,
            textCapitalization: TextCapitalization.sentences,
            style: TextStyle(color: AppTheme.ink, height: 1.35),
            decoration: InputDecoration(
              hintText: 'Escreva uma intenção (opcional)',
              hintStyle: TextStyle(color: AppTheme.muted, fontSize: 12),
              filled: true,
              fillColor: AppTheme.nightSurface.withValues(alpha: 0.55),
              contentPadding: const EdgeInsets.all(12),
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: AppTheme.border),
              ),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: AppTheme.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14),
                borderSide: BorderSide(color: AppTheme.gold, width: 1.3),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _RosaryFramePainter extends CustomPainter {
  const _RosaryFramePainter({
    required this.stepIndex,
    required this.currentDecade,
    required this.completedBeads,
    required this.activeBead,
    required this.allCompleted,
  });

  final int stepIndex;
  final int? currentDecade;
  final int completedBeads;
  final int? activeBead;
  final bool allCompleted;

  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width / 2;
    final loopHeight = math.max(180.0, size.height - 74);
    final loop = Rect.fromLTWH(15, 12, size.width - 30, loopHeight);

    final cord = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.35
      ..strokeCap = StrokeCap.round
      ..color = AppTheme.gold.withValues(alpha: 0.50);

    final frame = RRect.fromRectAndRadius(
      loop,
      Radius.circular(math.min(loop.width * 0.19, loop.height * 0.12)),
    );
    final framePath = Path()..addRRect(frame);
    final metric = framePath.computeMetrics().first;
    canvas.drawRRect(frame, cord);

    for (var decade = 0; decade < 5; decade++) {
      final startDistance = metric.length * decade / 5;
      final endDistance = metric.length * (decade + 1) / 5;
      final paterPoint = metric.getTangentForOffset(startDistance)!.position;
      final paterActive = !allCompleted &&
          currentDecade == decade + 1 &&
          activeBead == null;
      final paterDone = allCompleted || completedBeads >= (decade + 1) * 10;

      _drawRosaryBead(
        canvas,
        paterPoint,
        radius: 10.2,
        active: paterActive,
        completed: paterDone,
      );

      for (var bead = 1; bead <= 10; bead++) {
        final distance = startDistance +
            (endDistance - startDistance) * bead / 11;
        final point = metric.getTangentForOffset(distance)!.position;
        final globalBead = decade * 10 + bead;
        _drawRosaryBead(
          canvas,
          point,
          radius: 6.2,
          active: !allCompleted && activeBead == globalBead,
          completed: allCompleted || globalBead <= completedBeads,
        );
      }
    }

    final tailTop = Offset(centerX, loop.bottom);
    final crossCenter = Offset(centerX, size.height - 14);
    final initialPater = Offset(centerX, size.height - 42);
    final initialAves = [
      Offset(centerX, size.height - 60),
      Offset(centerX, size.height - 76),
      Offset(centerX, size.height - 92),
    ];

    final tail = Path()..moveTo(tailTop.dx, tailTop.dy);
    tail.lineTo(initialAves.last.dx, initialAves.last.dy);
    tail.lineTo(initialPater.dx, initialPater.dy);
    tail.lineTo(crossCenter.dx, crossCenter.dy - 12);
    canvas.drawPath(tail, cord);

    for (var index = 0; index < initialAves.length; index++) {
      _drawRosaryBead(
        canvas,
        initialAves[index],
        radius: 6.0,
        active: stepIndex == index + 3,
        completed: stepIndex > index + 3,
      );
    }

    _drawRosaryBead(
      canvas,
      initialPater,
      radius: 10,
      active: stepIndex == 2,
      completed: stepIndex > 2,
    );

    _drawRosaryCross(
      canvas,
      crossCenter,
      active: stepIndex == 0,
      completed: stepIndex > 0,
    );
  }

  void _drawRosaryBead(
    Canvas canvas,
    Offset center, {
    required double radius,
    required bool active,
    required bool completed,
  }) {
    final baseColor = active
        ? AppTheme.goldLight
        : completed
            ? AppTheme.gold
            : AppTheme.muted.withValues(alpha: 0.52);

    if (active) {
      canvas.drawCircle(
        center,
        radius + 4.5,
        Paint()
          ..color = AppTheme.gold.withValues(alpha: 0.34)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 7),
      );
    }

    final shader = RadialGradient(
      center: const Alignment(-0.32, -0.38),
      colors: active
          ? [Colors.white, AppTheme.goldLight, AppTheme.goldDeep]
          : completed
              ? [AppTheme.goldLight, AppTheme.gold, AppTheme.goldDeep]
              : [
                  AppTheme.card,
                  AppTheme.muted.withValues(alpha: 0.38),
                  AppTheme.muted.withValues(alpha: 0.72),
                ],
    ).createShader(Rect.fromCircle(center: center, radius: radius));

    canvas.drawCircle(center, radius, Paint()..shader = shader);
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = active ? 1.35 : 0.8
        ..color = baseColor,
    );
  }

  void _drawRosaryCross(
    Canvas canvas,
    Offset center, {
    required bool active,
    required bool completed,
  }) {
    final color = active
        ? AppTheme.goldLight
        : completed
            ? AppTheme.gold
            : AppTheme.muted.withValues(alpha: 0.70);

    if (active) {
      canvas.drawCircle(
        center,
        17,
        Paint()
          ..color = AppTheme.gold.withValues(alpha: 0.32)
          ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 9),
      );
    }

    final paint = Paint()
      ..color = color
      ..strokeWidth = 3.6
      ..strokeCap = StrokeCap.round
      ..style = PaintingStyle.stroke;
    final cross = Path()
      ..moveTo(center.dx, center.dy - 13)
      ..lineTo(center.dx, center.dy + 12)
      ..moveTo(center.dx - 8, center.dy - 4)
      ..lineTo(center.dx + 8, center.dy - 4);
    canvas.drawPath(cross, paint);
    canvas.drawCircle(
      center,
      2.2,
      Paint()..color = color.withValues(alpha: 0.85),
    );
  }

  @override
  bool shouldRepaint(covariant _RosaryFramePainter oldDelegate) =>
      oldDelegate.stepIndex != stepIndex ||
      oldDelegate.currentDecade != currentDecade ||
      oldDelegate.completedBeads != completedBeads ||
      oldDelegate.activeBead != activeBead ||
      oldDelegate.allCompleted != allCompleted;
}

class _RosaryFixedControls extends StatelessWidget {
  const _RosaryFixedControls({
    super.key,
    required this.stepIndex,
    required this.totalSteps,
    required this.isLast,
    required this.isIntentions,
    required this.onPrevious,
    required this.onNext,
  });

  final int stepIndex;
  final int totalSteps;
  final bool isLast;
  final bool isIntentions;
  final VoidCallback onPrevious;
  final VoidCallback onNext;

  @override
  Widget build(BuildContext context) {
    final progress = (stepIndex + 1) / totalSteps;
    return Container(
      decoration: BoxDecoration(
        color: AppTheme.card.withValues(alpha: 0.97),
        border: Border(
          top: BorderSide(
            color: AppTheme.gold.withValues(alpha: 0.34),
            width: 0.8,
          ),
        ),
        boxShadow: [
          BoxShadow(
            color: AppTheme.wine.withValues(alpha: 0.16),
            blurRadius: 20,
            offset: const Offset(0, -5),
          ),
        ],
      ),
      child: SafeArea(
        top: false,
        child: Padding(
          padding: const EdgeInsets.fromLTRB(13, 5, 13, 5),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Text(
                    'ETAPA ${stepIndex + 1} DE $totalSteps',
                    style: TextStyle(
                      color: AppTheme.muted,
                      fontWeight: FontWeight.w800,
                      fontSize: 9,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const Spacer(),
                  Text(
                    '${(progress * 100).round()}%',
                    style: TextStyle(
                      color: AppTheme.goldDeep,
                      fontWeight: FontWeight.w900,
                      fontSize: 10,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 4),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0, end: progress),
                  duration: const Duration(milliseconds: 350),
                  curve: Curves.easeOutCubic,
                  builder: (context, value, child) => LinearProgressIndicator(
                    value: value,
                    minHeight: 2,
                    backgroundColor: AppTheme.gold.withValues(alpha: 0.16),
                    color: AppTheme.goldDeep,
                  ),
                ),
              ),
              const SizedBox(height: 5),
              Row(
                children: [
                  SizedBox(
                    width: 112,
                    child: OutlinedButton.icon(
                      key: const ValueKey('rosary-previous-fixed'),
                      onPressed: stepIndex == 0 ? null : onPrevious,
                      icon: const Icon(Icons.chevron_left_rounded, size: 18),
                      label: const Text('Anterior'),
                      style: OutlinedButton.styleFrom(
                        minimumSize: const Size(0, 36),
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        textStyle: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 7),
                  Expanded(
                    child: FilledButton.icon(
                      key: const ValueKey('rosary-next-fixed'),
                      onPressed: onNext,
                      icon: Icon(
                        isLast
                            ? Icons.check_circle_rounded
                            : Icons.arrow_forward_rounded,
                        size: 18,
                      ),
                      label: Text(
                        isLast
                            ? 'Concluir terço'
                            : isIntentions
                                ? 'Começar o Pai-Nosso'
                                : 'Próxima oração',
                      ),
                      style: FilledButton.styleFrom(
                        minimumSize: const Size(0, 46),
                        padding: const EdgeInsets.symmetric(horizontal: 12),
                        textStyle: const TextStyle(
                          fontSize: 12,
                          fontWeight: FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _RosaryCompleted extends StatelessWidget {
  const _RosaryCompleted({
    super.key,
    required this.count,
    required this.onClose,
  });

  final int count;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 100, 24, 28),
        child: Container(
          padding: const EdgeInsets.fromLTRB(23, 28, 23, 25),
          decoration: BoxDecoration(
            color: AppTheme.card,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: AppTheme.gold.withValues(alpha: 0.56)),
            boxShadow: [
              BoxShadow(
                color: AppTheme.wine.withValues(alpha: 0.18),
                blurRadius: 30,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: Column(
            children: [
              Container(
                width: 74,
                height: 74,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppTheme.gold.withValues(alpha: 0.16),
                  border: Border.all(color: AppTheme.goldDeep, width: 1.2),
                ),
                child: Icon(
                  Icons.auto_awesome_rounded,
                  color: AppTheme.goldDeep,
                  size: 38,
                ),
              ),
              const SizedBox(height: 17),
              Text(
                'Terço concluído',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 10),
              Text(
                'Que a contemplação dos mistérios acompanhe sua vida e conduza você a Cristo.',
                textAlign: TextAlign.justify,
                style: TextStyle(
                  color: AppTheme.ink,
                  fontSize: 15,
                  height: 1.65,
                ),
              ),
              const SizedBox(height: 14),
              Text(
                'Terços registrados hoje: $count',
                style: TextStyle(
                  color: AppTheme.goldDeep,
                  fontWeight: FontWeight.w800,
                ),
              ),
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: FilledButton.icon(
                  onPressed: onClose,
                  icon: const Icon(Icons.check_rounded),
                  label: const Text('Concluir'),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
