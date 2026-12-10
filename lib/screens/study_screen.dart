import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../data/store.dart';
import '../theme/app_theme.dart';

class StudyScreen extends StatefulWidget {
  const StudyScreen({super.key, required this.store});

  final LocalStore store;

  @override
  State<StudyScreen> createState() => _StudyScreenState();
}

class _StudyScreenState extends State<StudyScreen> {
  late Set<String> _done;

  @override
  void initState() {
    super.initState();
    _done = widget.store.doneLessons;
  }

  Future<void> _toggleLesson(String id) async {
    await widget.store.toggleLesson(id);
    setState(() => _done = widget.store.doneLessons);
  }

  @override
  Widget build(BuildContext context) {
    final totalLessons =
        sampleTracks.fold<int>(0, (sum, t) => sum + t.lessons.length);
    final totalDone = sampleTracks.fold<int>(
      0,
      (sum, t) => sum + t.lessons.where((l) => _done.contains(l.id)).length,
    );
    return ListView(
      padding: const EdgeInsets.only(top: 8, bottom: 24),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
          child: Text(
            'Estudo',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            'Trilhas de formação: $totalDone de $totalLessons aulas concluídas.',
          ),
        ),
        const SizedBox(height: 8),
        for (final track in sampleTracks)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(track.title, style: Theme.of(context).textTheme.titleLarge),
                  const SizedBox(height: 4),
                  Text(track.description),
                  const SizedBox(height: 12),
                  LinearProgressIndicator(
                    value: track.progress(_done),
                    backgroundColor: AppTheme.gold.withValues(alpha: 0.25),
                    color: AppTheme.gold,
                    minHeight: 6,
                    borderRadius: BorderRadius.circular(3),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    '${(track.progress(_done) * 100).round()}% concluído',
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const Divider(height: 24),
                  for (final lesson in track.lessons)
                    CheckboxListTile(
                      contentPadding: EdgeInsets.zero,
                      controlAffinity: ListTileControlAffinity.leading,
                      title: Text(lesson.title),
                      subtitle: Text('${lesson.minutes} min'),
                      value: _done.contains(lesson.id),
                      activeColor: AppTheme.deepBlue,
                      onChanged: (_) => _toggleLesson(lesson.id),
                    ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
