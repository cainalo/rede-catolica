import 'package:flutter/material.dart';

import '../data/saints_content.dart';
import '../data/store.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/saint_portrait_placeholder.dart';
import '../widgets/animated_entrance.dart';
import '../widgets/cathedral_decor.dart';
import '../widgets/floating_header.dart';
import '../widgets/immersive_reading.dart';
import '../widgets/motion.dart';
import 'saint_detail_screen.dart';

/// Tela dos Santos, com busca por nome e filtro por mês
/// da festa litúrgica.
///
/// Cada santo tem retrato, festa litúrgica e biografia. A lista é
/// extensível — novos santos entram em `saints_content.dart`. Não se
/// afirma aqui que são "todos os santos": é um conjunto inicial dos
/// mais conhecidos, de várias épocas.
class SaintsScreen extends StatefulWidget {
  const SaintsScreen({super.key, required this.store});

  final LocalStore store;

  @override
  State<SaintsScreen> createState() => _SaintsScreenState();
}

class _SaintsScreenState extends State<SaintsScreen> {
  String _query = '';
  int? _monthFilter;
  late Set<String> _favorites;

  static const _months = [
    'janeiro', 'fevereiro', 'março', 'abril', 'maio', 'junho', 'julho',
    'agosto', 'setembro', 'outubro', 'novembro', 'dezembro',
  ];

  @override
  void initState() {
    super.initState();
    _favorites = widget.store.favoriteSaints;
  }

  List<Saint> get _filtered {
    final q = _query.trim().toLowerCase();
    return saints.where((s) {
      if (_monthFilter != null && s.feastMonth != _monthFilter) {
        return false;
      }
      if (q.isEmpty) return true;
      return s.name.toLowerCase().contains(q) ||
          s.category.toLowerCase().contains(q);
    }).toList()
      ..sort((a, b) {
        final byMonth = a.feastMonth.compareTo(b.feastMonth);
        if (byMonth != 0) return byMonth;
        return a.feastDay.compareTo(b.feastDay);
      });
  }

  void _openSaint(Saint saint) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SaintDetailScreen(store: widget.store, saint: saint),
      ),
    ).then((_) => setState(() => _favorites = widget.store.favoriteSaints));
  }

  @override
  Widget build(BuildContext context) {
    final filtered = _filtered;
    return Stack(
      fit: StackFit.expand,
      children: [
        ImmersiveBackdrop(
          image: 'assets/images/capa-comunidade.webp',
          darkness: 0.84,
        ),
        ListView(
      padding: const EdgeInsets.only(
        top: FloatingHeader.topPadding,
        bottom: 120,
      ),
      children: [
        SectionTitle(title: 'Santos'),
        CathedralHero(
          image: 'assets/images/capa-comunidade.webp',
          eyebrow: 'Testemunhas da fé',
          title: 'A vida dos santos',
          footer: 'BIOGRAFIAS · ESPIRITUALIDADE · FONTES', height: 204,
        ),
        SizedBox(height: 8),
        Padding(
          padding: const EdgeInsets.fromLTRB(32, 0, 32, 8),
          child: Text(
            '${saints.length} SANTOS  ·  FESTAS LITÚRGICAS  ·  BIOGRAFIAS',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 10.5,
              height: 1.2,
              color: AppTheme.goldDeep,
              fontWeight: FontWeight.w700,
              letterSpacing: 0.65,
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
          child: TextField(
            decoration: InputDecoration(
              hintText: 'Buscar santo por nome…',
              prefixIcon: Icon(Icons.search, color: AppTheme.goldSoft),
              filled: true,
              fillColor: AppTheme.card,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12),
                borderSide: BorderSide(color: AppTheme.border),
              ),
            ),
            onChanged: (value) => setState(() => _query = value),
          ),
        ),
        SizedBox(height: 12),
        CathedralRule(width: 108),
        SizedBox(height: 12),
        SizedBox(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 16),
            children: [
              _MonthChip(
                label: 'Todos',
                selected: _monthFilter == null,
                onTap: () => setState(() => _monthFilter = null),
              ),
              for (var m = 1; m <= 12; m++)
                _MonthChip(
                  label: _months[m - 1][0].toUpperCase() +
                      _months[m - 1].substring(0, 3).substring(1),
                  selected: _monthFilter == m,
                  onTap: () => setState(
                    () => _monthFilter = _monthFilter == m ? null : m,
                  ),
                ),
            ],
          ),
        ),
        SizedBox(height: 8),
        if (filtered.isEmpty)
          Padding(
            padding: EdgeInsets.all(32),
            child: Text(
              'Nenhum santo encontrado com esse filtro.',
              textAlign: TextAlign.center,
              style: TextStyle(height: 1.6),
            ),
          )
        else
          for (var i = 0; i < filtered.length; i++)
            AnimatedEntrance(
              index: i,
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 4,
                ),
                child: Card(
                  margin: EdgeInsets.zero,
                  clipBehavior: Clip.antiAlias,
                  child: InkWell(
                    onTap: () => _openSaint(filtered[i]),
                    child: SizedBox(
                      height: 94,
                      child: Row(
                        children: [
                          Hero(
                            tag: 'saint-${filtered[i].id}',
                            child: SizedBox(
                              width: 86,
                              height: 94,
                              child: filtered[i].image == null
                                  ? SaintPortraitPlaceholder(
                                      name: filtered[i].name,
                                      compact: true,
                                    )
                                  : Image.asset(
                                      filtered[i].image!,
                                      width: 86,
                                      height: 94,
                                      fit: BoxFit.cover,
                                      alignment: Alignment(0, -0.22),
                                      errorBuilder: (_, _, _) => SaintPortraitPlaceholder(
                                        name: filtered[i].name,
                                        compact: true,
                                      ),
                                    ),
                            ),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(14, 10, 4, 10),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Text(
                                    filtered[i].name,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: TextStyle(
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(height: 5),
                                  Text(
                                    '${filtered[i].category} · ${filtered[i].feastDay} de ${_months[filtered[i].feastMonth - 1]}',
                                    maxLines: 2,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(context).textTheme.bodySmall,
                                  ),
                                ],
                              ),
                            ),
                          ),
                          Padding(
                            padding: const EdgeInsets.only(right: 12),
                            child: _favorites.contains(filtered[i].id)
                                ? Icon(
                                    Icons.bookmark,
                                    color: AppTheme.goldDeep,
                                    size: 20,
                                  )
                                : Icon(
                                    Icons.chevron_right,
                                    color: AppTheme.muted,
                                  ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
      ],
        ),
      ],
    );
  }
}

class _MonthChip extends StatelessWidget {
  const _MonthChip({
    required this.label,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(right: 8),
      child: ChoiceChip(
        label: Text(label),
        selected: selected,
        onSelected: (_) => onTap(),
        selectedColor: AppTheme.crimson,
        labelStyle: TextStyle(
          color: selected ? Colors.white : AppTheme.ink,
          fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
        ),
        backgroundColor: AppTheme.card,
        side: BorderSide(color: Color(0xFFE7DCC3)),
      ),
    );
  }
}
