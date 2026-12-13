import 'package:flutter/material.dart';
import '../data/saint_profiles.dart';
import '../data/store.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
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
    final profile = saintProfileFor(saint);
    const sections = <_SaintSection>[
      _SaintSection('biografia','Biografia','Vida, contexto e principais acontecimentos.',Icons.history_edu_rounded,'assets/images/capa-comunidade.webp'),
      _SaintSection('espiritualidade','Espiritualidade','Virtudes, testemunho e caminho cristão.',Icons.local_florist_rounded,'assets/images/capa-oracao.webp'),
      _SaintSection('citacoes','Citações','Palavras preservadas e ensinamentos com fonte.',Icons.format_quote_rounded,'assets/images/capa-palavra.webp'),
      _SaintSection('obras','Obras e missão','Escritos, iniciativas e serviço à Igreja.',Icons.auto_stories_rounded,'assets/images/capa-igreja.webp'),
      _SaintSection('devocao','Festa e devoção','Memória litúrgica e tradição devocional documentada.',Icons.light_mode_rounded,'assets/images/capa-velas.webp'),
      _SaintSection('legado','Legado','Influência histórica e contribuição para a Igreja.',Icons.account_balance_rounded,'assets/images/capa-amanhecer.webp'),
      _SaintSection('escritura','Na Sagrada Escritura','Referências bíblicas relacionadas à sua vida.',Icons.menu_book_rounded,'assets/images/capa-palavra.webp'),
      _SaintSection('fontes','Fontes e referências','Bibliografia, documentos e origem das informações.',Icons.library_books_rounded,'assets/images/capa-comunidade.webp'),
    ];

    return Scaffold(
      backgroundColor: AppTheme.paper,
      body: Stack(children: [
        ListView(
          padding: const EdgeInsets.only(bottom: 40),
          children: [
            SizedBox(
              height: 360,
              child: Stack(fit: StackFit.expand, children: [
                Image.asset(saint.image ?? 'assets/images/capa-igreja.webp', fit: BoxFit.cover,
                  errorBuilder: (_, _, _) => const ColoredBox(color: AppTheme.wine)),
                const ColoredBox(color: Color(0xBB3D1422)),
                Positioned(right: -25, top: 14,
                  child: Icon(Icons.spa_rounded, size: 180,
                    color: AppTheme.goldSoft.withValues(alpha: 0.14))),
                Positioned(top: 72, left: 0, right: 0,
                  child: Center(
                    child: Container(
                      width: 184, height: 206, padding: const EdgeInsets.all(5),
                      decoration: BoxDecoration(
                        color: AppTheme.goldSoft, borderRadius: BorderRadius.circular(92),
                        border: Border.all(color: AppTheme.gold, width: 2),
                        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.25),
                          blurRadius: 22, offset: const Offset(0, 9))],
                      ),
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(88),
                        child: Hero(
                          tag: 'saint-${saint.id}',
                          child: saint.image == null
                              ? SaintPortraitPlaceholder(name: saint.name)
                              : Image.asset(saint.image!, fit: BoxFit.cover,
                                  alignment: const Alignment(0, -0.18),
                                  errorBuilder: (_, _, _) => SaintPortraitPlaceholder(name: saint.name)),
                        ),
                      ),
                    ),
                  ),
                ),
                Positioned(left: 22, right: 22, bottom: 22,
                  child: Column(children: [
                    Text(saint.category.toUpperCase(), textAlign: TextAlign.center,
                      style: const TextStyle(color: AppTheme.goldSoft, fontSize: 9.5,
                        fontWeight: FontWeight.w800, letterSpacing: 1.6)),
                    const SizedBox(height: 6),
                    Text(saint.name, textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white, fontFamily: 'Georgia',
                        fontSize: 27, height: 1.1, fontWeight: FontWeight.w600)),
                    const SizedBox(height: 5),
                    Text('${saint.years} · ${saint.feastDay} de ${_months[saint.feastMonth - 1]}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(color: Colors.white70, fontSize: 11.5)),
                  ]),
                ),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 18, 18, 0),
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 13),
                decoration: BoxDecoration(color: AppTheme.cream,
                  borderRadius: BorderRadius.circular(18), border: Border.all(color: AppTheme.border)),
                child: Row(children: [
                  const Icon(Icons.auto_awesome_rounded, color: AppTheme.goldDeep, size: 23),
                  const SizedBox(width: 10),
                  Expanded(child: Text(
                    profile == null
                      ? 'Dossiê biográfico organizado em capítulos, com referências para conferência.'
                      : 'Dossiê com capítulos temáticos, obras documentadas, citações e fontes históricas.',
                    style: const TextStyle(fontSize: 12, height: 1.4, color: AppTheme.ink))),
                ]),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 24, 18, 10),
              child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [
                Text('Explorar este santo', style: Theme.of(context).textTheme.titleLarge),
                Text('${sections.length} áreas',
                  style: const TextStyle(color: AppTheme.goldDeep, fontSize: 10.5, fontWeight: FontWeight.w800)),
              ]),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: sections.length,
                gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2, crossAxisSpacing: 10, mainAxisSpacing: 10,
                  childAspectRatio: 1.15,
                ),
                itemBuilder: (context, index) => _SaintSectionCard(
                  section: sections[index],
                  onTap: () => _openSection(sections[index].id),
                ),
              ),
            ),
            const SizedBox(height: 20),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: OutlinedButton.icon(
                onPressed: () => _openSection('fontes'),
                icon: const Icon(Icons.menu_book_rounded),
                label: const Text('Consultar fontes e referências'),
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
  const _SaintSection(this.id, this.title, this.subtitle, this.icon, this.image);
  final String id, title, subtitle, image;
  final IconData icon;
}

class _SaintSectionCard extends StatelessWidget {
  const _SaintSectionCard({required this.section, required this.onTap});
  final _SaintSection section;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Material(
    color: AppTheme.card,
    borderRadius: BorderRadius.circular(19),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap,
      child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
        Expanded(child: Stack(fit: StackFit.expand, children: [
          Image.asset(section.image, fit: BoxFit.cover,
            errorBuilder: (_, _, _) => const ColoredBox(color: AppTheme.wine)),
          const ColoredBox(color: Color(0x783D1522)),
          Center(child: Icon(section.icon, size: 37, color: AppTheme.goldSoft)),
        ])),
        Padding(
          padding: const EdgeInsets.fromLTRB(10, 9, 10, 10),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(section.title, maxLines: 1, overflow: TextOverflow.ellipsis,
              style: const TextStyle(fontWeight: FontWeight.w800, fontSize: 12.5)),
            const SizedBox(height: 3),
            Text(section.subtitle, maxLines: 2, overflow: TextOverflow.ellipsis,
              style: const TextStyle(color: AppTheme.muted, fontSize: 9.5, height: 1.3)),
          ]),
        ),
      ]),
    ),
  );
}
