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
                      totalSteps: total,
                      currentDecade: currentDecade,
                      completedBeads: current.completedBeads,
                      completeBeads: completeBeads,
                      showLatin: _showLatin,
                      canGoPrevious: _stepIndex > 0,
                      isLast: _stepIndex == total - 1,
                      intentionController: _intentionController,
                      onLatinChanged: (value) =>
                          setState(() => _showLatin = value),
                      onOpenScripture: _openScripture,
                      onPrevious: _previous,
                      onNext: () => _advance(steps),
                      activeBead: current.aveMariaTotal == 10 &&
                              current.aveNumber != null &&
                              currentDecade != null
                          ? (currentDecade - 1) * 10 + current.aveNumber!
                          : null,
                    ),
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
    required this.totalSteps,
    required this.currentDecade,
    required this.completedBeads,
    required this.completeBeads,
    required this.showLatin,
    required this.canGoPrevious,
    required this.isLast,
    required this.intentionController,
    required this.onLatinChanged,
    required this.onOpenScripture,
    required this.onPrevious,
    required this.onNext,
    required this.activeBead,
  });

  final RosarySet set;
  final _RosaryStep current;
  final String displayedText;
  final int stepIndex;
  final int totalSteps;
  final int? currentDecade;
  final int completedBeads;
  final bool completeBeads;
  final bool showLatin;
  final bool canGoPrevious;
  final bool isLast;
  final TextEditingController intentionController;
  final ValueChanged<bool> onLatinChanged;
  final ValueChanged<String> onOpenScripture;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final int? activeBead;

  @override
  Widget build(BuildContext context) {
    final isMeditation = current.kind == _RosaryStepKind.meditation;
    final isIntentions = current.kind == _RosaryStepKind.intentions;
    final progress = ((stepIndex + 1) / totalSteps * 100).round();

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
          // Reserva a parte inferior para a corrente inicial, a cruz e os
          // dois controles laterais. Nenhum elemento cobre as contas.
          padding: const EdgeInsets.fromLTRB(42, 13, 42, 218),
          child: Column(
            children: [
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    set.title,
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      color: AppTheme.goldLight,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.45,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    'ETAPA ${stepIndex + 1} DE $totalSteps',
                    style: TextStyle(
                      color: AppTheme.ink.withValues(alpha: 0.78),
                      fontSize: 8,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.0,
                    ),
                  ),
                  Text(
                    '$progress%',
                    style: TextStyle(
                      color: AppTheme.goldLight,
                      fontSize: 8,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 9),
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
        Positioned(
          left: 5,
          bottom: 1,
          child: _RosaryNavigationButton(
            key: const ValueKey('rosary-previous'),
            tooltip: 'Oração anterior',
            icon: Icons.chevron_left_rounded,
            enabled: canGoPrevious,
            onPressed: onPrevious,
          ),
        ),
        Positioned(
          right: 5,
          bottom: 1,
          child: _RosaryNavigationButton(
            key: const ValueKey('rosary-next'),
            tooltip: isLast ? 'Concluir terço' : 'Próxima oração',
            icon: isLast ? Icons.check_rounded : Icons.chevron_right_rounded,
            enabled: true,
            onPressed: onNext,
          ),
        ),
      ],
    );
  }
}

class _RosaryNavigationButton extends StatelessWidget {
  const _RosaryNavigationButton({
    super.key,
    required this.tooltip,
    required this.icon,
    required this.enabled,
    required this.onPressed,
  });

