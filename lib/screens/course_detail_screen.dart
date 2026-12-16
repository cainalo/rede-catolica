import 'package:flutter/material.dart';

import '../data/course_curriculum.dart';
import '../data/store.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/cathedral_decor.dart';
import '../widgets/floating_header.dart';
import 'course_assessment_screen.dart';
import 'lesson_reader_screen.dart';

class CourseDetailScreen extends StatefulWidget {
  const CourseDetailScreen({super.key, required this.store, required this.track});
  final LocalStore store;
  final StudyTrack track;
  @override
  State<CourseDetailScreen> createState() => _CourseDetailScreenState();
}

class _CourseDetailScreenState extends State<CourseDetailScreen> {
  CourseCurriculum get curriculum => courseCurriculumFor(widget.track.id);

  Future<void> _openLesson(Lesson lesson) async {
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => LessonReaderScreen(
        store: widget.store,
        track: widget.track,
        lesson: lesson,
        onProgressChanged: () { if (mounted) setState(() {}); },
      ),
    ));
    if (mounted) setState(() {});
  }

  Future<void> _openAssessment() async {
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => CourseAssessmentScreen(store: widget.store, curriculum: curriculum),
    ));
    if (mounted) setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final track = widget.track;
    final done = widget.store.doneLessons;
    final completed = track.lessons.where((lesson) => done.contains(lesson.id)).length;
    final progress = track.progress(done);
    final score = widget.store.courseBestScore(track.id);
    final passed = widget.store.courseCompleted(track.id);

    return Scaffold(
      backgroundColor: AppTheme.paper,
      body: Stack(children: [
        const CathedralBackdrop(),
        ListView(
          padding: const EdgeInsets.only(bottom: 40),
          children: [
            SizedBox(
              height: 258,
              child: Stack(fit: StackFit.expand, children: [
                Image.asset(
                  track.cover ?? 'assets/images/capa-palavra.webp',
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) =>
                      const ColoredBox(color: AppTheme.darkCard),
                ),
                const DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Color(0x3309070C),
                        Color(0x55100D10),
                        Color(0xE809080B),
                      ],
                    ),
                  ),
                ),
                Positioned.fill(
                  child: IgnorePointer(
                    child: CustomPaint(
                      painter: _CourseHeroOrnament(),
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.fromLTRB(24, 76, 24, 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Text(curriculum.level.toUpperCase(),
                        style: TextStyle(color: AppTheme.goldLight,
                          fontWeight: FontWeight.w800, letterSpacing: 1.5, fontSize: 10)),
                      SizedBox(height: 8),
                      Text(track.title, style: TextStyle(
                        color: AppTheme.darkInk, fontFamily: 'Georgia',
                        fontWeight: FontWeight.w600, fontSize: 29, height: 1.12)),
                      SizedBox(height: 8),
                      Text('${track.lessons.length} aulas · ${track.totalMinutes} min · ${curriculum.units.length} unidades',
                        style: TextStyle(color: AppTheme.darkMuted, fontSize: 12)),
                    ],
                  ),
                ),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 0),
              child: Row(children: [
                Expanded(child: _Metric(value: '$completed/${track.lessons.length}', label: 'Aulas concluídas')),
                Expanded(child: _Metric(value: '${(progress * 100).round()}%', label: 'Progresso')),
                Expanded(child: _Metric(value: passed ? '$score/5' : '—', label: 'Avaliação')),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 16, 18, 0),
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(color: AppTheme.wine, borderRadius: BorderRadius.circular(22)),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text('OBJETIVOS DE APRENDIZAGEM',
                    style: TextStyle(color: AppTheme.goldSoft, fontSize: 10, fontWeight: FontWeight.w800, letterSpacing: 1.2)),
                  SizedBox(height: 10),
                  for (final objective in curriculum.objectives)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 7),
                      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                        Icon(Icons.check_rounded, color: AppTheme.gold, size: 17),
                        SizedBox(width: 8),
                        Expanded(child: Text(objective,
                          style: TextStyle(color: Colors.white, fontSize: 12.5, height: 1.4))),
                      ]),
                    ),
                ]),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 0),
              child: Container(
                padding: const EdgeInsets.all(17),
                decoration: BoxDecoration(color: AppTheme.cream, borderRadius: BorderRadius.circular(20), border: Border.all(color: AppTheme.border)),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Icon(Icons.school_rounded, color: AppTheme.goldDeep, size: 20),
                    SizedBox(width: 8),
                    Text('GUIA DE ESTUDO', style: Theme.of(context).textTheme.titleMedium),
                  ]),
                  SizedBox(height: 10),
                  if (curriculum.prerequisites.isNotEmpty) ...[
                    Text('ANTES DE COMEÇAR', style: TextStyle(color: AppTheme.goldDeep, fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 1.1)),
                    SizedBox(height: 5),
                    for (final item in curriculum.prerequisites) _GuideLine(text: item),
                    SizedBox(height: 10),
                  ],
                  Text('MÉTODO RECOMENDADO', style: TextStyle(color: AppTheme.goldDeep, fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 1.1)),
                  SizedBox(height: 5),
                  for (var i = 0; i < curriculum.studyMethod.length; i++)
                    _GuideLine(text: curriculum.studyMethod[i], number: i + 1),
                  SizedBox(height: 12),
                  Divider(height: 1),
                  SizedBox(height: 10),
                  Text('ATIVIDADE DE SÍNTESE', style: TextStyle(color: AppTheme.goldDeep, fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 1.1)),
                  SizedBox(height: 5),
                  Text(curriculum.finalActivity, style: TextStyle(fontSize: 12.5, height: 1.5, color: AppTheme.ink)),
                  SizedBox(height: 10),
                  Text('CRITÉRIO DE CONCLUSÃO', style: TextStyle(color: AppTheme.goldDeep, fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 1.1)),
                  SizedBox(height: 5),
                  Text(curriculum.completionCriteria, style: TextStyle(fontSize: 12, height: 1.45, color: AppTheme.muted)),
                ]),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 22, 18, 0),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text('Percurso didático', style: Theme.of(context).textTheme.titleLarge),
                Text('${curriculum.units.length} unidades',
                  style: TextStyle(color: AppTheme.goldDeep, fontSize: 11, fontWeight: FontWeight.w800)),
              ]),
            ),
            for (var i = 0; i < curriculum.units.length; i++)
              _CourseUnitCard(
                number: i + 1, unit: curriculum.units[i], track: track,
                done: done, onOpen: _openLesson,
              ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 22, 18, 0),
              child: Container(
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  color: passed ? AppTheme.forestPale : AppTheme.cream,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: passed ? AppTheme.forest.withValues(alpha: 0.35) : AppTheme.border),
                ),
                child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Row(children: [
                    Icon(passed ? Icons.workspace_premium_rounded : Icons.school_rounded,
                      size: 27, color: passed ? AppTheme.forest : AppTheme.goldDeep),
                    SizedBox(width: 10),
                    Expanded(child: Text('Avaliação final', style: Theme.of(context).textTheme.titleLarge)),
                    if (passed) Icon(Icons.check_circle_rounded, color: AppTheme.forest),
                  ]),
                  SizedBox(height: 7),
                  Text(
                    passed ? 'Aprovado. Sua melhor nota foi $score de 5.'
                      : completed == track.lessons.length
                          ? 'Você concluiu todas as aulas. Agora demonstre o que aprendeu.'
                          : 'Conclua todas as aulas para liberar a avaliação do curso.',
                    style: TextStyle(color: AppTheme.muted, height: 1.45)),
                  SizedBox(height: 12),
                  SizedBox(width: double.infinity,
                    child: FilledButton.icon(
                      onPressed: completed == track.lessons.length ? _openAssessment : null,
                      icon: Icon(Icons.quiz_rounded),
                      label: Text(passed ? 'Refazer avaliação' : 'Iniciar avaliação · 5 questões'))),
                ]),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 20, 18, 0),
              child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text('Fontes para aprofundamento', style: Theme.of(context).textTheme.titleLarge),
                SizedBox(height: 8),
                for (final source in curriculum.sources)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
                      Icon(Icons.menu_book_rounded, color: AppTheme.goldDeep, size: 17),
                      SizedBox(width: 8),
                      Expanded(child: Text(source,
                        style: TextStyle(fontSize: 12.5, height: 1.45, color: AppTheme.muted))),
                    ]),
                  ),
              ]),
            ),
            SizedBox(height: 24),
          ],
        ),
        FloatingHeader(leading: FloatingHeaderButton(icon: Icons.arrow_back,
          tooltip: 'Voltar', onPressed: () => Navigator.of(context).pop())),
      ]),
    );
  }
}

