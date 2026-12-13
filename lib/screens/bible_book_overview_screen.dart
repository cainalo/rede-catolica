import 'package:flutter/material.dart';

import '../data/bible_book_overviews.dart';
import '../data/store.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/cathedral_decor.dart';
import '../widgets/floating_header.dart';
import 'bible_reader_screen.dart';

/// Introdução histórica, literária e teológica a um livro bíblico.
class BibleBookOverviewScreen extends StatelessWidget {
  const BibleBookOverviewScreen({
    super.key,
    required this.book,
    required this.store,
  });

  final BibleBook book;
  final LocalStore store;

  void _openReference(BuildContext context, String label) {
    final match = RegExp(r'(\d+),(\d+)(?:[-–](\d+))?').firstMatch(label);
    final chapterMatch = RegExp(r'\b(\d+)\b').firstMatch(
      label.replaceFirst(RegExp(r'^[^0-9]+'), ''),
    );
    final chapter = int.tryParse(match?.group(1) ?? chapterMatch?.group(1) ?? '');
    if (chapter == null || chapter < 1 || chapter > book.chapters) return;
    final start = int.tryParse(match?.group(2) ?? '');
    final end = int.tryParse(match?.group(3) ?? '');
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BibleReaderScreen(
          store: store,
          book: book,
          chapter: chapter,
          startVerse: start,
          endVerse: end,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final overview = bibleBookOverviewFor(book.id);
    final testamentLabel = book.testament == 'AT'
        ? 'ANTIGO TESTAMENTO'
        : 'NOVO TESTAMENTO';
    final deuterocanonicalLabel = book.deuterocanonical
        ? ' · DEUTEROCANÔNICO'
        : '';
    final details = <(String, String)>[
      ('CONTEXTO HISTÓRICO E COMPOSIÇÃO', overview.periodAndSetting),
      ('GÊNERO LITERÁRIO', overview.genre),
      ('FINALIDADE E MENSAGEM', overview.purpose),
      ('VISÃO GERAL DO CONTEÚDO', overview.overview),
      ('ESTRUTURA DO LIVRO', overview.structure),
      ('LEITURA NA TRADIÇÃO CATÓLICA', overview.catholicReading),
    ];

    return Scaffold(
      backgroundColor: AppTheme.paper,
      body: Stack(
        children: [
          const CathedralBackdrop(),
          ListView(
            padding: const EdgeInsets.fromLTRB(
              22,
              FloatingHeader.topPadding + 12,
              22,
              40,
            ),
            children: [
              Text(
                book.name,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineMedium,
              ),
              const SizedBox(height: 7),
              Text(
                '$testamentLabel · ${book.chapters} CAPÍTULOS$deuterocanonicalLabel',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppTheme.goldDeep,
                  fontSize: 10,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 0.9,
                ),
              ),
              const SizedBox(height: 18),
              for (final detail in details) ...[
                Text(
                  detail.$1,
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    color: AppTheme.goldDeep,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.15,
                  ),
                ),
                const SizedBox(height: 9),
                Text(
                  detail.$2,
                  textAlign: TextAlign.justify,
                  style: const TextStyle(
                    fontFamily: 'Georgia',
                    fontSize: 15,
                    height: 1.7,
                    color: AppTheme.ink,
                  ),
                ),
                const SizedBox(height: 20),
              ],
              if (overview.keyReferences.isNotEmpty) ...[
                const Divider(color: AppTheme.border, height: 28),
                const Text(
                  'PASSAGENS PARA COMEÇAR A LEITURA',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppTheme.goldDeep,
                    fontSize: 10.5,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 1.15,
                  ),
                ),
                const SizedBox(height: 10),
                Wrap(
                  alignment: WrapAlignment.center,
                  spacing: 8,
                  runSpacing: 8,
                  children: [
                    for (final reference in overview.keyReferences)
                      ActionChip(
                        avatar: const Icon(Icons.menu_book_rounded, size: 15),
                        label: Text(reference),
                        onPressed: () => _openReference(context, reference),
                      ),
                  ],
                ),
              ],
            ],
          ),
          FloatingHeader(
            showWordmark: false,
            leading: FloatingHeaderButton(
              icon: Icons.arrow_back,
              tooltip: 'Voltar à Bíblia',
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ],
      ),
    );
  }
}
