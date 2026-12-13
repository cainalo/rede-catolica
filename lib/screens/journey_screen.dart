import 'dart:math';
import 'package:flutter/material.dart';
import '../data/reading_passage_picker.dart';
import '../data/store.dart';
import '../data/study_content.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/cathedral_decor.dart';
import '../widgets/floating_header.dart';
import 'lectio_divina_screen.dart';
import 'lesson_reader_screen.dart';
import 'prayer_screen.dart';

class JourneyScreen extends StatefulWidget {
  const JourneyScreen({super.key, required this.store});
  final LocalStore store;
  @override
  State<JourneyScreen> createState() => _JourneyScreenState();
}

class _JourneyScreenState extends State<JourneyScreen> {
  LocalStore get store => widget.store;

  Future<void> _openWord() async {
    final passage = pickRandomBiblePassage(gospelOnly: false, random: Random());
    if (passage == null) return;
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => LectioDivinaScreen(store: store, passage: passage),
    ));
    if (mounted) setState(() {});
  }

  Future<void> _openPrayer() async {
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => PrayerScreen(store: store, standalone: true),
    ));
    if (mounted) setState(() {});
  }

  Future<void> _openStudy() async {
    Lesson? lessonToOpen;
    StudyTrack? trackToOpen;
    for (final track in studyModules) {
      for (final lesson in track.lessons) {
        if (!store.doneLessons.contains(lesson.id)) {
          lessonToOpen = lesson;
          trackToOpen = track;
          break;
        }
      }
      if (lessonToOpen != null) break;
    }
    if (lessonToOpen == null || trackToOpen == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Você concluiu todas as lições disponíveis.')),
      );
      return;
    }
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => LessonReaderScreen(
        store: store,
        track: trackToOpen!,
        lesson: lessonToOpen!,
        onProgressChanged: () {
          if (mounted) setState(() {});
        },
      ),
    ));
    if (mounted) setState(() {});
  }

  String get _rankName => switch (store.journeyLevel) {
    1 => 'Caminhante', 2 => 'Peregrino', 3 => 'Discípulo',
    4 => 'Missionário', _ => 'Testemunha',
  };

  @override
  Widget build(BuildContext context) {
    final todayKinds = store.journeyKindsForDay(DateTime.now());
    final level = store.journeyLevel;
    final progress = store.journeyLevelProgress / 120;
    final xp = store.journeyXp;
    final now = DateTime.now();
    final weekStart = DateTime(now.year, now.month, now.day)
        .subtract(Duration(days: now.weekday - 1));
    const weekLabels = ['S', 'T', 'Q', 'Q', 'S', 'S', 'D'];
    final achievements = <_Achievement>[
      _Achievement('Primeiro passo', 'Conclua sua primeira atividade.', Icons.flag_rounded, store.journeyActiveDays, 1),
      _Achievement('Palavra viva', 'Caminhe com a Bíblia em cinco dias.', Icons.menu_book_rounded, store.journeyDaysForKind('word'), 5),
      _Achievement('Coração orante', 'Reserve cinco dias à oração.', Icons.volunteer_activism_rounded, store.journeyDaysForKind('prayer'), 5),
      _Achievement('Aprendiz', 'Conclua lições em cinco dias.', Icons.school_rounded, store.journeyDaysForKind('study'), 5),
      _Achievement('Trilha completa', 'Complete as três trilhas no mesmo dia.', Icons.auto_awesome_rounded, store.journeyDaysWithAllPaths, 1),
      _Achievement('Perseverança', 'Alcance sete dias consecutivos.', Icons.local_fire_department_rounded, store.journeyBestStreak, 7),
    ];

    return Scaffold(
      backgroundColor: AppTheme.paper,
      body: Stack(children: [
        const CathedralBackdrop(),
        ListView(
          padding: const EdgeInsets.fromLTRB(16, FloatingHeader.topPadding + 14, 16, 40),
          children: [
            const Text('SUA CAMINHADA', textAlign: TextAlign.center,
              style: TextStyle(color: AppTheme.goldDeep, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1.8)),
            const SizedBox(height: 8),
            Text('Jornada da fé', textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineSmall),
            const SizedBox(height: 5),
            const Text('Pequenos passos, uma caminhada inteira.', textAlign: TextAlign.center,
              style: TextStyle(color: AppTheme.muted, fontSize: 13)),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(color: AppTheme.wine, borderRadius: BorderRadius.circular(26)),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Row(children: [
                  Container(width: 50, height: 50,
                    decoration: BoxDecoration(color: AppTheme.gold.withValues(alpha: 0.18), shape: BoxShape.circle,
                      border: Border.all(color: AppTheme.gold.withValues(alpha: 0.55))),
                    child: const Icon(Icons.route_rounded, color: AppTheme.goldSoft, size: 25)),
                  const SizedBox(width: 13),
                  Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                    Text('NÍVEL $level · $_rankName', style: const TextStyle(color: AppTheme.goldSoft, fontWeight: FontWeight.w800, fontSize: 10, letterSpacing: 1.3)),
                    const SizedBox(height: 4),
                    Text('$xp pontos de jornada', style: const TextStyle(color: Colors.white, fontFamily: 'Georgia', fontSize: 21, fontWeight: FontWeight.w600)),
                  ])),
                ]),
                const SizedBox(height: 20),
                ClipRRect(borderRadius: BorderRadius.circular(8),
                  child: LinearProgressIndicator(value: progress, minHeight: 9,
                    backgroundColor: Colors.white.withValues(alpha: 0.14), color: AppTheme.gold)),
                const SizedBox(height: 7),
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                  Text('${store.journeyLevelProgress}/120 XP neste nível', style: const TextStyle(color: Colors.white70, fontSize: 11)),
                  Text('Nível ${level + 1}', style: const TextStyle(color: AppTheme.goldSoft, fontSize: 11, fontWeight: FontWeight.w700)),
                ]),
                const SizedBox(height: 18),
                Row(children: [
                  Expanded(child: _DarkStat(value: '${store.journeyActiveDays}', label: 'dias ativos')),
                  Container(width: 1, height: 35, color: Colors.white24),
                  Expanded(child: _DarkStat(value: '${store.journeyBestStreak}', label: 'recorde seguido')),
                  Container(width: 1, height: 35, color: Colors.white24),
                  Expanded(child: _DarkStat(value: '${store.journeyDaysWithAllPaths}', label: 'dias completos')),
                ]),
              ]),
            ),
            const SizedBox(height: 22),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('Missões de hoje', style: Theme.of(context).textTheme.titleLarge),
              Text('${todayKinds.length}/3', style: const TextStyle(color: AppTheme.goldDeep, fontWeight: FontWeight.w800)),
            ]),
            const SizedBox(height: 5),
            const Text('Três caminhos possíveis para alimentar sua caminhada.', style: TextStyle(color: AppTheme.muted, fontSize: 12.5)),
            const SizedBox(height: 12),
            _MissionCard(title: 'Palavra', subtitle: 'Faça uma Lectio Divina com a Escritura.',
              icon: Icons.menu_book_rounded, accent: AppTheme.indigo, completed: todayKinds.contains('word'), action: _openWord),
            const SizedBox(height: 9),
            _MissionCard(title: 'Oração', subtitle: 'Reze uma oração ou conclua o terço guiado.',
              icon: Icons.volunteer_activism_rounded, accent: AppTheme.forest, completed: todayKinds.contains('prayer'), action: _openPrayer),
            const SizedBox(height: 9),
            _MissionCard(title: 'Formação', subtitle: 'Conclua uma lição de estudo da fé.',
              icon: Icons.school_rounded, accent: AppTheme.terracotta, completed: todayKinds.contains('study'), action: _openStudy),
            const SizedBox(height: 22),
            Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
              Text('Seu ritmo nesta semana', style: Theme.of(context).textTheme.titleLarge),
              Text('${store.journeyDaysInLastWeek()}/7 dias', style: const TextStyle(color: AppTheme.goldDeep, fontWeight: FontWeight.w800)),
            ]),
            const SizedBox(height: 10),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 16),
              decoration: BoxDecoration(color: AppTheme.card, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppTheme.border)),
              child: Row(children: [
                for (var i = 0; i < 7; i++)
                  Expanded(child: _WeekDay(
                    label: weekLabels[i], date: weekStart.add(Duration(days: i)),
                    active: store.journeyKindsForDay(weekStart.add(Duration(days: i))).isNotEmpty,
                  )),
              ]),
            ),
            const SizedBox(height: 7),
            const Text('O progresso é cumulativo. Um dia de pausa não apaga suas conquistas.',
              textAlign: TextAlign.center, style: TextStyle(color: AppTheme.muted, fontSize: 11)),
            const SizedBox(height: 24),
            Text('Conquistas', style: Theme.of(context).textTheme.titleLarge),
            const SizedBox(height: 12),
            for (var i = 0; i < achievements.length; i++) ...[
              _AchievementCard(item: achievements[i]),
              if (i != achievements.length - 1) const SizedBox(height: 9),
            ],
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(color: AppTheme.cream, borderRadius: BorderRadius.circular(18)),
              child: const Text('Os pontos e níveis acompanham apenas o uso do aplicativo. Não medem santidade, mérito espiritual nem a graça de Deus.',
                textAlign: TextAlign.center, style: TextStyle(color: AppTheme.muted, fontSize: 11.5, height: 1.5)),
            ),
          ],
        ),
        FloatingHeader(leading: FloatingHeaderButton(icon: Icons.arrow_back, tooltip: 'Voltar',
          onPressed: () => Navigator.of(context).pop())),
      ]),
    );
  }
}

