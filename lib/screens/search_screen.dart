import 'package:flutter/material.dart';

import '../data/documents_content.dart';
import '../data/prayer_content.dart';
import '../data/saints_content.dart';
import '../data/store.dart';
import '../data/study_content.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/cathedral_decor.dart';
import '../widgets/floating_header.dart';
import '../widgets/motion.dart';
import 'document_reader_screen.dart';
import 'lesson_reader_screen.dart';
import 'prayer_reader_screen.dart';
import 'saint_detail_screen.dart';

/// Busca global: orações, santos, lições do Estudo e documentos.
///
/// Procura no título e no texto, sem sair do aplicativo, e abre o
/// resultado na tela correspondente.
class SearchScreen extends StatefulWidget {
  const SearchScreen({super.key, required this.store});

  final LocalStore store;

  @override
  State<SearchScreen> createState() => _SearchScreenState();
}

class _SearchScreenState extends State<SearchScreen> {
  String _query = '';

  List<ClassicPrayer> get _prayers {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return const [];
    return classicPrayers
        .where((p) =>
            p.title.toLowerCase().contains(q) ||
            p.body.toLowerCase().contains(q) ||
            (p.latin ?? '').toLowerCase().contains(q))
        .toList();
  }

  List<Saint> get _saints {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return const [];
    return saints
        .where((s) =>
            s.name.toLowerCase().contains(q) ||
            s.bio.any((p) => p.toLowerCase().contains(q)) ||
            s.category.toLowerCase().contains(q))
        .toList();
  }

  List<(StudyTrack, Lesson)> get _lessons {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return const [];
    final out = <(StudyTrack, Lesson)>[];
    for (final track in studyModules) {
      for (final lesson in track.lessons) {
        if (lesson.title.toLowerCase().contains(q) ||
            lesson.body.any((p) => p.toLowerCase().contains(q))) {
          out.add((track, lesson));
        }
      }
    }
    return out;
  }

  List<ChurchDocument> get _documents {
    final q = _query.trim().toLowerCase();
    if (q.isEmpty) return const [];
    return churchDocuments
        .where((d) =>
            d.title.toLowerCase().contains(q) ||
            d.summary.any((p) => p.toLowerCase().contains(q)))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final prayers = _prayers;
    final saintsResult = _saints;
    final lessons = _lessons;
    final documents = _documents;
    final hasQuery = _query.trim().isNotEmpty;
    final empty = prayers.isEmpty &&
        saintsResult.isEmpty &&
        lessons.isEmpty &&
        documents.isEmpty;

    return Scaffold(
      body: Stack(
        children: [
          const CathedralBackdrop(),
          ListView(
            padding: const EdgeInsets.only(
              top: FloatingHeader.topPadding,
              bottom: 32,
            ),
            children: [
              const SectionTitle(title: 'Buscar'),
              Padding(
                padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
                child: TextField(
                  autofocus: true,
                  decoration: InputDecoration(
                    hintText: 'Orações, santos, lições, documentos…',
                    prefixIcon: const Icon(
                      Icons.search,
                      color: AppTheme.crimson,
                    ),
                    filled: true,
                    fillColor: AppTheme.card,
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(12),
                      borderSide: const BorderSide(color: Color(0xFFE7DCC3)),
                    ),
                  ),
                  onChanged: (value) => setState(() => _query = value),
                ),
              ),
              const SizedBox(height: 12),
              if (!hasQuery)
                const Padding(
                  padding: EdgeInsets.all(32),
                  child: Text(
                    'Digite para buscar em todo o aplicativo: orações (em português e em latim), santos, lições do Estudo e documentos da Igreja.',
                    textAlign: TextAlign.center,
                    style: TextStyle(height: 1.6, color: AppTheme.muted),
                  ),
                )
              else if (empty)
                const Padding(
                  padding: EdgeInsets.all(32),
                  child: Text(
                    'Nada encontrado. Tente outra palavra.',
                    textAlign: TextAlign.center,
                    style: TextStyle(height: 1.6),
                  ),
                )
              else ...[
                if (prayers.isNotEmpty) ...[
                  const Padding(
                    padding: EdgeInsets.fromLTRB(20, 8, 20, 4),
                    child: SectionLabel('ORAÇÕES'),
                  ),
                  for (final prayer in prayers)
                    _ResultTile(
                      title: prayer.title,
                      subtitle: 'Oração · ${prayer.reference ?? ''}',
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => PrayerReaderScreen(
                            store: widget.store,
                            prayerId: prayer.id,
                          ),
                        ),
                      ),
                    ),
                ],
                if (saintsResult.isNotEmpty) ...[
                  const Padding(
                    padding: EdgeInsets.fromLTRB(20, 8, 20, 4),
                    child: SectionLabel('SANTOS'),
                  ),
                  for (final saint in saintsResult)
                    _ResultTile(
                      title: saint.name,
                      subtitle:
                          '${saint.category} · festa em ${saint.feastDay}/${saint.feastMonth}',
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => SaintDetailScreen(
                            store: widget.store,
                            saint: saint,
                          ),
                        ),
                      ),
                    ),
                ],
                if (lessons.isNotEmpty) ...[
                  const Padding(
                    padding: EdgeInsets.fromLTRB(20, 8, 20, 4),
                    child: SectionLabel('ESTUDO'),
                  ),
                  for (final (track, lesson) in lessons)
                    _ResultTile(
                      title: lesson.title,
                      subtitle: 'Lição · ${track.title}',
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => LessonReaderScreen(
                            store: widget.store,
                            track: track,
                            lesson: lesson,
                            onProgressChanged: () {},
                          ),
                        ),
                      ),
                    ),
                ],
                if (documents.isNotEmpty) ...[
                  const Padding(
                    padding: EdgeInsets.fromLTRB(20, 8, 20, 4),
                    child: SectionLabel('DOCUMENTOS'),
                  ),
                  for (final document in documents)
                    _ResultTile(
                      title: document.title,
                      subtitle: '${document.kind} · ${document.year}',
                      onTap: () => Navigator.of(context).push(
                        MaterialPageRoute(
                          builder: (_) => DocumentReaderScreen(
                            store: widget.store,
                            document: document,
                          ),
                        ),
                      ),
                    ),
                ],
              ],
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

class _ResultTile extends StatelessWidget {
  const _ResultTile({
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Card(
        margin: EdgeInsets.zero,
        child: ListTile(
          title: Text(
            title,
            style: const TextStyle(fontWeight: FontWeight.w600),
          ),
          subtitle: Text(subtitle),
          trailing: const Icon(Icons.chevron_right, color: AppTheme.muted),
          onTap: onTap,
        ),
      ),
    );
  }
}
