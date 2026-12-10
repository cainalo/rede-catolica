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
                    child: Stack(
                      children: [
                        ParallaxImage(
                          controller: _scrollController,
                          image: saint.image,
                          height: 320,
                        ),
                        Container(
                          height: 320,
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              begin: Alignment.topCenter,
                              end: Alignment.bottomCenter,
                              colors: [
                                Colors.transparent,
                                AppTheme.paper.withValues(alpha: 0.0),
                                AppTheme.paper,
                              ],
                              stops: const [0.55, 0.85, 1.0],
                            ),
                          ),
                        ),
                      ],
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
                      Text(
                        saint.category,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          color: AppTheme.goldDeep,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.5,
                          fontSize: 12,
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
