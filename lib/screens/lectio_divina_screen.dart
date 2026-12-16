import 'package:flutter/material.dart';

import '../data/reading_passage_picker.dart';
import '../data/store.dart';
import '../theme/app_theme.dart';
import '../widgets/floating_header.dart';
import '../widgets/immersive_reading.dart';
import 'bible_reader_screen.dart';

/// Percurso offline de Lectio Divina aplicado a uma passagem sorteada.
class LectioDivinaScreen extends StatefulWidget {
  const LectioDivinaScreen({
    super.key,
    required this.store,
    required this.passage,
  });

  final LocalStore store;
  final BiblePassageSelection passage;

  @override
  State<LectioDivinaScreen> createState() => _LectioDivinaScreenState();
}

class _LectioDivinaScreenState extends State<LectioDivinaScreen> {
  int _stage = 0;

  static const _stages = <({String latin, String title, String question, String guidance})>[
    (
      latin: 'LECTIO',
      title: 'Leitura',
      question: 'O que o texto diz?',
      guidance:
          'Leia a passagem inteira devagar, de preferência duas vezes. Observe quem fala, o que acontece, a quem se dirige e o que vem antes e depois. Procure primeiro compreender o sentido do texto no seu contexto.',
    ),
    (
      latin: 'MEDITATIO',
      title: 'Meditação',
      question: 'O que a Palavra revela?',
      guidance:
          'Permaneça numa palavra, imagem ou atitude que emerge da passagem. O que ela revela sobre Deus, sobre Jesus Cristo e sobre a vida cristã? Que luz lança sobre uma situação concreta da sua vida, sem retirar a frase do seu contexto?',
    ),
    (
      latin: 'ORATIO',
      title: 'Oração',
      question: 'O que respondo ao Senhor?',
      guidance:
          'Fale com Deus a partir do que leu: agradeça, louve, peça ajuda, apresente uma dificuldade ou reconheça uma necessidade de conversão. Não procure uma fórmula perfeita; responda com sinceridade.',
    ),
    (
      latin: 'CONTEMPLATIO',
      title: 'Contemplação',
      question: 'A que vida nova sou chamado?',
      guidance:
          'Permaneça alguns instantes em silêncio diante de Deus. Acolha a presença do Senhor e considere um gesto concreto de fé, caridade ou mudança de vida que possa nascer desta oração.',
    ),
  ];

