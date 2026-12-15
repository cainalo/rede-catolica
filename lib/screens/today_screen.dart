import 'dart:math';

import 'package:flutter/material.dart';

import '../data/bible_canon.dart';
import '../data/liturgical_calendar.dart';
import '../data/reading_passage_picker.dart';
import '../data/store.dart';
import '../data/saints_content.dart';
import '../data/study_content.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_entrance.dart';
import '../widgets/cathedral_decor.dart';
import '../widgets/floating_header.dart';
import '../widgets/motion.dart';
import 'bible_reader_screen.dart';
import 'lesson_reader_screen.dart';
import 'journey_screen.dart';
import 'lectio_divina_screen.dart';
import 'prayer_reader_screen.dart';
import 'prayer_screen.dart';
import 'rosary_screen.dart';
import 'saint_detail_screen.dart';

/// Tela inicial "Hoje": o dia litúrgico e o calendário de 2026.
///
/// O aplicativo gira em torno do calendário litúrgico: aqui aparecem
/// a data, o tempo litúrgico, a festa ou memória do dia, a cor
/// litúrgica, o jejum ou abstinência quando previstos, o santo do dia,
/// propostas de leitura orante e o que continuar de onde parei. Abaixo,
/// o calendário navegável de 2026 marca os dias de festa com a cor litúrgica.
class TodayScreen extends StatefulWidget {
  const TodayScreen({super.key, required this.store});

  final LocalStore store;

