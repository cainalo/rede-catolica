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
import '../widgets/floating_header.dart';
import '../widgets/immersive_reading.dart';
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
  
  RosarySet get _todaySet => rosarySetFor(DateTime.now());

  @override
  void initState() {
    super.initState();
   }

  @override
  void dispose() {
     super.dispose();
  }

  List<_RosaryStep> _stepsFor(RosarySet set) {
    var activeMysteryIndex = -1;
    final source = buildRosarySequence(set);
    final result = <_RosaryStep>[];

    for (var index = 0; index < source.length; index++) {
      final step = source[index];
      if (step.type == RosaryStepType.mystery &&
          step.mysteryNumber != null) {
        activeMysteryIndex = step.mysteryNumber! - 1;
      } else if (step.mysteryNumber != null) {
        activeMysteryIndex = step.mysteryNumber! - 1;
      }

      final mysteryIndex =
          activeMysteryIndex < 0 ? null : activeMysteryIndex;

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

      result.add(_RosaryStep(
        id: 'rosary-step-$index',
        title: step.type == RosaryStepType.mystery
            ? '${step.mysteryNumber}º mistério · ${step.mystery?.title ?? step.title}'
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
        artwork: mysteryIndex == null
            ? null
            : rosaryArtworkFor(set.id, mysteryIndex),
      ));
    }

    return result;
  }

  Future<void> _advance(List<_RosaryStep> steps) async {
    if (_completed) {
      Navigator.of(context).pop();
      return;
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

  Future<void> _jumpToBead(
    List<_RosaryStep> steps,
    Offset position,
    Size size,
  ) async {
    if (_completed) return;
    final target = _stepIndexForRosaryBead(size, position, steps);
    if (target == null || target == _stepIndex) return;

    if (!mounted) return;
    HapticFeedback.selectionClick();
    setState(() {
      _stepIndex = target;
      _showLatin = false;
    });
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
      backgroundColor: AppTheme.darkPaper,
      body: Stack(
        fit: StackFit.expand,
        children: [
          const CathedralBackdrop(),
          Positioned.fill(
            child: AnimatedSwitcher(
              duration: const Duration(milliseconds: 520),
              switchInCurve: Curves.easeOutCubic,
              switchOutCurve: Curves.easeInCubic,
              layoutBuilder: (currentChild, previousChildren) => Stack(
                fit: StackFit.expand,
                children: [
                  ...previousChildren,
                  if (currentChild != null) currentChild,
                ],
              ),
              child: current.artwork == null
                  ? const SizedBox.expand(
                      key: ValueKey('rosary-original-background'),
                    )
                  : _RosaryArtworkBackground(
                      key: ValueKey(current.artwork!.imageUrl),
                      artwork: current.artwork!,
                    ),
            ),
          ),
          SafeArea(
            child: _completed
                ? _RosaryCompleted(
                    key: const ValueKey('rosary-completed'),
                    count: widget.store.rosaryCount,
                    onClose: () => Navigator.of(context).pop(),
                  )
                : _RosaryStepBody(
                    set: set,
                    steps: steps,
                    onBeadTap: (position, size) =>
                        _jumpToBead(steps, position, size),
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
                    intentions: widget.store.intentions,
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
          if (!_completed)
            Positioned(
              top: 0,
              left: 8,
              child: SafeArea(
                child: FloatingHeaderButton(
                  icon: Icons.arrow_back_rounded,
                  tooltip: 'Voltar',
                  onPressed: () => Navigator.of(context).pop(),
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
    required this.set,
    required this.steps,
    required this.onBeadTap,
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
    required this.intentions,
    required this.onLatinChanged,
    required this.onOpenScripture,
    required this.onPrevious,
    required this.onNext,
    required this.activeBead,
  });

  final RosarySet set;
  final List<_RosaryStep> steps;
  final void Function(Offset position, Size size) onBeadTap;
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
  final List<PrayerIntention> intentions;
  final ValueChanged<bool> onLatinChanged;
  final ValueChanged<String> onOpenScripture;
  final VoidCallback onPrevious;
  final VoidCallback onNext;
  final int? activeBead;

  @override
  Widget build(BuildContext context) {
    final isMeditation = current.kind == _RosaryStepKind.meditation;
    final isIntentions = current.kind == _RosaryStepKind.intentions;
    final overImage = current.artwork != null;
    final isFinalSign = current.kind == _RosaryStepKind.closing &&
        current.title == 'Sinal da Cruz';
    final progress = ((stepIndex + 1) / totalSteps * 100).round();
    final themeLightMode = AppTheme.lightModeEnabled;
    final lightMode = themeLightMode && !themeLightMode;

    Widget prayerContent() {
      if (isMeditation && current.artwork != null) {
        return _RosaryMysteryCard(
          current: current,
          artwork: current.artwork!,
          onOpenScripture: onOpenScripture,
        );
      }
      if (isIntentions) {
        return _RosaryIntentionsList(
          intentions: intentions,
          overImage: overImage,
        );
      }
      return _RosaryPrayerCard(
        current: current,
        displayedText: displayedText,
        showLatin: showLatin,
        overImage: overImage,
        onLatinChanged: onLatinChanged,
      );
    }

    return LayoutBuilder(
      builder: (context, constraints) {
        final drawingSize = constraints.biggest;
        return Stack(
      fit: StackFit.expand,
      children: [
        Positioned.fill(
          child: GestureDetector(
            key: const ValueKey('rosary-bead-tap-layer'),
            behavior: HitTestBehavior.translucent,
            onTapUp: (details) =>
                onBeadTap(details.localPosition, drawingSize),
            child: CustomPaint(
              key: const ValueKey('rosary-fixed-drawing'),
              painter: _RosaryFramePainter(
                stepIndex: stepIndex,
                currentDecade: currentDecade,
                completedBeads: completedBeads,
                activeBead: activeBead,
                allCompleted: completeBeads,
                isFinalSign: isFinalSign,
                isPaterPrayer: current.prayerId == 'pai-nosso',
              ),
            ),
          ),
        ),
        Padding(
          // O cabeçalho fica acima da moldura. A área da oração termina
          // antes do cordão inferior, deixando livre o trecho da cruz.
          padding: const EdgeInsets.fromLTRB(28, 9, 28, 270),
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
                      color: lightMode ? AppTheme.crimson : AppTheme.goldLight,
                      fontSize: 12,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.45,
                      shadows: lightMode
                          ? const []
                          : const [Shadow(color: Colors.black54, blurRadius: 8)],
                    ),
                  ),
                  const SizedBox(height: 5),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        'ETAPA ${stepIndex + 1} DE $totalSteps',
                        style: TextStyle(
                          color: overImage && !lightMode
                              ? Colors.white70
                              : AppTheme.darkInk.withValues(alpha: 0.84),
                          fontSize: 8,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.0,
                        ),
                      ),
                      const SizedBox(width: 8),
                      Text(
                        '$progress%',
                        style: TextStyle(
                          color: lightMode ? AppTheme.crimson : AppTheme.goldLight,
                          fontSize: 8,
                          fontWeight: FontWeight.w900,
                          shadows: lightMode
                              ? const []
                              : const [Shadow(color: Colors.black54, blurRadius: 6)],
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(bottom: 0),
                  child: Center(
                    child: AnimatedSwitcher(
                      duration: const Duration(milliseconds: 360),
                      switchInCurve: Curves.easeOutCubic,
                      switchOutCurve: Curves.easeInCubic,
                      transitionBuilder: (child, animation) {
                        final incoming =
                            animation.status != AnimationStatus.reverse;
                        final direction = incoming ? 1.0 : -1.0;
                        final curved = CurvedAnimation(
                          parent: animation,
                          curve: Curves.easeInOutCubic,
                        );
                        return ClipRect(
                          child: FadeTransition(
                            opacity: curved,
                            child: SlideTransition(
                              position: Tween<Offset>(
                                begin: Offset(0, direction),
                                end: Offset.zero,
                              ).animate(curved),
                              child: child,
                            ),
                          ),
                        );
                      },
                      child: SizedBox(
                        key: ValueKey(current.id),
                        width: double.infinity,
                        child: prayerContent(),
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
        LayoutBuilder(
          builder: (context, constraints) {
            const buttonSize = 60.0;
            const buttonBottom = 72.0;
            final leftCenter = constraints.maxWidth * 0.25;
            final rightCenter = constraints.maxWidth * 0.75;
            return Stack(
              fit: StackFit.expand,
              children: [
                Positioned(
                  left: leftCenter - buttonSize / 2,
                  bottom: buttonBottom,
                  child: _RosaryNavigationButton(
                    key: const ValueKey('rosary-previous'),
                    tooltip: 'Oração anterior',
                    icon: Icons.chevron_left_rounded,
                    enabled: canGoPrevious,
                    onPressed: onPrevious,
                  ),
                ),
                Positioned(
                  left: rightCenter - buttonSize / 2,
                  bottom: buttonBottom,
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
          },
        ),
      ],
        );
      },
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
        color: AppTheme.darkCard.withValues(alpha: 0.94),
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
            width: 60,
            height: 60,
            child: Icon(
              icon,
              size: 30,
              color: enabled ? AppTheme.goldLight : AppTheme.darkMuted,
            ),
          ),
        ),
      ),
    );
  }
}

class _RosaryArtworkBackground extends StatelessWidget {
  const _RosaryArtworkBackground({
    super.key,
    required this.artwork,
  });

  final RosaryArtwork artwork;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        CachedNetworkImage(
          imageUrl: artwork.imageUrl,
          fit: BoxFit.cover,
          memCacheWidth: 1440,
          placeholder: (context, url) => const ColoredBox(color: AppTheme.wine),
          errorWidget: (context, url, error) =>
              const ColoredBox(color: AppTheme.wine),
        ),
        ColoredBox(
          color: const Color(0x38000000),
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: const [
                  Color(0xA6000000),
                  Color(0x55000000),
                  Color(0x70000000),
                  Color(0xB8000000),
                ],
              stops: const [0, 0.25, 0.72, 1],
            ),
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
    required this.overImage,
    required this.onLatinChanged,
  });

  final _RosaryStep current;
  final String displayedText;
  final bool showLatin;
  final bool overImage;
  final ValueChanged<bool> onLatinChanged;

  @override
  Widget build(BuildContext context) {
    final themeLightMode = AppTheme.lightModeEnabled;
    final lightMode = themeLightMode && !themeLightMode;
    final prayerAccent = lightMode
        ? AppTheme.crimson
        : overImage
            ? AppTheme.goldLight
            : AppTheme.goldDeep;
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
                        color: lightMode ? AppTheme.crimson : AppTheme.goldLight,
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
                          Icon(Icons.translate_rounded, size: 13, color: prayerAccent),
                          const SizedBox(width: 5),
                          Text(
                            showLatin ? 'LATIM' : 'PORTUGUÊS',
                            style: TextStyle(color: prayerAccent, fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 0.65),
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
                      color: lightMode ? AppTheme.crimson : AppTheme.goldLight,
                      fontFamily: 'Georgia',
                      fontSize: 13,
                      height: 1.42,
                      fontStyle: FontStyle.italic,
                    ),
                  ),
                ],
                const SizedBox(height: 15),
                JustifiedLastLineText(
                  displayedText,
                  style: TextStyle(
                    fontFamily: 'Georgia',
                    fontSize: textSize,
                    height: 1.52,
                    color: overImage && !lightMode ? Colors.white : AppTheme.darkInk,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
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
    final themeLightMode = AppTheme.lightModeEnabled;
    final lightMode = themeLightMode && !themeLightMode;
    final accent = lightMode ? AppTheme.crimson : AppTheme.goldLight;
    final readingText = lightMode ? AppTheme.darkInk : Colors.white;

    return LayoutBuilder(
      builder: (context, constraints) => Center(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 8),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: SizedBox(
              width: math.min(340.0, constraints.maxWidth - 16),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    current.title,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: accent,
                      fontFamily: 'Georgia',
                      fontWeight: FontWeight.w700,
                      fontSize: 23,
                      height: 1.16,
                      shadows: lightMode
                          ? const []
                          : const [Shadow(color: Colors.black, blurRadius: 12)],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    current.scripture ?? '',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: accent,
                      fontWeight: FontWeight.w900,
                      fontSize: 11,
                      letterSpacing: 0.5,
                      shadows: lightMode
                          ? const []
                          : const [Shadow(color: Colors.black, blurRadius: 8)],
                    ),
                  ),
                  const SizedBox(height: 14),
                  Text(
                    current.portuguese,
                    textAlign: TextAlign.justify,
                    style: TextStyle(
                      color: readingText,
                      fontFamily: 'Georgia',
                      fontSize: meditationSize,
                      height: 1.48,
                      shadows: lightMode
                          ? const []
                          : const [Shadow(color: Colors.black, blurRadius: 8)],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Obra: ${artwork.artist}',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: accent,
                      fontSize: 9.5,
                      fontWeight: FontWeight.w700,
                      letterSpacing: 0.3,
                      shadows: lightMode
                          ? const []
                          : const [Shadow(color: Colors.black, blurRadius: 8)],
                    ),
                  ),
                  TextButton.icon(
                    onPressed: current.scripture == null
                        ? null
                        : () => onOpenScripture(current.scripture!),
                    icon: const Icon(Icons.menu_book_rounded, size: 15),
                    label: const Text('Ler passagem bíblica'),
                    style: TextButton.styleFrom(
                      foregroundColor: readingText,
                      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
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
    );
  }
}

class _RosaryIntentionsList extends StatelessWidget {
  const _RosaryIntentionsList({
    required this.intentions,
    required this.overImage,
  });

  final List<PrayerIntention> intentions;
  final bool overImage;

  String _ordinal(int index) {
    const names = [
      'PRIMEIRA INTENÇÃO',
      'SEGUNDA INTENÇÃO',
      'TERCEIRA INTENÇÃO',
      'QUARTA INTENÇÃO',
      'QUINTA INTENÇÃO',
      'SEXTA INTENÇÃO',
      'SÉTIMA INTENÇÃO',
      'OITAVA INTENÇÃO',
      'NONA INTENÇÃO',
      'DÉCIMA INTENÇÃO',
    ];
    return index < names.length ? names[index] : '${index + 1}ª INTENÇÃO';
  }

  @override
  Widget build(BuildContext context) {
    final color = overImage ? Colors.white : AppTheme.darkInk;
    final muted = overImage ? Colors.white70 : AppTheme.darkMuted;
    final accent = overImage ? AppTheme.goldLight : AppTheme.goldDeep;

    return LayoutBuilder(
      builder: (context, constraints) {
        final content = Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Intenções de oração',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                    color: accent,
                    fontSize: 22,
                  ),
            ),
            const SizedBox(height: 8),
            Text(
              'Apresente ao Senhor cada pessoa e necessidade que você confiou a este terço.',
              textAlign: TextAlign.center,
              style: TextStyle(
                color: muted,
                fontFamily: 'Georgia',
                fontSize: 12.5,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 13),
            if (intentions.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 14),
                child: Text(
                  'Nenhuma intenção foi cadastrada. Você pode adicioná-las na seção Orações.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: muted,
                    fontFamily: 'Georgia',
                    fontSize: 14,
                    height: 1.5,
                    fontStyle: FontStyle.italic,
                  ),
                ),
              )
            else
              for (var index = 0; index < intentions.length; index++) ...[
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 7),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        _ordinal(index),
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: accent,
                          fontSize: 9,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1.25,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        intentions[index].text,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: color,
                          fontFamily: 'Georgia',
                          fontSize: 16,
                          height: 1.45,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),
                ),
                if (index < intentions.length - 1)
                  Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    child: Container(
                      width: 34,
                      height: 1,
                      color: accent.withValues(alpha: 0.6),
                    ),
                  ),
              ],
          ],
        );

        return SizedBox(
          width: constraints.maxWidth,
          child: FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.center,
            child: SizedBox(
              width: constraints.maxWidth,
              child: content,
            ),
          ),
        );
      },
    );
  }
}

