import 'package:flutter/material.dart';

import '../data/study_topics.dart';
import '../data/store.dart';
import '../theme/app_theme.dart';
import '../widgets/cathedral_decor.dart';
import '../widgets/floating_header.dart';
import 'topic_detail_screen.dart';

/// Índice alfabético dos temas bíblicos e doutrinais.
class TopicsScreen extends StatefulWidget {
  const TopicsScreen({super.key, required this.store});

  final LocalStore store;

  @override
  State<TopicsScreen> createState() => _TopicsScreenState();
}

class _TopicsScreenState extends State<TopicsScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final query = _query.trim().toLowerCase();
    final topics = studyTopics.where((topic) {
      return query.isEmpty ||
          topic.term.toLowerCase().contains(query) ||
          topic.keywords.any((word) => word.toLowerCase().contains(query));
    }).toList()
      ..sort((a, b) => a.term.compareTo(b.term));

    return Scaffold(
      backgroundColor: AppTheme.paper,
      body: Stack(
        children: [
          const CathedralBackdrop(),
          ListView(
            padding: const EdgeInsets.fromLTRB(
              16,
              FloatingHeader.topPadding + 8,
              16,
              36,
            ),
            children: [
              Text(
                'Temas da fé',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.headlineSmall,
              ),
              const SizedBox(height: 8),
              const Text(
                'Um vocabulário para aprofundar a Bíblia e a doutrina católica.',
                textAlign: TextAlign.center,
                style: TextStyle(color: AppTheme.muted, height: 1.5),
              ),
              const SizedBox(height: 18),
              TextField(
                onChanged: (value) => setState(() => _query = value),
                decoration: InputDecoration(
                  hintText: 'Buscar tema ou palavra-chave…',
                  prefixIcon: const Icon(Icons.search, color: AppTheme.crimson),
                  filled: true,
                  fillColor: AppTheme.card,
                  border: OutlineInputBorder(
                    borderRadius: BorderRadius.circular(14),
                    borderSide: const BorderSide(color: AppTheme.border),
                  ),
                ),
              ),
              const SizedBox(height: 10),
              Text(
                '${topics.length} temas em ordem alfabética',
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: AppTheme.goldDeep,
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                  letterSpacing: 0.7,
                ),
              ),
              const SizedBox(height: 10),
              for (final topic in topics)
                Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  child: InkWell(
                    borderRadius: BorderRadius.circular(16),
                    onTap: () => Navigator.of(context).push(
                      MaterialPageRoute(
                        builder: (_) => TopicDetailScreen(topic: topic, store: widget.store),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(16, 14, 12, 14),
                      child: Row(
                        children: [
                          Container(
                            width: 38,
                            height: 38,
                            decoration: BoxDecoration(
                              color: AppTheme.cream,
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: const Icon(
                              Icons.menu_book_rounded,
                              color: AppTheme.crimson,
                              size: 20,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  topic.term,
                                  style: const TextStyle(
                                    fontFamily: 'Georgia',
                                    fontSize: 17,
                                    fontWeight: FontWeight.w600,
                                    color: AppTheme.ink,
                                  ),
                                ),
                                const SizedBox(height: 3),
                                Text(
                                  topic.summary,
                                  maxLines: 2,
                                  overflow: TextOverflow.ellipsis,
                                  style: const TextStyle(
                                    fontSize: 12,
                                    height: 1.4,
                                    color: AppTheme.muted,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const Icon(Icons.chevron_right, color: AppTheme.muted),
                        ],
                      ),
                    ),
                  ),
                ),
              if (topics.isEmpty)
                const Padding(
                  padding: EdgeInsets.all(28),
                  child: Text(
                    'Nenhum tema encontrado.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppTheme.muted),
                  ),
                ),
            ],
          ),
          FloatingHeader(
            showWordmark: false,
            leading: FloatingHeaderButton(
              icon: Icons.arrow_back,
              tooltip: 'Voltar aos estudos',
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
        ],
      ),
    );
  }
}
