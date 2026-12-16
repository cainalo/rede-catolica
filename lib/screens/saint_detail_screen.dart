import 'package:flutter/material.dart';
import '../data/store.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/cathedral_decor.dart';
import '../widgets/floating_header.dart';
import '../widgets/saint_portrait_placeholder.dart';
import 'saint_section_screen.dart';

class SaintDetailScreen extends StatefulWidget {
  const SaintDetailScreen({super.key, required this.store, required this.saint});
  final LocalStore store;
  final Saint saint;
  @override
  State<SaintDetailScreen> createState() => _SaintDetailScreenState();
}

class _SaintDetailScreenState extends State<SaintDetailScreen> {
  late bool _favorite;
  static const _months = [
    'janeiro','fevereiro','março','abril','maio','junho',
    'julho','agosto','setembro','outubro','novembro','dezembro',
  ];

  @override
  void initState() {
    super.initState();
    _favorite = widget.store.favoriteSaints.contains(widget.saint.id);
  }

  Future<void> _toggleFavorite() async {
    await widget.store.toggleFavoriteSaint(widget.saint.id);
    if (mounted) setState(() => _favorite = !_favorite);
  }

  void _openSection(String id) {
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => SaintSectionScreen(store: widget.store, saint: widget.saint, sectionId: id),
    ));
  }

  @override
  Widget build(BuildContext context) {
    final saint = widget.saint;
    final sections = <_SaintSection>[
      _SaintSection('biografia', 'Biografia', Icons.history_edu_rounded),
      _SaintSection('espiritualidade', 'Espiritualidade', Icons.local_florist_rounded),
      _SaintSection('citacoes', 'Citações', Icons.format_quote_rounded),
      _SaintSection('obras', 'Obras e missão', Icons.auto_stories_rounded),
      _SaintSection('devocao', 'Festa e devoção', Icons.wb_twilight_rounded),
      _SaintSection('legado', 'Legado', Icons.account_balance_rounded),
      _SaintSection('escritura', 'Na Sagrada Escritura', Icons.menu_book_rounded),
      _SaintSection('fontes', 'Fontes e referências', Icons.library_books_rounded),
    ];

    return Scaffold(
      backgroundColor: AppTheme.paper,
      body: Stack(children: [
        const CathedralBackdrop(),
        ListView(
          padding: const EdgeInsets.only(bottom: 40),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(10, 0, 10, 0),
              child: Container(
                height: 438,
                decoration: BoxDecoration(
                  borderRadius: const BorderRadius.only(
                    bottomLeft: Radius.circular(30),
                    bottomRight: Radius.circular(30),
                    topLeft: Radius.circular(20),
                    topRight: Radius.circular(20),
                  ),
                  border: Border.all(
                    color: AppTheme.accent.withValues(alpha: 0.36),
                    width: 1,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.20),
                      blurRadius: 22,
                      offset: const Offset(0, 10),
                    ),
                  ],
                ),
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    if (saint.image != null)
                      Hero(
                        tag: 'saint-${saint.id}',
                        child: Image.asset(
                          saint.image!,
                          fit: BoxFit.cover,
                          alignment: const Alignment(0, -0.24),
                          errorBuilder: (_, _, _) =>
                              SaintPortraitPlaceholder(name: saint.name),
                        ),
                      )
                    else
                      SaintPortraitPlaceholder(name: saint.name),
                    const DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          colors: [
                            Color(0x16000000),
                            Color(0x00000000),
                            Color(0x8A000000),
                            Color(0xE6000000),
                          ],
                          stops: [0, 0.34, 0.72, 1],
                        ),
                      ),
                    ),
                    Positioned(
                      left: 20,
                      right: 20,
                      bottom: 25,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            saint.category.toUpperCase(),
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              color: AppTheme.accentSoft,
                              fontSize: 9.5,
                              fontWeight: FontWeight.w900,
                              letterSpacing: 1.7,
                              shadows: const [
                                Shadow(color: Colors.black87, blurRadius: 8),
                              ],
                            ),
                          ),
                          const SizedBox(height: 7),
                          Text(
                            saint.name,
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white,
                              fontFamily: 'Georgia',
                              fontSize: 28,
                              height: 1.1,
                              fontWeight: FontWeight.w600,
                              shadows: [
                                Shadow(color: Colors.black87, blurRadius: 12),
                              ],
                            ),
                          ),
                          const SizedBox(height: 7),
                          Text(
                            '${saint.years} · ${saint.feastDay} de ${_months[saint.feastMonth - 1]}',
                            textAlign: TextAlign.center,
                            style: const TextStyle(
                              color: Colors.white70,
                              fontSize: 11.5,
                              shadows: [
                                Shadow(color: Colors.black87, blurRadius: 8),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 24, 18, 10),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text('Conheça sua história', style: Theme.of(context).textTheme.titleLarge),
                Text('${sections.length} temas',
                  style: TextStyle(color: AppTheme.accent, fontSize: 10.5, fontWeight: FontWeight.w800)),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.builder(
                shrinkWrap: true,
                physics: NeverScrollableScrollPhysics(),
                itemCount: sections.length,
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, crossAxisSpacing: 9, mainAxisSpacing: 9,
                  childAspectRatio: 2.55,
                ),
                itemBuilder: (context, index) => _SaintSectionCard(
                  section: sections[index],
                  onTap: () => _openSection(sections[index].id),
                ),
              ),
            ),
            SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: OutlinedButton.icon(
                onPressed: () => _openSection('fontes'),
                icon: Icon(Icons.menu_book_rounded),
                label: Text('Consultar fontes e referências'),
              ),
            ),
          ],
        ),
        FloatingHeader(
          leading: FloatingHeaderButton(icon: Icons.arrow_back, tooltip: 'Voltar',
            onPressed: () => Navigator.of(context).pop()),
          trailing: FloatingHeaderButton(
            icon: _favorite ? Icons.bookmark_rounded : Icons.bookmark_border_rounded,
            tooltip: _favorite ? 'Remover dos favoritos' : 'Favoritar santo',
            color: _favorite ? AppTheme.goldDeep : AppTheme.crimson,
            onPressed: _toggleFavorite,
          ),
        ),
      ]),
    );
  }
}

class _SaintSection {
  const _SaintSection(this.id, this.title, this.icon);
  final String id;
  final String title;
  final IconData icon;
}

class _SaintSectionCard extends StatelessWidget {
  const _SaintSectionCard({required this.section, required this.onTap});

  final _SaintSection section;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Material(
        color: AppTheme.card,
        borderRadius: BorderRadius.circular(15),
        clipBehavior: Clip.antiAlias,
        child: InkWell(
          onTap: onTap,
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 9),
            decoration: BoxDecoration(
              border: Border.all(
                color: AppTheme.accent.withValues(alpha: 0.24),
                width: 0.8,
              ),
              borderRadius: BorderRadius.circular(15),
            ),
            child: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    color: AppTheme.accentPale,
                    borderRadius: BorderRadius.circular(11),
                  ),
                  child: Icon(
                    section.icon,
                    size: 19,
                    color: AppTheme.accent,
                  ),
                ),
                const SizedBox(width: 9),
                Expanded(
                  child: Text(
                    section.title,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontSize: 12,
                      height: 1.2,
                      fontWeight: FontWeight.w700,
                      color: AppTheme.ink,
                    ),
                  ),
                ),
                Icon(
                  Icons.chevron_right_rounded,
                  size: 17,
                  color: AppTheme.muted,
                ),
              ],
            ),
          ),
        ),
      );
}
