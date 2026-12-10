import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../data/store.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';

class FeedScreen extends StatefulWidget {
  const FeedScreen({super.key, required this.store});

  final LocalStore store;

  @override
  State<FeedScreen> createState() => _FeedScreenState();
}

class _FeedScreenState extends State<FeedScreen> {
  late Set<String> _liked;

  @override
  void initState() {
    super.initState();
    _liked = widget.store.likedPosts;
  }

  Future<void> _toggleLike(Post post) async {
    await widget.store.toggleLike(post.id);
    setState(() => _liked = widget.store.likedPosts);
  }

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.only(top: 8, bottom: 24),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 4),
          child: Text(
            'Bom dia, ${widget.store.userName}',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ),
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 20),
          child: Text('O que as suas comunidades estão partilhando hoje.'),
        ),
        const SizedBox(height: 8),
        for (final post in samplePosts) _PostCard(
          post: post,
          liked: _liked.contains(post.id),
          onLike: () => _toggleLike(post),
        ),
      ],
    );
  }
}

class _PostCard extends StatelessWidget {
  const _PostCard({
    required this.post,
    required this.liked,
    required this.onLike,
  });

  final Post post;
  final bool liked;
  final VoidCallback onLike;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: AppTheme.deepBlue,
                  foregroundColor: Colors.white,
                  child: Text(
                    post.author.characters.first,
                    style: const TextStyle(fontWeight: FontWeight.bold),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(post.author, style: theme.textTheme.titleMedium),
                      Text(
                        '${post.community} · ${post.timeAgo}',
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                if (post.tag != null)
                  Chip(
                    label: Text(post.tag!),
                    backgroundColor: AppTheme.gold.withValues(alpha: 0.18),
                    labelStyle: const TextStyle(
                      color: AppTheme.deepBlue,
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                    side: BorderSide.none,
                    visualDensity: VisualDensity.compact,
                  ),
              ],
            ),
            const SizedBox(height: 12),
            Text(post.text, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 12),
            Row(
              children: [
                TextButton.icon(
                  onPressed: onLike,
                  icon: Icon(
                    liked ? Icons.favorite : Icons.favorite_border,
                    color: liked ? Colors.red : AppTheme.muted,
                    size: 20,
                  ),
                  label: Text(
                    '${post.likes + (liked ? 1 : 0)}',
                    style: TextStyle(
                      color: liked ? Colors.red : AppTheme.muted,
                    ),
                  ),
                ),
                TextButton.icon(
                  onPressed: () {},
                  icon: const Icon(
                    Icons.chat_bubble_outline,
                    color: AppTheme.muted,
                    size: 20,
                  ),
                  label: Text(
                    '${post.comments}',
                    style: const TextStyle(color: AppTheme.muted),
                  ),
                ),
                const Spacer(),
                IconButton(
                  onPressed: () {},
                  icon: const Icon(Icons.share_outlined, color: AppTheme.muted),
                  tooltip: 'Partilhar',
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