int? _stepIndexForRosaryBead(
  Size size,
  Offset tap,
  List<_RosaryStep> steps,
) {
  final centerX = size.width / 2;
  const top = 101.0;
  const tailReserve = 278.0;
  final left = 19.0;
  final right = size.width - 19.0;
  final bottom = math.max(top + 190, size.height - tailReserve);
  final radius = math.min(26.0, (right - left) * 0.12);

  final path = Path()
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
  final metric = path.computeMetrics().first;
  final decadeSpan = metric.length / 5;

  final targets = <({Offset center, int stepIndex, double hitRadius})>[];

  void addTarget(Offset center, int? stepIndex, {double hitRadius = 16}) {
    if (stepIndex == null || stepIndex < 0) return;
    targets.add((
      center: center,
      stepIndex: stepIndex,
      hitRadius: hitRadius,
    ));
  }

  int? prayerIndex({
    required String prayerId,
    int? mysteryIndex,
    int? aveTotal,
    int? aveNumber,
  }) {
    final index = steps.indexWhere((step) =>
        step.prayerId == prayerId &&
        step.mysteryIndex == mysteryIndex &&
        (aveTotal == null || step.aveMariaTotal == aveTotal) &&
        (aveNumber == null || step.aveNumber == aveNumber));
    return index < 0 ? null : index;
  }

  int? meditationIndex(int number) {
    final index = steps.indexWhere((step) =>
        step.kind == _RosaryStepKind.meditation &&
        step.mysteryIndex == number - 1);
    return index < 0 ? null : index;
  }

  // Cruz, Pai-Nosso inicial e as três Ave-Marias de preparação.
  final openingSign = steps.indexWhere(
    (step) => step.title == 'Sinal da Cruz',
  );
  addTarget(
    Offset(centerX, size.height - 44),
    openingSign < 0 ? null : openingSign,
    hitRadius: 22,
  );
  addTarget(
    Offset(centerX, size.height - 100),
    prayerIndex(prayerId: 'pai-nosso'),
    hitRadius: 20,
  );

  const initialAveOffsets = [139.0, 167.0, 195.0];
  for (var index = 0; index < initialAveOffsets.length; index++) {
    addTarget(
      Offset(centerX, size.height - initialAveOffsets[index]),
      prayerIndex(
        prayerId: 'ave-maria',
        aveTotal: 3,
        aveNumber: index + 1,
      ),
      hitRadius: 15,
    );
  }

  addTarget(
    Offset(centerX, size.height - 234),
    prayerIndex(prayerId: 'pai-nosso', mysteryIndex: 0),
    hitRadius: 20,
  );

  // As cinquenta contas pequenas levam diretamente à Ave-Maria escolhida.
  for (var decade = 0; decade < 5; decade++) {
    final startDistance = decadeSpan * decade;
    for (var bead = 1; bead <= 10; bead++) {
      final distance = startDistance + decadeSpan * (bead + 0.5) / 12;
      final point = metric.getTangentForOffset(distance)!.position;
      addTarget(
        point,
        prayerIndex(
          prayerId: 'ave-maria',
          mysteryIndex: decade,
          aveTotal: 10,
          aveNumber: bead,
        ),
        hitRadius: 15,
      );
    }

    // As contas grandes entre as dezenas abrem o mistério seguinte.
    if (decade < 4) {
      final distance = decadeSpan * (decade + 1);
      final point = metric.getTangentForOffset(distance)!.position;
      addTarget(point, meditationIndex(decade + 2), hitRadius: 21);
    }
  }

  // A medalha no alto do laço abre a meditação do primeiro mistério.
  addTarget(
    Offset(centerX, bottom),
    meditationIndex(1),
    hitRadius: 22,
  );

  var nearestIndex = -1;
  var nearestDistance = double.infinity;
  for (final target in targets) {
    final distance = (target.center - tap).distance;
    if (distance <= target.hitRadius && distance < nearestDistance) {
      nearestDistance = distance;
      nearestIndex = target.stepIndex;
    }
  }
  return nearestIndex < 0 ? null : nearestIndex;
}

