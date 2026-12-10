import 'package:flutter/material.dart';

import '../data/prayer_content.dart';
import '../data/store.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/floating_header.dart';

/// Tela do Terço completo.
///
/// Mostra primeiro o conjunto de mistérios do dia, pela tradição da
/// Igreja, e permite trocar de conjunto. Cada mistério traz a passagem
/// bíblica e uma meditação curta, e a tela explica como se reza o terço
/// passo a passo. Ao terminar, o botão registra o terço rezado.
class RosaryScreen extends StatefulWidget {
  const RosaryScreen({super.key, required this.store});

  final LocalStore store;

  @override
  State<RosaryScreen> createState() => _RosaryScreenState();
}

class _RosaryScreenState extends State<RosaryScreen> {
  late RosarySet _selected;

  @override
  void initState() {
    super.initState();
    _selected = rosarySetFor(DateTime.now());
  }

  Future<void> _markPrayed() async {
    await widget.store.incrementRosary();
    setState(() {});
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Terço registrado. Deus vos abençoe.')),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final today = rosarySetFor(DateTime.now());
    return Scaffold(
      body: Stack(
        children: [
          ListView(
            padding: const EdgeInsets.fromLTRB(
              16,
              FloatingHeader.topPadding,
              16,
              32,
            ),
            children: [
              const _SectionTitle(title: 'Terço'),
              const Padding(
                padding: EdgeInsets.fromLTRB(32, 0, 32, 8),
                child: Text(
                  'O terço é a oração do povo de Deus: com as contas, meditamos a vida de Cristo com Maria, que guardava todas as coisas no coração.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, height: 1.6),
                ),
              ),
              const SizedBox(height: 12),
              const _SectionLabel('COMO SE REZA'),
              const SizedBox(height: 8),
              Card(
                margin: EdgeInsets.zero,
                child: Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      for (var i = 0; i < rosarySteps.length; i++)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 10),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${i + 1}.',
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.goldDeep,
                                ),
                              ),
                              const SizedBox(width: 10),
                              Expanded(
                                child: Text(
                                  rosarySteps[i],
                                  textAlign: TextAlign.justify,
                                ),
                              ),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 24),
              const _SectionLabel('MISTÉRIOS'),
              const SizedBox(height: 8),
              Card(
                margin: EdgeInsets.zero,
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Column(
                    children: [
                      for (final set in rosarySets)
                        RadioListTile<RosarySet>(
                          value: set,
                          groupValue: _selected,
                          onChanged: (value) {
                            if (value != null) {
                              setState(() => _selected = value);
                            }
                          },
                          activeColor: AppTheme.crimson,
                          title: Text(
                            set.title,
                            style: const TextStyle(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          subtitle: Text(
                            '${set.days}${set.id == today.id ? ' · hoje' : ''}',
                          ),
                        ),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 8),
              for (var i = 0; i < _selected.mysteries.length; i++)
                _MysteryCard(
                  number: i + 1,
                  mystery: _selected.mysteries[i],
                ),
              const SizedBox(height: 16),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _markPrayed,
                  icon: const Icon(Icons.check_circle_outline),
                  label: Text(
                    widget.store.rosaryCount == 0
                        ? 'Rezei o terço'
                        : 'Rezei o terço (${widget.store.rosaryCount} hoje)',
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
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
          ),
        ],
      ),
    );
  }
}

/// Título de seção centralizado, com filete dourado abaixo.
class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
      child: Column(
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Container(
            height: 2,
            width: 48,
            decoration: const BoxDecoration(
              gradient: AppTheme.goldGradient,
              borderRadius: BorderRadius.all(Radius.circular(1)),
            ),
          ),
        ],
      ),
    );
  }
}

/// Rótulo pequeno em caixa alta, centralizado, para as subseções.
class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: const TextStyle(
        color: AppTheme.goldDeep,
        fontWeight: FontWeight.w700,
        letterSpacing: 2,
        fontSize: 11,
      ),
    );
  }
}

class _MysteryCard extends StatelessWidget {
  const _MysteryCard({required this.number, required this.mystery});

  final int number;
  final RosaryMystery mystery;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(
              '$numberº mistério',
              textAlign: TextAlign.center,
              style: const TextStyle(
                color: AppTheme.goldDeep,
                fontWeight: FontWeight.w700,
                letterSpacing: 2,
                fontSize: 11,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              mystery.title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 4),
            Text(
              mystery.scripture,
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontSize: 13,
                fontWeight: FontWeight.w700,
                color: AppTheme.crimson,
              ),
            ),
            const SizedBox(height: 10),
            Text(
              mystery.meditation,
              textAlign: TextAlign.justify,
            ),
          ],
        ),
      ),
    );
  }
}
