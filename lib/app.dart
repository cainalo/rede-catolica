import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';

import 'data/app_update_service.dart';
import 'data/liturgical_calendar.dart';
import 'data/store.dart';
import 'data/whats_new_service.dart';
import 'immersive_mode.dart';
import 'screens/bible_screen.dart';
import 'screens/prayer_screen.dart';
import 'screens/profile_screen.dart';
import 'screens/saints_screen.dart';
import 'screens/search_screen.dart';
import 'screens/study_screen.dart';
import 'screens/today_screen.dart';
import 'screens/whats_new_tour.dart';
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
  bool _startupGateVisible = false;
  late final PageController _pageController = PageController();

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
    _startupGateVisible = !kDebugMode && AppUpdateService.isSupported;

    // A checagem automática começa depois que a primeira tela aparece.
    // Em builds de desenvolvimento e nos testes não há consulta externa.
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted && !kDebugMode) {
        _checkForUpdates(force: true);
      }
    });
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _pageController.dispose();
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed && !kDebugMode) {
      _checkForUpdates(force: true);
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

      if (update != null) {
        // Libera o indicador de verificação e abre a janela obrigatória.
        if (_startupGateVisible) setState(() => _startupGateVisible = false);
        await _showUpdateDialog(update);
        return;
      }

      if (_startupGateVisible) setState(() => _startupGateVisible = false);
      if (showStatus) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text('Você já está usando a versão mais recente.'),
          ),
        );
      }
      await _showWhatsNewIfNeeded();
    } catch (_) {
      if (mounted && _startupGateVisible) {
        setState(() => _startupGateVisible = false);
      }
      if (mounted && showStatus) {
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(
            content: Text(
              'Não foi possível verificar atualizações. Confira sua conexão e tente novamente.',
            ),
          ),
        );
      }
      // Se o dispositivo estiver sem rede, mostra o tour local da versão já
      // instalada. Uma atualização pendente em cache continua sendo obrigatória.
      if (mounted) await _showWhatsNewIfNeeded();
    } finally {
      _checkingForUpdates = false;
    }
  }

  Future<void> _showWhatsNewIfNeeded() async {
    if (!mounted) return;
    final shouldShow = await WhatsNewService.shouldShowTour();
    if (!mounted || !shouldShow) return;

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => WhatsNewTour(
        onFinish: () async {
          await WhatsNewService.markTourSeen();
          if (dialogContext.mounted) {
            Navigator.of(dialogContext).pop();
          }
        },
      ),
    );
  }

  Future<void> _showUpdateDialog(AppUpdate update) async {
    if (!mounted) return;

    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) {
        var installing = false;
        var statusMessage = '';

        return PopScope(
          canPop: false,
          child: StatefulBuilder(
            builder: (dialogContext, setDialogState) {
              return Dialog(
                backgroundColor: const Color(0xFF171419),
                insetPadding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 24,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(27),
                  side: BorderSide(
                    color: AppTheme.gold.withValues(alpha: 0.58),
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(27),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SizedBox(
                        height: 190,
                        width: double.infinity,
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            Image.asset(
                              'assets/images/capa-igreja.webp',
                              fit: BoxFit.cover,
                            ),
                            const DecoratedBox(
                              decoration: BoxDecoration(
                                gradient: LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    Color(0x2209070C),
                                    Color(0xF009070C),
                                  ],
                                ),
                              ),
                            ),
                            Positioned(
                              left: 20,
                              right: 20,
                              bottom: 19,
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    'REDE CATÓLICA · NOVA VERSÃO',
                                    style: TextStyle(
                                      color: AppTheme.goldSoft,
                                      fontSize: 9,
                                      fontWeight: FontWeight.w900,
                                      letterSpacing: 1.55,
                                    ),
                                  ),
                                  const SizedBox(height: 8),
                                  const Text(
                                    'Uma nova etapa está pronta.',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontFamily: 'Georgia',
                                      fontSize: 26,
                                      height: 1.1,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(21, 18, 21, 21),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'ATUALIZAÇÃO OBRIGATÓRIA',
                              style: TextStyle(
                                color: AppTheme.goldSoft,
                                fontSize: 9,
                                letterSpacing: 1.3,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              'A versão ${update.buildNumber} está disponível. Para continuar usando a Rede Católica, instale a versão mais recente.',
                              style: const TextStyle(
                                color: Color(0xFFF2EDE6),
                                fontSize: 14,
                                height: 1.5,
                              ),
                            ),
                            const SizedBox(height: 9),
                            Text(
                              'Seus estudos, intenções, favoritos e preferências permanecem salvos no aparelho.',
                              style: TextStyle(
                                color: Colors.white.withValues(alpha: 0.68),
                                fontSize: 12,
                                height: 1.45,
                              ),
                            ),
                            if (statusMessage.isNotEmpty) ...[
                              const SizedBox(height: 13),
                              Container(
                                width: double.infinity,
                                padding: const EdgeInsets.all(11),
                                decoration: BoxDecoration(
                                  color: const Color(0xFF2C2329),
                                  borderRadius: BorderRadius.circular(12),
                                  border: Border.all(
                                    color: AppTheme.gold.withValues(alpha: 0.3),
                                  ),
                                ),
                                child: Text(
                                  statusMessage,
                                  style: const TextStyle(
                                    color: Color(0xFFF0DDBA),
                                    fontSize: 11,
                                    height: 1.45,
                                  ),
                                ),
                              ),
                            ],
                            if (installing) ...[
                              const SizedBox(height: 14),
                              const LinearProgressIndicator(
                                color: Color(0xFFE6C88D),
                                backgroundColor: Color(0x334B3A3D),
                              ),
                              const SizedBox(height: 7),
                              const Text(
                                'Baixando e verificando a atualização…',
                                style: TextStyle(
                                  color: Colors.white70,
                                  fontSize: 11,
                                ),
                              ),
                            ],
                            const SizedBox(height: 17),
                            SizedBox(
                              width: double.infinity,
                              child: FilledButton.icon(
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
                                            statusMessage =
                                                result == 'permission_required'
                                                    ? 'O Android abriu as configurações. Ative “Permitir desta fonte”, volte para este aplicativo e toque em instalar novamente.'
                                                    : result == 'installer_opened'
                                                        ? 'O instalador do Android foi aberto. Confirme a substituição da versão atual.'
                                                        : 'A solicitação foi concluída. Siga as instruções do Android para terminar a instalação.';
                                          });
                                        } catch (_) {
                                          if (!dialogContext.mounted) return;
                                          setDialogState(() {
                                            installing = false;
                                            statusMessage =
                                                'Não foi possível baixar ou verificar o pacote. Confira sua conexão e tente novamente. O aplicativo permanecerá nesta tela até a atualização.';
                                          });
                                        }
                                      },
                                icon: const Icon(Icons.system_update_alt_rounded),
                                label: Text(
                                  installing
                                      ? 'Preparando atualização…'
                                      : statusMessage.contains('instalador')
                                          ? 'Tentar instalar novamente'
                                          : 'Instalar atualização',
                                ),
                                style: FilledButton.styleFrom(
                                  backgroundColor: AppTheme.wine,
                                  foregroundColor: Colors.white,
                                  padding: const EdgeInsets.symmetric(
                                    vertical: 15,
                                  ),
                                  shape: RoundedRectangleBorder(
                                    borderRadius: BorderRadius.circular(15),
                                    side: BorderSide(
                                      color: AppTheme.gold.withValues(alpha: 0.7),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            const SizedBox(height: 7),
                            Center(
                              child: Text(
                                'A atualização é necessária para continuar.',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white.withValues(alpha: 0.48),
                                  fontSize: 10,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  void _selectTab(int index) {
    if (index == _index) return;
    setState(() => _chromeVisible = true);
    if (MediaQuery.of(context).disableAnimations) {
      _pageController.jumpToPage(index);
    } else {
      _pageController.animateToPage(
        index,
        duration: Motion.page,
        curve: Motion.standard,
      );
    }
  }

  void _onPageChanged(int index) {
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
    if (notification.depth > 2 ||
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
            PageView(
              key: const ValueKey('main-tab-pager'),
              controller: _pageController,
              physics: const BouncingScrollPhysics(
                parent: PageScrollPhysics(),
              ),
              onPageChanged: _onPageChanged,
              children: _screens,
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
            if (_startupGateVisible)
              Positioned.fill(
                child: ColoredBox(
                  color: const Color(0xFF100F12),
                  child: SafeArea(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Icon(
                          Icons.auto_awesome_rounded,
                          color: AppTheme.goldSoft,
                          size: 35,
                        ),
                        const SizedBox(height: 16),
                        const CircularProgressIndicator(
                          color: Color(0xFFE6C88D),
                          strokeWidth: 2,
                        ),
                        const SizedBox(height: 14),
                        const Text(
                          'Verificando atualizações',
                          style: TextStyle(
                            color: Color(0xFFF1ECE4),
                            fontFamily: 'Georgia',
                            fontSize: 18,
                          ),
                        ),
                        const SizedBox(height: 6),
                        const Text(
                          'Preparando sua experiência.',
                          style: TextStyle(
                            color: Colors.white60,
                            fontSize: 11,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
      bottomNavigationBar: AnimatedSlide(
        offset: _chromeVisible && !_startupGateVisible
            ? Offset.zero
            : const Offset(0, 1.2),
        duration: MediaQuery.of(context).disableAnimations
            ? Duration.zero
            : Motion.component,
        curve: Curves.easeInOutCubic,
        child: AnimatedOpacity(
          opacity: _chromeVisible && !_startupGateVisible ? 1 : 0,
          duration: MediaQuery.of(context).disableAnimations
              ? Duration.zero
              : Motion.micro,
          child: IgnorePointer(
            ignoring: !_chromeVisible || _startupGateVisible,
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
