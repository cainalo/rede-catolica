import 'package:flutter/material.dart';

import '../data/prayer_content.dart';
import '../data/store.dart';
import '../theme/app_theme.dart';
import '../widgets/app_icons.dart';
import '../widgets/cathedral_decor.dart';
import '../widgets/floating_header.dart';
import '../widgets/immersive_reading.dart';
import 'confession_screen.dart';
import 'prayer_reader_screen.dart';
import 'rosary_screen.dart';

/// Tela de Oração: terço guiado, orações tradicionais e intenções.
///
/// Visual minimalista e simétrico: títulos centralizados em serifada,
/// filete dourado, textos justificados e cartões claros com borda fina.
class PrayerScreen extends StatefulWidget {
  const PrayerScreen({
    super.key,
    required this.store,
    this.standalone = false,
  });

  final LocalStore store;
  final bool standalone;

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
      duration: Duration(seconds: 5),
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
    final todaySet = rosarySetFor(DateTime.now());

    final content = Stack(
      fit: StackFit.expand,
      children: [
        ImmersiveBackdrop(
          image: 'assets/images/capa-oracao.webp',
          darkness: 0.82,
        ),
        ListView(
        padding: const EdgeInsets.fromLTRB(
          16,
          FloatingHeader.topPadding,
          16,
          120,
        ),
        children: [
        _SectionTitle(title: 'Oração'),
        CathedralHero(
          image: 'assets/images/capa-oracao.webp',
          eyebrow: 'A tradição de oração',
          title: 'Permanecer na presença de Deus',
          subtitle: 'Orações da Igreja, terço guiado e caminhos de contemplação para o cotidiano.',
          footer: 'ORAÇÃO · SILÊNCIO · COMUNHÃO', height: 218,
        ),
        SizedBox(height: 10),
        Center(child: AnimatedBuilder(
          animation: _breath,
          builder: (context, child) {
            final t = _breath.value;
            return Transform.scale(
              scale: 0.96 + 0.08 * t,
              child: Container(
                width: 58, height: 58,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppTheme.cream.withValues(alpha: 0.76),
                  border: Border.all(color: AppTheme.gold.withValues(alpha: 0.55)),
                  boxShadow: [BoxShadow(color: AppTheme.gold.withValues(alpha: 0.14), blurRadius: 14)],
                ),
                child: Center(child: AppTabIconWidget(icon: AppTabIcon.prayer, color: AppTheme.goldDeep, size: 26)),
              ),
            );
          },
        )),
        SizedBox(height: 8),
        CathedralRule(width: 100),
        SizedBox(height: 24),
        _SectionLabel('TERÇO'),
        SizedBox(height: 8),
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
                SizedBox(height: 8),
                Text(
                  'Os mistérios próprios deste dia, com leitura bíblica e meditação, serão apresentados em cinco dezenas guiadas.',
                  textAlign: TextAlign.justify,
                ),
                SizedBox(height: 8),
                Text(
                  widget.store.rosaryCount == 0
                      ? 'Nenhum terço rezado hoje.'
                      : '${widget.store.rosaryCount} terço(s) rezado(s) hoje.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                SizedBox(height: 12),
                ElevatedButton(
                  onPressed: _openRosary,
                  child: Text('Rezar o terço'),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 24),
        _SectionLabel('ORAÇÕES DA TRADIÇÃO DA IGREJA'),
        SizedBox(height: 8),
        for (final category in const [
          'Orações fundamentais',
          'Intercessão e proteção',
          'Profissão de fé',
          'Orações marianas',
          'Espírito Santo',
          'Louvor e adoração',
          'Conversão e confiança',
        ])
          if (classicPrayers.any((prayer) => prayer.category == category)) ...[
            Padding(
              padding: const EdgeInsets.only(top: 10, bottom: 7),
              child: _SectionLabel(category.toUpperCase()),
            ),
            Card(
              margin: EdgeInsets.zero,
              child: Column(
                children: [
                  for (final prayer in classicPrayers.where(
                    (item) => item.category == category,
                  ))
                    _PrayerRow(
                      prayerTitle: prayer.title,
                      favorite:
                          widget.store.favoritePrayers.contains(prayer.id),
                      onOpen: () => _openPrayer(prayer.id),
                    ),
                ],
              ),
            ),
          ],
        SizedBox(height: 24),
        _SectionLabel('CONFISSÃO'),
        SizedBox(height: 8),
        Card(
          margin: EdgeInsets.zero,
          child: _LinkRow(
            title: 'Exame de consciência e confissão',
            subtitle: 'Prepare-se para o sacramento da Penitência',
            onTap: _openConfession,
          ),
        ),
        SizedBox(height: 24),
        _SectionLabel('INTENÇÕES DE ORAÇÃO'),
        SizedBox(height: 8),
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  controller: _controller,
                  decoration: InputDecoration(
                    hintText: 'Escreva uma intenção...',
                    border: OutlineInputBorder(),
                  ),
                  onSubmitted: (_) => _addIntention(),
                ),
                SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _addIntention,
                    icon: Icon(Icons.add),
                    label: Text('Adicionar intenção'),
                  ),
                ),
              ],
            ),
          ),
        ),
        SizedBox(height: 12),
        if (intentions.isEmpty)
          Padding(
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
              leading: Icon(Icons.favorite, color: AppTheme.gold),
              title: Text(intention.text),
              trailing: IconButton(
                icon: Icon(Icons.delete_outline),
                tooltip: 'Remover',
                onPressed: () async {
                  await widget.store.removeIntention(intention.id);
                  setState(() {});
                },
              ),
            ),
          ),
        ],
        ),
      ],
    );

    if (!widget.standalone) return content;

    return Scaffold(
      backgroundColor: AppTheme.paper,
      body: Stack(
        children: [
          content,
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
          SizedBox(height: 8),
          CathedralRule(width: 78),
        ],
      ),
    );
  }
}

/// Rótulo pequeno em caixa alta, centralizado, para as subseções.
class _SectionLabel extends StatelessWidget {
  _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: TextStyle(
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
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            if (favorite)
              Icon(Icons.bookmark, size: 18, color: AppTheme.gold),
            Icon(Icons.chevron_right, color: AppTheme.muted),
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
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            Icon(Icons.chevron_right, color: AppTheme.muted),
          ],
        ),
      ),
    );
  }
}
