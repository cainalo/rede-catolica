import 'package:flutter/material.dart';

import '../data/prayer_content.dart';
import '../data/store.dart';
import '../theme/app_theme.dart';
import '../widgets/cathedral_decor.dart';
import '../utils/share.dart';
import '../widgets/floating_header.dart';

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
          padding: const EdgeInsets.only(bottom: 10),
          child: Container(
            width: double.infinity,
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: i.isEven ? AppTheme.cream : AppTheme.paper,
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: AppTheme.border),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  parts[i].title.toUpperCase(),
                  style: const TextStyle(
                    color: AppTheme.goldDeep,
                    fontWeight: FontWeight.w800,
                    fontSize: 10,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  parts[i].text,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: 'Georgia',
                    fontSize: 16,
                    height: 1.65,
                    color: AppTheme.ink,
                  ),
                ),
              ],
            ),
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
          const CathedralBackdrop(),
          ListView(
            padding: const EdgeInsets.fromLTRB(
              24,
              FloatingHeader.topPadding,
              24,
              32,
            ),
            children: [
              const Text(
                'ORAÇÃO DA IGREJA',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppTheme.goldDeep,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.8,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                prayer.title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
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
                const SizedBox(height: 10),
                Text(
                  prayer.reference!,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w700,
                    color: AppTheme.crimson,
                  ),
                ),
              ],
              const SizedBox(height: 24),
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
                const SizedBox(height: 8),
                Text(
                  _showLatin
                      ? 'Texto tradicional em latim'
                      : 'Versão em português',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontSize: 13,
                    color: AppTheme.muted,
                  ),
                ),
                const SizedBox(height: 16),
              ],
              Center(
                child: ConstrainedBox(
                  constraints: const BoxConstraints(maxWidth: 700),
                  child: Container(
                    padding: const EdgeInsets.fromLTRB(22, 24, 22, 10),
                    decoration: BoxDecoration(
                      color: AppTheme.card,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: AppTheme.border,
                        width: 0.9,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.wine.withValues(alpha: 0.05),
                          blurRadius: 16,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      children: prayer.id == 'angelus'
                          ? _angelusCards()
                          : [
                              for (final paragraph in paragraphs)
                                Padding(
                                  padding: const EdgeInsets.only(bottom: 14),
                                  child: Text(
                                    paragraph,
                                    textAlign: TextAlign.justify,
                                    style: const TextStyle(
                                      fontFamily: 'Georgia',
                                      fontSize: 17,
                                      height: 1.78,
                                      color: AppTheme.ink,
                                    ),
                                  ),
                                ),
                            ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 18),
              OutlinedButton.icon(
                onPressed: _journeyPrayerDone ? null : _recordPrayer,
                icon: Icon(_journeyPrayerDone
                    ? Icons.check_circle_rounded
                    : Icons.volunteer_activism_rounded),
                label: Text(_journeyPrayerDone
                    ? 'Trilha de Oração concluída hoje'
                    : 'Marcar como rezada'),
              ),
              const SizedBox(height: 22),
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
                const SizedBox(width: 6),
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
