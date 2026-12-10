import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';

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
/// superior tradicional. A marca e as ações ficam em superfícies
/// flutuantes separadas. Nas páginas principais, os controles recolhem
/// ao rolar para baixo e reaparecem ao rolar para cima.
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
  bool _chromeVisible = true;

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

  void _selectTab(int index) {
    if (index == _index) return;
    setState(() {
      _index = index;
      _chromeVisible = true;
    });
  }

  /// Recolhe os elementos flutuantes durante a rolagem descendente.
  ///
  /// O limite de 56 px mantém a navegação disponível perto do início da
  /// página. Apenas notificações verticais de primeiro nível são aceitas,
  /// evitando que listas internas ou rolagens horizontais controlem o shell.
  bool _handleUserScroll(UserScrollNotification notification) {
    if (notification.depth != 0 ||
        notification.metrics.axis != Axis.vertical) {
      return false;
    }

    final offset = notification.metrics.pixels;
    final bool shouldShow = offset <= 56 ||
        notification.direction == ScrollDirection.forward;
    final bool shouldHide = offset > 56 &&
        notification.direction == ScrollDirection.reverse;
    final nextVisible = shouldHide
        ? false
        : shouldShow
            ? true
            : _chromeVisible;

    if (nextVisible != _chromeVisible) {
      setState(() => _chromeVisible = nextVisible);
    }
    return false;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: NotificationListener<UserScrollNotification>(
        onNotification: _handleUserScroll,
        child: Stack(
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
              visible: _chromeVisible,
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
      ),
      bottomNavigationBar: AnimatedSlide(
        offset: _chromeVisible ? Offset.zero : const Offset(0, 1.2),
        duration: const Duration(milliseconds: 240),
        curve: Curves.easeOutCubic,
        child: AnimatedOpacity(
          opacity: _chromeVisible ? 1 : 0,
          duration: const Duration(milliseconds: 180),
          child: IgnorePointer(
            ignoring: !_chromeVisible,
            child: FloatingNavBar(
              currentIndex: _index,
              onTap: _selectTab,
            ),
          ),
        ),
      ),
    );
  }
}