  void _openBiblePassage() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BibleReaderScreen(
          store: widget.store,
          book: widget.passage.book,
          chapter: widget.passage.chapter.chapter,
          startVerse: widget.passage.startVerse,
          endVerse: widget.passage.endVerse,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final passage = widget.passage;
    final stage = _stages[_stage];

    return Scaffold(
      backgroundColor: AppTheme.paper,
      body: Stack(
        children: [
          ImmersiveBackdrop(
            image: 'assets/images/capa-palavra.webp',
            darkness: 0.84,
          ),
          ListView(
            padding: const EdgeInsets.fromLTRB(
              18,
              FloatingHeader.topPadding + 8,
              18,
              34,
            ),
            children: [
              Text(
                'LEITURA ORANTE DA PALAVRA',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppTheme.goldDeep,
                  fontSize: 10.5,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.6,
                ),
              ),
              SizedBox(height: 8),
              Text(
                passage.title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              SizedBox(height: 6),
              Text(
                passage.reference,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppTheme.crimson,
                  fontWeight: FontWeight.w700,
                ),
              ),
              SizedBox(height: 16),
              Container(
                padding: const EdgeInsets.all(19),
                decoration: BoxDecoration(
                  color: AppTheme.card,
                  borderRadius: BorderRadius.circular(22),
                  border: Border.all(color: AppTheme.border),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'TEXTO BÍBLICO',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppTheme.goldDeep,
                        fontSize: 10,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.2,
                      ),
                    ),
                    SizedBox(height: 10),
                    for (final verse in passage.verses)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 9),
                        child: Text.rich(
                          TextSpan(
                            children: [
                              TextSpan(
                                text: '${verse.label} ',
                                style: TextStyle(
                                  color: AppTheme.crimson,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w800,
                                ),
                              ),
                              TextSpan(
                                text: verse.text,
                                style: TextStyle(
                                  fontFamily: 'Georgia',
                                  fontSize: 16,
                                  height: 1.68,
                                  color: AppTheme.ink,
                                ),
                              ),
                            ],
                          ),
                          textAlign: TextAlign.justify,
                        ),
                      ),
                    SizedBox(height: 4),
                    Text(
                      'Versículo-âncora do sorteio: ${passage.anchorVerse}',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppTheme.muted,
                        fontSize: 11,
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: 12),
              OutlinedButton.icon(
                onPressed: _openBiblePassage,
                icon: Icon(Icons.menu_book_rounded, size: 17),
                label: Text('Abrir este trecho na Bíblia'),
              ),
              SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'ETAPA ${_stage + 1} DE 4',
                    style: TextStyle(
                      color: AppTheme.goldDeep,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.2,
                    ),
                  ),
                  Text(
                    stage.latin,
                    style: TextStyle(
                      color: AppTheme.muted,
                      fontSize: 10,
                      fontWeight: FontWeight.w800,
                      letterSpacing: 1.2,
                    ),
                  ),
                ],
              ),
              SizedBox(height: 8),
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: LinearProgressIndicator(
                  value: (_stage + 1) / _stages.length,
                  minHeight: 6,
                  backgroundColor: AppTheme.gold.withValues(alpha: 0.18),
                  color: AppTheme.goldDeep,
                ),
              ),
              SizedBox(height: 14),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                switchInCurve: Curves.easeOutCubic,
                switchOutCurve: Curves.easeInCubic,
                transitionBuilder: (child, animation) {
                  final curved = CurvedAnimation(
                    parent: animation,
                    curve: Curves.easeInOutCubic,
                  );
                  return ClipRect(
                    child: FadeTransition(
                      opacity: curved,
                      child: SlideTransition(
                        position: Tween<Offset>(
                          begin: const Offset(0, 0.10),
                          end: Offset.zero,
                        ).animate(curved),
                        child: child,
                      ),
                    ),
                  );
                },
                child: Container(
                  key: ValueKey(_stage),
                  padding: const EdgeInsets.all(20),
                  decoration: BoxDecoration(
                    color: AppTheme.cream,
                    borderRadius: BorderRadius.circular(22),
                  ),
                  child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      stage.title,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    SizedBox(height: 8),
                    Text(
                      stage.question,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        color: AppTheme.crimson,
                        fontSize: 17,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    SizedBox(height: 12),
                    JustifiedLastLineText(
                      stage.guidance,
                      style: TextStyle(
                        fontFamily: 'Georgia',
                        fontSize: 14.5,
                        height: 1.78,
                        color: AppTheme.ink,
                      ),
                    ),
                  ],
                  ),
                ),
              ),
              SizedBox(height: 18),
              Row(
                children: [
                  Expanded(
                    child: OutlinedButton(
                      onPressed: _stage == 0
                          ? null
                          : () => setState(() => _stage--),
                      child: Text('Anterior'),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () async {
                        if (_stage < _stages.length - 1) {
                          setState(() => _stage++);
                        } else {
                          final passage = widget.passage;
                          await widget.store.recordJourneyActivity(
                            kind: 'word',
                            sourceId: '${passage.book.id}:${passage.chapter.chapter}:${passage.startVerse}-${passage.endVerse}',
                          );
                          if (!mounted) return;
                          Navigator.of(this.context).pop();
                        }
                      },
                      child: Text(
                        _stage == _stages.length - 1
                            ? 'Concluir oração'
                            : 'Próxima etapa',
                      ),
                    ),
                  ),
                ],
              ),
              SizedBox(height: 12),
              Text(
                'O sorteio serve apenas para escolher uma passagem da Escritura. Não é adivinhação nem uma mensagem automática e privada de Deus; a leitura cristã procura compreender o texto no seu contexto e responder a ele em oração.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: AppTheme.muted,
                  fontSize: 11.5,
                  height: 1.5,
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
