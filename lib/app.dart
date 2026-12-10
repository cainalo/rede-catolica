import 'package:flutter/material.dart';

import 'data/store.dart';
import 'immersive_mode.dart';
import 'screens/bible_screen.dart';
import 'screens/prayer_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/saints_screen.dart';
import 'screens/search_screen.dart';
import 'screens/study_screen.dart';
import 'screens/today_screen.dart';
import 'theme/app_theme.dart';
import 'widgets/floating_header.dart';
import 'widgets/floating_nav.dart';

/// Aplicativo Rede Católica (fase 3: app católico geral).
///
/// Cinco abas — Hoje, Bíblia, Estudo, Oração e Santos — sem barra
/// superior tradicional: a logo e a wordmark flutuam sobre o conteúdo,
/// com fundo translúcido, e as barras do sistema Android ficam
/// recolhidas (modo imersivo), reaparecendo com o gesto de arrastar.
/// O cabeçalho flutuante carrega a busca global (à esquerda) e o
/// Perfil (à direita). O Perfil não é aba: abre como tela própria.
class RedeCatolicaApp extends StatefulWidget {
  const RedeCatolicaApp({super.key, required this.store});

  final LocalStore store;

  @override
  State<RedeCatolicaApp> createState() => _RedeCatolicaAppState();
}

class _RedeCatolicaAppState extends State<RedeCatolicaApp>
    with WidgetsBindingObserver {
  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      applyImmersiveMode();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rede Católica',
      theme: AppTheme.light,
      debugShowCheckedModeBanner: false,
      home: HomeShell(store: widget.store),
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
    TodayScreen(store: widget.store),
    BibleScreen(store: widget.store),
    StudyScreen(store: widget.store),
    PrayerScreen(store: widget.store),
    SaintsScreen(store: widget.store),
  ];

  void _openSearch() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SearchScreen(store: widget.store),
      ),
    );
  }

  void _openProfile() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => ProfileScreen(
          store: widget.store,
          showBackButton: true,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Stack(
        children: [
          AnimatedSwitcher(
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
          FloatingHeader(
            leading: FloatingHeaderButton(
              icon: Icons.search,
              tooltip: 'Buscar',
              onPressed: _openSearch,
            ),
            trailing: FloatingHeaderButton(
              icon: Icons.person,
              tooltip: 'Perfil',
              onPressed: _openProfile,
            ),
          ),
        ],
      ),
      bottomNavigationBar: FloatingNavBar(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
      ),
    );
  }
}