class _DarkStat extends StatelessWidget {
  const _DarkStat({required this.value, required this.label});
  final String value, label;
  @override
  Widget build(BuildContext context) => Column(children: [
    Text(value, style: const TextStyle(color: Colors.white, fontFamily: 'Georgia', fontSize: 22, fontWeight: FontWeight.w600)),
    const SizedBox(height: 3),
    Text(label, textAlign: TextAlign.center, style: const TextStyle(color: Colors.white70, fontSize: 9.5)),
  ]);
}

class _MissionCard extends StatelessWidget {
  const _MissionCard({required this.title, required this.subtitle, required this.icon, required this.accent, required this.completed, required this.action});
  final String title, subtitle;
  final IconData icon;
  final Color accent;
  final bool completed;
  final VoidCallback action;
  @override
  Widget build(BuildContext context) => Card(
    margin: EdgeInsets.zero,
    child: InkWell(borderRadius: BorderRadius.circular(22), onTap: action,
      child: Padding(padding: const EdgeInsets.all(14), child: Row(children: [
        Container(width: 46, height: 46, decoration: BoxDecoration(color: accent.withValues(alpha: 0.10), borderRadius: BorderRadius.circular(16)),
          child: Icon(icon, color: accent, size: 23)),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Row(children: [
            Text(title, style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 15)),
            if (completed) ...[const SizedBox(width: 7), const Icon(Icons.check_circle_rounded, color: AppTheme.forest, size: 16)],
          ]),
          const SizedBox(height: 3),
          Text(completed ? 'Trilha concluída hoje.' : subtitle, style: const TextStyle(color: AppTheme.muted, fontSize: 11.5, height: 1.3)),
        ])),
        const SizedBox(width: 8),
        Icon(completed ? Icons.replay_rounded : Icons.arrow_forward_rounded, color: completed ? AppTheme.forest : AppTheme.crimson, size: 20),
      ])),
    ),
  );
}

