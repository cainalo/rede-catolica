import 'package:flutter/material.dart';

import '../data/store.dart';
import '../data/study_content.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_entrance.dart';
import '../widgets/floating_header.dart';
import '../widgets/motion.dart';
import 'documents_screen.dart';
import 'lesson_reader_screen.dart';
import 'topics_screen.dart';

/// Tela de Estudo: os quatro módulos de formação, com progresso local.
///
/// Visual minimalista e simétrico: títulos centralizados em serifada,
/// filete dourado, textos justificados e cartões claros com borda fina.
/// Sem fotos de capa e sem cores por módulo — o destaque é o dourado.
/// Os Documentos da Igreja ficam nesta seção, como material de
/// aprofundamento das lições.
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
      padding: const EdgeInsets.only(
        top: FloatingHeader.topPadding,
        bottom: 120,
      ),
      children: [
        const _SectionTitle(title: 'Estudo'),
        const Padding(
          padding: EdgeInsets.fromLTRB(32, 0, 32, 8),
          child: Text(
            'CREDO  ·  SACRAMENTOS  ·  MANDAMENTOS  ·  MARIA  ·  HISTÓRIA',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 10.5,
              height: 1.2,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.8,
              color: AppTheme.goldDeep,
            ),
          ),
        ),
        const SizedBox(height: 12),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: AppTheme.wine,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: AppTheme.gold.withValues(alpha: 0.34),
                width: 0.9,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppTheme.wine.withValues(alpha: 0.14),
                  blurRadius: 18,
                  offset: const Offset(0, 7),
                ),
              ],
            ),
            child: Column(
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
                const SizedBox(height: 10),
                Text(
                  '$totalDone de $totalLessons lições',
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: 'Georgia',
                    fontSize: 20,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 12),
                AnimatedProgressBar(value: overall),
                const SizedBox(height: 10),
                Text(
                  '${(overall * 100).round()}% concluído · cerca de $totalMinutes min de leitura · ${_favorites.length} favorita(s)',
                  textAlign: TextAlign.center,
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
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Card(
            margin: EdgeInsets.zero,
            child: InkWell(
              borderRadius: BorderRadius.circular(16),
              onTap: () => Navigator.of(context).push(
                MaterialPageRoute(
                  builder: (_) => TopicsScreen(store: widget.store),
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Row(
                  children: [
                    Container(
                      width: 46,
                      height: 46,
                      decoration: BoxDecoration(
                        color: AppTheme.cream,
                        borderRadius: BorderRadius.circular(14),
                      ),
                      child: const Icon(
                        Icons.abc_rounded,
                        color: AppTheme.crimson,
                        size: 28,
                      ),
                    ),
                    const SizedBox(width: 14),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Temas e vocabulário da fé',
                            style: TextStyle(
                              fontFamily: 'Georgia',
                              fontSize: 17,
                              fontWeight: FontWeight.w600,
                              color: AppTheme.ink,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Aliança, fé, graça, Igreja, Eucaristia e outros temas em ordem alfabética.',
                            style: TextStyle(
                              fontSize: 12,
                              height: 1.4,
                              color: AppTheme.muted,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Icon(Icons.chevron_right, color: AppTheme.muted),
                  ],
                ),
              ),
            ),
          ),
        ),

        for (var mi = 0; mi < studyModules.length; mi++)
          AnimatedEntrance(
            index: mi,
            child: _ModuleCard(
              track: studyModules[mi],
              done: _done,
              favorites: _favorites,
              onToggleLesson: _toggleLesson,
              onOpenLesson: _openLesson,
            ),
          ),
        const SizedBox(height: 16),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const Text(
                    'Documentos da Igreja',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Georgia',
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Catecismo, documentos do Concílio Vaticano II e encíclicas — resumos fiéis e trechos com referência exata, para aprofundar o que as lições ensinam.',
                    textAlign: TextAlign.justify,
                    style: TextStyle(height: 1.6),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    onPressed: () {
                      Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) =>
                              DocumentsScreen(store: widget.store),
                        ),
                      );
                    },
                    child: const Text('Abrir os documentos'),
                  ),
                ],
              ),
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

class _ModuleCard extends StatelessWidget {
  const _ModuleCard({
    required this.track,
    required this.done,
    required this.favorites,
    required this.onToggleLesson,
    required this.onOpenLesson,
  });

  final StudyTrack track;
  final Set<String> done;
  final Set<String> favorites;
  final ValueChanged<String> onToggleLesson;
  final void Function(StudyTrack, Lesson) onOpenLesson;

  @override
  Widget build(BuildContext context) {
    final progress = track.progress(done);
    return Card(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(20, 20, 20, 12),
        child: Column(
          children: [
            Text(
              track.title,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 4),
            Text(
              '${track.lessons.length} lições · ${track.totalMinutes} min',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            const SizedBox(height: 12),
            Text(
              track.description,
              textAlign: TextAlign.justify,
            ),
            const SizedBox(height: 14),
            AnimatedProgressBar(value: progress),
            const SizedBox(height: 6),
            Text(
              '${(progress * 100).round()}% concluído',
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
                  color: done ? AppTheme.crimson : Colors.transparent,
                  border: Border.all(
                    color: done ? AppTheme.crimson : AppTheme.muted,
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
