import 'package:flutter/material.dart';

import '../data/sample_data.dart';
import '../data/store.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_entrance.dart';

class PrayerScreen extends StatefulWidget {
  const PrayerScreen({super.key, required this.store});

  final LocalStore store;

  @override
  State<PrayerScreen> createState() => _PrayerScreenState();
}

class _PrayerScreenState extends State<PrayerScreen>
    with SingleTickerProviderStateMixin {
  final _controller = TextEditingController();
  late final AnimationController _breath;

  @override
  void initState() {
    super.initState();
    _breath = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    _breath.dispose();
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
    return Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Color(0xFFFAF6EC), Color(0xFFEFE6D2), Color(0xFFE4D9BE)],
        ),
      ),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 120),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(4, 12, 4, 4),
            child: Text(
              'Oração',
              style: Theme.of(context).textTheme.headlineSmall,
            ),
          ),
          // Círculo de respiração: um convite sereno a parar e rezar.
          Center(
            child: AnimatedBuilder(
              animation: _breath,
              builder: (context, child) {
                final t = _breath.value;
                return Container(
                  width: 120 + 22 * t,
                  height: 120 + 22 * t,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    gradient: RadialGradient(
                      colors: [
                        AppTheme.gold.withValues(alpha: 0.55),
                        AppTheme.gold.withValues(alpha: 0.12),
                      ],
                    ),
                  ),
                  child: Center(
                    child: Container(
                      width: 92,
                      height: 92,
                      decoration: const BoxDecoration(
                        shape: BoxShape.circle,
                        gradient: AppTheme.heroGradient,
                      ),
                      child: const Icon(
                        Icons.auto_awesome,
                        color: AppTheme.goldSoft,
                        size: 36,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          const Center(
            child: Text(
              'Respire. Deus está aqui.',
              style: TextStyle(
                fontFamily: 'Georgia',
                fontSize: 17,
                fontStyle: FontStyle.italic,
                color: AppTheme.deepBlue,
              ),
            ),
          ),
          const SizedBox(height: 20),
          AnimatedEntrance(
            index: 0,
            child: ClipRRect(
              borderRadius: BorderRadius.circular(20),
              child: Stack(
                children: [
                  SizedBox(
                    height: 210,
                    width: double.infinity,
                    child: Image.asset(
                      'assets/images/capa-velas.webp',
                      fit: BoxFit.cover,
                    ),
                  ),
                  Container(
                    height: 210,
                    decoration: const BoxDecoration(
                      gradient: AppTheme.scrimGradient,
                    ),
                  ),
                  const Positioned(
                    left: 20,
                    right: 20,
                    bottom: 16,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'ORAÇÃO DO DIA',
                          style: TextStyle(
                            color: AppTheme.goldSoft,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 2,
                            fontSize: 12,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          dailyPrayerTitle,
                          style: TextStyle(
                            fontFamily: 'Georgia',
                            fontSize: 22,
                            fontWeight: FontWeight.w600,
                            color: Colors.white,
                          ),
                        ),
                        SizedBox(height: 6),
                        Text(
                          dailyPrayerText,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 15,
                            height: 1.5,
                          ),
                        ),
                      ],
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
                  const Icon(
                    Icons.auto_awesome,
                    color: AppTheme.gold,
                    size: 32,
                  ),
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
          Text(
            'Intenções de oração',
            style: Theme.of(context).textTheme.titleLarge,
          ),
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
      ),
    );
  }
}
