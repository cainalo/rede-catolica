import 'package:flutter/material.dart';

import '../data/store.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../utils/share.dart';
import '../widgets/floating_header.dart';
import '../widgets/motion.dart';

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
  final _scrollController = ScrollController();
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

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  Future<void> _toggleFavorite() async {
    await widget.store.toggleFavoriteSaint(widget.saint.id);
    setState(() => _favorite = !_favorite);
  }

  @override
  Widget build(BuildContext context) {
    final saint = widget.saint;
    final paragraphs = saint.bio;
    return Scaffold(
      body: Stack(
        children: [
          CustomScrollView(
            controller: _scrollController,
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
                      child: ParallaxImage(
                        controller: _scrollController,
                        image: saint.image,
                        height: 320,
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
                      for (final paragraph in paragraphs)
                        Padding(
                          padding: const EdgeInsets.only(bottom: 14),
                          child: Center(
                            child: ConstrainedBox(
                              constraints: const BoxConstraints(maxWidth: 720),
                              child: Text(
                                paragraph,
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