  @override
  State<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends State<TodayScreen> {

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
    if (saint == null) return;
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

  void _openPrayerArea() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PrayerScreen(store: widget.store, standalone: true),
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

  void _showOratoryObject({
    required IconData icon,
    required Color accent,
    required String title,
    required String description,
    required String actionLabel,
    required VoidCallback onOpen,
  }) {
    showModalBottomSheet<void>(
      context: context,
      useSafeArea: true,
      isScrollControlled: false,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha: 0.72),
      builder: (sheetContext) => Padding(
        padding: const EdgeInsets.fromLTRB(12, 0, 12, 12),
        child: Container(
          decoration: BoxDecoration(
            color: AppTheme.card,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: accent.withValues(alpha: 0.62)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.52),
                blurRadius: 34,
                offset: const Offset(0, -8),
              ),
              BoxShadow(
                color: accent.withValues(alpha: 0.08),
                blurRadius: 26,
                spreadRadius: 1,
              ),
            ],
          ),
          child: Padding(
            padding: const EdgeInsets.fromLTRB(22, 13, 22, 22),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Center(
                  child: Container(
                    width: 42,
                    height: 4,
                    decoration: BoxDecoration(
                      color: AppTheme.gold.withValues(alpha: 0.42),
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                Center(
                  child: Container(
                    width: 68,
                    height: 68,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: accent.withValues(alpha: 0.12),
                      border: Border.all(
                        color: accent.withValues(alpha: 0.62),
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: accent.withValues(alpha: 0.15),
                          blurRadius: 24,
                          spreadRadius: 2,
                        ),
                      ],
                    ),
                    child: Icon(icon, color: accent, size: 30),
                  ),
                ),
                const SizedBox(height: 16),
                Text(
                  title,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppTheme.ink,
                    fontFamily: 'Georgia',
                    fontSize: 25,
                    fontWeight: FontWeight.w600,
                  ),
                ),
                const SizedBox(height: 9),
                Text(
                  description,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppTheme.muted,
                    fontSize: 14,
                    height: 1.55,
                  ),
                ),
                const SizedBox(height: 20),
                ElevatedButton.icon(
                  onPressed: () {
                    Navigator.of(sheetContext).pop();
                    onOpen();
                  },
                  icon: const Icon(Icons.arrow_forward_rounded, size: 18),
                  label: Text(actionLabel),
                ),
                const SizedBox(height: 5),
                TextButton(
                  onPressed: () => Navigator.of(sheetContext).pop(),
                  child: const Text('Permanecer aqui'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _oratoryScene() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 0),
      child: Container(
        height: 244,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          border: Border.all(
            color: AppTheme.gold.withValues(alpha: 0.72),
            width: 1,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.42),
              blurRadius: 28,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(27),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(
                'assets/images/capa-velas.webp',
                fit: BoxFit.cover,
                alignment: const Alignment(0.5, 0.38),
              ),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0xA909070C),
                      Color(0x55120B13),
                      Color(0xEA100B13),
                    ],
                    stops: [0, 0.38, 1],
                  ),
                ),
              ),
              Positioned(
                right: -42,
                top: -76,
                child: IgnorePointer(
                  child: Container(
                    width: 190,
                    height: 190,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(
                        colors: [
                          AppTheme.gold.withValues(alpha: 0.19),
                          AppTheme.gold.withValues(alpha: 0.025),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 16, 18, 58),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.local_fire_department_rounded,
                          color: AppTheme.goldLight,
                          size: 15,
                        ),
                        const SizedBox(width: 7),
                        const Text(
                          'UM ESPAÇO DE RECOLHIMENTO',
                          style: TextStyle(
                            color: AppTheme.goldLight,
                            fontSize: 9,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.55,
                          ),
                        ),
                        const Spacer(),
                        Icon(
                          Icons.touch_app_rounded,
                          color: Colors.white.withValues(alpha: 0.72),
                          size: 17,
                        ),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Escolha por onde começar.',
                      style: TextStyle(
                        color: Colors.white,
                        fontFamily: 'Georgia',
                        fontSize: 22,
                        fontWeight: FontWeight.w600,
                        shadows: [
                          Shadow(color: Colors.black87, blurRadius: 14),
                        ],
                      ),
                    ),
                    const Spacer(),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceAround,
                      children: [
                        _OratoryObjectButton(
                          icon: Icons.menu_book_rounded,
                          label: 'Palavra',
                          accent: AppTheme.goldLight,
                          onTap: () => _showOratoryObject(
                            icon: Icons.menu_book_rounded,
                            accent: AppTheme.goldLight,
                            title: 'Bíblia aberta',
                            description:
                                'Escolha um trecho da Escritura e entre na leitura orante. Acompanhe os passos de escuta, meditação, oração e silêncio.',
                            actionLabel: 'Abrir leitura orante',
                            onOpen: () => _openRandomReading(gospelOnly: false),
                          ),
                        ),
                        _OratoryObjectButton(
                          icon: Icons.flare_rounded,
                          label: 'Oração',
                          accent: AppTheme.goldLight,
                          onTap: () => _showOratoryObject(
                            icon: Icons.flare_rounded,
                            accent: AppTheme.goldLight,
                            title: 'Vela acesa',
                            description:
                                'Encontre as orações tradicionais da Igreja, retome suas intenções e reserve um momento de recolhimento.',
                            actionLabel: 'Abrir orações',
                            onOpen: _openPrayerArea,
                          ),
                        ),
                        _OratoryObjectButton(
                          icon: Icons.grain_rounded,
                          label: 'Terço',
                          accent: AppTheme.goldLight,
                          onTap: () => _showOratoryObject(
                            icon: Icons.grain_rounded,
                            accent: AppTheme.goldLight,
                            title: 'Rosário',
                            description:
                                'Reze os mistérios próprios do dia com passagens bíblicas e meditações organizadas em cinco dezenas.',
                            actionLabel: 'Rezar o terço',
                            onOpen: _openRosary,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _openRandomReading({required bool gospelOnly}) {
    final passage = pickRandomBiblePassage(
      gospelOnly: gospelOnly,
      random: Random(),
    );
    if (passage == null) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => LectioDivinaScreen(
          store: widget.store,
          passage: passage,
        ),
      ),
    );
  }

  Widget _liturgicalHero(LiturgicalDay day) {
    final sameTitle = day.title.trim().toLowerCase() == day.season.trim().toLowerCase();
    final image = switch (day.season) {
      'Advento' || 'Quaresma' => 'assets/images/capa-velas.webp',
      'Tempo Pascal' => 'assets/images/capa-amanhecer.webp',
      'Tempo do Natal' => 'assets/images/capa-oracao.webp',
      _ => 'assets/images/capa-igreja.webp',
    };
    final invitation = switch (day.season) {
      'Advento' => 'A esperança prepara o coração para a vinda do Senhor.',
      'Quaresma' => 'Um caminho de conversão, oração e caridade.',
      'Tempo Pascal' => 'Cristo vive: a alegria da Ressurreição renova tudo.',
      'Tempo do Natal' => 'O Verbo se fez carne e habitou entre nós.',
      _ => 'Caminhamos com Cristo na vida ordinária e na missão.',
    };
    return CathedralHero(
      image: image, eyebrow: 'Tempo litúrgico', title: day.season,
      subtitle: sameTitle ? invitation : '${day.title} · $invitation',
      footer: _longDate(day.date), detail: day.rank.isEmpty ? null : day.rank,
      accent: _liturgicalColor(day.color), height: 278,
    );
  }

  Widget _saintOfDayCard(DateTime date) {
    final saint = _saintFor(date);
    if (saint == null) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        decoration: BoxDecoration(
          color: AppTheme.card,
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: AppTheme.border),
        ),
        child: Row(
          children: [
            Container(
              height: 48,
              width: 48,
              decoration: BoxDecoration(
                color: AppTheme.wine,
                borderRadius: BorderRadius.circular(17),
              ),
              child: const Icon(
                Icons.workspace_premium_rounded,
                color: Color(0xFF855C2D),
                size: 25,
              ),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'SANTO DO DIA',
                    style: TextStyle(
                      color: Color(0xFF855C2D),
                      fontWeight: FontWeight.w800,
                      fontSize: 9.5,
                      letterSpacing: 1.2,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    saint.name,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: 'Georgia',
                      fontSize: 17,
                      fontWeight: FontWeight.w600,
                      color: AppTheme.ink,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Conhecer o santo',
              onPressed: () => _openSaintOfDay(date),
              icon: const Icon(Icons.arrow_forward_rounded),
              color: const Color(0xFF855C2D),
            ),
          ],
        ),
      ),
    );
  }

  void _openSaint(Saint saint) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => SaintDetailScreen(store: widget.store, saint: saint),
    ));
  }

  Widget _saintPortraitRail() {
    final featured = saints.take(10).toList();
    final screenWidth = MediaQuery.sizeOf(context).width;
    return Padding(
      padding: const EdgeInsets.only(top: 22),
      child: SizedBox(
        width: screenWidth,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Row(children: [
                const Expanded(child: SectionLabel('GALERIA DOS SANTOS')),
                Text('${saints.length} retratos', style: const TextStyle(
                  color: AppTheme.goldDeep, fontSize: 10, fontWeight: FontWeight.w700,
                )),
              ]),
            ),
            const SizedBox(height: 11),
            SizedBox(
              height: 184,
              child: OverflowBox(
                alignment: Alignment.centerLeft,
                minWidth: 0,
                maxWidth: screenWidth + 32,
                child: Transform.translate(
                  offset: const Offset(-16, 0),
                  child: SizedBox(
                    width: screenWidth + 32,
                    height: 184,
                    child: ListView.separated(
                      key: const PageStorageKey<String>('saints-gallery-rail'),
                      clipBehavior: Clip.none,
                      scrollDirection: Axis.horizontal,
                      physics: const BouncingScrollPhysics(),
                      padding: const EdgeInsets.fromLTRB(32, 0, 32, 7),
                      itemCount: featured.length,
                      separatorBuilder: (_, _) => const SizedBox(width: 10),
                      itemBuilder: (context, index) {
                        final saint = featured[index];
                        return Hero(
                          tag: 'saint-${saint.id}',
                          child: CathedralImageTile(
                            image: saint.image ?? 'assets/images/capa-igreja.webp',
                            title: saint.name,
                            kicker: saint.category,
                            width: 136,
                            height: 176,
                            alignment: const Alignment(0, -0.34),
                            subtleOrnaments: true,
                            onTap: () => _openSaint(saint),
                          ),
                        );
                      },
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _readingAndPrayerCard() {
    const routines = <({
      String period,
      String title,
      String prayerId,
      IconData icon,
      Color background,
      Color foreground,
    })>[
      (
        period: 'MANHÃ',
        title: 'Pai-Nosso',
        prayerId: 'pai-nosso',
        icon: Icons.wb_twilight_rounded,
        background: Color(0xFF382A2C),
        foreground: AppTheme.goldLight,
      ),
      (
        period: 'MEIO-DIA',
        title: 'Angelus',
        prayerId: 'angelus',
        icon: Icons.wb_sunny_rounded,
        background: Color(0xFF1D302B),
        foreground: AppTheme.tealAccent,
      ),
      (
        period: 'NOITE',
        title: 'Credo',
        prayerId: 'credo',
        icon: Icons.nights_stay_rounded,
        background: Color(0xFF30283C),
        foreground: AppTheme.indigo,
      ),
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SectionLabel('PALAVRA E ORAÇÃO'),
          const SizedBox(height: 9),
          Container(
            padding: const EdgeInsets.all(17),
            decoration: BoxDecoration(
              color: AppTheme.forest,
              borderRadius: BorderRadius.circular(24),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.forest.withValues(alpha: 0.14),
                  blurRadius: 16,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: 42,
                      height: 42,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: 0.12),
                        borderRadius: BorderRadius.circular(15),
                      ),
                      child: const Icon(
                        Icons.menu_book_rounded,
                        color: AppTheme.goldSoft,
                        size: 22,
                      ),
                    ),
                    const SizedBox(width: 12),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Encontre um trecho para meditar',
                            style: TextStyle(
                              color: Colors.white,
                              fontFamily: 'Georgia',
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 14),
                Wrap(
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: BorderSide(
                          color: Colors.white.withValues(alpha: 0.48),
                        ),
                        minimumSize: const Size(0, 40),
                        padding: const EdgeInsets.symmetric(horizontal: 11),
                      ),
                      onPressed: () => _openRandomReading(gospelOnly: true),
                      icon: const Icon(Icons.auto_stories_rounded, size: 16),
                      label: const Text('Evangelho ao acaso'),
                    ),
                    OutlinedButton.icon(
                      style: OutlinedButton.styleFrom(
                        foregroundColor: Colors.white,
                        side: BorderSide(
                          color: Colors.white.withValues(alpha: 0.48),
                        ),
                        minimumSize: const Size(0, 40),
                        padding: const EdgeInsets.symmetric(horizontal: 11),
                      ),
                      onPressed: () => _openRandomReading(gospelOnly: false),
                      icon: const Icon(Icons.shuffle_rounded, size: 16),
                      label: const Text('Toda a Bíblia'),
                    ),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 3),
            child: Text(
              'Uma pausa para rezar',
              style: TextStyle(
                fontFamily: 'Georgia',
                fontSize: 19,
                fontWeight: FontWeight.w600,
                color: AppTheme.ink,
              ),
            ),
          ),
          const SizedBox(height: 9),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              for (var i = 0; i < routines.length; i++) ...[
                if (i > 0) const SizedBox(width: 8),
                Expanded(
                  child: Material(
                    color: routines[i].background,
                    borderRadius: BorderRadius.circular(20),
                    child: InkWell(
                      borderRadius: BorderRadius.circular(20),
                      onTap: () => _openPrayer(routines[i].prayerId),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 5,
                          vertical: 13,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              routines[i].icon,
                              color: routines[i].foreground,
                              size: 22,
                            ),
                            const SizedBox(height: 8),
                            Text(
                              routines[i].period,
                              maxLines: 1,
                              softWrap: false,
                              style: TextStyle(
                                color: routines[i].foreground,
                                fontSize: 8.5,
                                fontWeight: FontWeight.w800,
                                letterSpacing: 0.5,
                              ),
                            ),
                            const SizedBox(height: 4),
                            Text(
                              routines[i].title,
                              maxLines: 1,
                              softWrap: false,
                              style: const TextStyle(
                                color: AppTheme.ink,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ],
          ),
          const SizedBox(height: 4),
          Align(
            alignment: Alignment.center,
            child: TextButton.icon(
              onPressed: _openPrayerArea,
              icon: const Icon(Icons.self_improvement_rounded, size: 17),
              label: const Text('Explorar todas as orações'),
            ),
          ),
        ],
      ),
    );
  }

  DateTime _selected = DateTime(2026, DateTime.now().month, DateTime.now().day);
  DateTime _visibleMonth = DateTime(2026, DateTime.now().month, 1);

  static const _months = [
    'janeiro', 'fevereiro', 'março', 'abril', 'maio', 'junho', 'julho',
    'agosto', 'setembro', 'outubro', 'novembro', 'dezembro',
  ];
  static const _weekdays = ['D', 'S', 'T', 'Q', 'Q', 'S', 'S'];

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

  BibleBook? _bookById(String id) {
    for (final book in bibleCanon) {
      if (book.id == id) return book;
    }
    return null;
  }

  Lesson? _lessonById(String id) {
    for (final track in studyModules) {
      for (final lesson in track.lessons) {
        if (lesson.id == id) return lesson;
      }
    }
    return null;
  }

  StudyTrack? _trackOfLesson(String id) {
    for (final track in studyModules) {
      if (track.lessons.any((l) => l.id == id)) return track;
    }
    return null;
  }

  void _openLesson(String lessonId) {
    final lesson = _lessonById(lessonId);
    final track = _trackOfLesson(lessonId);
    if (lesson == null || track == null) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => LessonReaderScreen(
          store: widget.store,
          track: track,
          lesson: lesson,
          onProgressChanged: () => setState(() {}),
        ),
      ),
    );
  }

  void _openBible(String lastBible) {
    final parts = lastBible.split(':');
    if (parts.length != 2) return;
    final book = _bookById(parts[0]);
    final chapter = int.tryParse(parts[1]);
    if (book == null || chapter == null) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BibleReaderScreen(
          store: widget.store,
          book: book,
          chapter: chapter,
        ),
      ),
    );
  }


  Widget _journeyCard() {
    final done = widget.store.journeyKindsForDay(DateTime.now()).length;
    final level = widget.store.journeyLevel;
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 14, 16, 0),
      child: InkWell(
        borderRadius: BorderRadius.circular(23),
        onTap: () {
          Navigator.of(context).push(MaterialPageRoute(
            builder: (_) => JourneyScreen(store: widget.store),
          )).then((_) {
            if (mounted) setState(() {});
          });
        },
        child: Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(color: AppTheme.cream,
            borderRadius: BorderRadius.circular(23),
            border: Border.all(color: AppTheme.border)),
          child: Row(children: [
            Container(width: 48, height: 48,
              decoration: BoxDecoration(color: AppTheme.wine,
                borderRadius: BorderRadius.circular(16)),
              child: const Icon(Icons.route_rounded,
                color: AppTheme.goldSoft, size: 25)),
            const SizedBox(width: 13),
            Expanded(child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('SUA JORNADA', style: TextStyle(
                  color: AppTheme.goldDeep, fontSize: 9.5,
                  fontWeight: FontWeight.w800, letterSpacing: 1.3)),
                const SizedBox(height: 3),
                Text('Nível $level · $done de 3 trilhas hoje',
                  style: const TextStyle(color: AppTheme.ink,
                    fontWeight: FontWeight.w800, fontSize: 13)),
                const SizedBox(height: 7),
                ClipRRect(borderRadius: BorderRadius.circular(5),
                  child: LinearProgressIndicator(value: done / 3,
                    minHeight: 5, backgroundColor: AppTheme.stone,
                    color: AppTheme.forest)),
              ],
            )),
            const SizedBox(width: 8),
            const Icon(Icons.arrow_forward_ios_rounded,
              color: AppTheme.goldSoft, size: 16),
          ]),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final today = liturgicalDayFor(DateTime.now());
    final selected = liturgicalDayFor(_selected);
    final lastLesson = widget.store.lastLesson;
    final lastBible = widget.store.lastBible;

    return ListView(
      padding: const EdgeInsets.only(
        top: FloatingHeader.topPadding,
        bottom: 120,
      ),
      children: [
        const SectionTitle(title: 'Hoje'),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Text(
            _longDate(DateTime.now()),
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppTheme.muted,
              height: 1.45,
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Destaque visual do tempo litúrgico.
        AnimatedEntrance(
          index: 0,
          child: _liturgicalHero(today),
        ),
        AnimatedEntrance(
          index: 1,
          child: _oratoryScene(),
        ),
        // Santo do dia e rotina de oração.
        _saintOfDayCard(DateTime.now()),
        _saintPortraitRail(),
        _readingAndPrayerCard(),
        _journeyCard(),
        // Jejum e abstinência.
        if (today.fasting != null)
          AnimatedEntrance(
            index: 1,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.no_food,
                        color: AppTheme.crimson,
                        size: 28,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Jejum e abstinência',
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                            Text(
                              today.fasting!,
                              style: const TextStyle(height: 1.5),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        // Continuar de onde parei.
        if (lastLesson != null || lastBible != null)
          AnimatedEntrance(
            index: 3,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'CONTINUAR DE ONDE PAREI',
                        style: TextStyle(
                          color: AppTheme.goldDeep,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 2,
                          fontSize: 11,
                        ),
                      ),
                      const SizedBox(height: 8),
                      if (lastLesson != null)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(
                            Icons.menu_book,
                            color: AppTheme.crimson,
                          ),
                          title: Text(
                            _lessonById(lastLesson)?.title ?? 'Lição',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          subtitle: const Text('Última lição aberta'),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => _openLesson(lastLesson),
                        ),
                      if (lastBible != null)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(
                            Icons.book,
                            color: AppTheme.crimson,
                          ),
                          title: Text(
                            () {
                              final parts = lastBible.split(':');
                              final book = _bookById(parts[0]);
                              return book == null
                                  ? 'Bíblia'
                                  : '${book.name} ${parts[1]}';
                            }(),
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          subtitle: const Text('Última leitura bíblica'),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => _openBible(lastBible),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        // Calendário do ano litúrgico apresentado no aplicativo.
        const SizedBox(height: 24),
        const SectionTitle(title: 'Calendário litúrgico'),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        constraints: const BoxConstraints.tightFor(
                          width: 40,
                          height: 40,
                        ),
                        padding: EdgeInsets.zero,
                        icon: const Icon(Icons.chevron_left),
                        onPressed: _visibleMonth.month > 1
                            ? () => setState(() {
                                  _visibleMonth = DateTime(
                                    2026,
                                    _visibleMonth.month - 1,
                                    1,
                                  );
                                })
                            : null,
                        tooltip: 'Mês anterior',
                      ),
                      Expanded(
                        child: Text(
                          '${_months[_visibleMonth.month - 1][0].toUpperCase()}${_months[_visibleMonth.month - 1].substring(1)} de 2026',
                          maxLines: 1,
                          softWrap: false,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontFamily: 'Georgia',
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      IconButton(
                        constraints: const BoxConstraints.tightFor(
                          width: 40,
                          height: 40,
                        ),
                        padding: EdgeInsets.zero,
                        icon: const Icon(Icons.chevron_right),
                        onPressed: _visibleMonth.month < 12
                            ? () => setState(() {
                                  _visibleMonth = DateTime(
                                    2026,
                                    _visibleMonth.month + 1,
                                    1,
                                  );
                                })
                            : null,
                        tooltip: 'Próximo mês',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      for (final day in _weekdays)
                        Expanded(
                          child: Center(
                            child: Text(
                              day,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                color: AppTheme.muted,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ..._monthRows(),
                  const SizedBox(height: 12),
                  const Divider(),
                  const SizedBox(height: 8),
                  Text(
                    selected.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'Georgia',
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (selected.rank.isNotEmpty)
                    Text(
                      selected.rank,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppTheme.goldDeep,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.5,
                        fontSize: 12,
                      ),
                    ),
                  const SizedBox(height: 6),
                  Text(
                    '${selected.season} · cor ${selected.color}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: AppTheme.muted),
                  ),
                  if (selected.readings != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      'Leituras: ${selected.readings!}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(height: 1.5),
                    ),
                  ],
                  if (selected.fasting != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      selected.fasting!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppTheme.crimson,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> _monthRows() {
    final first = DateTime(2026, _visibleMonth.month, 1);
    final daysInMonth = DateTime(2026, _visibleMonth.month + 1, 0).day;
    // Domingo = 0 no calendário.
    final startOffset = first.weekday % 7;
    final cells = <Widget>[];
    final total = startOffset + daysInMonth;
    final rows = (total / 7).ceil();
    var day = 1;
    for (var row = 0; row < rows; row++) {
      final rowCells = <Widget>[];
      for (var col = 0; col < 7; col++) {
        final index = row * 7 + col;
        if (index < startOffset || day > daysInMonth) {
          rowCells.add(const Expanded(child: SizedBox(height: 40)));
        } else {
          final date = DateTime(2026, _visibleMonth.month, day);
          final info = liturgicalDayFor(date);
          final isSelected = _selected.year == date.year &&
              _selected.month == date.month &&
              _selected.day == date.day;
          final isToday = DateTime.now().year == date.year &&
              DateTime.now().month == date.month &&
              DateTime.now().day == date.day;
          final currentDay = day;
          rowCells.add(
            Expanded(
              child: GestureDetector(
                onTap: () => setState(() => _selected = date),
                child: Container(
                  height: 40,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppTheme.crimson
                        : isToday
                            ? AppTheme.gold.withValues(alpha: 0.25)
                            : null,
                    shape: BoxShape.circle,
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Text(
                        '$currentDay',
                        style: TextStyle(
                          fontWeight: isSelected || isToday
                              ? FontWeight.w800
                              : FontWeight.w400,
                          color: isSelected
                              ? Colors.white
                              : AppTheme.ink,
                        ),
                      ),
                      if (info.rank.isNotEmpty)
                        Positioned(
                          bottom: 4,
                          child: Container(
                            width: 5,
                            height: 5,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppTheme.goldSoft
                                  : _liturgicalColor(info.color),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          );
          day++;
        }
      }
      cells.add(Row(children: rowCells));
    }
    return cells;
  }
}

class _OratoryObjectButton extends StatelessWidget {
  const _OratoryObjectButton({
    required this.icon,
    required this.label,
    required this.accent,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final Color accent;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 55,
                height: 55,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: AppTheme.wine.withValues(alpha: 0.78),
                  border: Border.all(
                    color: accent.withValues(alpha: 0.82),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: accent.withValues(alpha: 0.18),
                      blurRadius: 18,
                      spreadRadius: 1,
                    ),
                    const BoxShadow(
                      color: Color(0x66000000),
                      blurRadius: 10,
                      offset: Offset(0, 5),
                    ),
                  ],
                ),
                child: Icon(icon, color: accent, size: 25),
              ),
              const SizedBox(height: 6),
              Text(
                label,
                style: TextStyle(
                  color: Colors.white.withValues(alpha: 0.96),
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.3,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
