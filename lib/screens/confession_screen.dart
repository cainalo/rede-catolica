import 'package:flutter/material.dart';

import '../data/store.dart';
import '../theme/app_theme.dart';
import '../widgets/cathedral_decor.dart';
import '../widgets/floating_header.dart';
import '../widgets/motion.dart';
import 'prayer_reader_screen.dart';

/// Exame de consciência e guia de confissão.
///
/// O exame segue os Dez Mandamentos, com perguntas de revisão de vida
/// para preparar a confissão. O guia explica o rito do sacramento da
/// Penitência, passo a passo, e traz o Ato de Contrição. Nada aqui
/// substitui o sacerdote: a confissão é feita pessoalmente, no
/// confessionário.
class ConfessionScreen extends StatelessWidget {
  const ConfessionScreen({super.key, required this.store});

  final LocalStore store;

  static const _examination = [
    (
      '1º Mandamento — Amar a Deus sobre todas as coisas',
      [
        'Tenho colocado Deus em primeiro lugar na minha vida?',
        'Rezo todos os dias, ou só quando preciso de algo?',
        'Tenho recorrido a superstições, horóscopos ou práticas contrárias à fé?',
      ],
    ),
    (
      '2º Mandamento — Não tomar o nome de Deus em vão',
      [
        'Tenho usado o nome de Deus, de Jesus ou dos santos sem respeito?',
        'Fiz juramentos ou promessas em nome de Deus que não cumpri?',
      ],
    ),
    (
      '3º Mandamento — Guardar domingos e festas',
      [
        'Tenho participado da Missa aos domingos e dias santos?',
        'Tenho guardado o domingo como dia do Senhor e de descanso?',
      ],
    ),
    (
      '4º Mandamento — Honrar pai e mãe',
      [
        'Tenho respeitado e obedecido meus pais (ou, se sou pai/mãe, tenho educado meus filhos na fé)?',
        'Tenho cuidado dos meus pais idosos e da minha família?',
      ],
    ),
    (
      '5º Mandamento — Não matar',
      [
        'Feri alguém com palavras, com gestos ou com omissão?',
        'Alimentei ódio, desejo de vingança ou indiferença diante do sofrimento alheio?',
      ],
    ),
    (
      '6º e 9º Mandamentos — Pureza',
      [
        'Tenho guardado a pureza nos pensamentos, nas palavras e nas ações?',
        'Tenho alimentado a castidade segundo o meu estado de vida?',
      ],
    ),
    (
      '7º e 10º Mandamentos — Não furtar nem cobiçar',
      [
        'Tomei algo que não era meu, ou prejudiquei alguém nos bens?',
        'Tenho sido honesto no trabalho e nos negócios?',
        'Invejo o que os outros têm, em vez de agradecer o que recebi?',
      ],
    ),
    (
      '8º Mandamento — Não levantar falso testemunho',
      [
        'Menti, fofocquei ou prejudiquei a fama de alguém?',
        'Fui sincero, ou vivi de aparências?',
      ],
    ),
  ];

  static const _steps = [
    '1. Preparação: faça o exame de consciência acima, com calma e diante de Deus, e reze pedindo a luz do Espírito Santo.',
    '2. Contrição: arrependa-se de coração dos pecados, com o propósito de não pecar mais.',
    '3. Confissão: diga ao sacerdote, com simplicidade, os pecados e o número de vezes, sem desculpas nem nomes de terceiros.',
    '4. Penitência: cumpra a penitência que o sacerdote indicar.',
    '5. Absolvição: receba o perdão com fé — o sacerdote absolve em nome de Cristo.',
    '6. Ação de graças: agradeça a Deus e viva a vida nova da graça.',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          const CathedralBackdrop(),
          ListView(
            padding: const EdgeInsets.only(
              top: FloatingHeader.topPadding,
              bottom: 32,
            ),
            children: [
              const SectionTitle(title: 'Confissão'),
              const Padding(
                padding: EdgeInsets.fromLTRB(32, 0, 32, 8),
                child: Text(
                  'O sacramento da Penitência devolve a paz ao coração. Prepare-se com este exame de consciência e confesse-se com um sacerdote.',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 14,
                    height: 1.6,
                    color: AppTheme.muted,
                  ),
                ),
              ),
              const SizedBox(height: 12),
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 8, 20, 4),
                child: SectionLabel('EXAME DE CONSCIÊNCIA'),
              ),
              for (final (title, questions) in _examination)
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 4,
                  ),
                  child: Card(
                    margin: EdgeInsets.zero,
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            title,
                            style: const TextStyle(
                              fontWeight: FontWeight.w700,
                              fontFamily: 'Georgia',
                              fontSize: 16,
                            ),
                          ),
                          const SizedBox(height: 8),
                          for (final question in questions)
                            Padding(
                              padding: const EdgeInsets.only(bottom: 6),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    '·  ',
                                    style: TextStyle(
                                      color: AppTheme.goldDeep,
                                      fontWeight: FontWeight.w800,
                                    ),
                                  ),
                                  Expanded(
                                    child: Text(
                                      question,
                                      textAlign: TextAlign.justify,
                                      style: const TextStyle(height: 1.5),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              const SizedBox(height: 16),
              const Padding(
                padding: EdgeInsets.fromLTRB(20, 8, 20, 4),
                child: SectionLabel('COMO SE CONFESSAR'),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Card(
                  margin: EdgeInsets.zero,
                  child: Padding(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        for (final step in _steps)
                          Padding(
                            padding: const EdgeInsets.only(bottom: 10),
                            child: Text(
                              step,
                              textAlign: TextAlign.justify,
                              style: const TextStyle(height: 1.6),
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 16),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: OutlinedButton.icon(
                  onPressed: () {
                    Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => PrayerReaderScreen(
                          store: store,
                          prayerId: 'ato-contricao',
                        ),
                      ),
                    );
                  },
                  icon: const Icon(Icons.menu_book, size: 18),
                  label: const Text('Rezar o Ato de Contrição'),
                ),
              ),
              const SizedBox(height: 16),
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 32),
                child: Text(
                  'A confissão é feita pessoalmente com o sacerdote. O sigilo sacramental é inviolável: o padre nunca pode revelar o que ouviu.',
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
