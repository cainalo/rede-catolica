import 'package:flutter/material.dart';

import '../data/prayer_content.dart';
import '../data/saints_content.dart';
import '../data/store.dart';
import '../data/study_content.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/cathedral_decor.dart';
import '../widgets/floating_header.dart';
import '../widgets/logo.dart';
import '../widgets/motion.dart';
import 'lesson_reader_screen.dart';
import 'prayer_reader_screen.dart';
import 'saint_detail_screen.dart';

/// Tela de Perfil: nome, progresso de estudo, estatísticas e favoritos.
class ProfileScreen extends StatefulWidget {
  const ProfileScreen({
    super.key,
    required this.store,
    this.showBackButton = false,
    this.onCheckForUpdates,
  });

  final LocalStore store;
  final bool showBackButton;
  final VoidCallback? onCheckForUpdates;

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  late final TextEditingController _nameController;

  @override
  void initState() {
    super.initState();
    _nameController = TextEditingController(text: widget.store.userName);
  }

  @override
  void dispose() {
    _nameController.dispose();
    super.dispose();
  }

  Lesson? _findLesson(String id) {
    for (final track in studyModules) {
      for (final lesson in track.lessons) {
        if (lesson.id == id) return lesson;
      }
    }
    return null;
  }

  StudyTrack? _findTrack(String lessonId) {
    for (final track in studyModules) {
      if (track.lessons.any((l) => l.id == lessonId)) return track;
    }
    return null;
  }