  final String tooltip;
  final IconData icon;
  final bool enabled;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: tooltip,
      child: Material(
        color: AppTheme.card.withValues(alpha: 0.94),
        shape: CircleBorder(
          side: BorderSide(
            color: AppTheme.gold.withValues(alpha: enabled ? 0.72 : 0.28),
            width: 1,
          ),
        ),
        child: InkWell(
          customBorder: const CircleBorder(),
          onTap: enabled ? onPressed : null,
          child: SizedBox(
            width: 46,
            height: 46,
            child: Icon(
              icon,
              size: 25,
              color: enabled ? AppTheme.goldLight : AppTheme.muted,
            ),
          ),
        ),
      ),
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
                            showLatin ? 'LATIM' : 'PORTUGUÊS',
                            style: TextStyle(color: AppTheme.goldDeep, fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 0.65),
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
                if (current.intro != null) ...[
                  const SizedBox(height: 13),
                  Text(
                    current.intro!,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppTheme.goldLight,
                      fontFamily: 'Georgia',
                      fontSize: 13,
                      height: 1.42,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
                const SizedBox(height: 15),
                _JustifiedLastLineText(
                  displayedText,
                  style: TextStyle(fontFamily: 'Georgia', fontSize: textSize, height: 1.52, color: AppTheme.ink),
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
    // A quebra final explícita faz o Flutter justificar também a última
    // linha, sem removê-la do parágrafo nem renderizá-la separadamente.
    return Text(
      '${value.trimRight()}\n',
      textAlign: TextAlign.justify,
      softWrap: true,
      style: style,
    );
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
    const top = 62.0;
    const tailHeight = 218.0;
    final left = 20.0;
    final right = size.width - 20.0;
    final bottom = math.max(top + 190, size.height - tailHeight);
    final radius = math.min(28.0, (right - left) * 0.12);

    final cord = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.45
      ..strokeCap = StrokeCap.round
      ..color = AppTheme.gold.withValues(alpha: 0.62);

    // Percurso único: começa no entremeio inferior, contorna os quatro lados
    // e retorna ao mesmo ponto. Assim as cinco dezenas não ficam soltas.
    final loopPath = Path()
      ..moveTo(centerX, bottom)
      ..lineTo(left + radius, bottom)
      ..quadraticBezierTo(left, bottom, left, bottom - radius)
      ..lineTo(left, top + radius)
      ..quadraticBezierTo(left, top, left + radius, top)
      ..lineTo(right - radius, top)
      ..quadraticBezierTo(right, top, right, top + radius)
      ..lineTo(right, bottom - radius)
      ..quadraticBezierTo(right, bottom, right - radius, bottom)
      ..lineTo(centerX, bottom);
    canvas.drawPath(loopPath, cord);

    final metric = loopPath.computeMetrics().first;
    final decadeSpan = metric.length / 5;

    for (var decade = 0; decade < 5; decade++) {
      // O entremeio é o ponto zero. Cada dezena tem um Pai-Nosso grande,
      // seguido por dez Ave-Marias pequenas, antes da próxima dezena.
      final paterOffset = decadeSpan * (decade + 1 / 12);
      final paterPoint =
          metric.getTangentForOffset(paterOffset)!.position;
      final paterActive = !allCompleted &&
          currentDecade == decade + 1 &&
          activeBead == null;
      final paterDone =
          allCompleted || completedBeads >= (decade + 1) * 10;

      _drawRosaryBead(
        canvas,
        paterPoint,
        radius: 10.8,
        active: paterActive,
        completed: paterDone,
      );

      for (var bead = 1; bead <= 10; bead++) {
        final distance =
            decadeSpan * (decade + (bead + 1) / 12);
        final point = metric.getTangentForOffset(distance)!.position;
        final globalBead = decade * 10 + bead;
        _drawRosaryBead(
          canvas,
          point,
          radius: 7.4,
          active: !allCompleted && activeBead == globalBead,
          completed: allCompleted || globalBead <= completedBeads,
        );
      }
    }

    // Trecho inicial em ordem inversa de baixo para cima:
    // cruz, Pai-Nosso, três Ave-Marias, Pai-Nosso e entremeio.
    final crossCenter = Offset(centerX, size.height - 19);
    final firstPater = Offset(centerX, size.height - 61);
    final firstAve = Offset(centerX, size.height - 94);
    final secondAve = Offset(centerX, size.height - 124);
    final thirdAve = Offset(centerX, size.height - 154);
    final secondPater = Offset(centerX, size.height - 188);
    final medallion = Offset(centerX, bottom);

    final initialCord = Path()
      ..moveTo(medallion.dx, medallion.dy)
      ..lineTo(secondPater.dx, secondPater.dy)
      ..lineTo(thirdAve.dx, thirdAve.dy)
      ..lineTo(secondAve.dx, secondAve.dy)
      ..lineTo(firstAve.dx, firstAve.dy)
      ..lineTo(firstPater.dx, firstPater.dy)
      ..lineTo(crossCenter.dx, crossCenter.dy - 13);
    canvas.drawPath(initialCord, cord);

    _drawRosaryBead(
      canvas,
      firstPater,
      radius: 10.8,
      active: stepIndex == 2,
      completed: stepIndex > 2,
    );

    final initialAves = [firstAve, secondAve, thirdAve];
    for (var index = 0; index < initialAves.length; index++) {
      _drawRosaryBead(
        canvas,
        initialAves[index],
        radius: 7.4,
        active: stepIndex == index + 3,
        completed: stepIndex > index + 3,
      );
    }

    _drawRosaryBead(
      canvas,
      secondPater,
      radius: 10.8,
      active: stepIndex == 6,
      completed: stepIndex > 6,
    );

    _drawRosaryMedallion(
      canvas,
      medallion,
      active: stepIndex >= 7 && stepIndex <= 9,
      completed: allCompleted || stepIndex > 9,
    );

    _drawRosaryCross(
      canvas,
      crossCenter,
      active: stepIndex <= 1,
      completed: stepIndex > 1,
    );
  }

  void _drawRosaryMedallion(
    Canvas canvas,
    Offset center, {
    required bool active,
    required bool completed,
  }) {
    final color = active
        ? AppTheme.goldLight
        : completed
            ? AppTheme.gold
            : AppTheme.muted.withValues(alpha: 0.72);
    canvas.drawCircle(
      center,
      13.2,
      Paint()
        ..color = AppTheme.gold.withValues(alpha: active ? 0.24 : 0.12),
    );
    canvas.drawCircle(
      center,
      10.8,
      Paint()
        ..shader = RadialGradient(
          colors: [
            AppTheme.goldLight.withValues(alpha: 0.96),
            AppTheme.gold,
            AppTheme.goldPatina,
          ],
        ).createShader(Rect.fromCircle(center: center, radius: 10.8)),
    );
    canvas.drawCircle(
      center,
      10.8,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.0
        ..color = color,
    );
    final mark = Paint()
      ..color = AppTheme.wine.withValues(alpha: 0.78)
      ..strokeWidth = 1.5
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(
      center.translate(-4, 0),
      center.translate(4, 0),
      mark,
    );
    canvas.drawLine(
      center.translate(0, -4),
      center.translate(0, 4),
      mark,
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
