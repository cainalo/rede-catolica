import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../data/store.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_entrance.dart';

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
      padding: const EdgeInsets.only(top: 8, bottom: 120),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
          child: AnimatedEntrance(
            index: 0,
            child: CoverHeader(
              cover: 'assets/images/capa-amanhecer.webp',
              title: 'Bom dia, ${widget.store.userName}',
              subtitle:
                  'O Senhor é o meu pastor, nada me faltará. · Sl 23,1',
              height: 180,
            ),
          ),
        ),
        const Padding(
          padding: EdgeInsets.fromLTRB(20, 8, 20, 4),
          child: Text(
            'O que as suas comunidades estão partilhando hoje.',
            style: TextStyle(color: AppTheme.muted, fontSize: 14),
          ),
        ),
        const SizedBox(height: 4),
        for (var i = 0; i < samplePosts.length; i++)
          AnimatedEntrance(
            index: i + 1,
            child: _PostCard(
              post: samplePosts[i],
              liked: _liked.contains(samplePosts[i].id),
              onLike: () => _toggleLike(samplePosts[i]),
            ),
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
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (post.cover != null)
            SizedBox(
              height: 160,
              width: double.infinity,
              child: Image.asset(post.cover!, fit: BoxFit.cover),
            ),
          Padding(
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
                      icon: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 250),
                        transitionBuilder: (child, animation) =>
                            ScaleTransition(scale: animation, child: child),
                        child: Icon(
                          liked ? Icons.favorite : Icons.favorite_border,
                          key: ValueKey(liked),
                          color: liked ? Colors.red : AppTheme.muted,
                          size: 20,
                        ),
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
                      icon: const Icon(
                        Icons.share_outlined,
                        color: AppTheme.muted,
                      ),
                      tooltip: 'Partilhar',
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
