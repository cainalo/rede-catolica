import 'package:flutter/material.dart';

import '../data/course_curriculum.dart';
import '../data/store.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_entrance.dart';
import '../widgets/cathedral_decor.dart';
import '../widgets/floating_header.dart';
import 'lesson_reader_screen.dart';

/// Página de um estudo temático. Os assuntos podem ser abertos livremente:
/// não há pré-requisitos, ordem obrigatória, avaliação ou conclusão.
class CourseDetailScreen extends StatefulWidget {
  const CourseDetailScreen({
    super.key,
    required this.store,
    required this.track,
  });

  final LocalStore store;
  final StudyTrack track;

  @override
  State<CourseDetailScreen> createState() => _CourseDetailScreenState();
}

class _CourseDetailScreenState extends State<CourseDetailScreen> {
  CourseCurriculum get study => courseCurriculumFor(widget.track.id);

  void _openTopic(Lesson lesson) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => LessonReaderScreen(
        store: widget.store,
        track: widget.track,
        lesson: lesson,
        onProgressChanged: () {},
      ),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final track = widget.track;
    final curriculum = study;

    return Scaffold(
      backgroundColor: AppTheme.paper,
      body: Stack(
        children: [
          const CathedralBackdrop(),
          ListView(
            padding: const EdgeInsets.only(bottom: 48),
            children: [
              SizedBox(
                height: 292,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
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
                            Color(0x3A09070C),
                            Color(0x4A09070C),
                            Color(0xEC09080B),
                          ],
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: IgnorePointer(
                        child: CustomPaint(painter: _StudyHeroOrnament()),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.fromLTRB(24, 92, 24, 25),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Text(
                            'ESTUDO TEMÁTICO',
                            style: TextStyle(
                              color: AppTheme.goldLight,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1.7,
                              fontSize: 10,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            track.title,
                            style: const TextStyle(
                              color: Colors.white,
                              fontFamily: 'Georgia',
                              fontWeight: FontWeight.w600,
                              fontSize: 31,
                              height: 1.1,
                              shadows: [
                                Shadow(color: Colors.black87, blurRadius: 14),
                              ],
                            ),
                          ),
                          const SizedBox(height: 11),
                          Row(
                            children: [
                              Icon(
                                Icons.auto_stories_rounded,
                                color: AppTheme.goldSoft,
                                size: 15,
                              ),
                              const SizedBox(width: 7),
                              Text(
                                '${track.lessons.length} temas para explorar',
                                style: TextStyle(
                                  color: const Color(0xFFF1E7D7),
                                  fontSize: 11,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 0.35,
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
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 18, 18, 0),
                child: Container(
                  padding: const EdgeInsets.fromLTRB(18, 17, 18, 18),
                  decoration: BoxDecoration(
                    color: AppTheme.card.withValues(alpha: 0.94),
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: AppTheme.gold.withValues(alpha: 0.38),
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.wine.withValues(alpha: 0.08),
                        blurRadius: 18,
                        offset: const Offset(0, 6),
                      ),
                    ],
                  ),
                  child: Text(
                    track.description,
                    style: TextStyle(
                      color: AppTheme.ink,
                      fontSize: 14,
                      height: 1.65,
                    ),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 25, 20, 10),
                child: Row(
                  children: [
                    Expanded(
                      child: Text(
                        'Temas para explorar',
                        style: Theme.of(context).textTheme.titleLarge,
                      ),
                    ),
                    Text(
                      '${curriculum.units.length} núcleos',
                      style: TextStyle(
                        color: AppTheme.goldDeep,
                        fontSize: 10.5,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ],
                ),
              ),
              for (var unitIndex = 0;
                  unitIndex < curriculum.units.length;
                  unitIndex++)
                AnimatedEntrance(
                  index: unitIndex,
                  delayStep: const Duration(milliseconds: 45),
                  maxDelay: const Duration(milliseconds: 180),
                  child: _StudyUnit(
                    number: unitIndex + 1,
                    unit: curriculum.units[unitIndex],
                    track: track,
                    onOpen: _openTopic,
                  ),
                ),
              if (curriculum.sources.isNotEmpty) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 26, 20, 10),
                  child: Text(
                    'Fontes e leituras',
                    style: Theme.of(context).textTheme.titleLarge,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 18),
                  child: Container(
                    padding: const EdgeInsets.all(17),
                    decoration: BoxDecoration(
                      color: AppTheme.card.withValues(alpha: 0.92),
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(color: AppTheme.border),
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (final source in curriculum.sources)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 12),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Icon(
                                  Icons.menu_book_rounded,
                                  color: AppTheme.goldDeep,
                                  size: 17,
                                ),
                                const SizedBox(width: 9),
                                Expanded(
                                  child: Text(
                                    source,
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      height: 1.5,
                                      color: AppTheme.muted,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ],
              const SizedBox(height: 26),
            ],
          ),
          FloatingHeader(
            leading: FloatingHeaderButton(
              icon: Icons.arrow_back,
              tooltip: 'Voltar',
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ],
      ),
    );
  }
}

class _StudyHeroOrnament extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0x66E0C28A)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.9;
    for (var corner = 0; corner < 4; corner++) {
      canvas.save();
      canvas.translate(
        corner.isOdd ? size.width - 15 : 15,
        corner >= 2 ? size.height - 15 : 15,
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
  bool shouldRepaint(covariant _StudyHeroOrnament oldDelegate) => false;
}

class _StudyUnit extends StatelessWidget {
  const _StudyUnit({
    required this.number,
    required this.unit,
    required this.track,
    required this.onOpen,
  });

  final int number;
  final CourseUnit unit;
  final StudyTrack track;
  final ValueChanged<Lesson> onOpen;

  @override
  Widget build(BuildContext context) {
    final lessons = <Lesson>[
      for (final id in unit.lessonIds)
        for (final lesson in track.lessons)
          if (lesson.id == id) lesson,
    ];

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 7, 16, 8),
      child: Container(
        decoration: BoxDecoration(
          color: AppTheme.card.withValues(alpha: 0.96),
          borderRadius: BorderRadius.circular(22),
          border: Border.all(color: AppTheme.border),
          boxShadow: [
            BoxShadow(
              color: AppTheme.wine.withValues(alpha: 0.07),
              blurRadius: 16,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 13),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 36,
                    height: 36,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppTheme.wine,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(
                        color: AppTheme.gold.withValues(alpha: 0.58),
                      ),
                    ),
                    child: Text(
                      number.toString().padLeft(2, '0'),
                      style: TextStyle(
                        color: AppTheme.goldSoft,
                        fontWeight: FontWeight.w900,
                        fontSize: 12,
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          unit.title,
                          style: TextStyle(
                            color: AppTheme.ink,
                            fontFamily: 'Georgia',
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            height: 1.18,
                          ),
                        ),
                        const SizedBox(height: 5),
                        Text(
                          unit.description,
                          style: TextStyle(
                            color: AppTheme.muted,
                            fontSize: 12,
                            height: 1.45,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Divider(height: 1, color: AppTheme.border),
            for (var i = 0; i < lessons.length; i++)
              _TopicTile(
                number: i + 1,
                lesson: lessons[i],
                fallbackCover: track.cover ??
                    'assets/images/capa-igreja.webp',
                onTap: () => onOpen(lessons[i]),
              ),
            const SizedBox(height: 5),
          ],
        ),
      ),
    );
  }
}

class _TopicTile extends StatelessWidget {
  const _TopicTile({
    required this.number,
    required this.lesson,
    required this.fallbackCover,
    required this.onTap,
  });

  final int number;
  final Lesson lesson;
  final String fallbackCover;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(12),
                child: SizedBox(
                  width: 70,
                  height: 66,
                  child: Stack(
                    fit: StackFit.expand,
                    children: [
                      Image.asset(
                        lesson.cover ?? fallbackCover,
                        fit: BoxFit.cover,
                        errorBuilder: (_, _, _) => ColoredBox(
                          color: AppTheme.wine,
                          child: Icon(
                            Icons.auto_stories_rounded,
                            color: AppTheme.goldSoft,
                          ),
                        ),
                      ),
                      const DecoratedBox(
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Color(0x00000000),
                              Color(0x9909070C),
                            ],
                          ),
                        ),
                      ),
                      Positioned(
                        left: 7,
                        bottom: 5,
                        child: Text(
                          number.toString().padLeft(2, '0'),
                          style: TextStyle(
                            color: AppTheme.goldSoft,
                            fontSize: 9,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 0.8,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              const SizedBox(width: 13),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      lesson.title,
                      style: TextStyle(
                        color: AppTheme.ink,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w800,
                        height: 1.25,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      '${lesson.body.length} ideias • leitura visual',
                      style: TextStyle(
                        color: AppTheme.muted,
                        fontSize: 10.5,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 7),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 15,
                color: AppTheme.goldDeep,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