class _RosaryFramePainter extends CustomPainter {
  const _RosaryFramePainter({
    required this.stepIndex,
    required this.currentDecade,
    required this.completedBeads,
    required this.activeBead,
    required this.allCompleted,
    required this.isFinalSign,
    required this.isPaterPrayer,
  });

  final int stepIndex;
  final int? currentDecade;
  final int completedBeads;
  final int? activeBead;
  final bool allCompleted;
  final bool isFinalSign;
  final bool isPaterPrayer;

  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width / 2;
    const top = 101.0;
    const tailReserve = 278.0;
    final left = 19.0;
    final right = size.width - 19.0;
    final bottom = math.max(top + 190, size.height - tailReserve);
    final radius = math.min(26.0, (right - left) * 0.12);

    final cord = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.45
      ..strokeCap = StrokeCap.round
      ..color = AppTheme.gold.withValues(alpha: 0.64);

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

    // Cada trecho começa e termina em uma conta grande (ou no entremeio).
    // As dez Ave-Marias ocupam o centro do trecho com folgas iguais nas pontas:
    // o Pai-Nosso fica à mesma distância da primeira e da décima Ave-Maria.
    for (var decade = 0; decade < 5; decade++) {
      final startDistance = decadeSpan * decade;

      for (var bead = 1; bead <= 10; bead++) {
        final distance =
            startDistance + decadeSpan * (bead + 0.5) / 12;
        final point = metric.getTangentForOffset(distance)!.position;
        final globalBead = decade * 10 + bead;
        _drawRosaryBead(
          canvas,
          point,
          radius: 7.2,
          active: !allCompleted && activeBead == globalBead,
          completed: allCompleted || globalBead <= completedBeads,
        );
      }

      // O entremeio substitui a quinta conta grande. Só existem quatro
      // Pai-Nossos ao redor do laço: após as dezenas 1, 2, 3 e 4.
      if (decade < 4) {
        final anchorDistance = decadeSpan * (decade + 1);
        final anchor = metric.getTangentForOffset(anchorDistance)!.position;
        final targetBeadCount = (decade + 1) * 10;
        _drawRosaryBead(
          canvas,
          anchor,
          radius: 10.8,
          active: !allCompleted &&
              isPaterPrayer &&
              currentDecade == decade + 1 &&
              completedBeads >= targetBeadCount,
          completed: allCompleted || completedBeads >= targetBeadCount,
        );
      }
    }

