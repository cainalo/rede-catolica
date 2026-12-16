import 'package:flutter/material.dart';

import '../data/course_curriculum.dart';
import '../data/store.dart';
import '../data/study_content.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_entrance.dart';
import '../widgets/floating_header.dart';
import 'course_detail_screen.dart';
import 'documents_screen.dart';
import 'topics_screen.dart';

class StudyScreen extends StatefulWidget {
  const StudyScreen({super.key, required this.store});
  final LocalStore store;
  @override
  State<StudyScreen> createState() => _StudyScreenState();
}

class _StudyScreenState extends State<StudyScreen> {
  Future<void> _openCourse(StudyTrack track) async {
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => CourseDetailScreen(store: widget.store, track: track),
    ));
    if (mounted) setState(() {});
  }

  void _openTopics() => Navigator.of(context).push(MaterialPageRoute(
    builder: (_) => TopicsScreen(store: widget.store),
  ));

  void _openDocuments() => Navigator.of(context).push(MaterialPageRoute(
    builder: (_) => DocumentsScreen(store: widget.store),
  ));

  @override
  Widget build(BuildContext context) {
    final done = widget.store.doneLessons;
    final totalLessons = studyModules.fold<int>(0, (sum, track) => sum + track.lessons.length);
    final completedCount = studyModules.fold<int>(0,
      (sum, track) => sum + track.lessons.where((lesson) => done.contains(lesson.id)).length);
    final totalMinutes = studyModules.fold<int>(0, (sum, track) => sum + track.totalMinutes);
    final passed = studyModules.where((track) => widget.store.courseCompleted(track.id)).length;
    final overall = totalLessons == 0 ? 0.0 : completedCount / totalLessons;

    return ListView(
      padding: const EdgeInsets.only(top: FloatingHeader.topPadding, bottom: 120),
      children: [
        SizedBox(height: 10),
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'FORMAÇÃO',
                style: TextStyle(
                  color: AppTheme.goldDeep,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 7),
              Text(
                'Cursos e estudos',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                '$completedCount de $totalLessons aulas concluídas · $passed de ${studyModules.length} cursos aprovados',
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 10),
              ClipRRect(
                borderRadius: BorderRadius.circular(6),
                child: LinearProgressIndicator(
                  value: overall,
                  minHeight: 5,
                  backgroundColor: AppTheme.stone,
                  color: AppTheme.goldDeep,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                '${(overall * 100).round()}% do percurso · $totalMinutes min de conteúdo',
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 24, 18, 10),
          child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
            Text('Biblioteca de cursos', style: Theme.of(context).textTheme.titleLarge),
            Text('${studyModules.length} cursos',
              style: TextStyle(color: AppTheme.goldDeep, fontWeight: FontWeight.w800, fontSize: 11)),
          ]),
        ),
        for (var i = 0; i < studyModules.length; i++)
          AnimatedEntrance(
            index: i,
            child: _CourseCard(
              track: studyModules[i],
              done: done,
              passed: widget.store.courseCompleted(studyModules[i].id),
              bestScore: widget.store.courseBestScore(studyModules[i].id),
              onTap: () => _openCourse(studyModules[i]),
            ),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 22, 16, 0),
          child: Text('Biblioteca de apoio',
            style: Theme.of(context).textTheme.titleLarge,
            textAlign: TextAlign.center),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
          child: Row(children: [
            _LibraryCard(icon: Icons.auto_awesome_mosaic_rounded,
              title: 'Temas da fé', subtitle: 'Conceitos e vocabulário', onTap: _openTopics),
            SizedBox(width: 10),
            _LibraryCard(icon: Icons.account_balance_rounded,
              title: 'Documentos', subtitle: 'Fontes do Magistério', onTap: _openDocuments),
          ]),
        ),
        SizedBox(height: 20),
      ],
    );
  }
}

