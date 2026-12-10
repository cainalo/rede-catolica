import 'package:flutter/material.dart';

import '../data/prayer_content.dart';
import '../data/store.dart';
import '../theme/app_theme.dart';
import '../widgets/app_icons.dart';
import '../widgets/floating_header.dart';
import 'confession_screen.dart';
import 'hours_screen.dart';
import 'novena_screen.dart';
import 'prayer_reader_screen.dart';
import 'rosary_screen.dart';

/// Tela de Oração: oração do dia, terço, orações clássicas, novena,
/// Liturgia das Horas e intenções.
///
/// Visual minimalista e simétrico: títulos centralizados em serifada,
/// filete dourado, textos justificados e cartões claros com borda fina.
class PrayerScreen extends StatefulWidget {
  const PrayerScreen({super.key, required this.store});

  final LocalStore store;

  @override
  State<PrayerScreen> createState() => _PrayerScreenState();
}

class _PrayerScreenState extends State<PrayerScreen>
    with SingleTickerProviderStateMixin {
  final _controller = TextEditingController();
  late final AnimationController _breath;

  @override
  void initState() {
    super.initState();
    _breath = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    _breath.dispose();
    super.dispose();
  }

  Future<void> _addIntention() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    await widget.store.addIntention(text);
    _controller.clear();
    setState(() {});
  }

  void _openPrayer(String prayerId) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) =>
            PrayerReaderScreen(store: widget.store, prayerId: prayerId),
      ),
    );
  }

  void _openRosary() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => RosaryScreen(store: widget.store),
      ),
    );
  }

  void _openNovena() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const NovenaScreen()),
    );
  }

  void _openHours() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const HoursScreen()),
    );
  }

  void _openConfession() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ConfessionScreen(store: widget.store),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final intentions = widget.store.intentions;
    final daily = dailyPrayerFor(DateTime.now());
    final dailyPrayer = classicPrayerById(daily.prayerId);
    final todaySet = rosarySetFor(DateTime.now());

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        16,
        FloatingHeader.topPadding,
        16,
        120,
      ),
      children: [
        const _SectionTitle(title: 'Oração'),
        // Círculo de respiração: um convite sereno a parar e rezar.
        Center(
          child: AnimatedBuilder(
            animation: _breath,
            builder: (context, child) {
              final t = _breath.value;
              return Container(
                width: 110 + 18 * t,
                height: 110 + 18 * t,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  border: Border.all(
                    color: AppTheme.gold.withValues(alpha: 0.5),
                    width: 1,
                  ),
                  color: AppTheme.gold.withValues(alpha: 0.08),
                ),
                child: const Center(
                  child: AppTabIconWidget(
                    icon: AppTabIcon.prayer,
                    color: AppTheme.goldDeep,
                    size: 36,
                  ),
                ),
              );
            },
          ),
        ),
        const SizedBox(height: 10),
        const Center(
          child: Text(
            'Respire. Deus está aqui.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: 'Georgia',
              fontSize: 17,
              fontStyle: FontStyle.italic,
              color: AppTheme.crimson,
            ),
          ),
        ),
        const SizedBox(height: 24),
        const _SectionLabel('ORAÇÃO DO DIA'),
        const SizedBox(height: 8),
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Text(
                  daily.title,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  daily.intro,
                  textAlign: TextAlign.justify,
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const SizedBox(height: 12),
                OutlinedButton(
                  onPressed: () => _openPrayer(daily.prayerId),
                  child: Text('Rezar: ${dailyPrayer.title}'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        const _SectionLabel('TERÇO'),
        const SizedBox(height: 8),
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Text(
                  'Hoje: ${todaySet.title}',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 8),
                Text(
                  'Os quatro conjuntos de mistérios — Gozosos, Luminosos, Dolorosos e Gloriosos — com a passagem bíblica e a meditação de cada um.',
                  textAlign: TextAlign.justify,
                ),
                const SizedBox(height: 8),
                Text(
                  widget.store.rosaryCount == 0
                      ? 'Nenhum terço rezado hoje.'
                      : '${widget.store.rosaryCount} terço(s) rezado(s) hoje.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _openRosary,
                  child: const Text('Rezar o terço'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 24),
        const _SectionLabel('ORAÇÕES CLÁSSICAS'),
        const SizedBox(height: 8),
        Card(
          margin: EdgeInsets.zero,
          child: Column(
            children: [
              for (final prayer in classicPrayers)
                _PrayerRow(
                  prayerTitle: prayer.title,
                  favorite:
                      widget.store.favoritePrayers.contains(prayer.id),
                  onOpen: () => _openPrayer(prayer.id),
                ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const _SectionLabel('NOVENA, HORAS E CONFISSÃO'),
        const SizedBox(height: 8),
        Card(
          margin: EdgeInsets.zero,
          child: Column(
            children: [
              _LinkRow(
                title: 'Novena ao Espírito Santo',
                subtitle: 'Nove dias de preparação para Pentecostes',
                onTap: _openNovena,
              ),
              const Divider(height: 1),
              _LinkRow(
                title: 'Liturgia das Horas',
                subtitle: 'A oração oficial da Igreja ao longo do dia',
                onTap: _openHours,
              ),
              const Divider(height: 1),
              _LinkRow(
                title: 'Exame de consciência e confissão',
                subtitle: 'Prepare-se para o sacramento da Penitência',
                onTap: _openConfession,
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const _SectionLabel('INTENÇÕES DE ORAÇÃO'),
        const SizedBox(height: 8),
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  controller: _controller,
                  decoration: const InputDecoration(
                    hintText: 'Escreva uma intenção...',
                    border: OutlineInputBorder(),
                  ),
                  onSubmitted: (_) => _addIntention(),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _addIntention,
                    icon: const Icon(Icons.add),
                    label: const Text('Adicionar intenção'),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        if (intentions.isEmpty)
          const Padding(
            padding: EdgeInsets.all(8),
            child: Text(
              'Nenhuma intenção por enquanto. Adicione a primeira acima.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppTheme.muted),
            ),
          ),
        for (final intention in intentions)
          Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              leading: const Icon(Icons.favorite, color: AppTheme.gold),
              title: Text(intention.text),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline),
                tooltip: 'Remover',
                onPressed: () async {
                  await widget.store.removeIntention(intention.id);
                  setState(() {});
                },
              ),
            ),
          ),
      ],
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

class _PrayerRow extends StatelessWidget {
  const _PrayerRow({
    required this.prayerTitle,
    required this.favorite,
    required this.onOpen,
  });

  final String prayerTitle;
  final bool favorite;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onOpen,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        child: Row(
          children: [
            Expanded(
              child: Text(
                prayerTitle,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (favorite)
              const Icon(Icons.bookmark, size: 18, color: AppTheme.gold),
            const Icon(Icons.chevron_right, color: AppTheme.muted),
          ],
        ),
      ),
    );
  }
}

class _LinkRow extends StatelessWidget {
  const _LinkRow({
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            const Icon(Icons.chevron_right, color: AppTheme.muted),
          ],
        ),
      ),
    );
  }
}
