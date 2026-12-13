import 'package:flutter/material.dart';

import '../data/bible_canon.dart';
import '../data/prayer_content.dart';
import '../data/store.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/cathedral_decor.dart';
import '../widgets/floating_header.dart';
import 'bible_reader_screen.dart';

/// Terço guiado. O conjunto de mistérios é determinado automaticamente
/// pelo dia da semana; o usuário avança oração por oração.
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

  List<_RosaryStep> _stepsFor(RosarySet set) {
    final steps = <_RosaryStep>[
      const _RosaryStep(
        title: 'Sinal da Cruz',
        portuguese:
            'Em nome do Pai, e do Filho, e do Espírito Santo. Amém.',
        latin: 'In nomine Patris, et Filii, et Spiritus Sancti. Amen.',
      ),
      _prayerStep('Credo', 'credo'),
      _prayerStep('Pai-Nosso', 'pai-nosso'),
      _prayerStep('Ave Maria · 1 de 3', 'ave-maria'),
      _prayerStep('Ave Maria · 2 de 3', 'ave-maria'),
      _prayerStep('Ave Maria · 3 de 3', 'ave-maria'),
      _prayerStep('Glória ao Pai', 'gloria'),
    ];

    for (var i = 0; i < set.mysteries.length; i++) {
      final mystery = set.mysteries[i];
      steps.add(
        _RosaryStep(
          title: '${i + 1}º mistério · ${mystery.title}',
          portuguese: mystery.meditation,
          scripture: mystery.scripture,
          isMeditation: true,
        ),
      );
      steps.add(_prayerStep('Pai-Nosso', 'pai-nosso'));
      for (var decade = 1; decade <= 10; decade++) {
        steps.add(_prayerStep('Ave Maria · $decade de 10', 'ave-maria'));
      }
      steps.add(_prayerStep('Glória ao Pai', 'gloria'));
      steps.add(_prayerStep('Oração de Fátima · Ó meu Jesus', 'oracao-fatima'));
    }
    steps.add(_prayerStep('Salve Rainha', 'salve-rainha'));
    return steps;
  }

  _RosaryStep _prayerStep(String title, String prayerId) {
    final prayer = classicPrayerById(prayerId);
    return _RosaryStep(
      title: title,
      portuguese: prayer.body,
      latin: prayer.latin,
    );
  }

  Future<void> _advance(List<_RosaryStep> steps) async {
    if (_stepIndex < steps.length - 1) {
      setState(() => _stepIndex++);
      return;
    }
    await _finish();
  }

  Future<void> _finish() async {
    if (!_registered) {
      await widget.store.incrementRosary();
      await widget.store.recordJourneyActivity(kind: 'prayer', sourceId: 'rosary');
      _registered = true;
    }
    setState(() => _completed = true);
  }

  void _openScripture(String reference) {
    final match = RegExp(
      r'^(Mt|Mc|Lc|Jo|At|Ap)\s+(\d+),(\d+)(?:[-–](\d+))?',
    ).firstMatch(reference);
    if (match == null) return;
    const ids = {
      'Mt': 'mat', 'Mc': 'mrk', 'Lc': 'luk', 'Jo': 'jhn',
      'At': 'act', 'Ap': 'rev',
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
    final displayedText = _showLatin
        ? (current.latin ?? current.portuguese)
        : current.portuguese;

    return Scaffold(
      body: Stack(
        children: [
          const CathedralBackdrop(),
          ListView(
            padding: const EdgeInsets.fromLTRB(
              18,
              FloatingHeader.topPadding + 8,
              18,
              32,
            ),
            children: [
              const _RosaryHeading(),
              const SizedBox(height: 10),
              Text(
                set.title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.titleLarge,
              ),
              Text(
                set.days,
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppTheme.muted, fontSize: 12),
              ),
              const SizedBox(height: 18),
              if (_completed) ...[
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: AppTheme.cream,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(color: AppTheme.gold.withValues(alpha: 0.5)),
                  ),
                  child: Column(
                    children: [
                      const Icon(
                        Icons.check_circle_outline_rounded,
                        color: AppTheme.forest,
                        size: 46,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Terço concluído',
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      const SizedBox(height: 8),
                      const Text(
                        'Que a meditação dos mistérios acompanhe sua vida e conduza você a Cristo.',
                        textAlign: TextAlign.center,
                        style: TextStyle(height: 1.55),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'Terços registrados hoje: ${widget.store.rosaryCount}',
                        style: const TextStyle(
                          color: AppTheme.crimson,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 14),
                      FilledButton(
                        onPressed: () => Navigator.of(context).pop(),
                        child: const Text('Concluir'),
                      ),
                    ],
                  ),
                ),
              ] else ...[
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'PASSO ${_stepIndex + 1} DE ${steps.length}',
                      style: const TextStyle(
                        color: AppTheme.goldDeep,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.2,
                      ),
                    ),
                    Text(
                      '${((_stepIndex + 1) / steps.length * 100).round()}%',
                      style: const TextStyle(
                        color: AppTheme.muted,
                        fontWeight: FontWeight.w700,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 8),
                ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(
                    value: (_stepIndex + 1) / steps.length,
                    minHeight: 6,
                    backgroundColor: AppTheme.gold.withValues(alpha: 0.18),
                    color: AppTheme.goldDeep,
                  ),
                ),
                const SizedBox(height: 18),
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                    color: AppTheme.card,
                    borderRadius: BorderRadius.circular(24),
                    border: Border.all(color: AppTheme.border),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.wine.withValues(alpha: 0.05),
                        blurRadius: 16,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Text(
                        current.isMeditation ? 'MEDITAÇÃO DO MISTÉRIO' : 'ORAÇÃO',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppTheme.goldDeep,
                          fontWeight: FontWeight.w800,
                          letterSpacing: 1.4,
                          fontSize: 10,
                        ),
                      ),
                      const SizedBox(height: 12),
                      Text(
                        current.title,
                        textAlign: TextAlign.center,
                        style: Theme.of(context).textTheme.headlineSmall,
                      ),
                      if (current.scripture != null) ...[
                        const SizedBox(height: 8),
                        Text(
                          current.scripture!,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: AppTheme.crimson,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        const SizedBox(height: 8),
                        OutlinedButton.icon(
                          onPressed: () => _openScripture(current.scripture!),
                          icon: const Icon(Icons.menu_book_rounded, size: 17),
                          label: const Text('Ler passagem bíblica'),
                        ),
                      ],
                      const SizedBox(height: 14),
                      if (current.latin != null && !current.isMeditation)
                        Center(
                          child: SegmentedButton<bool>(
                            segments: const [
                              ButtonSegment(value: false, label: Text('Português')),
                              ButtonSegment(value: true, label: Text('Latim')),
                            ],
                            selected: {_showLatin},
                            onSelectionChanged: (value) =>
                                setState(() => _showLatin = value.first),
                          ),
                        ),
                      if (current.latin != null && !current.isMeditation)
                        const SizedBox(height: 14),
                      Text(
                        current.isMeditation
                            ? current.portuguese
                            : displayedText,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontFamily: 'Georgia',
                          fontSize: 18,
                          height: 1.75,
                          color: AppTheme.ink,
                        ),
                      ),
                      if (current.isMeditation)
                        const Padding(
                          padding: EdgeInsets.only(top: 12),
                          child: Text(
                            'Leia a passagem, permaneça em silêncio e leve esta cena à oração.',
                            textAlign: TextAlign.center,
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
                const SizedBox(height: 18),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: _stepIndex == 0
                            ? null
                            : () => setState(() {
                                  _stepIndex--;
                                  _showLatin = false;
                                }),
                        icon: const Icon(Icons.chevron_left),
                        label: const Text('Anterior'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: FilledButton.icon(
                        onPressed: () => _advance(steps),
                        icon: Icon(
                          _stepIndex == steps.length - 1
                              ? Icons.check
                              : Icons.chevron_right,
                        ),
                        label: Text(
                          _stepIndex == steps.length - 1
                              ? 'Concluir terço'
                              : 'Próxima oração',
                        ),
                      ),
                    ),
                  ],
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
          ),
        ],
      ),
    );
  }
}

class _RosaryStep {
  const _RosaryStep({
    required this.title,
    required this.portuguese,
    this.latin,
    this.scripture,
    this.isMeditation = false,
  });

  final String title;
  final String portuguese;
  final String? latin;
  final String? scripture;
  final bool isMeditation;
}

class _RosaryHeading extends StatelessWidget {
  const _RosaryHeading();

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        const Text(
          'TERÇO GUIADO',
          style: TextStyle(
            color: AppTheme.goldDeep,
            fontWeight: FontWeight.w800,
            letterSpacing: 2,
            fontSize: 10.5,
          ),
        ),
        const SizedBox(height: 7),
        Text(
          'Uma oração de cada vez, com a vida de Cristo diante dos olhos.',
          textAlign: TextAlign.center,
          style: Theme.of(context).textTheme.bodyMedium,
        ),
      ],
    );
  }
}
