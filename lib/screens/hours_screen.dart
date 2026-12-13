import 'package:flutter/material.dart';

import '../data/prayer_content.dart';
import '../theme/app_theme.dart';
import '../widgets/cathedral_decor.dart';
import '../widgets/floating_header.dart';

/// Guia da Liturgia das Horas: a oração oficial da Igreja ao longo
/// do dia. A tela explica cada hora — o que é, quando se reza e como
/// é a sua estrutura — sem reproduzir os textos próprios do breviário.
class HoursScreen extends StatelessWidget {
  const HoursScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const CathedralBackdrop(),
          ListView(
            padding: const EdgeInsets.fromLTRB(
              16,
              FloatingHeader.topPadding,
              16,
              32,
            ),
            children: [
              const _SectionTitle(title: 'Liturgia das Horas'),
              const Padding(
                padding: EdgeInsets.fromLTRB(32, 0, 32, 8),
                child: Text(
                  'A Liturgia das Horas é a oração oficial da Igreja: ao longo do dia, a Igreja reza sobretudo com os salmos e a Escritura, santificando as horas do trabalho e do descanso.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 15, height: 1.6),
                ),
              ),
              const SizedBox(height: 12),
              for (final hour in liturgyHours)
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Text(
                          hour.name,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.titleLarge,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          hour.time,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w700,
                            color: AppTheme.goldDeep,
                          ),
                        ),
                        const SizedBox(height: 10),
                        Text(
                          hour.description,
                          textAlign: TextAlign.justify,
                        ),
                        const SizedBox(height: 12),
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            color: AppTheme.paper,
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(
                              color: const Color(0xFFE4DCC8),
                            ),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'ESTRUTURA',
                                style: TextStyle(
                                  color: AppTheme.goldDeep,
                                  fontWeight: FontWeight.w700,
                                  letterSpacing: 2,
                                  fontSize: 11,
                                ),
                              ),
                              const SizedBox(height: 6),
                              Text(
                                hour.structure,
                                textAlign: TextAlign.justify,
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              const SizedBox(height: 8),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16),
                child: Text(
                  'Para rezar as horas com os textos completos, use o breviário ou um aplicativo da Liturgia das Horas aprovado pela Igreja.',
                  textAlign: TextAlign.center,
                  style: TextStyle(color: AppTheme.muted, height: 1.6),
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

/// Título de seção centralizado, com filete dourado abaixo.
class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
      child: Column(
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Container(
            height: 2,
            width: 48,
            decoration: const BoxDecoration(
              gradient: AppTheme.goldGradient,
              borderRadius: BorderRadius.all(Radius.circular(1)),
            ),
          ),
        ],
      ),
    );
  }
}