class _WeekDay extends StatelessWidget {
  const _WeekDay({required this.label, required this.date, required this.active});
  final String label;
  final DateTime date;
  final bool active;
  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final isToday = date.year == today.year && date.month == today.month && date.day == today.day;
    return Column(children: [
      Text(label, style: const TextStyle(color: AppTheme.muted, fontSize: 10, fontWeight: FontWeight.w700)),
      const SizedBox(height: 8),
      AnimatedContainer(duration: const Duration(milliseconds: 220), width: 29, height: 29,
        decoration: BoxDecoration(shape: BoxShape.circle, color: active ? AppTheme.forest : AppTheme.cream,
          border: Border.all(color: isToday ? AppTheme.goldDeep : AppTheme.border, width: isToday ? 2 : 1)),
        child: Icon(active ? Icons.check_rounded : Icons.circle_outlined, size: 14, color: active ? Colors.white : AppTheme.muted)),
    ]);
  }
}

class _Achievement {
  const _Achievement(this.title, this.description, this.icon, this.progress, this.target);
  final String title, description;
  final IconData icon;
  final int progress, target;
  bool get unlocked => progress >= target;
}

class _AchievementCard extends StatelessWidget {
  const _AchievementCard({required this.item});
  final _Achievement item;
  @override
  Widget build(BuildContext context) {
    final value = (item.progress / item.target).clamp(0.0, 1.0).toDouble();
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(color: AppTheme.card, borderRadius: BorderRadius.circular(18),
        border: Border.all(color: item.unlocked ? AppTheme.gold.withValues(alpha: 0.8) : AppTheme.border)),
      child: Row(children: [
        Container(width: 44, height: 44, decoration: BoxDecoration(
          color: item.unlocked ? AppTheme.goldSoft : AppTheme.cream, borderRadius: BorderRadius.circular(15)),
          child: Icon(item.unlocked ? item.icon : Icons.lock_outline_rounded, color: item.unlocked ? AppTheme.goldDeep : AppTheme.muted)),
        const SizedBox(width: 12),
        Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Text(item.title, style: const TextStyle(fontWeight: FontWeight.w800)),
          const SizedBox(height: 2),
          Text(item.description, style: const TextStyle(color: AppTheme.muted, fontSize: 11)),
          const SizedBox(height: 8),
          ClipRRect(borderRadius: BorderRadius.circular(6), child: LinearProgressIndicator(value: value, minHeight: 5,
            backgroundColor: AppTheme.cream, color: item.unlocked ? AppTheme.goldDeep : AppTheme.crimson)),
        ])),
        const SizedBox(width: 10),
        Text('${min(item.progress, item.target)}/${item.target}',
          style: const TextStyle(color: AppTheme.muted, fontSize: 11, fontWeight: FontWeight.w800)),
      ]),
    );
  }
}
