import 'package:flutter/material.dart';

import '../data/store.dart';
import '../data/study_content.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_entrance.dart';
import 'lesson_reader_screen.dart';

class StudyScreen extends StatefulWidget {
  const StudyScreen({super.key, required this.store});

  final LocalStore store;

  @override
  State<StudyScreen> createState() => _StudyScreenState();
}

class _StudyScreenState extends State<StudyScreen> {
  late Set<String> _done;
  late Set<String> _favorites;

  @override
  void initState() {
    super.initState();
    _refresh();
  }

  void _refresh() {
    _done = widget.store.doneLessons;
    _favorites = widget.store.favoriteLessons;
  }

  Future<void> _toggleLesson(String id) async {
    await widget.store.toggleLesson(id);
    setState(_refresh);
  }

  void _openLesson(StudyTrack track, Lesson lesson) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => LessonReaderScreen(
          store: widget.store,
          track: track,
          lesson: lesson,
          onProgressChanged: () => setState(_refresh),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final totalLessons =
        studyModules.fold<int>(0, (sum, t) => sum + t.lessons.length);
    final totalDone = studyModules.fold<int>(
      0,
      (sum, t) => sum + t.lessons.where((l) => _done.contains(l.id)).length,
    );
    final totalMinutes =
        studyModules.fold<int>(0, (sum, t) => sum + t.totalMinutes);
    final overall =
        totalLessons == 0 ? 0.0 : totalDone / totalLessons;

    return ListView(
      padding: const EdgeInsets.only(top: 8, bottom: 120),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
          child: Text(
            'Estudo',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            'Um estudo completo sobre o Caminho Neocatecumenal e a fé católica: leia, reflita e marque o seu progresso.',
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Container(
            padding: const EdgeInsets.all(18),
            decoration: const BoxDecoration(
              gradient: AppTheme.heroGradient,
              borderRadius: BorderRadius.all(Radius.circular(20)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      'SEU PROGRESSO',
                      style: TextStyle(
                        color: AppTheme.goldSoft,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 2,
                        fontSize: 11,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '$totalDone de $totalLessons lições',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 10),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: overall,
                    backgroundColor: Colors.white24,
                    color: AppTheme.gold,
                    minHeight: 8,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  '${(overall * 100).round()}% concluído · cerca de $totalMinutes min de leitura · ${_favorites.length} favorita(s)',
                  style: const TextStyle(
                    color: Colors.white70,
                    fontSize: 13,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 8),
        for (var mi = 0; mi < studyModules.length; mi++)
          AnimatedEntrance(
            index: mi,
            child: _ModuleCard(
              track: studyModules[mi],
              accent: AppTheme.moduleAccents[
                  mi % AppTheme.moduleAccents.length],
              done: _done,
              favorites: _favorites,
              onToggleLesson: _toggleLesson,
              onOpenLesson: _openLesson,
            ),
          ),
      ],
    );
  }
}

class _ModuleCard extends StatelessWidget {
  const _ModuleCard({
    required this.track,
    required this.accent,
    required this.done,
    required this.favorites,
    required this.onToggleLesson,
    required this.onOpenLesson,
  });

  final StudyTrack track;
  final Color accent;
  final Set<String> done;
  final Set<String> favorites;
  final ValueChanged<String> onToggleLesson;
  final void Function(StudyTrack, Lesson) onOpenLesson;

  @override
  Widget build(BuildContext context) {
    final progress = track.progress(done);
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (track.cover != null)
            Stack(
              children: [
                SizedBox(
                  height: 150,
                  width: double.infinity,
                  child: Image.asset(track.cover!, fit: BoxFit.cover),
                ),
                Container(
                  height: 150,
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [Colors.transparent, Color(0xB300293D)],
                    ),
                  ),
                ),
                Positioned(
                  left: 16,
                  right: 16,
                  bottom: 12,
                  child: Text(
                    track.title,
                    style: const TextStyle(
                      fontFamily: 'Georgia',
                      fontSize: 22,
                      fontWeight: FontWeight.w700,
                      color: Colors.white,
                    ),
                  ),
                ),
                Positioned(
                  top: 12,
                  right: 12,
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 10,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: accent,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      '${track.lessons.length} lições',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ),
                ),
              ],
            )
          else
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
              child: Text(
                track.title,
                style: Theme.of(context).textTheme.titleLarge,
              ),
            ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(track.description),
                const SizedBox(height: 12),
                ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: progress,
                    backgroundColor: accent.withValues(alpha: 0.2),
                    color: accent,
                    minHeight: 6,
                  ),
                ),
                const SizedBox(height: 6),
                Text(
                  '${(progress * 100).round()}% concluído · ${track.totalMinutes} min',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
                const Divider(height: 24),
                for (final lesson in track.lessons)
                  _LessonRow(
                    lesson: lesson,
                    done: done.contains(lesson.id),
                    favorite: favorites.contains(lesson.id),
                    onToggle: () => onToggleLesson(lesson.id),
                    onOpen: () => onOpenLesson(track, lesson),
                  ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _LessonRow extends StatelessWidget {
  const _LessonRow({
    required this.lesson,
    required this.done,
    required this.favorite,
    required this.onToggle,
    required this.onOpen,
  });

  final Lesson lesson;
  final bool done;
  final bool favorite;
  final VoidCallback onToggle;
  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onOpen,
      borderRadius: BorderRadius.circular(12),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            InkWell(
              onTap: onToggle,
              borderRadius: BorderRadius.circular(20),
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 200),
                width: 26,
                height: 26,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: done ? AppTheme.deepBlue : Colors.transparent,
                  border: Border.all(
                    color: done ? AppTheme.deepBlue : AppTheme.muted,
                    width: 2,
                  ),
                ),
                child: done
                    ? const Icon(Icons.check, size: 16, color: Colors.white)
                    : null,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    lesson.title,
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                      decoration:
                          done ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  Text(
                    '${lesson.minutes} min · toque para ler',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                ],
              ),
            ),
            if (favorite)
              const Icon(Icons.bookmark, size: 18, color: AppTheme.gold),
            const Icon(
              Icons.chevron_right,
              color: AppTheme.muted,
            ),
          ],
        ),
      ),
    );
  }
}
