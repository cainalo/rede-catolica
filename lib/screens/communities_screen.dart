import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../data/store.dart';
import '../theme/app_theme.dart';

class CommunitiesScreen extends StatefulWidget {
  const CommunitiesScreen({super.key, required this.store});

  final LocalStore store;

  @override
  State<CommunitiesScreen> createState() => _CommunitiesScreenState();
}

class _CommunitiesScreenState extends State<CommunitiesScreen> {
  late Set<String> _joined;

  @override
  void initState() {
    super.initState();
    _joined = widget.store.joinedCommunities;
  }

  Future<void> _toggleJoin(String id) async {
    await widget.store.toggleJoin(id);
    setState(() => _joined = widget.store.joinedCommunities);
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(top: 8, bottom: 24),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
          child: Text(
            'Comunidades',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text(
            'Encontre a sua comunidade do Caminho e grupos de estudo da rede.',
          ),
        ),
        const SizedBox(height: 8),
        for (final community in sampleCommunities)
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      const CircleAvatar(
                        backgroundColor: AppTheme.gold,
                        foregroundColor: Colors.white,
                        child: Icon(Icons.groups_outlined),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          community.name,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(community.place),
                  const SizedBox(height: 4),
                  Text(
                    community.description,
                    style: Theme.of(context).textTheme.bodySmall,
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      const Icon(Icons.people_outline, size: 18, color: AppTheme.muted),
                      const SizedBox(width: 4),
                      Text('${community.members} membros'),
                      const SizedBox(width: 16),
                      const Icon(Icons.schedule, size: 18, color: AppTheme.muted),
                      const SizedBox(width: 4),
                      Expanded(child: Text(community.meeting)),
                    ],
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    child: _joined.contains(community.id)
                        ? OutlinedButton.icon(
                            onPressed: () => _toggleJoin(community.id),
                            icon: const Icon(Icons.check),
                            label: const Text('Você participa'),
                          )
                        : ElevatedButton(
                            onPressed: () => _toggleJoin(community.id),
                            child: const Text('Participar'),
                          ),
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}
