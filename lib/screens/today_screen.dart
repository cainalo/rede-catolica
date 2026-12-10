import 'dart:math';

import 'package:flutter/material.dart';

import '../data/bible_canon.dart';
import '../data/bible_text.dart';
import '../data/liturgical_calendar.dart';
import '../data/store.dart';
import '../data/saints_content.dart';
import '../data/study_content.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_entrance.dart';
import '../widgets/floating_header.dart';
import '../widgets/motion.dart';
import 'bible_reader_screen.dart';
import 'lesson_reader_screen.dart';
import 'prayer_reader_screen.dart';
import 'prayer_screen.dart';
import 'saint_detail_screen.dart';

/// Tela inicial "Hoje": o dia litúrgico e o calendário de 2026.
///
/// O aplicativo gira em torno do calendário litúrgico: aqui aparecem
/// a data, o tempo litúrgico, a festa ou memória do dia, a cor
/// litúrgica, as leituras da missa (quando conhecidas), o jejum ou a
/// abstinência do dia, a hora de oração do momento e o que continuar
/// ("continuar de onde parei"). Abaixo, o calendário navegável de 2026
/// marca os dias de festa com a cor litúrgica.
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
        builder: (_) => PrayerScreen(store: widget.store),
      ),
    );
  }

  void _openRandomReading({required bool gospelOnly}) {
    const gospelIds = {'mat', 'mrk', 'luk', 'jhn'};
    final choices = bibleChapters
        .where((chapter) => !gospelOnly || gospelIds.contains(chapter.bookId))
        .toList();
    if (choices.isEmpty) return;
    final chosen = choices[Random().nextInt(choices.length)];
    final book = _bookById(chosen.bookId);
    if (book == null) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BibleReaderScreen(
          store: widget.store,
          book: book,
          chapter: chosen.chapter,
        ),
      ),
    );
  }

  void _openLiturgicalReading(String reference) {
    final match = RegExp(r'(Mt|Mc|Lc|Jo)\s+(\d+)').firstMatch(reference);
    if (match == null) return;
    final id = switch (match.group(1)) {
      'Mt' => 'mat',
      'Mc' => 'mrk',
      'Lc' => 'luk',
      'Jo' => 'jhn',
      _ => '',
    };
    final book = _bookById(id);
    final chapter = int.tryParse(match.group(2) ?? '');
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

  Widget _liturgicalHero(LiturgicalDay day) {
    final sameTitle = day.title.trim().toLowerCase() ==
        day.season.trim().toLowerCase();
    final image = switch (day.season) {
      'Advento' || 'Quaresma' => 'assets/images/capa-velas.webp',
      'Tempo Pascal' => 'assets/images/capa-amanhecer.webp',
      'Tempo do Natal' => 'assets/images/capa-oracao.webp',
      _ => 'assets/images/capa-igreja.webp',
    };
    final accent = _liturgicalColor(day.color);
    final invitation = switch (day.season) {
      'Advento' => 'A esperança prepara o coração para a vinda do Senhor.',
      'Quaresma' => 'Um caminho de conversão, oração e caridade.',
      'Tempo Pascal' => 'Cristo vive: a alegria da Ressurreição renova tudo.',
      'Tempo do Natal' => 'O Verbo se fez carne e habitou entre nós.',
      _ => 'Caminhamos com Cristo na vida ordinária e na missão.',
    };

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: SizedBox(
          height: 224,
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset(image, fit: BoxFit.cover),
              const ColoredBox(color: Color(0xB84B1727)),
              Positioned(
                right: -10,
                top: 10,
                child: Icon(
                  Icons.auto_awesome,
                  size: 118,
                  color: AppTheme.goldSoft.withValues(alpha: 0.16),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(22, 22, 22, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: accent,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 8),
                        const Text(
                          'TEMPO LITÚRGICO',
                          style: TextStyle(
                            color: AppTheme.goldSoft,
                            fontWeight: FontWeight.w800,
                            fontSize: 10.5,
                            letterSpacing: 1.8,
                          ),
                        ),
                      ],
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          day.season,
                          style: const TextStyle(
                            fontFamily: 'Georgia',
                            fontSize: 31,
                            height: 1.05,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        if (!sameTitle) ...[
                          const SizedBox(height: 5),
                          Text(
                            day.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              fontFamily: 'Georgia',
                              fontSize: 17,
                              height: 1.2,
                              color: Colors.white,
                            ),
                          ),
                        ],
                        const SizedBox(height: 8),
                        Text(
                          invitation,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.88),
                            fontSize: 12.5,
                            height: 1.35,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        Icon(
                          Icons.calendar_today_outlined,
                          size: 14,
                          color: Colors.white.withValues(alpha: 0.82),
                        ),
                        const SizedBox(width: 7),
                        Expanded(
                          child: Text(
                            _longDate(day.date),
                            style: TextStyle(
                              color: Colors.white.withValues(alpha: 0.9),
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        if (day.rank.isNotEmpty)
                          Text(
                            day.rank.toUpperCase(),
                            style: const TextStyle(
                              color: AppTheme.goldSoft,
                              fontSize: 9.5,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.1,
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

  Widget _dailyLiturgyCard(LiturgicalDay day) {
    final reference = day.readings;
    if (reference == null ||
        !RegExp(r'(Mt|Mc|Lc|Jo)\s+(\d+)').hasMatch(reference)) {
      return const SizedBox.shrink();
    }
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Container(
        padding: const EdgeInsets.all(17),
        decoration: BoxDecoration(
          color: const Color(0xFFE8EFE8),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: const Color(0xFFD2E0D3)),
        ),
        child: Row(
          children: [
            Container(
              width: 46,
              height: 46,
              decoration: BoxDecoration(
                color: const Color(0xFFD4E1D4),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Icon(
                Icons.menu_book_rounded,
                color: Color(0xFF355D4B),
                size: 23,
              ),
            ),
            const SizedBox(width: 13),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'PALAVRA DA CELEBRAÇÃO',
                    style: TextStyle(
                      color: Color(0xFF355D4B),
                      fontWeight: FontWeight.w800,
                      fontSize: 9.5,
                      letterSpacing: 1.1,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    reference,
                    style: const TextStyle(
                      color: AppTheme.ink,
                      fontFamily: 'Georgia',
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 2),
                  const Text(
                    'Referência disponível nesta edição local',
                    style: TextStyle(
                      color: AppTheme.muted,
                      fontSize: 11.5,
                    ),
                  ),
                ],
              ),
            ),
            IconButton(
              tooltip: 'Abrir leitura',
              onPressed: () => _openLiturgicalReading(reference),
              icon: const Icon(
                Icons.arrow_forward_rounded,
                color: Color(0xFF355D4B),
              ),
            ),
          ],
        ),
      ),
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
          color: const Color(0xFFF3E8D7),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: const Color(0xFFE5D4B8)),
        ),
        child: Row(
          children: [
            Container(
              height: 48,
              width: 48,
              decoration: BoxDecoration(
                color: const Color(0xFFE6D2B0),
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
        background: Color(0xFFF2E8D8),
        foreground: Color(0xFF8A6038),
      ),
      (
        period: 'MEIO-DIA',
        title: 'Angelus',
        prayerId: 'angelus',
        icon: Icons.wb_sunny_rounded,
        background: Color(0xFFE6EEE5),
        foreground: Color(0xFF41664D),
      ),
      (
        period: 'NOITE',
        title: 'Credo',
        prayerId: 'credo',
        icon: Icons.nights_stay_rounded,
        background: Color(0xFFECEAF3),
        foreground: Color(0xFF555C83),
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
                          SizedBox(height: 4),
                          Text(
                            'Abra uma passagem da Bíblia sem sair do aplicativo.',
                            style: TextStyle(
                              color: Color(0xFFE0E9E0),
                              fontSize: 12,
                              height: 1.4,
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
      default:
        return AppTheme.goldDeep;
    }
  }

  /// Hora da Liturgia das Horas para o momento do dia.
  (String, String) _currentHour() {
    final hour = DateTime.now().hour;
    if (hour >= 5 && hour < 8) {
      return ('Laudes', 'Oração da manhã — o louvor do dia que nasce.');
    }
    if (hour >= 8 && hour < 12) {
      return ('Hora Média — Terça', 'Pequena pausa de oração no meio da manhã.');
    }
    if (hour >= 12 && hour < 15) {
      return ('Hora Média — Sexta', 'Pausa do meio-dia. Às 12h, reza-se o Angelus.');
    }
    if (hour >= 15 && hour < 18) {
      return ('Hora Média — Noa', 'Pausa da tarde, na hora da Paixão do Senhor.');
    }
    if (hour >= 18 && hour < 21) {
      return ('Vésperas', 'Oração da tarde — o louvor do fim do dia.');
    }
    if (hour >= 21 || hour < 5) {
      return ('Completas', 'Oração da noite, antes do descanso.');
    }
    return ('Ofício das Leituras', 'A oração da Palavra, em qualquer hora.');
  }

  bool get _isAngelusHour {
    final hour = DateTime.now().hour;
    return hour == 6 || hour == 12 || hour == 18;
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

  @override
  Widget build(BuildContext context) {
    final today = liturgicalDayFor(DateTime.now());
    final selected = liturgicalDayFor(_selected);
    final hour = _currentHour();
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
        // Leituras do dia, santo do dia e rotina de oração.
        _dailyLiturgyCard(today),
        _saintOfDayCard(DateTime.now()),
        _readingAndPrayerCard(),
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
        // Hora de oração do momento.
        AnimatedEntrance(
          index: 2,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Icon(
                      Icons.schedule,
                      color: AppTheme.crimson,
                      size: 28,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _isAngelusHour
                                ? 'Hora do Angelus — ${hour.$1}'
                                : hour.$1,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          Text(hour.$2, style: const TextStyle(height: 1.5)),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => PrayerReaderScreen(
                              store: widget.store,
                              prayerId: 'angelus',
                            ),
                          ),
                        );
                      },
                      child: const Text('Rezar'),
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