    // Corrente inicial, de baixo para cima: cruz, Pai-Nosso, três Ave-Marias,
    // Pai-Nosso (primeira dezena) e entremeio. O desenho respira em ambas
    // as extremidades e não encosta na borda física do telefone.
    final crossCenter = Offset(centerX, size.height - 44);
    final openingPater = Offset(centerX, size.height - 100);
    final firstAve = Offset(centerX, size.height - 139);
    final secondAve = Offset(centerX, size.height - 167);
    final thirdAve = Offset(centerX, size.height - 195);
    final firstMysteryPater = Offset(centerX, size.height - 234);
    final medallion = Offset(centerX, bottom);

    final initialCord = Path()
      ..moveTo(medallion.dx, medallion.dy)
      ..lineTo(firstMysteryPater.dx, firstMysteryPater.dy)
      ..lineTo(thirdAve.dx, thirdAve.dy)
      ..lineTo(secondAve.dx, secondAve.dy)
      ..lineTo(firstAve.dx, firstAve.dy)
      ..lineTo(openingPater.dx, openingPater.dy)
      ..lineTo(crossCenter.dx, crossCenter.dy - 13);
    canvas.drawPath(initialCord, cord);

    _drawRosaryBead(
      canvas,
      openingPater,
      radius: 10.8,
      active: stepIndex == 2,
      completed: allCompleted || stepIndex > 2,
    );