class _CourseCard extends StatelessWidget {
  const _CourseCard({required this.track, required this.done, required this.passed,
    required this.bestScore, required this.onTap});
  final StudyTrack track;
  final Set<String> done;
  final bool passed;
  final int bestScore;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final completed = track.lessons.where((lesson) => done.contains(lesson.id)).length;
    final progress = track.progress(done);
    final curriculum = courseCurriculumFor(track.id);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 8),
      child: Card(
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 158,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      track.cover ?? 'assets/images/capa-igreja.webp',
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => const ColoredBox(color: AppTheme.darkCard),
                    ),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [Color(0x18000000), Color(0xD90B080A)],
                        ),
                      ),
                    ),
                    Positioned(
                      left: 17,
                      right: 17,
                      bottom: 15,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            curriculum.level.toUpperCase(),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Color(0xFFE8D4AD),
                              fontSize: 9,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1.25,
                            ),
                          ),
                          const SizedBox(height: 7),
                          Text(
                            track.title,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Colors.white,
                              fontFamily: 'Georgia',
                              fontSize: 23,
                              height: 1.12,
                              fontWeight: FontWeight.w600,
                              shadows: [Shadow(color: Colors.black87, blurRadius: 8)],
                            ),
                          ),
                        ],
                      ),
                    ),
                    if (passed)
                      Positioned(
                        top: 12,
                        right: 12,
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
                          decoration: BoxDecoration(
                            color: const Color(0xD91A211B),
                            border: Border.all(color: const Color(0x77E0C28A)),
                            borderRadius: BorderRadius.circular(30),
                          ),
                          child: Text(
                            'APROVADO · $bestScore/5',
                            style: const TextStyle(
                              color: Color(0xFFE4D0A5),
                              fontSize: 8.5,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 0.5,
                            ),
                          ),
                        ),
                      ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(15, 13, 15, 15),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      track.description,
                      style: TextStyle(color: AppTheme.muted, fontSize: 12.5, height: 1.5),
                    ),
                    const SizedBox(height: 13),
                    Wrap(
                      spacing: 14,
                      runSpacing: 7,
                      children: [
                        _MiniMeta(icon: Icons.play_lesson_outlined, label: '${track.lessons.length} aulas'),
                        _MiniMeta(icon: Icons.schedule_rounded, label: '${track.totalMinutes} min'),
                        _MiniMeta(icon: Icons.layers_outlined, label: '${curriculum.units.length} unidades'),
                      ],
                    ),
                    const SizedBox(height: 12),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(8),
                      child: LinearProgressIndicator(
                        value: progress,
                        minHeight: 5,
                        backgroundColor: AppTheme.stone,
                        color: passed ? AppTheme.forest : AppTheme.crimson,
                      ),
                    ),
                    const SizedBox(height: 7),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '$completed/${track.lessons.length} aulas · ${(progress * 100).round()}%',
                          style: TextStyle(color: AppTheme.muted, fontSize: 10.5),
                        ),
                        Text(
                          passed ? 'Revisar curso' : progress == 1 ? 'Avaliação liberada' : 'Abrir curso',
                          style: TextStyle(
                            color: AppTheme.crimson,
                            fontSize: 10.5,
                            fontWeight: FontWeight.w800,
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
}

class _MiniMeta extends StatelessWidget {
  const _MiniMeta({required this.icon, required this.label});
  final IconData icon;
  final String label;
  @override
  Widget build(BuildContext context) => Row(mainAxisSize: MainAxisSize.min, children: [
    Icon(icon, size: 13, color: AppTheme.goldDeep),
    SizedBox(width: 4),
    Text(label, style: TextStyle(fontSize: 10, color: AppTheme.muted)),
  ]);
}

class _LibraryCard extends StatelessWidget {
  const _LibraryCard({required this.icon, required this.title, required this.subtitle, required this.onTap});
  final IconData icon;
  final String title, subtitle;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Expanded(
    child: Card(
      margin: EdgeInsets.zero,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(22),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 11, vertical: 16),
          child: Column(children: [
            Icon(icon, size: 27, color: AppTheme.crimson),
            SizedBox(height: 8),
            Text(title, style: TextStyle(fontWeight: FontWeight.w800, fontSize: 13)),
            SizedBox(height: 3),
            Text(subtitle, textAlign: TextAlign.center,
              style: TextStyle(color: AppTheme.muted, fontSize: 10.5)),
          ]),
        ),
      ),
    ),
  );
}
