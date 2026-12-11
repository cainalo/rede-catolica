import 'package:flutter/material.dart';

import '../data/store.dart';
import '../data/bible_canon.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../utils/share.dart';
import '../widgets/floating_header.dart';
import '../widgets/motion.dart';
import 'bible_reader_screen.dart';

/// Detalhe de um santo: retrato com parallax, festa litúrgica e
/// biografia completa.
///
/// A imagem entra com Hero a partir da lista (tag `saint-<id>`) e
/// desliza com parallax sutil ao rolar — uma transição de continuidade
/// entre lista e detalhe.
class SaintDetailScreen extends StatefulWidget {
  const SaintDetailScreen({
    super.key,
    required this.store,
    required this.saint,
  });

  final LocalStore store;
  final Saint saint;

  @override
  State<SaintDetailScreen> createState() => _SaintDetailScreenState();
}

class _SaintDetailScreenState extends State<SaintDetailScreen> {
  late bool _favorite;

  static const _months = [
    'janeiro', 'fevereiro', 'março', 'abril', 'maio', 'junho', 'julho',
    'agosto', 'setembro', 'outubro', 'novembro', 'dezembro',
  ];

  @override
  void initState() {
    super.initState();
    _favorite = widget.store.favoriteSaints.contains(widget.saint.id);
  }

  List<_SaintScriptureReference> _scriptureReferences(String text) {
    const bookIds = <String, String>{
      'Mt': 'mat', 'Mc': 'mrk', 'Lc': 'luk', 'Jo': 'jhn', 'At': 'act',
      'Rm': 'rom', '1Co': '1co', '2Co': '2co', '1Cor': '1co', '2Cor': '2co',
      'Gl': 'gal', 'Fl': 'phi', '2Tm': '2ti', 'Jd': 'jud', 'Ap': 'rev',
      '1Jo': '1jn', '1Pd': '1pe', '2Pd': '2pe',
    };
    final pattern = RegExp(
      r'\b(Mt|Mc|Lc|Jo|At|Rm|1Co|2Co|1Cor|2Cor|Gl|Fl|2Tm|Jd|Ap|1Jo|1Pd|2Pd)\s+(\d+),(\d+)(?:[-–](\d+))?',
    );
    final found = <String, _SaintScriptureReference>{};
    for (final match in pattern.allMatches(text)) {
      final bookId = bookIds[match.group(1)];
      final chapter = int.tryParse(match.group(2) ?? '');
      final start = int.tryParse(match.group(3) ?? '');
      final end = int.tryParse(match.group(4) ?? '') ?? start;
      if (bookId == null || chapter == null || start == null || end == null) {
        continue;
      }
      final key = '$bookId:$chapter:$start:$end';
      found.putIfAbsent(
        key,
        () => _SaintScriptureReference(
          bookId: bookId,
          chapter: chapter,
          startVerse: start,
          endVerse: end,
          label: match.group(0)!,
        ),
      );
    }
    return found.values.toList();
  }

