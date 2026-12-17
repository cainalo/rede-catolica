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

/// Biblioteca de estudos: exploração livre, sem trilhas obrigatórias,
/// cronômetros, notas ou requisitos de conclusão.
class StudyScreen extends StatefulWidget {
  const StudyScreen({super.key, required this.store});

  final LocalStore store;

  @override
  State<StudyScreen> createState() => _StudyScreenState();
}

class _StudyScreenState extends State<StudyScreen> {
  Future<void> _openStudy(StudyTrack track) async {
    await Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => CourseDetailScreen(store: widget.store, track: track),
    ));
  }

  void _openTopics() => Navigator.of(context).push(MaterialPageRoute(
        builder: (_) => TopicsScreen(store: widget.store),
      ));

  void _openDocuments() => Navigator.of(context).push(MaterialPageRoute(
        builder: (_) => DocumentsScreen(store: widget.store),
      ));

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(
        top: FloatingHeader.topPadding + 12,
        bottom: 124,
      ),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'BIBLIOTECA DA FÉ',
                style: TextStyle(
                  color: AppTheme.goldDeep,
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.7,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                'Estudos',
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Text(
                'Ideias, acontecimentos e ensinamentos da tradição católica para explorar no seu próprio ritmo.',
                style: TextStyle(
                  color: AppTheme.muted,
                  fontSize: 13,
                  height: 1.55,
                ),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 8, 18, 10),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  'Explore por assunto',
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
              Text(
                '${studyModules.length} estudos',
                style: TextStyle(
                  color: AppTheme.goldDeep,
                  fontSize: 11,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
        ),
        for (var i = 0; i < studyModules.length; i++)
          AnimatedEntrance(
            index: i,
            delayStep: const Duration(milliseconds: 55),
            maxDelay: const Duration(milliseconds: 220),
            child: _StudyCard(
              track: studyModules[i],
              curriculum: courseCurriculumFor(studyModules[i].id),
              onTap: () => _openStudy(studyModules[i]),
            ),
          ),
        Padding(
          padding: const EdgeInsets.fromLTRB(18, 24, 18, 10),
          child: Text(
            'Outras fontes para explorar',
            style: Theme.of(context).textTheme.titleLarge,
            textAlign: TextAlign.center,
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 16, 0),
          child: Row(
            children: [
              _LibraryCard(
                icon: Icons.auto_awesome_mosaic_rounded,
                title: 'Temas da fé',
                subtitle: 'Conceitos e expressões',
                onTap: _openTopics,
              ),
              const SizedBox(width: 10),
              _LibraryCard(
                icon: Icons.account_balance_rounded,
                title: 'Documentos',
                subtitle: 'Fontes do Magistério',
                onTap: _openDocuments,
              ),
            ],
          ),
        ),
        const SizedBox(height: 20),
      ],
    );
  }
}

class _StudyCard extends StatelessWidget {
  const _StudyCard({
    required this.track,
    required this.curriculum,
    required this.onTap,
  });

  final StudyTrack track;
  final CourseCurriculum curriculum;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 6, 16, 9),
      child: Card(
        margin: EdgeInsets.zero,
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                height: 174,
                width: double.infinity,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    Image.asset(
                      track.cover ?? 'assets/images/capa-igreja.webp',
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
                            Color(0x10000000),
                            Color(0xD909080B),
                          ],
                        ),
                      ),
                    ),
                    Positioned.fill(
                      child: IgnorePointer(
                        child: CustomPaint(painter: _StudyCardOrnament()),
                      ),
                    ),
                    Positioned(
                      left: 18,
                      right: 18,
                      bottom: 16,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'ESTUDO TEMÁTICO',
                            style: TextStyle(
                              color: AppTheme.goldSoft,
                              fontSize: 9,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1.5,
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
                              fontSize: 25,
                              height: 1.1,
                              fontWeight: FontWeight.w600,
                              shadows: [
                                Shadow(color: Colors.black87, blurRadius: 12),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      top: 13,
                      right: 13,
                      child: Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 10,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: const Color(0xB9161216),
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: AppTheme.gold.withValues(alpha: 0.55),
                          ),
                        ),
                        child: Text(
                          '${track.lessons.length} temas',
                          style: TextStyle(
                            color: AppTheme.goldSoft,
                            fontSize: 9,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 14, 14, 15),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            track.description,
                            style: TextStyle(
                              color: AppTheme.muted,
                              fontSize: 12.5,
                              height: 1.5,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Row(
                            children: [
                              Icon(
                                Icons.auto_stories_rounded,
                                color: AppTheme.goldDeep,
                                size: 14,
                              ),
                              const SizedBox(width: 6),
                              Text(
                                '${curriculum.units.length} núcleos de conteúdo',
                                style: TextStyle(
                                  color: AppTheme.goldDeep,
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(width: 10),
                    Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: AppTheme.wine,
                        borderRadius: BorderRadius.circular(14),
                        border: Border.all(
                          color: AppTheme.gold.withValues(alpha: 0.65),
                        ),
                      ),
                      child: Icon(
                        Icons.arrow_forward_rounded,
                        color: AppTheme.goldSoft,
                        size: 19,
                      ),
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

class _StudyCardOrnament extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = const Color(0x66E8C98D)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.85;
    for (var corner = 0; corner < 4; corner++) {
      canvas.save();
      canvas.translate(
        corner.isOdd ? size.width - 13 : 13,
        corner >= 2 ? size.height - 13 : 13,
      );
      canvas.scale(corner.isOdd ? -1 : 1, corner >= 2 ? -1 : 1);
      final path = Path()
        ..moveTo(0, 42)
        ..cubicTo(0, 18, 11, 2, 37, 0)
        ..cubicTo(54, -1, 61, 13, 48, 24)
        ..cubicTo(41, 31, 30, 25, 34, 17);
      canvas.drawPath(path, paint);
      canvas.restore();
    }
  }

  @override
  bool shouldRepaint(covariant _StudyCardOrnament oldDelegate) => false;
}

class _LibraryCard extends StatelessWidget {
  const _LibraryCard({
    required this.icon,
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Expanded(
        child: Card(
          margin: EdgeInsets.zero,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(22),
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 11,
                vertical: 17,
              ),
              child: Column(
                children: [
                  Icon(icon, size: 27, color: AppTheme.crimson),
                  const SizedBox(height: 8),
                  Text(
                    title,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppTheme.muted,
                      fontSize: 10.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
}
