import 'package:flutter/material.dart';

import '../data/store.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_entrance.dart';

/// Leitura de uma lição do estudo completo.
///
/// Capa com imagem, texto em parágrafos, cartões de citação com
/// referência, perguntas para reflexão e ações: marcar como
/// concluída, favoritar e avançar para a próxima lição.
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
  }

  Lesson? get _nextLesson {
    final lessons = widget.track.lessons;
    final i = lessons.indexWhere((l) => l.id == widget.lesson.id);
    if (i < 0 || i + 1 >= lessons.length) return null;
    return lessons[i + 1];
  }

  Future<void> _toggleDone() async {
    await widget.store.toggleLesson(widget.lesson.id);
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
      appBar: AppBar(
        title: Text(widget.track.title),
        actions: [
          IconButton(
            icon: AnimatedSwitcher(
              duration: const Duration(milliseconds: 250),
              transitionBuilder: (child, animation) => ScaleTransition(
                scale: animation,
                child: child,
              ),
              child: Icon(
                _favorite ? Icons.bookmark : Icons.bookmark_border,
                key: ValueKey(_favorite),
                color: _favorite ? AppTheme.goldSoft : Colors.white,
              ),
            ),
            tooltip: _favorite ? 'Remover dos favoritos' : 'Favoritar',
            onPressed: _toggleFavorite,
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 32),
        children: [
          if (lesson.cover != null)
            AnimatedEntrance(
              index: 0,
              child: CoverHeader(
                cover: lesson.cover!,
                title: lesson.title,
                subtitle: '${widget.track.title} · ${lesson.minutes} min',
                height: 190,
              ),
            )
          else
            Text(
              lesson.title,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          const SizedBox(height: 20),
          for (var i = 0; i < lesson.body.length; i++)
            Padding(
              padding: const EdgeInsets.only(bottom: 14),
              child: Text(
                lesson.body[i],
                style: const TextStyle(fontSize: 16, height: 1.65),
              ),
            ),
          if (lesson.quotes.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(
              'Palavra para guardar',
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 10),
            for (final quote in lesson.quotes)
              Container(
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(18),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [AppTheme.deepBlue, AppTheme.deepBlueLight],
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Icon(
                      Icons.format_quote,
                      color: AppTheme.goldSoft,
                      size: 28,
                    ),
                    Text(
                      quote.text,
                      style: const TextStyle(
                        fontFamily: 'Georgia',
                        fontSize: 17,
                        fontStyle: FontStyle.italic,
                        color: Colors.white,
                        height: 1.5,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      quote.reference,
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
              style: Theme.of(context).textTheme.titleLarge,
            ),
            const SizedBox(height: 10),
            for (final question in lesson.questions)
              Card(
                margin: const EdgeInsets.only(bottom: 10),
                child: ListTile(
                  leading: const CircleAvatar(
                    backgroundColor: AppTheme.gold,
                    foregroundColor: Colors.white,
                    child: Icon(Icons.psychology_outlined, size: 20),
                  ),
                  title: Text(question),
                ),
              ),
          ],
          const SizedBox(height: 20),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton.icon(
              onPressed: _toggleDone,
              icon: Icon(_done ? Icons.check_circle : Icons.check_circle_outline),
              label: Text(
                _done ? 'Concluída — tocar para desfazer' : 'Marcar como concluída',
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
    );
  }
}