  void _openScripture(_SaintScriptureReference reference) {
    final book = bibleCanon.firstWhere(
      (item) => item.id == reference.bookId,
    );
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BibleReaderScreen(
          store: widget.store,
          book: book,
          chapter: reference.chapter,
          startVerse: reference.startVerse,
          endVerse: reference.endVerse,
        ),
      ),
    );
  }

  Future<void> _toggleFavorite() async {
    await widget.store.toggleFavoriteSaint(widget.saint.id);
    setState(() => _favorite = !_favorite);
  }

  @override
  Widget build(BuildContext context) {
    final saint = widget.saint;
    final paragraphs = saint.bio;
    final scriptureReferences = _scriptureReferences(paragraphs.join(' '));
    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            slivers: [
              SliverToBoxAdapter(
                child: Hero(
                  tag: 'saint-${saint.id}',
                  child: Material(
                    color: Colors.transparent,
                    child: ClipRRect(
                      borderRadius: const BorderRadius.vertical(
                        bottom: Radius.circular(26),
                      ),
                      child: ColoredBox(
                        color: AppTheme.cream,
                        child: SizedBox(
                          width: double.infinity,
                          height: MediaQuery.sizeOf(context).height * 0.62,
                          child: Image.asset(
                            saint.image,
                            fit: BoxFit.cover,
                            // Preenche o mesmo quadro em todos os perfis,
                            // priorizando a região superior onde fica o rosto.
                            alignment: const Alignment(0, -0.14),
                            errorBuilder: (context, error, stackTrace) =>
                                const Center(
                              child: Icon(
                                Icons.image_not_supported_outlined,
                                color: AppTheme.muted,
                                size: 42,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(24, 8, 24, 32),
                  child: Column(
                    children: [
                      Text(
                        saint.name,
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
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 13,
                          vertical: 7,
                        ),
                        decoration: BoxDecoration(
                          color: AppTheme.cream,
                          borderRadius: BorderRadius.circular(30),
                          border: Border.all(
                            color: AppTheme.gold.withValues(alpha: 0.45),
                          ),
                        ),
                        child: Text(
                          saint.category.toUpperCase(),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: AppTheme.goldDeep,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.3,
                            fontSize: 10.5,
                          ),
                        ),
                      ),
                      const SizedBox(height: 6),
                      Text(
                        'Festa litúrgica: ${saint.feastDay} de ${_months[saint.feastMonth - 1]}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontWeight: FontWeight.w600,
                          color: AppTheme.crimson,
                        ),
                      ),
                      Text(
                        saint.years,
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: AppTheme.muted),
                      ),
                      const SizedBox(height: 24),
                      for (var i = 0; i < paragraphs.length; i++) ...[
                        if (i == 0 || i == 2 || i == 4) ...[
                          const SizedBox(height: 8),
                          Text(
                            i == 0
                                ? 'ORIGENS E VOCAÇÃO'
                                : i == 2
                                    ? 'MISSÃO E TESTEMUNHO'
                                    : 'ÚLTIMOS ANOS E LEGADO',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: AppTheme.goldDeep,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.2,
                              fontSize: 10.5,
                            ),
                          ),
                          const SizedBox(height: 12),
                        ],
                        Padding(
                          padding: const EdgeInsets.only(bottom: 14),
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 720),
                              child: Text(
                                paragraphs[i],
                                textAlign: TextAlign.justify,
                                style: const TextStyle(
                                  fontFamily: 'Georgia',
                                  fontSize: 16.5,
                                  height: 1.78,
                                  color: AppTheme.ink,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ],
                      if (scriptureReferences.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        const Text(
                          'PASSAGENS BÍBLICAS RELACIONADAS',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppTheme.goldDeep,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.2,
                            fontSize: 10.5,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Wrap(
                          alignment: WrapAlignment.center,
                          spacing: 8,
                          runSpacing: 8,
                          children: [
                            for (final reference in scriptureReferences)
                              ActionChip(
                                label: Text(reference.label),
                                onPressed: () => _openScripture(reference),
                                avatar: const Icon(Icons.menu_book_rounded, size: 15),
                              ),
                          ],
                        ),
                      ],
                      if (saint.sources.isNotEmpty) ...[
                        const SizedBox(height: 12),
                        const Text(
                          'FONTES E REFERÊNCIAS',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            color: AppTheme.goldDeep,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.2,
                            fontSize: 10.5,
                          ),
                        ),
                        const SizedBox(height: 10),
                        for (final source in saint.sources)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: Text(
                              source,
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: AppTheme.muted,
                                fontSize: 11.5,
                                height: 1.4,
                              ),
                            ),
                          ),
                      ],
                      const SizedBox(height: 16),
                      OutlinedButton.icon(
                        onPressed: () => shareText(
                          context,
                          '${saint.name} — festa em ${saint.feastDay} de ${_months[saint.feastMonth - 1]}.\n\n${paragraphs.first}',
                        ),
                        icon: const Icon(Icons.share, size: 18),
                        label: const Text('Compartilhar'),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
          FloatingHeader(
            showWordmark: false,
            leading: FloatingHeaderButton(
              icon: Icons.arrow_back,
              tooltip: 'Voltar',
              onPressed: () => Navigator.of(context).pop(),
            ),
            trailing: FavoriteButton(
              favorite: _favorite,
              onPressed: _toggleFavorite,
            ),
          ),
        ],
      ),
    );
  }
}

class _SaintScriptureReference {
  const _SaintScriptureReference({
    required this.bookId,
    required this.chapter,
    required this.startVerse,
    required this.endVerse,
    required this.label,
  });

  final String bookId;
  final int chapter;
  final int startVerse;
  final int endVerse;
  final String label;
}
