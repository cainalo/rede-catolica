import 'package:flutter/material.dart';

import '../data/liturgical_calendar.dart';
import '../data/saints_content.dart';
import '../data/store.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/floating_header.dart';
import 'prayer_reader_screen.dart';
import 'rosary_screen.dart';
import 'saint_detail_screen.dart';
import 'daily_liturgy_screen.dart';

/// Visão diária com o essencial: liturgia, santo do dia e uma oração sugerida.
class TodayScreen extends StatefulWidget {
  const TodayScreen({
    super.key,
    required this.store,
    this.onSelectTab,
  });

  final LocalStore store;
  final ValueChanged<int>? onSelectTab;

  @override
  State<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends State<TodayScreen> {
  static const _months = [
    'janeiro', 'fevereiro', 'março', 'abril', 'maio', 'junho',
    'julho', 'agosto', 'setembro', 'outubro', 'novembro', 'dezembro',
  ];

  Saint? _saintFor(DateTime date) {
    for (final saint in saints) {
      if (saint.feastMonth == date.month && saint.feastDay == date.day) {
        return saint;
      }
    }
    return null;
  }

  void _openSaintOfDay(DateTime date) {
    final saint = _saintFor(date);
    if (saint == null) {
      widget.onSelectTab?.call(4);
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SaintDetailScreen(store: widget.store, saint: saint),
      ),
    );
  }

