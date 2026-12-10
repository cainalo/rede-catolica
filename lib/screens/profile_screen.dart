import 'package:flutter/material.dart';

import '../data/store.dart';
import '../data/study_content.dart';
import '../theme/app_theme.dart';
import '../widgets/logo.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key, required this.store});

  final LocalStore store;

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

  @override
  Widget build(BuildContext context) {
    final doneCount = widget.store.doneLessons.length;
    final totalLessons =
        studyModules.fold<int>(0, (sum, t) => sum + t.lessons.length);
    final favoritesCount = widget.store.favoriteLessons.length;
    final progress =
        totalLessons == 0 ? 0.0 : doneCount / totalLessons;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 12, 4, 4),
          child: Text(
            'Perfil',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ),
        Card(
          margin: EdgeInsets.zero,
          clipBehavior: Clip.antiAlias,
          child: Column(
            children: [
              Container(
                width: double.infinity,
                padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
                decoration: const BoxDecoration(
                  gradient: AppTheme.heroGradient,
                ),
                child: Column(
                  children: [
                    const RedeCatolicaLogo(size: 72),
                    const SizedBox(height: 12),
                    const RedeCatolicaWordmark(fontSize: 24),
                    const SizedBox(height: 4),
                    const Text(
                      'Estudo, interação e oração',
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
                    const CircleAvatar(
                      radius: 36,
                      backgroundColor: AppTheme.deepBlue,
                      foregroundColor: Colors.white,
                      child: Icon(Icons.person, size: 40),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      widget.store.userName,
                      style: Theme.of(context).textTheme.titleLarge,
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Membro da rede · ${widget.store.joinedCommunities.length} comunidade(s)',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 16),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(4),
                      child: LinearProgressIndicator(
                        value: progress,
                        backgroundColor:
                            AppTheme.gold.withValues(alpha: 0.25),
                        color: AppTheme.gold,
                        minHeight: 8,
                      ),
                    ),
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
                        _Stat(
                          value: '$favoritesCount',
                          label: 'Favoritas',
                        ),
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
        const SizedBox(height: 20),
        Text('Seu nome', style: Theme.of(context).textTheme.titleLarge),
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
        const SizedBox(height: 20),
        Text('Sobre o projeto', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        const Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: EdgeInsets.all(16),
            child: Text(
              'A Rede Católica é uma rede social para católicos, com foco no '
              'Caminho Neocatecumenal: estudo, interação e oração em um só lugar.\n\n'
              'Versão 1.1.0 — tudo funciona localmente, sem conta e sem servidor. '
              'O próximo passo é o backend com autenticação, feed real e moderação. '
              'Veja o ROADMAP.md no repositório.',
              style: TextStyle(height: 1.5),
            ),
          ),
        ),
      ],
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
            color: AppTheme.deepBlue,
          ),
        ),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
