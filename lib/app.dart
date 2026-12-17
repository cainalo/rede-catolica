import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'data/app_update_service.dart';
import 'data/liturgical_calendar.dart';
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
import 'widgets/cathedral_decor.dart';
import 'widgets/motion.dart';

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
  late bool _lightMode;
  late bool _liturgicalAccents;

  @override
  void initState() {
    super.initState();
    _lightMode = widget.store.isLightTheme;
    _liturgicalAccents = widget.store.liturgicalAccents;
    AppTheme.setLightMode(_lightMode);
    _refreshLiturgicalAccent();
    WidgetsBinding.instance.addObserver(this);
  }

  void _refreshLiturgicalAccent() {
    AppTheme.setLiturgicalColor(
      liturgicalDayFor(DateTime.now()).color,
      enabled: _liturgicalAccents,
    );
  }

  Future<void> _setLiturgicalAccents(bool enabled) async {
    if (!mounted || _liturgicalAccents == enabled) return;
    setState(() {
      _liturgicalAccents = enabled;
      _refreshLiturgicalAccent();
    });
    await widget.store.setLiturgicalAccents(enabled);
  }

  Future<void> _setLightMode(bool enabled) async {
    if (!mounted || _lightMode == enabled) return;
    setState(() {
      _lightMode = enabled;
      AppTheme.setLightMode(enabled);
    });
    await widget.store.setLightTheme(enabled);
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) {
      _refreshLiturgicalAccent();
      if (mounted) setState(() {});
      applyImmersiveMode();
    }
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Rede Católica',
      theme: AppTheme.light,
      darkTheme: AppTheme.dark,
      themeMode: _lightMode ? ThemeMode.light : ThemeMode.dark,
      debugShowCheckedModeBanner: false,
      home: HomeShell(
        store: widget.store,
        lightMode: _lightMode,
        onLightModeChanged: _setLightMode,
        liturgicalAccents: _liturgicalAccents,
        onLiturgicalAccentsChanged: _setLiturgicalAccents,
      ),
    );
  }
}

class HomeShell extends StatefulWidget {
  const HomeShell({
    super.key,
    required this.store,
    this.lightMode = false,
    this.onLightModeChanged,
    this.liturgicalAccents = true,
    this.onLiturgicalAccentsChanged,
  });

  final LocalStore store;
  final bool lightMode;
  final ValueChanged<bool>? onLightModeChanged;
  final bool liturgicalAccents;
  final ValueChanged<bool>? onLiturgicalAccentsChanged;

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> with WidgetsBindingObserver {
  int _index = 0;
  bool _chromeVisible = true;
  bool _checkingForUpdates = false;
  int? _promptedUpdateBuild;

  late final List<Widget> _screens = [
    TodayScreen(store: widget.store, onSelectTab: _selectTab),
    BibleScreen(store: widget.store),
    StudyScreen(store: widget.store),
    PrayerScreen(store: widget.store),
    SaintsScreen(store: widget.store),
  ];

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);

