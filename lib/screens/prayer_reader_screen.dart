import 'package:flutter/material.dart';

import '../data/prayer_content.dart';
import '../data/store.dart';
import '../theme/app_theme.dart';
import '../utils/share.dart';
import '../widgets/floating_header.dart';
import '../widgets/immersive_reading.dart';

/// Leitura de uma oração clássica: texto integral, centralizado e
/// justificado, com a possibilidade de favoritar.
///
/// Quando a oração tem versão em latim, um seletor acima do texto
/// alterna entre português e latim. O cabeçalho é flutuante e
/// translúcido, com o botão de voltar, o de compartilhar e o de
/// favoritar, mantendo a logo e a wordmark centralizadas.
class PrayerReaderScreen extends StatefulWidget {
  const PrayerReaderScreen({
    super.key,
    required this.store,
    required this.prayerId,
  });

  final LocalStore store;
  final String prayerId;

  @override
  State<PrayerReaderScreen> createState() => _PrayerReaderScreenState();
}

class _PrayerReaderScreenState extends State<PrayerReaderScreen> {
  late bool _favorite;
  bool _showLatin = false;
  bool _journeyPrayerDone = false;

  @override
  void initState() {
    super.initState();
    _favorite = widget.store.favoritePrayers.contains(widget.prayerId);
    _journeyPrayerDone = widget.store.journeyKindCompletedToday('prayer');
  }