  void _openLesson(String lessonId) {
    final lesson = _findLesson(lessonId);
    final track = _findTrack(lessonId);
    if (lesson == null || track == null) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => LessonReaderScreen(
          store: widget.store,
          track: track,
          lesson: lesson,
          onProgressChanged: () => setState(() {}),
        ),
      ),
    );
  }

  void _openPrayer(String prayerId) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) =>
            PrayerReaderScreen(store: widget.store, prayerId: prayerId),
      ),
    );
  }

  void _openSaint(Saint saint) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SaintDetailScreen(store: widget.store, saint: saint),
      ),
    ).then((_) => setState(() {}));
  }

  @override
  Widget build(BuildContext context) {
    final doneCount = widget.store.doneLessons.length;
    final totalLessons =
        studyModules.fold<int>(0, (sum, t) => sum + t.lessons.length);
    final favoritesCount = widget.store.favoriteLessons.length;
    final progress = totalLessons == 0 ? 0.0 : doneCount / totalLessons;
    final favoriteLessons = widget.store.favoriteLessons
        .map(_findLesson)
        .whereType<Lesson>()
        .toList();
    final favoritePrayers = widget.store.favoritePrayers
        .map(classicPrayerById)
        .toList();
    final favoriteSaints = widget.store.favoriteSaints
        .map((id) {
          for (final saint in saints) {
            if (saint.id == id) return saint;
          }
          return null;
        })
        .whereType<Saint>()
        .toList();

    final content = ListView(
      padding: const EdgeInsets.fromLTRB(
        16,
        FloatingHeader.topPadding,
        16,
        120,
      ),
      children: [
        const _SectionTitle(title: 'Perfil'),
        Card(
          margin: EdgeInsets.zero,
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
                decoration: const BoxDecoration(color: AppTheme.crimson),
                child: const Column(
                  children: [
                    RedeCatolicaLogo(size: 72),
                    SizedBox(height: 12),
                    RedeCatolicaWordmark(fontSize: 24),
                    SizedBox(height: 4),
                    Text(
                      'Liturgia · Palavra · Oração',
                      style: TextStyle(
                        color: Colors.white70,
                        fontSize: 13,
                        letterSpacing: 0.4,
                      ),
                    ),
                  ],
                ),
              ),
              Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  children: [
                    Text(
                      widget.store.userName,
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 4),
                    const Text(
                      'Caminhada de fé, passo a passo',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: AppTheme.muted, fontSize: 13),
                    ),
                    const SizedBox(height: 16),
                    AnimatedProgressBar(value: progress),
                    const SizedBox(height: 6),
                    Text(
                      'Estudo: ${(progress * 100).round()}% concluído',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 16),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _Stat(value: '$doneCount/$totalLessons', label: 'Lições'),
                        _Stat(value: '$favoritesCount', label: 'Favoritas'),
                        _Stat(
                          value: '${widget.store.rosaryCount}',
                          label: 'Terços hoje',
                        ),
                        _Stat(
                          value: '${widget.store.intentions.length}',
                          label: 'Intenções',
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 24),
        const _SectionLabel('SEU NOME'),
        const SizedBox(height: 8),
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _nameController,
                    decoration: const InputDecoration(
                      border: OutlineInputBorder(),
                      labelText: 'Como devemos chamar você?',
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                ElevatedButton(
                  onPressed: () async {
                    await widget.store.setUserName(_nameController.text);
                    setState(() {});
                    if (context.mounted) {
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Nome atualizado.')),
                      );
                    }
                  },
                  child: const Text('Salvar'),
                ),
              ],
            ),
          ),
        ),
        if (widget.onCheckForUpdates != null) ...[
          const SizedBox(height: 24),
          const _SectionLabel('APLICATIVO'),
          const SizedBox(height: 8),
          Card(
            margin: EdgeInsets.zero,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Icon(
                    Icons.system_update_alt,
                    color: AppTheme.crimson,
                    size: 26,
                  ),
                  const SizedBox(width: 12),
                  const Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Atualizações',
                          style: TextStyle(
                            fontWeight: FontWeight.w700,
                            color: AppTheme.ink,
                          ),
                        ),
                        SizedBox(height: 3),
                        Text(
                          'Verifique e instale novas versões da Rede Católica.',
                          style: TextStyle(
                            fontSize: 12,
                            color: AppTheme.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    tooltip: 'Verificar atualizações',
                    onPressed: widget.onCheckForUpdates,
                    icon: const Icon(
                      Icons.refresh,
                      color: AppTheme.crimson,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
        if (favoriteLessons.isNotEmpty) ...[
          const SizedBox(height: 24),
          const _SectionLabel('LIÇÕES FAVORITAS'),
          const SizedBox(height: 8),
          Card(
            margin: EdgeInsets.zero,
            child: Column(
              children: [
                for (final lesson in favoriteLessons)
                  _FavoriteRow(
                    title: lesson.title,
                    onTap: () => _openLesson(lesson.id),
                  ),
              ],
            ),
          ),
        ],
        if (favoritePrayers.isNotEmpty) ...[
          const SizedBox(height: 24),
          const _SectionLabel('ORAÇÕES FAVORITAS'),
          const SizedBox(height: 8),
          Card(
            margin: EdgeInsets.zero,
            child: Column(
              children: [
                for (final prayer in favoritePrayers)
                  _FavoriteRow(
                    title: prayer.title,
                    onTap: () => _openPrayer(prayer.id),
                  ),
              ],
            ),
          ),
        ],
        if (favoriteSaints.isNotEmpty) ...[
          const SizedBox(height: 24),
          const _SectionLabel('SANTOS FAVORITOS'),
          const SizedBox(height: 8),
          Card(
            margin: EdgeInsets.zero,
            child: Column(
              children: [
                for (final saint in favoriteSaints)
                  _FavoriteRow(
                    title: saint.name,
                    onTap: () => _openSaint(saint),
                  ),
              ],
            ),
          ),
        ],
      ],
    );

    if (!widget.showBackButton) return content;
    return Scaffold(
      body: Stack(
        children: [
          const CathedralBackdrop(),
          content,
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

/// Título de seção centralizado, com filete dourado abaixo.
class _SectionTitle extends StatelessWidget {
  const _SectionTitle({required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
      child: Column(
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Container(
            height: 2,
            width: 48,
            decoration: const BoxDecoration(
              gradient: AppTheme.goldGradient,
              borderRadius: BorderRadius.all(Radius.circular(1)),
            ),
          ),
        ],
      ),
    );
  }
}

/// Rótulo pequeno em caixa alta, centralizado, para as subseções.
class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: const TextStyle(
        color: AppTheme.goldDeep,
        fontWeight: FontWeight.w700,
        letterSpacing: 2,
        fontSize: 11,
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            fontSize: 20,
            fontWeight: FontWeight.w800,
            color: AppTheme.crimson,
          ),
        ),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}

class _FavoriteRow extends StatelessWidget {
  const _FavoriteRow({required this.title, required this.onTap});

  final String title;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
        child: Row(
          children: [
            Expanded(
              child: Text(
                title,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
            const Icon(Icons.bookmark, size: 18, color: AppTheme.gold),
            const Icon(Icons.chevron_right, color: AppTheme.muted),
          ],
        ),
      ),
    );
  }
}