    // A checagem automática começa depois que a primeira tela aparece.
    // Em builds de desenvolvimento e nos testes não há consulta externa.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !kDebugMode) {
        _checkForUpdates();
      }
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && !kDebugMode) {
      _checkForUpdates();
    }
  }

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
          lightMode: widget.lightMode,
          onLightModeChanged: widget.onLightModeChanged,
          liturgicalAccents: widget.liturgicalAccents,
          onLiturgicalAccentsChanged: widget.onLiturgicalAccentsChanged,
          onCheckForUpdates: AppUpdateService.isSupported
              ? () => _checkForUpdates(force: true, showStatus: true)
              : null,
        ),
      ),
    );
  }

  Future<void> _checkForUpdates({
    bool force = false,
    bool showStatus = false,
  }) async {
    if (_checkingForUpdates) return;
    _checkingForUpdates = true;

    try {
      final update = await AppUpdateService.checkForUpdate(force: force);
      if (!mounted) return;

      if (update == null) {
        if (showStatus) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text('Você já está usando a versão mais recente.'),
            ),
          );
        }
        return;
      }

      if (force || _promptedUpdateBuild != update.buildNumber) {
        _promptedUpdateBuild = update.buildNumber;
        await _showUpdateDialog(update);
      }
    } catch (_) {
      if (mounted && showStatus) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Não foi possível verificar atualizações. Confira sua conexão e tente novamente.',
            ),
          ),
        );
      }
    } finally {
      _checkingForUpdates = false;
    }
  }

  Future<void> _showUpdateDialog(AppUpdate update) async {
    if (!mounted) return;

    await showDialog<void>(
      context: context,
      barrierDismissible: true,
      builder: (dialogContext) {
        var installing = false;
        var statusMessage = '';

        return StatefulBuilder(
          builder: (dialogContext, setDialogState) {
            return AlertDialog(
              title: const Text('Atualização disponível'),
              content: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'A versão build ${update.buildNumber} da Rede Católica está disponível.',
                  ),
                  const SizedBox(height: 10),
                  const Text(
                    'O aplicativo baixará o APK oficial e verificará sua integridade antes de abrir o instalador do Android. Seus dados permanecem no aparelho.',
                  ),
                  if (statusMessage.isNotEmpty) ...[
                    const SizedBox(height: 14),
                    Text(
                      statusMessage,
                      style: TextStyle(
                        color: AppTheme.muted,
                        fontSize: 13,
                      ),
                    ),
                  ],
                  if (installing) ...[
                    const SizedBox(height: 14),
                    const LinearProgressIndicator(),
                    const SizedBox(height: 6),
                    Text(
                      'Baixando e verificando o pacote…',
                      style: TextStyle(fontSize: 12, color: AppTheme.muted),
                    ),
                  ],
                ],
              ),
              actions: [
                TextButton(
                  onPressed: installing
                      ? null
                      : () => Navigator.of(dialogContext).pop(),
                  child: const Text('Mais tarde'),
                ),
                FilledButton.icon(
                  onPressed: installing
                      ? null
                      : () async {
                          setDialogState(() {
                            installing = true;
                            statusMessage = '';
                          });

                          try {
                            final result =
                                await AppUpdateService.downloadAndInstall(
                              update,
                            );
                            if (!dialogContext.mounted) return;
                            setDialogState(() {
                              installing = false;
                              statusMessage = result == 'permission_required'
                                  ? 'O Android abriu as configurações. Ative “Permitir desta fonte”, volte ao app e toque em instalar novamente.'
                                  : result == 'installer_opened'
                                      ? 'O instalador do Android foi aberto. Confirme a instalação para substituir a versão atual.'
                                      : 'A solicitação foi concluída. Confira a tela do Android.';
                            });
                          } catch (_) {
                            if (!dialogContext.mounted) return;
                            setDialogState(() {
                              installing = false;
                              statusMessage =
                                  'O download ou a verificação falhou. Confira a conexão e tente novamente.';
                            });
                          }
                        },
                  icon: const Icon(Icons.system_update_alt),
                  label: const Text('Instalar atualização'),
                ),
              ],
            );
          },
        );
      },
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
  bool _handleScroll(ScrollNotification notification) {
    if (notification.depth != 0 ||
        notification.metrics.axis != Axis.vertical ||
        notification is! ScrollUpdateNotification) {
      return false;
    }

    final offset = notification.metrics.pixels;
    final delta = notification.scrollDelta ?? 0;
    final nextVisible = offset <= 56
        ? true
        : delta > 0
            ? false
            : delta < 0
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
      body: NotificationListener<ScrollNotification>(
        onNotification: _handleScroll,
        child: Stack(
          children: [
            CathedralBackdrop(key: ValueKey('backdrop-${widget.lightMode}-${widget.liturgicalAccents ? AppTheme.liturgicalColorName : 'standard'}')),
            AnimatedSwitcher(
              duration: MediaQuery.of(context).disableAnimations ? Duration.zero : Motion.page,
              switchInCurve: Motion.standard,
              switchOutCurve: Curves.easeInCubic,
              transitionBuilder: (child, animation) {
                if (MediaQuery.of(context).disableAnimations) return child;
                final curved = CurvedAnimation(
                  parent: animation,
                  curve: Motion.standard,
                );
                return FadeTransition(
                  opacity: curved,
                  child: SlideTransition(
                    position: Tween<Offset>(
                      begin: const Offset(0.018, 0.035),
                      end: Offset.zero,
                    ).animate(curved),
                    child: ScaleTransition(
                      scale: Tween<double>(begin: 0.988, end: 1).animate(curved),
                      child: child,
                    ),
                  ),
                );
              },
              child: KeyedSubtree(
                key: ValueKey(_index),
                child: _screens[_index],
              ),
            ),
            FloatingHeader(
              showWordmark: true,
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
        duration: const Duration(milliseconds: 340),
        curve: Curves.easeInOutCubic,
        child: AnimatedOpacity(
          opacity: _chromeVisible ? 1 : 0,
          duration: const Duration(milliseconds: 240),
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
