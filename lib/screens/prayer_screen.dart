import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../data/store.dart';
import '../theme/app_theme.dart';

class PrayerScreen extends StatefulWidget {
  const PrayerScreen({super.key, required this.store});

  final LocalStore store;

  @override
  State<PrayerScreen> createState() => _PrayerScreenState();
}

class _PrayerScreenState extends State<PrayerScreen> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _addIntention() async {
    final text = _controller.text.trim();
    if (text.isEmpty) return;
    await widget.store.addIntention(text);
    _controller.clear();
    setState(() {});
  }

  @override
  Widget build(BuildContext context) {
    final intentions = widget.store.intentions;
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(4, 12, 4, 4),
          child: Text(
            'Oração',
            style: Theme.of(context).textTheme.headlineSmall,
          ),
        ),
        Card(
          margin: EdgeInsets.zero,
          color: AppTheme.deepBlue,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'ORAÇÃO DO DIA',
                  style: TextStyle(
                    color: AppTheme.goldSoft,
                    fontWeight: FontWeight.w700,
                    letterSpacing: 2,
                    fontSize: 12,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  dailyPrayerTitle,
                  style: const TextStyle(
                    fontFamily: 'Georgia',
                    fontSize: 22,
                    fontWeight: FontWeight.w600,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  dailyPrayerText,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 15,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text('Terço', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Row(
              children: [
                const Icon(Icons.auto_awesome, color: AppTheme.gold, size: 32),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    widget.store.rosaryCount == 0
                        ? 'Nenhum terço rezado hoje.'
                        : '${widget.store.rosaryCount} terço(s) rezado(s) hoje.',
                  ),
                ),
                ElevatedButton(
                  onPressed: () async {
                    await widget.store.incrementRosary();
                    setState(() {});
                  },
                  child: const Text('Rezei o terço'),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        Text('Intenções de oração', style: Theme.of(context).textTheme.titleLarge),
        const SizedBox(height: 8),
        Card(
          margin: EdgeInsets.zero,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                TextField(
                  controller: _controller,
                  decoration: const InputDecoration(
                    hintText: 'Escreva uma intenção...',
                    border: OutlineInputBorder(),
                  ),
                  onSubmitted: (_) => _addIntention(),
                ),
                const SizedBox(height: 12),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _addIntention,
                    icon: const Icon(Icons.add),
                    label: const Text('Adicionar intenção'),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 12),
        if (intentions.isEmpty)
          const Padding(
            padding: EdgeInsets.all(8),
            child: Text(
              'Nenhuma intenção por enquanto. Adicione a primeira acima.',
              style: TextStyle(color: AppTheme.muted),
            ),
          ),
        for (final intention in intentions)
          Card(
            margin: const EdgeInsets.only(bottom: 8),
            child: ListTile(
              leading: const Icon(Icons.favorite, color: AppTheme.gold),
              title: Text(intention.text),
              trailing: IconButton(
                icon: const Icon(Icons.delete_outline),
                tooltip: 'Remover',
                onPressed: () async {
                  await widget.store.removeIntention(intention.id);
                  setState(() {});
                },
              ),
            ),
          ),
      ],
    );
  }
}
