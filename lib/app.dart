import 'package:flutter/material.dart';

import 'data/store.dart';
import 'screens/communities_screen.dart';
import 'screens/feed_screen.dart';
import 'screens/prayer_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/study_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/floating_nav.dart';
import 'widgets/logo.dart';

class RedeCatolicaApp extends StatelessWidget {
  const RedeCatolicaApp({super.key, required this.store});

  final LocalStore store;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rede Católica',
      theme: AppTheme.light,
      debugShowCheckedModeBanner: false,
      home: HomeShell(store: store),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({super.key, required this.store});

  final LocalStore store;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _index = 0;

  late final List<Widget> _screens = [
    FeedScreen(store: widget.store),
    CommunitiesScreen(store: widget.store),
    StudyScreen(store: widget.store),
    PrayerScreen(store: widget.store),
    ProfileScreen(store: widget.store),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      appBar: AppBar(
        toolbarHeight: 64,
        title: const Row(
          children: [
            RedeCatolicaLogo(size: 38),
            SizedBox(width: 12),
            RedeCatolicaWordmark(fontSize: 21),
          ],
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications_outlined),
            tooltip: 'Notificações',
            onPressed: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text('Notificações chegam com o backend.'),
                ),
              );
            },
          ),
        ],
      ),
      body: AnimatedSwitcher(
        duration: const Duration(milliseconds: 280),
        transitionBuilder: (child, animation) => FadeTransition(
          opacity: animation,
          child: SlideTransition(
            position: Tween<Offset>(
              begin: const Offset(0, 0.04),
              end: Offset.zero,
            ).animate(animation),
            child: child,
          ),
        ),
        child: KeyedSubtree(
          key: ValueKey(_index),
          child: _screens[_index],
        ),
      ),
      bottomNavigationBar: FloatingNavBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
      ),
    );
  }
}
