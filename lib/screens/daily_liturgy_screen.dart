import 'package:flutter/material.dart';

import '../data/daily_liturgy_service.dart';
import '../theme/app_theme.dart';
import '../widgets/cathedral_decor.dart';
import '../widgets/floating_header.dart';

/// Leitura completa da Missa de uma data selecionada.
class DailyLiturgyScreen extends StatefulWidget {
  const DailyLiturgyScreen({
    super.key,
    required this.initialDate,
  });

  final DateTime initialDate;

  @override
  State<DailyLiturgyScreen> createState() => _DailyLiturgyScreenState();
}

class _DailyLiturgyScreenState extends State<DailyLiturgyScreen> {
  final DailyLiturgyService _service = DailyLiturgyService();
  late DateTime _date;
  late Future<DailyLiturgy> _future;

  static const _weekdays = [
    'segunda-feira', 'terça-feira', 'quarta-feira', 'quinta-feira',
    'sexta-feira', 'sábado', 'domingo',
  ];
  static const _months = [
    'janeiro', 'fevereiro', 'março', 'abril', 'maio', 'junho',
    'julho', 'agosto', 'setembro', 'outubro', 'novembro', 'dezembro',
  ];

  @override
  void dispose() {
    _service.close();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    _date = DateTime(
      widget.initialDate.year,
      widget.initialDate.month,
      widget.initialDate.day,
    );
    _future = _service.forDate(_date);
  }

  String get _formattedDate =>
      '${_weekdays[_date.weekday - 1]}, ${_date.day} de ${_months[_date.month - 1]} de ${_date.year}';

  void _loadDate(DateTime date) {
    setState(() {
      _date = DateTime(date.year, date.month, date.day);
      _future = _service.forDate(_date);
    });
  }

