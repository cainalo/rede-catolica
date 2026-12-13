import 'package:flutter/material.dart';

import '../data/documents_content.dart';
import '../data/store.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/cathedral_decor.dart';
import '../widgets/animated_entrance.dart';
import '../widgets/floating_header.dart';
import '../widgets/motion.dart';
import 'document_reader_screen.dart';

/// Documentos da Igreja: Catecismo, Vaticano II e encíclicas.
///
/// Cada documento traz resumo fiel e trechos curtos com referência
/// exata. A estrutura é extensível — novos documentos entram em
/// `documents_content.dart`.
class DocumentsScreen extends StatelessWidget {
  const DocumentsScreen({super.key, required this.store});

  final LocalStore store;

  void _openDocument(BuildContext context, ChurchDocument document) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => DocumentReaderScreen(
          store: store,
          document: document,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final kinds = ['Catecismo', 'Concílio Vaticano II', 'Encíclica', 'Exortação apostólica'];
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
              const SectionTitle(title: 'Documentos da Igreja'),
              const Padding(
                padding: EdgeInsets.fromLTRB(32, 0, 32, 8),
                child: Text(
                  'A biblioteca foi revisada: resumos e excertos que não correspondiam ao texto integral foram retirados. Só serão incluídos documentos completos com permissão de reprodução confirmada.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.6,
                    color: AppTheme.muted,
                  ),
                ),
              ),
              if (churchDocuments.isEmpty)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 20, 16, 0),
                  child: Container(
                    padding: const EdgeInsets.all(22),
                    decoration: BoxDecoration(
                      color: AppTheme.card,
                      borderRadius: BorderRadius.circular(22),
                      border: Border.all(color: AppTheme.border),
                    ),
                    child: Column(
                      children: [
                        const Icon(Icons.menu_book_rounded, color: AppTheme.goldDeep, size: 34),
                        const SizedBox(height: 12),
                        Text(
                          'Textos integrais em revisão',
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 8),
                        const Text(
                          'Os textos anteriores eram resumos e trechos, não documentos completos. Foram retirados para que a biblioteca não apresente conteúdo parcial como se fosse integral.',
                          textAlign: TextAlign.center,
                          style: TextStyle(height: 1.55),
                        ),
                      ],
                    ),
                  ),
                ),
              if (churchDocuments.isNotEmpty)
                for (final kind in kinds) ...[
                Padding(
                  padding: const EdgeInsets.fromLTRB(20, 16, 20, 4),
                  child: SectionLabel(kind.toUpperCase()),
                ),
                for (var i = 0; i < churchDocuments.length; i++)
                  if (churchDocuments[i].kind == kind)
                    AnimatedEntrance(
                      index: i,
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 4,
                        ),
                        child: Material(
                          color: Colors.transparent,
                          child: InkWell(
                            borderRadius: BorderRadius.circular(22),
                            onTap: () => _openDocument(
                              context,
                              churchDocuments[i],
                            ),
                            child: Ink(
                              decoration: BoxDecoration(
                                color: AppTheme.card,
                                borderRadius: BorderRadius.circular(22),
                                border: Border.all(color: AppTheme.border),
                                boxShadow: [
                                  BoxShadow(
                                    color: AppTheme.wine.withValues(alpha: 0.045),
                                    blurRadius: 13,
                                    offset: const Offset(0, 4),
                                  ),
                                ],
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(15),
                                child: Row(
                                  children: [
                                    Container(
                                      width: 46,
                                      height: 50,
                                      decoration: BoxDecoration(
                                        color: AppTheme.cream,
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                      child: const Icon(
                                        Icons.auto_stories_rounded,
                                        color: AppTheme.wine,
                                      ),
                                    ),
                                    const SizedBox(width: 13),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            churchDocuments[i].title,
                                            style: const TextStyle(
                                              color: AppTheme.ink,
                                              fontFamily: 'Georgia',
                                              fontSize: 16,
                                              fontWeight: FontWeight.w600,
                                            ),
                                          ),
                                          const SizedBox(height: 5),
                                          Text(
                                            churchDocuments[i].excerpts.isEmpty
                                                ? '${churchDocuments[i].year} · síntese local'
                                                : '${churchDocuments[i].year} · ${churchDocuments[i].excerpts.length} trechos selecionados',
                                            style: const TextStyle(
                                              color: AppTheme.muted,
                                              fontSize: 11.5,
                                            ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const Icon(
                                      Icons.arrow_forward_rounded,
                                      color: AppTheme.goldDeep,
                                      size: 19,
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
              ],
              const SizedBox(height: 22),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Container(
                  padding: const EdgeInsets.all(15),
                  decoration: BoxDecoration(
                    color: AppTheme.lilacPale,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Row(
                    children: [
                      Icon(Icons.menu_book_rounded, color: AppTheme.indigo),
                      SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          'Sínteses e trechos selecionados estão disponíveis para leitura offline.',
                          style: TextStyle(
                            color: AppTheme.ink,
                            fontSize: 12.5,
                            height: 1.45,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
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
