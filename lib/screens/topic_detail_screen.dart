import 'package:flutter/material.dart';

import '../data/bible_canon.dart';
import '../data/store.dart';
import '../data/study_topics.dart';
import '../theme/app_theme.dart';
import '../widgets/cathedral_decor.dart';
import '../widgets/floating_header.dart';
import 'bible_reader_screen.dart';

/// Leitura catequética de um tema com referências bíblicas navegáveis.
class TopicDetailScreen extends StatelessWidget {
  const TopicDetailScreen({super.key, required this.topic, required this.store});

  final StudyTopic topic;
  final LocalStore store;

  void _openBible(BuildContext context, TopicBibleReference reference) {
    final book = bibleCanon.firstWhere((item) => item.id == reference.bookId);
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BibleReaderScreen(
          store: store,
          book: book,
          chapter: reference.chapter,
          startVerse: reference.startVerse,
          endVerse: reference.endVerse,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.paper,
      body: Stack(
        children: [
          const CathedralBackdrop(),
          ListView(
            padding: const EdgeInsets.fromLTRB(
              20,
              FloatingHeader.topPadding + 12,
              20,
              40,
            ),
            children: [
              Text(
                topic.term,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 10),
              Text(
                topic.summary,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontFamily: 'Georgia',
                  fontSize: 16,
                  height: 1.6,
                  color: AppTheme.crimson,
                ),
              ),
              const SizedBox(height: 20),
              for (final section in topic.sections) ...[
                Text(
                  section.title.toUpperCase(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppTheme.goldDeep,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 10),
                for (final paragraph in section.paragraphs)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Text(
                      paragraph,
                      textAlign: TextAlign.justify,
                      style: const TextStyle(
                        fontFamily: 'Georgia',
                        fontSize: 15.5,
                        height: 1.75,
                        color: AppTheme.ink,
                      ),
                    ),
                  ),
                const SizedBox(height: 8),
              ],
              if (topic.bibleReferences.isNotEmpty) ...[
                const Divider(color: AppTheme.border, height: 28),
                const Text(
                  'LEITURA BÍBLICA',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppTheme.goldDeep,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final reference in topic.bibleReferences)
                      ActionChip(
                        avatar: const Icon(Icons.menu_book_rounded, size: 16),
                        label: Text(reference.label),
                        onPressed: () => _openBible(context, reference),
                      ),
                  ],
                ),
              ],
              if (topic.churchReferences.isNotEmpty) ...[
                const Divider(color: AppTheme.border, height: 28),
                const Text(
                  'FONTES DO MAGISTÉRIO',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppTheme.goldDeep,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                ),
                const SizedBox(height: 10),
                for (final reference in topic.churchReferences)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      reference,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppTheme.muted,
                        fontSize: 12,
                        height: 1.45,
                      ),
                    ),
                  ),
              ],
            ],
          ),
          FloatingHeader(
            showWordmark: false,
            leading: FloatingHeaderButton(
              icon: Icons.arrow_back,
              tooltip: 'Voltar aos temas',
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ],
      ),
    );
  }
}
