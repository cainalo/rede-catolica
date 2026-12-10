import 'package:flutter/material.dart';

import '../data/documents_content.dart';
import '../data/store.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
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
    final kinds = ['Catecismo', 'Concílio Vaticano II', 'Encíclica'];
    return Scaffold(
      body: Stack(
        children: [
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
                  'Os textos que guardam a fé da Igreja: o Catecismo, os documentos do Concílio Vaticano II e as encíclicas. Resumos fiéis e trechos com referência exata.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.6,
                    color: AppTheme.muted,
                  ),
                ),
              ),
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
                        child: Card(
                          margin: EdgeInsets.zero,
                          child: ListTile(
                            title: Text(
                              churchDocuments[i].title,
                              style: const TextStyle(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            subtitle: Text(
                              '${churchDocuments[i].year} · ${churchDocuments[i].excerpts.length} trechos citados',
                            ),
                            trailing: const Icon(
                              Icons.chevron_right,
                              color: AppTheme.muted,
                            ),
                            onTap: () => _openDocument(
                              context,
                              churchDocuments[i],
                            ),
                          ),
                        ),
                      ),
                    ),
              ],
              const SizedBox(height: 16),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 32),
                child: Text(
                  'Os textos completos estão disponíveis nas fontes oficiais da Santa Sé (vatican.va) e nas edições do Catecismo. Novas inclusões chegam nas próximas fases.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 13,
                    height: 1.6,
                    color: AppTheme.muted,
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