  List<Widget> _angelusCards() {
    final aveMaria = classicPrayerById('ave-maria');
    final latin = _showLatin;
    final parts = <({String title, String text})>[
      (
        title: '1 · Anúncio',
        text: latin
            ? 'Angelus Domini nuntiavit Mariae.\nEt concepit de Spiritu Sancto.'
            : 'O Anjo do Senhor anunciou a Maria.\nE Ela concebeu do Espírito Santo.',
      ),
      (title: 'Ave Maria', text: latin ? aveMaria.latin! : aveMaria.body),
      (
        title: '2 · Resposta de Maria',
        text: latin
            ? 'Ecce ancilla Domini.\nFiat mihi secundum verbum tuum.'
            : 'Eis aqui a serva do Senhor.\nFaça-se em mim segundo a vossa palavra.',
      ),
      (title: 'Ave Maria', text: latin ? aveMaria.latin! : aveMaria.body),
      (
        title: '3 · Encarnação do Verbo',
        text: latin
            ? 'Et Verbum caro factum est.\nEt habitavit in nobis.'
            : 'E o Verbo se fez carne.\nE habitou entre nós.',
      ),
      (title: 'Ave Maria', text: latin ? aveMaria.latin! : aveMaria.body),
      (
        title: 'Versículo',
        text: latin
            ? 'Ora pro nobis, sancta Dei Genetrix.\nUt digni efficiamur promissionibus Christi.'
            : 'Rogai por nós, Santa Mãe de Deus.\nPara que sejamos dignos das promessas de Cristo.',
      ),
      (
        title: 'Oração conclusiva',
        text: latin
            ? 'Oremus.\nGratiam tuam, quaesumus, Domine, mentibus nostris infunde; ut qui, Angelo nuntiante, Christi Filii tui incarnationem cognovimus, per passionem eius et crucem, ad resurrectionis gloriam perducamur. Per eundem Christum Dominum nostrum. Amen.'
            : 'Oremos.\nInfundi, Senhor, a vossa graça em nossas almas, para que, conhecendo pela anunciação do Anjo a encarnação de vosso Filho, cheguemos, por sua Paixão e Cruz, à glória da Ressurreição. Por Cristo, nosso Senhor. Amém.',
      ),
    ];
    return [
      for (var i = 0; i < parts.length; i++)
        Padding(
          padding: const EdgeInsets.only(bottom: 25),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                parts[i].title.toUpperCase(),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppTheme.lightModeEnabled ? AppTheme.crimson : AppTheme.goldLight,
                  fontWeight: FontWeight.w800,
                  fontSize: 10,
                  letterSpacing: 1.2,
                ),
              ),
              SizedBox(height: 10),
              JustifiedLastLineText(
                parts[i].text.replaceAll(String.fromCharCode(10), ' '),
                style: TextStyle(
                  fontFamily: 'Georgia',
                  fontSize: 16,
                  height: 1.75,
                  color: AppTheme.lightModeEnabled ? AppTheme.ink : Colors.white.withValues(alpha: 0.95),
                ),
              ),
            ],
          ),
        ),
    ];
  }

  Future<void> _toggleFavorite() async {
    await widget.store.toggleFavoritePrayer(widget.prayerId);
    setState(() => _favorite = !_favorite);
  }


  Future<void> _recordPrayer() async {
    await widget.store.recordJourneyActivity(kind: 'prayer', sourceId: widget.prayerId);
    if (mounted) setState(() => _journeyPrayerDone = true);
  }

  @override
  Widget build(BuildContext context) {
    final prayer = classicPrayerById(widget.prayerId);
    final text = _showLatin ? (prayer.latin ?? prayer.body) : prayer.body;
    final paragraphs = text.split('\n\n');
    return Scaffold(
      body: Stack(
        children: [
          ImmersiveBackdrop(
            image: 'assets/images/capa-oracao.webp',
            darkness: 0.82,
          ),
          ListView(
            padding: const EdgeInsets.fromLTRB(
              24,
              FloatingHeader.topPadding,
              24,
              32,
            ),
            children: [
              Text(
                'ORAÇÃO DA IGREJA',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppTheme.lightModeEnabled ? AppTheme.crimson : AppTheme.goldLight,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.8,
                ),
              ),
              SizedBox(height: 8),
              Text(
                prayer.title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                  color: AppTheme.lightModeEnabled ? AppTheme.crimson : AppTheme.goldLight,
                ),
              ),
              SizedBox(height: 8),
              Center(
                child: Container(
                  height: 2,
                  width: 48,
                  decoration: BoxDecoration(
                    color: AppTheme.gold,
                    borderRadius: BorderRadius.circular(1),
                  ),
                ),
              ),
              if (prayer.reference != null) ...[
                SizedBox(height: 10),
                Text(
                  prayer.reference!,
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.lightModeEnabled ? AppTheme.crimson : AppTheme.goldSoft,
                  ),
                ),
              ],
              SizedBox(height: 24),
              if (prayer.latin != null) ...[
                Center(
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
                    selected: {_showLatin},
                    onSelectionChanged: (selected) =>
                        setState(() => _showLatin = selected.first),
                    style: ButtonStyle(
                      backgroundColor: WidgetStateProperty.resolveWith(
                        (states) => states.contains(WidgetState.selected)
                            ? AppTheme.crimson
                            : AppTheme.card,
                      ),
                      foregroundColor: WidgetStateProperty.resolveWith(
                        (states) => states.contains(WidgetState.selected)
                            ? Colors.white
                            : AppTheme.crimson,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 8),
                Text(
                  _showLatin
                      ? 'Texto tradicional em latim'
                      : 'Versão em português',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    color: AppTheme.lightModeEnabled ? AppTheme.muted : Colors.white70,
                  ),
                ),
                SizedBox(height: 16),
              ],
              Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: 720),
                  child: AnimatedSwitcher(
                    duration: const Duration(milliseconds: 520),
                    switchInCurve: Curves.easeOutCubic,
                    switchOutCurve: Curves.easeInCubic,
                    transitionBuilder: (child, animation) {
                      final curved = CurvedAnimation(
                        parent: animation,
                        curve: Curves.easeInOutCubic,
                      );
                      return ClipRect(
                        child: FadeTransition(
                          opacity: curved,
                          child: SlideTransition(
                            position: Tween<Offset>(
                              begin: const Offset(0, 0.08),
                              end: Offset.zero,
                            ).animate(curved),
                            child: child,
                          ),
                        ),
                      );
                    },
                    child: Padding(
                      key: ValueKey(_showLatin),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 8,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: prayer.id == 'angelus'
                            ? _angelusCards()
                            : [
                                for (final paragraph in paragraphs)
                                  Padding(
                                    padding: const EdgeInsets.only(bottom: 16),
                                    child: JustifiedLastLineText(
                                      paragraph,
                                      style: TextStyle(
                                        fontFamily: 'Georgia',
                                        fontSize: 18,
                                        height: 1.82,
                                        color: AppTheme.lightModeEnabled ? AppTheme.ink : Colors.white.withValues(alpha: 0.95),
                                      ),
                                    ),
                                  ),
                              ],
                      ),
                    ),
                  ),
                ),
              ),
              SizedBox(height: 18),
              OutlinedButton.icon(
                onPressed: _journeyPrayerDone ? null : _recordPrayer,
                icon: Icon(_journeyPrayerDone
                    ? Icons.check_circle_rounded
                    : Icons.volunteer_activism_rounded),
                label: Text(_journeyPrayerDone
                    ? 'Trilha de Oração concluída hoje'
                    : 'Marcar como rezada'),
              ),
              SizedBox(height: 22),
            ],
          ),
          FloatingHeader(
            leading: FloatingHeaderButton(
              icon: Icons.arrow_back,
              tooltip: 'Voltar',
              onPressed: () => Navigator.of(context).pop(),
            ),
            trailing: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                FloatingHeaderButton(
                  icon: Icons.share,
                  tooltip: 'Compartilhar oração',
                  onPressed: () => shareText(
                    context,
                    '${prayer.title}\n\n${prayer.body}',
                  ),
                ),
                SizedBox(width: 6),
                FloatingHeaderButton(
                  icon: _favorite ? Icons.bookmark : Icons.bookmark_border,
                  tooltip: _favorite ? 'Remover dos favoritos' : 'Favoritar',
                  color: _favorite ? AppTheme.goldDeep : AppTheme.crimson,
                  onPressed: _toggleFavorite,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