  Future<void> _chooseDate() async {
    final selected = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: DateTime(2000),
      lastDate: DateTime(2099, 12, 31),
      helpText: 'Escolha o dia da liturgia',
    );
    if (selected != null && mounted) _loadDate(selected);
  }

  Color _liturgicalColor(String color) {
    switch (color.toLowerCase()) {
      case 'vermelho':
        return AppTheme.crimsonBright;
      case 'verde':
        return const Color(0xFF477A50);
      case 'roxo':
        return const Color(0xFF8263A8);
      case 'rosa':
        return const Color(0xFFB76883);
      default:
        return AppTheme.goldDeep;
    }
  }

  Widget _readingCard(String heading, List<DailyLiturgyItem> items, Color accent) {
    if (items.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 27),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(children: [
            Container(width: 3, height: 19,
              decoration: BoxDecoration(color: accent, borderRadius: BorderRadius.circular(3))),
            const SizedBox(width: 10),
            Text(heading.toUpperCase(), style: TextStyle(
              color: accent, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1.45)),
          ]),
          for (var i = 0; i < items.length; i++) ...[
            if (i > 0) ...[
              const SizedBox(height: 20),
              Divider(color: AppTheme.border, height: 1),
              const SizedBox(height: 17),
              Text('FORMA ALTERNATIVA ${i + 1}', style: TextStyle(
                color: AppTheme.muted, fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 1)),
            ],
            if (items[i].title.isNotEmpty) ...[
              const SizedBox(height: 12),
              Text(items[i].title, style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontFamily: 'Georgia', fontSize: 17, fontWeight: FontWeight.w600)),
            ],
            if (items[i].reference.isNotEmpty) ...[
              const SizedBox(height: 5),
              Text(items[i].reference, style: TextStyle(
                color: AppTheme.muted, fontSize: 11.5, fontWeight: FontWeight.w700)),
            ],
            if (items[i].refrain.isNotEmpty) ...[
              const SizedBox(height: 13),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(14, 11, 14, 11),
                decoration: BoxDecoration(
                  color: accent.withValues(alpha: AppTheme.lightModeEnabled ? 0.09 : 0.14),
                  border: Border(left: BorderSide(color: accent, width: 2.5))),
                child: Text(items[i].refrain, style: TextStyle(
                  color: AppTheme.ink, fontFamily: 'Georgia', fontWeight: FontWeight.w600,
                  fontStyle: FontStyle.italic, height: 1.55)),
              ),
            ],
            if (items[i].text.isNotEmpty) ...[
              const SizedBox(height: 12),
              SelectableText(items[i].text, textAlign: TextAlign.justify,
                style: TextStyle(color: AppTheme.ink, fontFamily: 'Georgia', fontSize: 15, height: 1.72)),
            ],
          ],
        ],
      ),
    );
  }

  Widget _textCard(String heading, String text, Color accent) {
    if (text.trim().isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 24),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(children: [
          Container(width: 3, height: 18,
            decoration: BoxDecoration(color: accent, borderRadius: BorderRadius.circular(3))),
          const SizedBox(width: 10),
          Text(heading.toUpperCase(), style: TextStyle(
            color: accent, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1.35)),
        ]),
        const SizedBox(height: 11),
        SelectableText(text, textAlign: TextAlign.justify,
          style: TextStyle(color: AppTheme.ink, fontFamily: 'Georgia', fontSize: 14.5, height: 1.7)),
      ]),
    );
  }

  Widget _itemsCard(String heading, List<DailyLiturgyItem> items, Color accent) {
    if (items.isEmpty) return const SizedBox.shrink();
    return Padding(
      padding: const EdgeInsets.only(bottom: 25),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(heading.toUpperCase(), style: TextStyle(
          color: accent, fontSize: 10, fontWeight: FontWeight.w900, letterSpacing: 1.3)),
        for (final item in items) ...[
          const SizedBox(height: 14),
          if (item.title.isNotEmpty)
            Text(item.title, style: Theme.of(context).textTheme.titleMedium?.copyWith(fontFamily: 'Georgia')),
          if (item.reference.isNotEmpty) ...[
            const SizedBox(height: 4),
            Text(item.reference, style: TextStyle(color: AppTheme.muted, fontSize: 11.5)),
          ],
          if (item.text.isNotEmpty) ...[
            const SizedBox(height: 8),
            SelectableText(item.text, textAlign: TextAlign.justify,
              style: TextStyle(color: AppTheme.ink, fontFamily: 'Georgia', fontSize: 14, height: 1.68)),
          ],
        ],
      ]),
    );
  }

  Widget _dateSelector() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(0, 4, 0, 11),
      child: Row(children: [
        IconButton(
          tooltip: 'Dia anterior',
          onPressed: () => _loadDate(_date.subtract(const Duration(days: 1))),
          icon: const Icon(Icons.chevron_left_rounded),
          color: AppTheme.accent,
        ),
        Expanded(
          child: InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: _chooseDate,
            child: Padding(
              padding: const EdgeInsets.symmetric(vertical: 9),
              child: Column(children: [
                Text(_formattedDate, textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontFamily: 'Georgia', fontSize: 16)),
                const SizedBox(height: 4),
                Text('ESCOLHER DATA', style: TextStyle(
                  color: AppTheme.accent, fontSize: 8, fontWeight: FontWeight.w900, letterSpacing: 1.1)),
              ]),
            ),
          ),
        ),
        IconButton(
          tooltip: 'Próximo dia',
          onPressed: () => _loadDate(_date.add(const Duration(days: 1))),
          icon: const Icon(Icons.chevron_right_rounded),
          color: AppTheme.accent,
        ),
      ]),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppTheme.paper,
      body: Stack(
        children: [
          const CathedralBackdrop(),
          FutureBuilder<DailyLiturgy>(
            future: _future,
            builder: (context, snapshot) {
              return ListView(
                padding: const EdgeInsets.fromLTRB(
                  16,
                  FloatingHeader.topPadding + 8,
                  16,
                  48,
                ),
                children: [
                  _dateSelector(),
                  const SizedBox(height: 16),
                  if (snapshot.connectionState == ConnectionState.waiting) ...[
                    const SizedBox(height: 54),
                    const Center(child: CircularProgressIndicator()),
                    const SizedBox(height: 54),
                  ] else if (snapshot.hasError) ...[
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 30, horizontal: 8),
                      child: Column(
                        children: [
                          Icon(Icons.wifi_off_rounded, color: AppTheme.accent, size: 28),
                          const SizedBox(height: 12),
                          Text(
                            snapshot.error is DailyLiturgyException
                                ? (snapshot.error as DailyLiturgyException).message
                                : 'Não foi possível carregar a liturgia desta data.',
                            textAlign: TextAlign.center,
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                          const SizedBox(height: 12),
                          OutlinedButton.icon(
                            onPressed: () => setState(() {
                              _future = _service.forDate(_date);
                            }),
                            icon: const Icon(Icons.refresh_rounded),
                            label: const Text('Tentar novamente'),
                          ),
                        ],
                      ),
                    ),
                  ] else if (snapshot.hasData) ...[
                    _buildContent(snapshot.data!),
                  ],
                ],
              );
            },
          ),
          FloatingHeader(
            leading: FloatingHeaderButton(
              icon: Icons.arrow_back_rounded,
              tooltip: 'Voltar',
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildContent(DailyLiturgy liturgy) {
    final accent = _liturgicalColor(liturgy.color);
    final readings = liturgy.readings;
    final allReadingExtras = readings['extras'] ?? const <DailyLiturgyItem>[];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(5, 8, 5, 15),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                liturgy.color.toUpperCase(),
                style: TextStyle(
                  color: accent,
                  fontSize: 10,
                  fontWeight: FontWeight.w900,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 6),
              Text(
                liturgy.title,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              if (liturgy.fromCache) ...[
                const SizedBox(height: 7),
                Text(
                  'Conteúdo salvo anteriormente · confira a conexão para atualizar.',
                  style: Theme.of(context).textTheme.bodySmall,
                ),
              ],
            ],
          ),
        ),
        _readingCard('Primeira leitura', readings['primeiraLeitura'] ?? const [], accent),
        _readingCard('Salmo responsorial', readings['salmo'] ?? const [], accent),
        _readingCard('Segunda leitura', readings['segundaLeitura'] ?? const [], accent),
        _readingCard('Evangelho', readings['evangelho'] ?? const [], accent),
        _itemsCard('Outras leituras e formulários', allReadingExtras, accent),
        _textCard('Oração da coleta', liturgy.prayers['coleta'] ?? '', accent),
        _textCard('Oração sobre as oferendas', liturgy.prayers['oferendas'] ?? '', accent),
        _textCard('Oração depois da comunhão', liturgy.prayers['comunhao'] ?? '', accent),
        _itemsCard('Orações próprias e extras', liturgy.prayerExtras, accent),
        _textCard('Antífona de entrada', liturgy.antiphons['entrada'] ?? '', accent),
        _textCard('Antífona da comunhão', liturgy.antiphons['comunhao'] ?? '', accent),
        Padding(
          padding: const EdgeInsets.only(top: 4, bottom: 12),
          child: Text(
            'Fonte: Liturgia Diária (API pública mantida por Dancrf). Conteúdo apresentado conforme a resposta da fonte para a data escolhida.',
            textAlign: TextAlign.center,
            style: TextStyle(color: AppTheme.muted, fontSize: 10, height: 1.4),
          ),
        ),
      ],
    );
  }
}