class _CourseHeroOrnament extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0x55E0C28A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.9;
    final inset = 15.0;
    for (var corner = 0; corner < 4; corner++) {
      canvas.save();
      canvas.translate(
        corner.isOdd ? size.width - inset : inset,
        corner >= 2 ? size.height - inset : inset,
      );
      canvas.scale(corner.isOdd ? -1 : 1, corner >= 2 ? -1 : 1);
      final path = Path()
        ..moveTo(0, 44)
        ..cubicTo(0, 18, 12, 2, 38, 0)
        ..cubicTo(55, -1, 61, 13, 48, 23)
        ..cubicTo(40, 30, 30, 24, 34, 17);
      canvas.drawPath(path, paint);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _CourseHeroOrnament oldDelegate) => false;
}

class _GuideLine extends StatelessWidget {
  const _GuideLine({required this.text, this.number});
  final String text;
  final int? number;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 6),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      if (number != null)
        Container(width: 18, height: 18, alignment: Alignment.center, decoration: BoxDecoration(color: AppTheme.wine, shape: BoxShape.circle), child: Text('$number', style: TextStyle(color: AppTheme.goldSoft, fontSize: 9, fontWeight: FontWeight.w800)))
      else
        Icon(Icons.check_rounded, color: AppTheme.goldDeep, size: 17),
      SizedBox(width: 7),
      Expanded(child: Text(text, style: TextStyle(color: AppTheme.ink, fontSize: 12, height: 1.45))),
    ]),
  );
}
class _Metric extends StatelessWidget {
  const _Metric({required this.value, required this.label});
  final String value, label;
  @override
  Widget build(BuildContext context) => Column(children: [
    Text(value, style: TextStyle(fontFamily: 'Georgia', fontSize: 20,
      fontWeight: FontWeight.w700, color: AppTheme.crimson)),
    SizedBox(height: 3),
    Text(label, textAlign: TextAlign.center,
      style: TextStyle(color: AppTheme.muted, fontSize: 10.5)),
  ]);
}

