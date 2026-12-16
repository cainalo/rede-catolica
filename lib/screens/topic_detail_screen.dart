import 'package:flutter/material.dart';

import '../data/bible_canon.dart';
import '../data/store.dart';
import '../data/topic_deepening.dart';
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
    showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      backgroundColor: Colors.transparent,
      builder: (sheetContext) => SizedBox(
        height: MediaQuery.of(sheetContext).size.height * 0.94,
        child: ClipRRect(
          borderRadius: const BorderRadius.vertical(
            top: Radius.circular(25),
          ),
          child: Navigator(
            onGenerateRoute: (_) => MaterialPageRoute<void>(
              builder: (_) => BibleReaderScreen(
                store: store,
                book: book,
                chapter: reference.chapter,
                startVerse: reference.startVerse,
                endVerse: reference.endVerse,
                embedded: true,
                onClose: () => Navigator.of(sheetContext).pop(),
                onOpenFullPage: () {
                  Navigator.of(sheetContext).pop();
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
                },
              ),
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final deepDive = topicDeepeningFor(topic.id);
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
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: AppTheme.lightModeEnabled ? AppTheme.crimson : AppTheme.goldLight,
                ),
              ),
              SizedBox(height: 10),
              Text(
                topic.summary,
                textAlign: TextAlign.center,
                style: TextStyle(
                  fontFamily: 'Georgia',
                  fontSize: 16,
                  height: 1.6,
                  color: AppTheme.lightModeEnabled ? AppTheme.crimson : AppTheme.goldSoft,
                ),
              ),
              SizedBox(height: 20),
              for (final section in topic.sections) ...[
                Text(
                  section.title.toUpperCase(),
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppTheme.goldDeep,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                ),
                SizedBox(height: 10),
                for (final paragraph in section.paragraphs)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 14),
                    child: Text(
                      paragraph,
                      textAlign: TextAlign.justify,
                      style: TextStyle(
                        fontFamily: 'Georgia',
                        fontSize: 15.5,
                        height: 1.80,
                        color: AppTheme.lightModeEnabled ? AppTheme.ink : Colors.white.withValues(alpha: 0.94),
                      ),
                    ),
                  ),
                SizedBox(height: 8),
              ],

              if (deepDive != null) ...[
                Divider(color: AppTheme.border, height: 34),
                Text(
                  'CAPÍTULOS COMPLEMENTARES',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppTheme.goldDeep,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w900,
                    letterSpacing: 1.3,
                  ),
                ),
                SizedBox(height: 11),
                for (var index = 0; index < deepDive.subLessons.length; index++)
                  Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    decoration: BoxDecoration(
                      color: AppTheme.card.withValues(alpha: 0.95),
                      borderRadius: BorderRadius.circular(18),
                      border: Border.all(color: AppTheme.gold.withValues(alpha: 0.4)),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.wine.withValues(alpha: 0.055),
                          blurRadius: 12,
                          offset: Offset(0, 4),
                        ),
                      ],
                    ),
                    child: Material(
                      type: MaterialType.transparency,
                      child: Theme(
                        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                        child: ExpansionTile(
                        tilePadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 3),
                        childrenPadding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        leading: Container(
                          width: 28,
                          height: 28,
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            color: AppTheme.wine,
                            borderRadius: BorderRadius.circular(9),
                          ),
                          child: Text(
                            '${index + 1}',
                            style: TextStyle(color: AppTheme.lightModeEnabled ? AppTheme.crimson : AppTheme.goldSoft, fontWeight: FontWeight.w800),
                          ),
                        ),
                        title: Text(
                          deepDive.subLessons[index].title,
                          style: TextStyle(
                            fontFamily: 'Georgia',
                            fontSize: 16,
                            color: AppTheme.ink,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        children: [
                          for (final paragraph in deepDive.subLessons[index].paragraphs)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 12),
                              child: Text(
                                paragraph,
                                textAlign: TextAlign.justify,
                                style: TextStyle(fontSize: 14.5, height: 1.72, color: AppTheme.ink),
                              ),
                            ),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: OutlinedButton.icon(
                              onPressed: () => _showTopicPopup(context, deepDive.subLessons[index].note),
                              icon: Icon(Icons.auto_stories_rounded, size: 16),
                              label: Text('Aprofundar: ${deepDive.subLessons[index].note.title}'),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppTheme.crimson,
                                side: BorderSide(color: AppTheme.gold.withValues(alpha: 0.7)),
                              ),
                            ),
                          ),
                          ],
                        ),
                      ),
                    ),
                  ),
              ],

              if (topic.bibleReferences.isNotEmpty) ...[
                Divider(color: AppTheme.border, height: 28),
                Text(
                  'LEITURA BÍBLICA',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppTheme.goldDeep,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                ),
                SizedBox(height: 10),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final reference in topic.bibleReferences)
                      ActionChip(
                        avatar: Icon(Icons.menu_book_rounded, size: 16),
                        label: Text(reference.label),
                        onPressed: () => _openBible(context, reference),
                      ),
                  ],
                ),
              ],
              if (topic.churchReferences.isNotEmpty) ...[
                Divider(color: AppTheme.border, height: 28),
                Text(
                  'FONTES DO MAGISTÉRIO',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppTheme.goldDeep,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.2,
                  ),
                ),
                SizedBox(height: 10),
                for (final reference in topic.churchReferences)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Text(
                      reference,
                      textAlign: TextAlign.center,
                      style: TextStyle(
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

void _showTopicPopup(BuildContext context, TopicPopupNote note) {
  showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    backgroundColor: AppTheme.card,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(26)),
    ),
    builder: (context) => SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(24, 26, 24, 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Center(child: CathedralRule(width: 72)),
            SizedBox(height: 20),
            Text(
              'EXPLICAÇÃO COMPLEMENTAR',
              style: TextStyle(
                color: AppTheme.goldDeep,
                fontSize: 10,
                fontWeight: FontWeight.w900,
                letterSpacing: 1.4,
              ),
            ),
            SizedBox(height: 8),
            Text(
              note.title,
              style: TextStyle(
                fontFamily: 'Georgia',
                fontWeight: FontWeight.w700,
                fontSize: 24,
                color: AppTheme.ink,
                height: 1.2,
              ),
            ),
            SizedBox(height: 15),
            Text(
              note.body,
              textAlign: TextAlign.justify,
              style: TextStyle(fontSize: 15, height: 1.75, color: AppTheme.ink),
            ),
            SizedBox(height: 18),
            Container(
              width: double.infinity,
              padding: const EdgeInsets.all(13),
              decoration: BoxDecoration(
                color: AppTheme.cream,
                borderRadius: BorderRadius.circular(14),
                border: Border.all(color: AppTheme.border),
              ),
              child: Text(
                note.reference,
                style: TextStyle(
                  fontSize: 12,
                  height: 1.5,
                  color: AppTheme.muted,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}