    final initialAves = [firstAve, secondAve, thirdAve];
    for (var index = 0; index < initialAves.length; index++) {
      _drawRosaryBead(
        canvas,
        initialAves[index],
        radius: 7.2,
        active: stepIndex == index + 3,
        completed: allCompleted || stepIndex > index + 3,
      );
    }

    _drawRosaryBead(
      canvas,
      firstMysteryPater,
      radius: 10.8,
      active: isPaterPrayer && currentDecade == 1,
      completed: allCompleted || stepIndex > 11,
    );

    _drawRosaryMedallion(
      canvas,
      medallion,
      active: currentDecade == 1 && !allCompleted,
      completed: allCompleted || (currentDecade != null && currentDecade! > 1),
    );

    _drawRosaryCross(
      canvas,
      crossCenter,
      active: stepIndex <= 1 || isFinalSign,
      completed: allCompleted || (stepIndex > 1 && !isFinalSign),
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
            : AppTheme.darkMuted.withValues(alpha: 0.72);
    canvas.drawCircle(
      center,
      13.2,
      Paint()..color = AppTheme.gold.withValues(alpha: active ? 0.24 : 0.12),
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
    canvas.drawLine(center.translate(-4, 0), center.translate(4, 0), mark);
    canvas.drawLine(center.translate(0, -4), center.translate(0, 4), mark);
  }

  void _drawRosaryBead(
    Canvas canvas,
    Offset center, {
    required double radius,
    required bool active,
    required bool completed,
  }) {
    // "Concluída" tem precedência sobre a etapa atual: uma conta que já foi
    // rezada nunca volta a ficar cinza ao mudar da dezena seguinte.
    final baseColor = active
        ? AppTheme.goldLight
        : completed
            ? AppTheme.gold
            : AppTheme.darkMuted.withValues(alpha: 0.52);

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
                  AppTheme.darkCard,
                  AppTheme.darkMuted.withValues(alpha: 0.38),
                  AppTheme.darkMuted.withValues(alpha: 0.72),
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
            : AppTheme.darkMuted.withValues(alpha: 0.70);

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
      oldDelegate.allCompleted != allCompleted ||
      oldDelegate.isFinalSign != isFinalSign ||
      oldDelegate.isPaterPrayer != isPaterPrayer;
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
            color: AppTheme.darkCard,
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
                  color: AppTheme.darkInk,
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
