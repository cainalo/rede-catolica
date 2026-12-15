import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../data/bible_canon.dart';
import '../data/prayer_content.dart';
import '../data/store.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/cathedral_decor.dart';
import '../widgets/floating_header.dart';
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

  String _mysteryImage(String setId, int index) {
    const images = <String, List<String>>{
      'gozosos': [
        'assets/images/capa-palavra.webp',
        'assets/images/capa-comunidade.webp',
        'assets/images/capa-amanhecer.webp',
        'assets/images/capa-igreja.webp',
        'assets/images/capa-palavra.webp',
      ],
      'luminosos': [
        'assets/images/capa-igreja.webp',
        'assets/images/capa-comunidade.webp',
        'assets/images/capa-palavra.webp',
        'assets/images/capa-amanhecer.webp',
        'assets/images/capa-velas.webp',
      ],
      'dolorosos': [
        'assets/images/capa-velas.webp',
        'assets/images/capa-igreja.webp',
        'assets/images/capa-palavra.webp',
        'assets/images/capa-comunidade.webp',
        'assets/images/capa-velas.webp',
      ],
      'gloriosos': [
        'assets/images/capa-amanhecer.webp',
        'assets/images/capa-igreja.webp',
        'assets/images/capa-oracao.webp',
        'assets/images/capa-velas.webp',
        'assets/images/capa-comunidade.webp',
      ],
    };
    final setImages = images[setId] ?? images['gozosos']!;
    return setImages[index.clamp(0, setImages.length - 1)];
  }

  IconData _mysteryIcon(String setId, int index) {
    const icons = <String, List<IconData>>{
      'gozosos': [
        Icons.mark_email_unread_rounded,
        Icons.volunteer_activism_rounded,
        Icons.child_friendly_rounded,
        Icons.church_rounded,
        Icons.menu_book_rounded,
      ],
      'luminosos': [
        Icons.water_drop_rounded,
        Icons.wine_bar_rounded,
        Icons.campaign_rounded,
        Icons.wb_twilight_rounded,
        Icons.bakery_dining_rounded,
      ],
      'dolorosos': [
        Icons.nightlight_round,
        Icons.healing_rounded,
        Icons.workspace_premium_rounded,
        Icons.add_road_rounded,
        Icons.add_rounded,
      ],
      'gloriosos': [
        Icons.wb_sunny_rounded,
        Icons.cloud_rounded,
        Icons.air_rounded,
        Icons.star_rounded,
        Icons.workspace_premium_rounded,
      ],
    };
    final setIcons = icons[setId] ?? icons['gozosos']!;
    return setIcons[index.clamp(0, setIcons.length - 1)];
  }

  List<_RosaryStep> _stepsFor(RosarySet set) {
    final steps = <_RosaryStep>[];

    void addCustom(
      String id,
      String title,
      String text, {
      String? intro,
      int? mysteryIndex,
      int? aveNumber,
      int completedBeads = 0,
      String? scripture,
      _RosaryStepKind kind = _RosaryStepKind.prayer,
    }) {
      steps.add(_RosaryStep(
        id: '${id}_${steps.length}',
        title: title,
        portuguese: text,
        intro: intro,
        scripture: scripture,
        mysteryIndex: mysteryIndex,
        aveNumber: aveNumber,
        completedBeads: completedBeads,
        kind: kind,
        image: mysteryIndex == null ? null : _mysteryImage(set.id, mysteryIndex),
        mysteryIcon: mysteryIndex == null ? null : _mysteryIcon(set.id, mysteryIndex),
        mysteryTitle: mysteryIndex == null ? null : set.mysteries[mysteryIndex].title,
        mysteryScripture: mysteryIndex == null ? null : set.mysteries[mysteryIndex].scripture,
      ));
    }

    void addClassic(
      String id,
      String title, {
      String? intro,
      int? mysteryIndex,
      int? aveNumber,
      int completedBeads = 0,
      _RosaryStepKind kind = _RosaryStepKind.prayer,
    }) {
      final prayer = classicPrayerById(id);
      steps.add(_RosaryStep(
        id: '${id}_${steps.length}',
        title: title,
        portuguese: prayer.body,
        latin: prayer.latin,
        intro: intro,
        mysteryIndex: mysteryIndex,
        aveNumber: aveNumber,
        completedBeads: completedBeads,
        kind: kind,
        image: mysteryIndex == null ? null : _mysteryImage(set.id, mysteryIndex),
        mysteryIcon: mysteryIndex == null ? null : _mysteryIcon(set.id, mysteryIndex),
        mysteryTitle: mysteryIndex == null ? null : set.mysteries[mysteryIndex].title,
        mysteryScripture: mysteryIndex == null ? null : set.mysteries[mysteryIndex].scripture,
      ));
    }

    const sinalDaCruz =
        'Em nome do Pai, e do Filho, e do Espírito Santo. Amém.';
    const oMeuJesus =
        'Ó meu Jesus, perdoai-nos e livrai-nos do fogo do inferno; levai as almas todas para o Céu e socorrei principalmente aquelas que mais precisarem.\n\nAbençoai o Santo Padre, o Papa, nosso bispo e todo o clero. Abençoai e santificai as nossas famílias e dai-nos a paz. Amém.';
    const imaculada =
        'Imaculada do Espírito Santo, pelo poder que o Eterno Pai te deu sobre os anjos e arcanjos, enviai fileiras de anjos com o chefe São Miguel Arcanjo para livrar-nos do maligno e curar-nos. Amém.';

    // Orações iniciais e as três Ave-Marias acompanhadas das invocações
    // do Angelus, na ordem informada pelo usuário.
    addCustom('opening-cross', 'Sinal da Cruz', sinalDaCruz);
    addClassic('credo', 'Creio em Deus — Credo');
    addClassic('pai-nosso', 'Pai-Nosso');
    const angelusVerses = [
      'O anjo anunciou a Maria e ela concebeu do Espírito Santo.',
      'Eis aqui a escrava do Senhor. Faça-se em mim segundo a vossa palavra.',
      'E o Verbo divino se fez carne e habitou entre nós.',
    ];
    for (var i = 0; i < 3; i++) {
      addClassic(
        'ave-maria',
        'Ave Maria · ${i + 1} de 3',
        intro: angelusVerses[i],
      );
    }
    addClassic('gloria', 'Glória ao Pai');
    addCustom('opening-fatima', 'Ó meu Jesus', oMeuJesus);
    addCustom('opening-imaculada', 'Imaculada do Espírito Santo', imaculada);

    for (var mysteryIndex = 0;
        mysteryIndex < set.mysteries.length;
        mysteryIndex++) {
      final mystery = set.mysteries[mysteryIndex];
      final image = _mysteryImage(set.id, mysteryIndex);
      final icon = _mysteryIcon(set.id, mysteryIndex);
      steps.add(_RosaryStep(
        id: 'mystery_${mysteryIndex + 1}',
        title: '${mysteryIndex + 1}º mistério · ${mystery.title}',
        portuguese: mystery.meditation,
        scripture: mystery.scripture,
        kind: _RosaryStepKind.meditation,
        mysteryIndex: mysteryIndex,
        completedBeads: mysteryIndex * 10,
        image: image,
        mysteryIcon: icon,
        mysteryTitle: mystery.title,
        mysteryScripture: mystery.scripture,
      ));

      // As intenções aparecem uma única vez: depois da apresentação do
      // primeiro mistério e imediatamente antes do primeiro Pai-Nosso.
      if (mysteryIndex == 0) {
        steps.add(_RosaryStep(
          id: 'intentions',
          title: 'Intenções deste terço',
          portuguese:
              'Apresente a Deus, em silêncio ou por escrito, as intenções pelas quais deseja oferecer este terço.',
          kind: _RosaryStepKind.intentions,
          mysteryIndex: mysteryIndex,
          completedBeads: 0,
          image: image,
          mysteryIcon: icon,
          mysteryTitle: mystery.title,
          mysteryScripture: mystery.scripture,
        ));
      }

      addClassic(
        'pai-nosso',
        'Pai-Nosso',
        mysteryIndex: mysteryIndex,
        completedBeads: mysteryIndex * 10,
      );
      for (var bead = 1; bead <= 10; bead++) {
        addClassic(
          'ave-maria',
          'Ave Maria · $bead de 10',
          mysteryIndex: mysteryIndex,
          aveNumber: bead,
          completedBeads: mysteryIndex * 10 + bead - 1,
        );
      }
      addClassic(
        'gloria',
        'Glória ao Pai',
        mysteryIndex: mysteryIndex,
        completedBeads: (mysteryIndex + 1) * 10,
      );
      addCustom(
        'fatima_${mysteryIndex + 1}',
        'Ó meu Jesus',
        oMeuJesus,
        mysteryIndex: mysteryIndex,
        completedBeads: (mysteryIndex + 1) * 10,
      );
      addCustom(
        'imaculada_${mysteryIndex + 1}',
        'Imaculada do Espírito Santo',
        imaculada,
        mysteryIndex: mysteryIndex,
        completedBeads: (mysteryIndex + 1) * 10,
      );
    }

    addCustom(
      'infinitas-gracas',
      'Infinitas graças vos damos',
      'Infinitas graças vos damos, soberana Rainha, pelos benefícios que todos os dias recebemos de vossas mãos liberais. Dignai-vos agora e para sempre tomar-nos debaixo do vosso poderoso amparo e, para mais vos obrigar, vos saudamos com uma Salve-Rainha.',
      kind: _RosaryStepKind.closing,
      completedBeads: 50,
    );
    addClassic(
      'salve-rainha',
      'Salve Rainha',
      completedBeads: 50,
      kind: _RosaryStepKind.closing,
    );
    addCustom(
      'providencia-santissima',
      'Providência Santíssima',
      'Providência Santíssima do Eterno Onipotente e misericordiosíssimo Deus, que tudo tendes providenciado, providenciareis para o nosso bem. Providenciai em todas as nossas necessidades, assim creio, assim espero. Seja sempre feita a vossa santíssima vontade. Amém.',
      kind: _RosaryStepKind.closing,
      completedBeads: 50,
    );

    return steps;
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
                            totalSteps: total,
                            currentDecade: currentDecade,
                            completedBeads: current.completedBeads,
                            completeBeads: completeBeads,
                            showLatin: _showLatin,
                            intentionController: _intentionController,
                            store: widget.store,
                            onLatinChanged: (value) =>
                                setState(() => _showLatin = value),
                            onOpenScripture: _openScripture,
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
          FloatingHeader(
            leading: FloatingHeaderButton(
              icon: Icons.arrow_back,
              tooltip: 'Voltar',
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ],
      ),
    );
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
    this.image,
    this.mysteryIcon,
    this.mysteryTitle,
    this.mysteryScripture,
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
  final String? image;
  final IconData? mysteryIcon;
  final String? mysteryTitle;
  final String? mysteryScripture;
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
    required this.intentionController,
    required this.store,
    required this.onLatinChanged,
    required this.onOpenScripture,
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
  final TextEditingController intentionController;
  final LocalStore store;
  final ValueChanged<bool> onLatinChanged;
  final ValueChanged<String> onOpenScripture;

  @override
  Widget build(BuildContext context) {
    final isMeditation = current.kind == _RosaryStepKind.meditation;
    final isIntentions = current.kind == _RosaryStepKind.intentions;
    final isClosing = current.kind == _RosaryStepKind.closing;

    return ListView(
      key: PageStorageKey<String>('rosary-step-$stepIndex'),
      padding: const EdgeInsets.fromLTRB(
        18,
        FloatingHeader.topPadding + 4,
        18,
        16,
      ),
      children: [
        const _RosaryHeading(),
        const SizedBox(height: 12),
        _RosarySetLine(set: set),
        const SizedBox(height: 14),
        if (current.image != null)
          _MysteryImageCard(
            image: current.image!,
            title: current.mysteryTitle ?? current.title,
            scripture: current.mysteryScripture ?? current.scripture,
            icon: current.mysteryIcon ?? Icons.auto_awesome_rounded,
            mysteryNumber: (current.mysteryIndex ?? 0) + 1,
            isMeditation: isMeditation,
            stepCaption: isMeditation ? null : current.title,
          ),
        if (current.image != null) const SizedBox(height: 14),
        _RosaryBeadMap(
          currentDecade: currentDecade,
          completedBeads: completedBeads,
          activeBead: current.aveNumber == null || currentDecade == null
              ? null
              : (currentDecade! - 1) * 10 + current.aveNumber!,
          allCompleted: completeBeads,
          currentDecadeLabel: currentDecade == null
              ? (completeBeads ? 'Cinco dezenas concluídas' : 'Orações iniciais')
              : 'Mistério $currentDecade de 5'
                  '${current.aveNumber == null ? '' : ' · Ave Maria ${current.aveNumber} de 10'}',
        ),
        const SizedBox(height: 14),
        Container(
          padding: const EdgeInsets.fromLTRB(19, 19, 19, 21),
          decoration: BoxDecoration(
            color: AppTheme.card,
            borderRadius: BorderRadius.circular(25),
            border: Border.all(color: AppTheme.border),
            boxShadow: [
              BoxShadow(
                color: AppTheme.wine.withValues(
                  alpha: AppTheme.lightModeEnabled ? 0.07 : 0.22,
                ),
                blurRadius: 24,
                offset: const Offset(0, 9),
              ),
              BoxShadow(
                color: AppTheme.gold.withValues(alpha: 0.055),
                blurRadius: 16,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                isMeditation
                    ? 'CONTEMPLAÇÃO DO MISTÉRIO'
                    : isIntentions
                        ? 'SILÊNCIO E OFERECIMENTO'
                        : isClosing
                            ? 'ORAÇÃO FINAL'
                            : current.intro == null
                                ? 'ORAÇÃO'
                                : 'ANGELUS',
                style: TextStyle(
                  color: AppTheme.goldDeep,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.6,
                  fontSize: 9.5,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                current.title,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              if (current.intro != null) ...[
                const SizedBox(height: 13),
                Container(
                  padding: const EdgeInsets.fromLTRB(13, 11, 13, 11),
                  decoration: BoxDecoration(
                    color: AppTheme.cream,
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(
                      color: AppTheme.gold.withValues(alpha: 0.30),
                    ),
                  ),
                  child: Text(
                    current.intro!,
                    textAlign: TextAlign.justify,
                    style: TextStyle(
                      color: AppTheme.goldDeep,
                      fontStyle: FontStyle.italic,
                      fontSize: 15,
                      height: 1.55,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
              if (current.scripture != null) ...[
                const SizedBox(height: 11),
                Row(
                  children: [
                    const Icon(
                      Icons.menu_book_rounded,
                      size: 16,
                      color: AppTheme.goldDeep,
                    ),
                    const SizedBox(width: 7),
                    Expanded(
                      child: Text(
                        current.scripture!,
                        style: TextStyle(
                          color: AppTheme.muted,
                          fontSize: 12,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    TextButton(
                      onPressed: () => onOpenScripture(current.scripture!),
                      child: const Text('Ler'),
                    ),
                  ],
                ),
              ],
              if (current.latin != null && !isMeditation && !isIntentions) ...[
                const SizedBox(height: 15),
                Align(
                  alignment: Alignment.centerLeft,
                  child: SegmentedButton<bool>(
                    segments: const [
                      ButtonSegment(
                        value: false,
                        label: Text('Português'),
                      ),
                      ButtonSegment(
                        value: true,
                        label: Text('Latim'),
                      ),
                    ],
                    selected: {showLatin},
                    onSelectionChanged: (value) =>
                        onLatinChanged(value.first),
                    showSelectedIcon: false,
                  ),
                ),
              ],
              const SizedBox(height: 13),
              if (isIntentions)
                _IntentionsEditor(
                  controller: intentionController,
                  savedIntentions: store.intentions,
                )
              else
                AnimatedSwitcher(
                  duration: const Duration(milliseconds: 300),
                  switchInCurve: Curves.easeOutCubic,
                  child: Text(
                    displayedText,
                    key: ValueKey('${current.id}-${showLatin}'),
                    textAlign: TextAlign.justify,
                    style: TextStyle(
                      fontFamily: 'Georgia',
                      fontSize: isMeditation ? 16 : 17,
                      height: isMeditation ? 1.72 : 1.82,
                      color: AppTheme.ink,
                    ),
                  ),
                ),
              if (isMeditation) ...[
                const SizedBox(height: 14),
                Row(
                  children: [
                    Icon(
                      Icons.spa_rounded,
                      color: AppTheme.goldDeep,
                      size: 17,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        'Permaneça um instante nesta cena antes de seguir.',
                        style: TextStyle(
                          color: AppTheme.muted,
                          fontSize: 11.5,
                          fontStyle: FontStyle.italic,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
              if (isIntentions) ...[
                const SizedBox(height: 10),
                Text(
                  'As intenções salvas ficam registradas junto às demais intenções de oração do aplicativo.',
                  style: TextStyle(
                    color: AppTheme.muted,
                    fontSize: 11.5,
                    height: 1.45,
                  ),
                ),
              ],
            ],
          ),
        ),
        const SizedBox(height: 12),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.auto_awesome_rounded,
              color: AppTheme.gold.withValues(alpha: 0.75),
              size: 13,
            ),
            const SizedBox(width: 7),
            Text(
              'ETAPA ${stepIndex + 1} DE $totalSteps',
              style: TextStyle(
                color: AppTheme.muted,
                fontSize: 9,
                fontWeight: FontWeight.w800,
                letterSpacing: 1.5,
              ),
            ),
          ],
        ),
      ],
    );
  }
}

class _RosaryHeading extends StatelessWidget {
  const _RosaryHeading();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'TERÇO GUIADO',
          style: TextStyle(
            color: AppTheme.goldDeep,
            fontWeight: FontWeight.w900,
            letterSpacing: 2.2,
            fontSize: 10,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          'Reze com Maria, caminhe com Cristo.',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}

class _RosarySetLine extends StatelessWidget {
  const _RosarySetLine({required this.set});

  final RosarySet set;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
      decoration: BoxDecoration(
        color: AppTheme.glass.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppTheme.gold.withValues(alpha: 0.24)),
      ),
      child: Row(
        children: [
          Icon(Icons.auto_awesome_rounded, color: AppTheme.goldDeep, size: 17),
          const SizedBox(width: 9),
          Expanded(
            child: Text(
              set.title,
              style: TextStyle(
                color: AppTheme.ink,
                fontWeight: FontWeight.w800,
                fontSize: 12.5,
              ),
            ),
          ),
          Text(
            set.days,
            style: TextStyle(color: AppTheme.muted, fontSize: 10.5),
          ),
        ],
      ),
    );
  }
}

class _MysteryImageCard extends StatelessWidget {
  const _MysteryImageCard({
    required this.image,
    required this.title,
    required this.scripture,
    required this.icon,
    required this.mysteryNumber,
    required this.isMeditation,
    this.stepCaption,
  });

  final String image;
  final String title;
  final String? scripture;
  final IconData icon;
  final int mysteryNumber;
  final bool isMeditation;
  final String? stepCaption;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 154,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(22),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(
              image,
              fit: BoxFit.cover,
              alignment: Alignment.center,
              errorBuilder: (_, _, _) =>
                  const ColoredBox(color: AppTheme.wine),
            ),
            DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Colors.black.withValues(alpha: 0.10),
                    Colors.black.withValues(alpha: 0.22),
                    Colors.black.withValues(alpha: 0.83),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 12,
              left: 13,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 10,
                  vertical: 6,
                ),
                decoration: BoxDecoration(
                  color: AppTheme.wine.withValues(alpha: 0.82),
                  borderRadius: BorderRadius.circular(20),
                  border: Border.all(
                    color: AppTheme.gold.withValues(alpha: 0.55),
                  ),
                ),
                child: Text(
                  stepCaption == null
                      ? '$mysteryNumberº MISTÉRIO'
                      : '$mysteryNumberº MISTÉRIO · $stepCaption',
                  style: const TextStyle(
                    color: AppTheme.goldLight,
                    fontWeight: FontWeight.w900,
                    fontSize: 8.5,
                    letterSpacing: 1.4,
                  ),
                ),
              ),
            ),
            Positioned(
              left: 15,
              right: 15,
              bottom: 13,
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Container(
                    width: 39,
                    height: 39,
                    decoration: BoxDecoration(
                      color: AppTheme.wine.withValues(alpha: 0.85),
                      shape: BoxShape.circle,
                      border: Border.all(
                        color: AppTheme.gold.withValues(alpha: 0.72),
                      ),
                    ),
                    child: Icon(icon, color: AppTheme.goldLight, size: 20),
                  ),
                  const SizedBox(width: 11),
                  Expanded(
                    child: Text(
                      title,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontFamily: 'Georgia',
                        fontWeight: FontWeight.w700,
                        fontSize: 18,
                        height: 1.12,
                        shadows: [
                          Shadow(color: Colors.black87, blurRadius: 12),
                        ],
                      ),
                    ),
                  ),
                  if (scripture != null && isMeditation)
                    const Icon(
                      Icons.menu_book_rounded,
                      color: AppTheme.goldLight,
                      size: 19,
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

class _IntentionsEditor extends StatelessWidget {
  const _IntentionsEditor({
    required this.controller,
    required this.savedIntentions,
  });

  final TextEditingController controller;
  final List<PrayerIntention> savedIntentions;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: controller,
          minLines: 3,
          maxLines: 5,
          textCapitalization: TextCapitalization.sentences,
          decoration: const InputDecoration(
            hintText:
                'Escreva uma intenção ou o nome de alguém por quem deseja rezar…',
            alignLabelWithHint: true,
            prefixIcon: Icon(Icons.volunteer_activism_rounded),
          ),
        ),
        if (savedIntentions.isNotEmpty) ...[
          const SizedBox(height: 13),
          Text(
            'INTENÇÕES JÁ REGISTRADAS',
            style: TextStyle(
              color: AppTheme.goldDeep,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.2,
              fontSize: 9,
            ),
          ),
          const SizedBox(height: 7),
          for (final intention in savedIntentions.take(3))
            Padding(
              padding: const EdgeInsets.only(bottom: 7),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.favorite_border_rounded,
                    color: AppTheme.goldDeep,
                    size: 15,
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      intention.text,
                      textAlign: TextAlign.justify,
                      style: TextStyle(
                        color: AppTheme.muted,
                        fontSize: 12,
                        height: 1.45,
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

class _RosaryBeadMap extends StatelessWidget {
  const _RosaryBeadMap({
    required this.currentDecade,
    required this.completedBeads,
    required this.activeBead,
    required this.allCompleted,
    required this.currentDecadeLabel,
  });

  final int? currentDecade;
  final int completedBeads;
  final int? activeBead;
  final bool allCompleted;
  final String currentDecadeLabel;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 126,
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 3),
      decoration: BoxDecoration(
        color: AppTheme.card.withValues(alpha: 0.72),
        borderRadius: BorderRadius.circular(21),
        border: Border.all(color: AppTheme.gold.withValues(alpha: 0.22)),
      ),
      child: Column(
        children: [
          Expanded(
            child: CustomPaint(
              painter: _RosaryBeadPainter(
                currentDecade: currentDecade,
                completedBeads: completedBeads,
                activeBead: activeBead,
                allCompleted: allCompleted,
              ),
              child: const SizedBox.expand(),
            ),
          ),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 250),
            child: Text(
              currentDecadeLabel.toUpperCase(),
              key: ValueKey(currentDecadeLabel),
              textAlign: TextAlign.center,
              style: TextStyle(
                color: AppTheme.goldDeep,
                fontSize: 9,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.3,
              ),
            ),
          ),
          const SizedBox(height: 3),
        ],
      ),
    );
  }
}

class _RosaryBeadPainter extends CustomPainter {
  const _RosaryBeadPainter({
    required this.currentDecade,
    required this.completedBeads,
    required this.activeBead,
    required this.allCompleted,
  });

  final int? currentDecade;
  final int completedBeads;
  final int? activeBead;
  final bool allCompleted;

  @override
  void paint(Canvas canvas, Size size) {
    final oval = Rect.fromCenter(
      center: Offset(size.width / 2, size.height / 2),
      width: size.width - 54,
      height: size.height - 14,
    );
    final pathPaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.3
      ..color = AppTheme.gold.withValues(alpha: 0.35);
    canvas.drawOval(oval, pathPaint);

    final center = oval.center;
    final rx = oval.width / 2;
    final ry = oval.height / 2;
    const segment = (math.pi * 2) / 5;

    for (var decade = 0; decade < 5; decade++) {
      final start = -math.pi / 2 + decade * segment;
      final fatherPoint = Offset(
        center.dx + math.cos(start) * rx,
        center.dy + math.sin(start) * ry,
      );
      final fatherDone =
          allCompleted || completedBeads >= (decade + 1) * 10;
      final fatherCurrent =
          !allCompleted && currentDecade == decade + 1;
      _drawBead(
        canvas,
        fatherPoint,
        radius: 6.7,
        active: fatherCurrent,
        completed: fatherDone,
      );

      for (var bead = 1; bead <= 10; bead++) {
        final angle = start + segment * (bead / 11);
        final point = Offset(
          center.dx + math.cos(angle) * rx,
          center.dy + math.sin(angle) * ry,
        );
        final global = decade * 10 + bead;
        final isCurrent = !allCompleted && activeBead == global;
        final done = allCompleted || global <= completedBeads;
        _drawBead(
          canvas,
          point,
          radius: 3.75,
          active: isCurrent,
          completed: done,
        );
      }
    }
  }

  void _drawBead(
    Canvas canvas,
    Offset center, {
    required double radius,
    required bool active,
    required bool completed,
  }) {
    final color = active
        ? AppTheme.goldLight
        : completed
            ? AppTheme.gold
            : AppTheme.muted.withValues(alpha: 0.40);
    if (active) {
      canvas.drawCircle(
        center,
        radius + 5,
        Paint()
          ..color = AppTheme.gold.withValues(alpha: 0.30)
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
                  AppTheme.muted.withValues(alpha: 0.35),
                  AppTheme.muted.withValues(alpha: 0.62),
                ],
    ).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius, Paint()..shader = shader);
    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = active ? 1.4 : 0.65
        ..color = color.withValues(alpha: active ? 1 : 0.85),
    );
  }

  @override
  bool shouldRepaint(covariant _RosaryBeadPainter oldDelegate) =>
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
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 10),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Row(
                children: [
                  Text(
                    'ETAPA ${stepIndex + 1} / $totalSteps',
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
              const SizedBox(height: 7),
              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: TweenAnimationBuilder<double>(
                  tween: Tween<double>(begin: 0, end: progress),
                  duration: const Duration(milliseconds: 350),
                  curve: Curves.easeOutCubic,
                  builder: (context, value, child) => LinearProgressIndicator(
                    value: value,
                    minHeight: 3,
                    backgroundColor: AppTheme.gold.withValues(alpha: 0.16),
                    color: AppTheme.goldDeep,
                  ),
                ),
              ),
              const SizedBox(height: 9),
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
                        minimumSize: const Size(0, 46),
                        padding: const EdgeInsets.symmetric(horizontal: 8),
                        textStyle: const TextStyle(
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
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
