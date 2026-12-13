import 'package:flutter/material.dart';

import '../data/store.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/cathedral_decor.dart';
import '../utils/share.dart';
import '../widgets/floating_header.dart';

/// Leitura de um documento da Igreja: resumo fiel e trechos citados.
///
/// Os trechos aparecem em destaque, sempre com a referência exata
/// (documento + número do parágrafo), para que o leitor possa
/// conferir na fonte oficial.
class DocumentReaderScreen extends StatelessWidget {
  const DocumentReaderScreen({
    super.key,
    required this.store,
    required this.document,
  });

  final LocalStore store;
  final ChurchDocument document;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const CathedralBackdrop(),
          ListView(
            padding: const EdgeInsets.fromLTRB(
              24,
              FloatingHeader.topPadding,
              24,
              32,
            ),
            children: [
              Text(
                document.kind.toUpperCase(),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppTheme.goldDeep,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 2,
                  fontSize: 11,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                document.title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Center(
                child: Container(
                  height: 2,
                  width: 48,
                  decoration: const BoxDecoration(
                    gradient: AppTheme.goldGradient,
                    borderRadius: BorderRadius.all(Radius.circular(1)),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                '${document.year}',
                textAlign: TextAlign.center,
                style: const TextStyle(color: AppTheme.muted),
              ),
              const SizedBox(height: 24),
              for (final paragraph in document.summary)
                Padding(
                  padding: const EdgeInsets.only(bottom: 14),
                  child: Text(
                    paragraph,
                    textAlign: TextAlign.justify,
                    style: const TextStyle(
                      fontFamily: 'Georgia',
                      fontSize: 17,
                      height: 1.7,
                      color: AppTheme.ink,
                    ),
                  ),
                ),
              if (document.excerpts.isNotEmpty) ...[
                const SizedBox(height: 8),
                const Text(
                  'TRECHOS',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    color: AppTheme.goldDeep,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2,
                    fontSize: 11,
                  ),
                ),
                const SizedBox(height: 12),
                for (final quote in document.excerpts)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16),
                    child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: AppTheme.cream,
                        borderRadius: BorderRadius.circular(12),
                        border: const Border(
                          left: BorderSide(
                            color: AppTheme.gold,
                            width: 3,
                          ),
                        ),
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            '“${quote.text}”',
                            textAlign: TextAlign.justify,
                            style: const TextStyle(
                              fontFamily: 'Georgia',
                              fontStyle: FontStyle.italic,
                              fontSize: 16,
                              height: 1.6,
                              color: AppTheme.ink,
                            ),
                          ),
                          const SizedBox(height: 8),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(
                                quote.reference,
                                style: const TextStyle(
                                  fontWeight: FontWeight.w700,
                                  color: AppTheme.crimson,
                                  fontSize: 13,
                                ),
                              ),
                              IconButton(
                                icon: const Icon(
                                  Icons.share,
                                  size: 18,
                                  color: AppTheme.crimson,
                                ),
                                tooltip: 'Compartilhar trecho',
                                onPressed: () => shareText(
                                  context,
                                  '“${quote.text}”\n— ${quote.reference} (${document.title})',
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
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
