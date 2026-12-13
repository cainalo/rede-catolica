import 'package:flutter/material.dart';

import '../data/store.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/cathedral_decor.dart';
import '../widgets/floating_header.dart';

/// Leitura de uma lição do estudo completo.
///
/// Texto em parágrafos justificados, título centralizado em serifada,
/// cartões de citação com referência e perguntas para reflexão.
/// Ações: marcar como concluída, favoritar e avançar para a próxima
/// lição. O cabeçalho é flutuante e translúcido, com voltar e favoritar.
class LessonReaderScreen extends StatefulWidget {
  const LessonReaderScreen({
    super.key,
    required this.store,
    required this.track,
    required this.lesson,
    required this.onProgressChanged,
  });

  final LocalStore store;
  final StudyTrack track;
  final Lesson lesson;
  final VoidCallback onProgressChanged;

  @override
  State<LessonReaderScreen> createState() => _LessonReaderScreenState();
}

class _LessonReaderScreenState extends State<LessonReaderScreen> {
  late bool _done;
  late bool _favorite;

  @override
  void initState() {
    super.initState();
    _done = widget.store.doneLessons.contains(widget.lesson.id);
    _favorite =
        widget.store.favoriteLessons.contains(widget.lesson.id);
    widget.store.setLastLesson(widget.lesson.id);
  }

  Lesson? get _nextLesson {
    final lessons = widget.track.lessons;
    final i = lessons.indexWhere((l) => l.id == widget.lesson.id);
    if (i < 0 || i + 1 >= lessons.length) return null;
    return lessons[i + 1];
  }

  Future<void> _toggleDone() async {
    await widget.store.toggleLesson(widget.lesson.id);
    if (!_done) {
      await widget.store.recordJourneyActivity(kind: 'study', sourceId: widget.lesson.id);
    }
    setState(() => _done = !_done);
    widget.onProgressChanged();
  }

  Future<void> _toggleFavorite() async {
    await widget.store.toggleFavoriteLesson(widget.lesson.id);
    setState(() => _favorite = !_favorite);
  }

  void _openLesson(Lesson lesson) {
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (_) => LessonReaderScreen(
          store: widget.store,
          track: widget.track,
          lesson: lesson,
          onProgressChanged: widget.onProgressChanged,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final lesson = widget.lesson;
    final next = _nextLesson;
    return Scaffold(
      body: Stack(
        children: [
          const CathedralBackdrop(),
          ListView(
            padding: const EdgeInsets.fromLTRB(
              24,
              FloatingHeader.topPadding,
              24,
              32,
            ),
            children: [
              Text(
                widget.track.title.toUpperCase(),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppTheme.goldDeep,
                  fontWeight: FontWeight.w800,
                  letterSpacing: 1.6,
                  fontSize: 10.5,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                lesson.title,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              Center(
                child: Container(
                  height: 2,
                  width: 48,
                  decoration: BoxDecoration(
                    color: AppTheme.gold,
                    borderRadius: BorderRadius.circular(1),
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                '${lesson.minutes} min de leitura',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall,
              ),
              const SizedBox(height: 24),
              for (var i = 0; i < lesson.body.length; i++)
                Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 720),
                    child: Padding(
                      padding: const EdgeInsets.only(bottom: 16),
                      child: Text(
                        lesson.body[i],
                        textAlign: TextAlign.justify,
                        style: const TextStyle(
                          fontSize: 16,
                          height: 1.72,
                          color: AppTheme.ink,
                        ),
                      ),
                    ),
                  ),
                ),
              if (lesson.quotes.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  'Palavra para guardar',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 10),
                for (final quote in lesson.quotes)
                  Container(
                    margin: const EdgeInsets.only(bottom: 12),
                    padding: const EdgeInsets.all(18),
                    decoration: BoxDecoration(
                      color: AppTheme.wine,
                      borderRadius: BorderRadius.circular(20),
                      border: Border.all(
                        color: AppTheme.gold.withValues(alpha: 0.38),
                        width: 0.9,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: AppTheme.wine.withValues(alpha: 0.12),
                          blurRadius: 16,
                          offset: const Offset(0, 5),
                        ),
                      ],
                    ),
                    child: Column(
                      children: [
                        Text(
                          quote.text,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontFamily: 'Georgia',
                            fontSize: 18,
                            fontStyle: FontStyle.italic,
                            color: Colors.white,
                            height: 1.5,
                          ),
                        ),
                        const SizedBox(height: 8),
                        Text(
                          quote.reference,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 0.6,
                            color: AppTheme.goldSoft,
                          ),
                        ),
                      ],
                    ),
                  ),
              ],
              if (lesson.questions.isNotEmpty) ...[
                const SizedBox(height: 8),
                Text(
                  'Para refletir',
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
                const SizedBox(height: 10),
                for (final question in lesson.questions)
                  Card(
                    margin: const EdgeInsets.only(bottom: 10),
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Text(
                        question,
                        textAlign: TextAlign.center,
                        style: const TextStyle(height: 1.5),
                      ),
                    ),
                  ),
              ],
              const SizedBox(height: 20),
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: _toggleDone,
                  icon: Icon(
                    _done ? Icons.check_circle : Icons.check_circle_outline,
                  ),
                  label: Text(
                    _done
                        ? 'Concluída — tocar para desfazer'
                        : 'Marcar como concluída',
                  ),
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(vertical: 14),
                  ),
                ),
              ),
              if (next != null) ...[
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: OutlinedButton.icon(
                    onPressed: () => _openLesson(next),
                    icon: const Icon(Icons.arrow_forward),
                    label: Text('Próxima lição: ${next.title}'),
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                    ),
                  ),
                ),
              ],
            ],
          ),
          FloatingHeader(
            leading: FloatingHeaderButton(
              icon: Icons.arrow_back,
              tooltip: 'Voltar',
              onPressed: () => Navigator.of(context).pop(),
            ),
            trailing: FloatingHeaderButton(
              icon: _favorite ? Icons.bookmark : Icons.bookmark_border,
              tooltip: _favorite ? 'Remover dos favoritos' : 'Favoritar',
              color: _favorite ? AppTheme.goldDeep : AppTheme.crimson,
              onPressed: _toggleFavorite,
            ),
          ),
        ],
      ),
    );
  }
}