  void _openPrayer(String prayerId) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PrayerReaderScreen(
          store: widget.store,
          prayerId: prayerId,
        ),
      ),
    );
  }

  void _openDailyLiturgy(DateTime date) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => DailyLiturgyScreen(initialDate: date),
      ),
    );
  }

  void _openRosary() {
    Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => RosaryScreen(store: widget.store)),
    );
  }

  String _longDate(DateTime date) {
    final weekday = [
      'segunda-feira', 'terça-feira', 'quarta-feira', 'quinta-feira',
      'sexta-feira', 'sábado', 'domingo',
    ][date.weekday - 1];
    return '$weekday, ${date.day} de ${_months[date.month - 1]} de ${date.year}';
  }

  Color _liturgicalColor(String color) {
    switch (color) {
      case 'vermelho':
        return AppTheme.crimsonBright;
      case 'verde':
        return const Color(0xFF2E6B34);
      case 'roxo':
        return const Color(0xFF5B2D8E);
      case 'rosa':
        return const Color(0xFFB76883);
      default:
        return AppTheme.goldDeep;
    }
  }

  Widget _dailyLiturgyCard(LiturgicalDay day) {
    final accent = _liturgicalColor(day.color);
    final sameTitle = day.title.trim().toLowerCase() ==
        day.season.trim().toLowerCase();

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(18),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    _longDate(day.date).toUpperCase(),
                    style: TextStyle(
                      color: AppTheme.muted,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 0.9,
                    ),
                  ),
                ),
                Container(
                  width: 9,
                  height: 9,
                  decoration: BoxDecoration(color: accent, shape: BoxShape.circle),
                ),
                const SizedBox(width: 7),
                Text(
                  day.color.toUpperCase(),
                  style: TextStyle(
                    color: accent,
                    fontSize: 9,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 0.7,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Text(
              'TEMPO LITÚRGICO',
              style: TextStyle(
                color: AppTheme.goldDeep,
                fontSize: 9,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.4,
              ),
            ),
            const SizedBox(height: 5),
            Text(day.season, style: Theme.of(context).textTheme.headlineSmall),
            if (!sameTitle) ...[
              const SizedBox(height: 4),
              Text(day.title, style: Theme.of(context).textTheme.titleMedium),
            ],
            if (day.rank.isNotEmpty) ...[
              const SizedBox(height: 4),
              Text(day.rank, style: Theme.of(context).textTheme.bodySmall),
            ],
            if (day.readings != null) ...[
              const SizedBox(height: 15),
              Divider(color: AppTheme.border, height: 1),
              const SizedBox(height: 12),
              Text(
                'LEITURAS DA LITURGIA DIÁRIA',
                style: TextStyle(
                  color: AppTheme.goldDeep,
                  fontSize: 9,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.1,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                day.readings!,
                style: TextStyle(
                  color: AppTheme.ink,
                  fontSize: 13,
                  height: 1.45,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
            if (day.fasting != null) ...[
              const SizedBox(height: 12),
              Text(
                day.fasting!,
                style: TextStyle(
                  color: AppTheme.crimson,
                  fontSize: 12,
                  height: 1.45,
                ),
              ),
            ],
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 2,
              children: [
                TextButton.icon(
                  onPressed: () => _openDailyLiturgy(day.date),
                  icon: const Icon(Icons.menu_book_rounded, size: 17),
                  label: const Text('Liturgia completa'),
                ),
                TextButton.icon(
                  onPressed: () => widget.onSelectTab?.call(1),
                  icon: const Icon(Icons.auto_stories_outlined, size: 17),
                  label: const Text('Abrir Bíblia'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _saintOfDayCard(DateTime date) {
    final saint = _saintFor(date);
    return Card(
      margin: EdgeInsets.zero,
      child: InkWell(
        onTap: () => _openSaintOfDay(date),
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(13),
                child: SizedBox(
                  width: 60,
                  height: 72,
                  child: saint?.image != null
                      ? Image.asset(
                          saint!.image!,
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => ColoredBox(
                            color: AppTheme.cream,
                            child: Icon(
                              Icons.person_outline_rounded,
                              color: AppTheme.goldDeep,
                            ),
                          ),
                        )
                      : ColoredBox(
                          color: AppTheme.cream,
                          child: Icon(
                            Icons.workspace_premium_outlined,
                            color: AppTheme.goldDeep,
                            size: 28,
                          ),
                        ),
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'SANTO DO DIA',
                      style: TextStyle(
                        color: AppTheme.goldDeep,
                        fontWeight: FontWeight.w900,
                        fontSize: 9,
                        letterSpacing: 1.2,
                      ),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      saint?.name ?? 'Conheça os santos da Igreja',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    const SizedBox(height: 3),
                    Text(
                      saint == null
                          ? 'Consulte o calendário e suas memórias.'
                          : '${saint.category} · ${saint.feastDay} de ${_months[saint.feastMonth - 1]}',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                  ],
                ),
              ),
              Icon(Icons.chevron_right_rounded, color: AppTheme.muted),
            ],
          ),
        ),
      ),
    );
  }

  Widget _prayerOfTheMomentCard() {
    final hour = DateTime.now().hour;
    final String period;
    final String title;
    final String subtitle;
    final String prayerId;
    final IconData icon;

    if (hour >= 5 && hour < 12) {
      period = 'MANHÃ';
      title = 'Comece o dia com o Pai-Nosso';
      subtitle = 'Entregue ao Senhor o que este dia trouxer.';
      prayerId = 'pai-nosso';
      icon = Icons.wb_twilight_rounded;
    } else if (hour >= 12 && hour < 18) {
      period = 'MEIO-DIA E TARDE';
      title = 'Faça uma pausa para o Angelus';
      subtitle = 'Recorde a Encarnação e acolha a Palavra.';
      prayerId = 'angelus';
      icon = Icons.wb_sunny_outlined;
    } else {
      period = 'NOITE';
      title = 'Encerre o dia com uma Ave-Maria';
      subtitle = 'Confie a noite e suas intenções à intercessão de Maria.';
      prayerId = 'ave-maria';
      icon = Icons.nights_stay_outlined;
    }

    return Card(
      margin: EdgeInsets.zero,
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          children: [
            Icon(icon, color: AppTheme.goldDeep, size: 27),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'ORAÇÃO PARA ESTE HORÁRIO · $period',
                    style: TextStyle(
                      color: AppTheme.goldDeep,
                      fontSize: 8.5,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.7,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(title, style: Theme.of(context).textTheme.titleMedium),
                  const SizedBox(height: 3),
                  Text(subtitle, style: Theme.of(context).textTheme.bodySmall),
                  const SizedBox(height: 7),
                  TextButton(
                    onPressed: () => _openPrayer(prayerId),
                    style: TextButton.styleFrom(
                      padding: EdgeInsets.zero,
                      minimumSize: const Size(0, 32),
                      tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                    ),
                    child: const Text('Rezar agora'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _exploreCard() {
    return Card(
      margin: EdgeInsets.zero,
      child: Column(
        children: [
          ListTile(
            leading: Icon(Icons.auto_awesome_outlined, color: AppTheme.goldDeep),
            title: const Text('Conheça os santos'),
            subtitle: const Text('Vidas, testemunhos e espiritualidade'),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => widget.onSelectTab?.call(4),
          ),
          Divider(height: 1, color: AppTheme.border),
          ListTile(
            leading: Icon(Icons.volunteer_activism_outlined, color: AppTheme.goldDeep),
            title: const Text('Explore as orações'),
            subtitle: const Text('Orações tradicionais e devoções'),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: () => widget.onSelectTab?.call(3),
          ),
          Divider(height: 1, color: AppTheme.border),
          ListTile(
            leading: Icon(Icons.radio_button_checked_rounded, color: AppTheme.goldDeep),
            title: const Text('Rezar um terço'),
            subtitle: const Text('Mistérios e meditações do dia'),
            trailing: const Icon(Icons.chevron_right_rounded),
            onTap: _openRosary,
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final now = DateTime.now();
    final today = liturgicalDayFor(now);

    return ListView(
      padding: const EdgeInsets.fromLTRB(
        16,
        FloatingHeader.topPadding + 8,
        16,
        108,
      ),
      children: [
        _dailyLiturgyCard(today),
        const SizedBox(height: 12),
        _saintOfDayCard(now),
        const SizedBox(height: 12),
        _prayerOfTheMomentCard(),
        const SizedBox(height: 12),
        _exploreCard(),
      ],
    );
  }
}