class _CourseUnitCard extends StatelessWidget {
  const _CourseUnitCard({required this.number, required this.unit, required this.track,
    required this.done, required this.onOpen});
  final int number;
  final CourseUnit unit;
  final StudyTrack track;
  final Set<String> done;
  final ValueChanged<Lesson> onOpen;

  @override
  Widget build(BuildContext context) {
    final lessons = <Lesson>[];
    for (final id in unit.lessonIds) {
      for (final lesson in track.lessons) {
        if (lesson.id == id) lessons.add(lesson);
      }
    }
    final completed = lessons.where((lesson) => done.contains(lesson.id)).length;
    return Padding(
      padding: const EdgeInsets.fromLTRB(18, 10, 18, 0),
      child: Container(
        decoration: BoxDecoration(color: AppTheme.card,
          borderRadius: BorderRadius.circular(20), border: Border.all(color: AppTheme.border)),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 14, 15, 11),
            child: Row(children: [
              Container(width: 34, height: 34,
                decoration: BoxDecoration(color: AppTheme.cream, borderRadius: BorderRadius.circular(11)),
                child: Center(child: Text(number.toString().padLeft(2, '0'),
                  style: TextStyle(color: AppTheme.goldDeep, fontWeight: FontWeight.w900)))),
              SizedBox(width: 10),
              Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                Text(unit.title, style: TextStyle(fontWeight: FontWeight.w800)),
                SizedBox(height: 2),
                Text('$completed/${lessons.length} aulas',
                  style: TextStyle(color: AppTheme.muted, fontSize: 10.5)),
                SizedBox(height: 5),
                SizedBox(width: 112, child: ClipRRect(borderRadius: BorderRadius.circular(8), child: LinearProgressIndicator(value: lessons.isEmpty ? 0 : completed / lessons.length, minHeight: 4, backgroundColor: AppTheme.border, color: AppTheme.goldDeep))),
              ])),
              if (lessons.isNotEmpty && completed == lessons.length)
                Icon(Icons.check_circle_rounded, color: AppTheme.forest),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 0, 15, 10),
            child: Text(unit.description,
              style: TextStyle(color: AppTheme.muted, fontSize: 12, height: 1.45)),
          ),
          Divider(height: 1),
          for (final lesson in lessons)
            Material(
              color: AppTheme.card,
              child: ListTile(
                dense: true,
                contentPadding: const EdgeInsets.symmetric(horizontal: 14, vertical: 2),
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(9),
                  child: SizedBox(
                    width: 58,
                    height: 48,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          lesson.cover ?? track.cover ?? 'assets/images/capa-igreja.webp',
                          fit: BoxFit.cover,
                          errorBuilder: (_, _, _) => ColoredBox(color: AppTheme.cream),
                        ),
                        ColoredBox(
                          color: const Color(0x44090000),
                          child: Icon(
                            done.contains(lesson.id)
                                ? Icons.check_circle_rounded
                                : Icons.play_circle_outline_rounded,
                            color: Colors.white,
                            size: 23,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                title: Text(
                  lesson.title,
                  style: TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                ),
                subtitle: Text(
                  '${lesson.minutes} min · ${lesson.questions.length} questões para reflexão',
                ),
                trailing: Icon(Icons.chevron_right_rounded, color: AppTheme.muted),
                onTap: () => onOpen(lesson),
              ),
            ),
        ]),
      ),
    );
  }
}
