import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../data/store.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_entrance.dart';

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
      padding: const EdgeInsets.only(top: 8, bottom: 120),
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
        for (var i = 0; i < sampleCommunities.length; i++)
          AnimatedEntrance(
            index: i,
            child: _CommunityCard(
              community: sampleCommunities[i],
              joined: _joined.contains(sampleCommunities[i].id),
              onToggleJoin: () => _toggleJoin(sampleCommunities[i].id),
            ),
          ),
      ],
    );
  }
}

class _CommunityCard extends StatelessWidget {
  const _CommunityCard({
    required this.community,
    required this.joined,
    required this.onToggleJoin,
  });

  final Community community;
  final bool joined;
  final VoidCallback onToggleJoin;

  @override
  Widget build(BuildContext context) {
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (community.cover != null)
            SizedBox(
              height: 130,
              width: double.infinity,
              child: Image.asset(community.cover!, fit: BoxFit.cover),
            ),
          Padding(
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
                    const Icon(
                      Icons.people_outline,
                      size: 18,
                      color: AppTheme.muted,
                    ),
                    const SizedBox(width: 4),
                    Text('${community.members} membros'),
                    const SizedBox(width: 16),
                    const Icon(
                      Icons.schedule,
                      size: 18,
                      color: AppTheme.muted,
                    ),
                    const SizedBox(width: 4),
                    Expanded(child: Text(community.meeting)),
                  ],
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: joined
                      ? OutlinedButton.icon(
                          onPressed: onToggleJoin,
                          icon: const Icon(Icons.check),
                          label: const Text('Você participa'),
                        )
                      : ElevatedButton(
                          onPressed: onToggleJoin,
                          child: const Text('Participar'),
                        ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
