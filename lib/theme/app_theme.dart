import 'package:flutter/material.dart';

/// Identidade cinematográfica da Rede Católica: pedra escura, vinho,
/// ouro iluminado e tipografia editorial. O contraste é sempre pensado
/// para leitura prolongada, sem superfícies marfim ou telas claras.
class AppTheme {
  static const Color crimson = Color(0xFF76263F);
  static const Color crimsonBright = Color(0xFFB64E68);
  static const Color wine = Color(0xFF26101D);

  static const Color gold = Color(0xFFD5AD5C);
  static const Color goldLight = Color(0xFFF1D58E);
  static const Color goldSoft = Color(0xFFE6CD98);
  static const Color goldDeep = Color(0xFFD0A653);
  static const Color goldPatina = Color(0xFF9D7740);
  static const Color darkStone = Color(0xFF303035);
  static const Color lightStone = Color(0xFFE5D8C2);
  static const Color darkGlass = Color(0xCC202024);
  static const Color lightGlass = Color(0xDFFFFCF6);

  // Carvão fosco: fundo neutro e suave, sem o tom roxo/vinho dominante.
  static const Color darkPaper = Color(0xFF151517);
  static const Color darkCream = Color(0xFF202024);
  static const Color darkCard = Color(0xFF252529);
  static const Color darkBorder = Color(0xFF3D3D43);
  static const Color darkInk = Color(0xFFF0EFEB);
  static const Color darkMuted = Color(0xFFAAA9A5);
  static const Color darkNightSurface = Color(0xFF2B2B30);

  // Paleta clara editorial: pergaminho, pedra, tinta e ouro antigo.
  static const Color lightPaper = Color(0xFFF7F3EA);
  static const Color lightCream = Color(0xFFEFE6D5);
  static const Color lightCard = Color(0xFFFFFCF6);
  static const Color lightBorder = Color(0xFFE1D5C1);
  static const Color lightInk = Color(0xFF302522);
  static const Color lightMuted = Color(0xFF73685D);
  static const Color lightNightSurface = Color(0xFFE9E0D1);
  static const Color lightForestPale = Color(0xFFE8EFE8);
  static const Color lightLilacPale = Color(0xFFEEEAF4);

  static bool _lightModeEnabled = false;
  static bool get lightModeEnabled => _lightModeEnabled;

  static bool _liturgicalAccentsEnabled = true;
  static Color _liturgicalAccent = const Color(0xFF8069A8);
  static String _liturgicalColorName = 'roxo';

  static Color get accent =>
      _liturgicalAccentsEnabled ? _liturgicalAccent : goldDeep;
  static Color get accentSoft =>
      Color.lerp(accent, lightModeEnabled ? lightInk : darkInk, 0.22)!;
  static Color get accentPale =>
      Color.lerp(accent, lightModeEnabled ? lightPaper : darkPaper, 0.84)!;
  static bool get liturgicalAccentsEnabled => _liturgicalAccentsEnabled;
  static String get liturgicalColorName => _liturgicalColorName;

  static void setLiturgicalColor(String color, {bool enabled = true}) {
    _liturgicalColorName = color.toLowerCase();
    _liturgicalAccentsEnabled = enabled;
    _liturgicalAccent = switch (_liturgicalColorName) {
      'roxo' || 'violeta' => const Color(0xFF8B75B5),
      'verde' => const Color(0xFF668D70),
      'vermelho' => const Color(0xFFB75E64),
      'rosa' => const Color(0xFFBA7D91),
      'branco' || 'dourado' => const Color(0xFFB39458),
      _ => goldDeep,
    };
  }
  static void setLightMode(bool enabled) => _lightModeEnabled = enabled;

  static Color get stone => _lightModeEnabled ? lightStone : darkStone;
  static Color get glass => _lightModeEnabled ? lightGlass : darkGlass;
  static Color get paper => _lightModeEnabled ? lightPaper : darkPaper;
  static Color get cream => _lightModeEnabled ? lightCream : darkCream;
  static Color get card => _lightModeEnabled ? lightCard : darkCard;
  static Color get border => Color.lerp(
        _lightModeEnabled ? lightBorder : darkBorder,
        accent,
        0.18,
      )!;
  static Color get ink => _lightModeEnabled ? lightInk : darkInk;
  static Color get muted => _lightModeEnabled ? lightMuted : darkMuted;
  static Color get nightSurface =>
      _lightModeEnabled ? lightNightSurface : darkNightSurface;

  static const Color nightBackground = Color(0xFF151517);
  static const Color nightText = Color(0xFFF0EFEB);
  static const Color nightMuted = Color(0xFFAAA9A5);

  static const Color tealAccent = Color(0xFF73A99A);
  static const Color forest = Color(0xFF2E5142);
  static Color get forestPale =>
      _lightModeEnabled ? lightForestPale : const Color(0xFF1B302B);
  static const Color terracotta = Color(0xFFD17B62);
  static const Color indigo = Color(0xFF8996C4);
  static Color get lilacPale =>
      _lightModeEnabled ? lightLilacPale : const Color(0xFF30283C);

  /// Token legado preservado para widgets que ainda consomem o gradiente.
  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [gold, goldLight],
  );

  static const String _serif = 'Georgia';

  static ThemeData get dark {
    final base = ThemeData(
      brightness: Brightness.dark,
      colorScheme: ColorScheme.fromSeed(
        seedColor: accent,
        brightness: Brightness.dark,
      ).copyWith(
        primary: accent,
        onPrimary: darkPaper,
        secondary: accentSoft,
        onSecondary: Colors.white,
        surface: darkCard,
        onSurface: darkInk,
        error: const Color(0xFFFF8A80),
        onError: const Color(0xFF350D12),
      ),
      scaffoldBackgroundColor: darkPaper,
      useMaterial3: true,
    );

    return base.copyWith(
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: _ImmersivePageTransitionsBuilder(),
          TargetPlatform.iOS: _ImmersivePageTransitionsBuilder(),
          TargetPlatform.macOS: _ImmersivePageTransitionsBuilder(),
          TargetPlatform.windows: _ImmersivePageTransitionsBuilder(),
          TargetPlatform.linux: _ImmersivePageTransitionsBuilder(),
        },
      ),
      canvasColor: darkPaper,
      cardColor: darkCard,
      dividerColor: darkBorder,
      splashColor: accent.withValues(alpha: 0.14),
      highlightColor: accent.withValues(alpha: 0.07),
      cardTheme: CardThemeData(
        color: darkCard,
        elevation: 5,
        shadowColor: Colors.black.withValues(alpha: 0.45),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(26),
          side: const BorderSide(color: darkBorder, width: 0.8),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: darkBorder,
        thickness: 0.8,
        space: 1,
      ),
      textTheme: base.textTheme.copyWith(
        headlineSmall: const TextStyle(
          fontFamily: _serif,
          fontSize: 27,
          fontWeight: FontWeight.w600,
          color: darkInk,
          height: 1.2,
        ),
        titleLarge: const TextStyle(
          fontFamily: _serif,
          fontSize: 21,
          fontWeight: FontWeight.w600,
          color: darkInk,
          height: 1.25,
        ),
        titleMedium: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: darkInk,
          height: 1.25,
        ),
        bodyMedium: const TextStyle(
          fontSize: 15.5,
          color: darkInk,
          height: 1.55,
        ),
        bodySmall: const TextStyle(
          fontSize: 13,
          color: darkMuted,
          height: 1.45,
        ),
      ),
      iconTheme: IconThemeData(color: accentSoft),
      primaryIconTheme: IconThemeData(color: accentSoft),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accent,
          foregroundColor: darkPaper,
          minimumSize: const Size(0, 50),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w800,
          ),
          elevation: 4,
          shadowColor: Colors.black.withValues(alpha: 0.4),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: BorderSide(color: gold.withValues(alpha: 0.55)),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: accentSoft,
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          side: const BorderSide(color: goldPatina, width: 1),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(17),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: accentSoft,
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: darkNightSurface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 15,
        ),
        hintStyle: const TextStyle(color: darkMuted, fontSize: 14),
        labelStyle: TextStyle(color: accentSoft),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(17),
          borderSide: const BorderSide(color: darkBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(17),
          borderSide: const BorderSide(color: darkBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(17),
          borderSide: BorderSide(color: accent, width: 1.5),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: accent,
        foregroundColor: darkPaper,
        elevation: 8,
      ),
      chipTheme: base.chipTheme.copyWith(
        backgroundColor: darkStone,
        selectedColor: accent,
        side: const BorderSide(color: darkBorder),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        labelStyle: const TextStyle(
          color: darkInk,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
        secondaryLabelStyle: const TextStyle(
          color: goldLight,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: darkCard,
        surfaceTintColor: Colors.transparent,
        elevation: 20,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
          side: const BorderSide(color: darkBorder),
        ),
        titleTextStyle: const TextStyle(
          fontFamily: _serif,
          color: darkInk,
          fontSize: 22,
          fontWeight: FontWeight.w600,
        ),
        contentTextStyle: const TextStyle(
          color: darkInk,
          fontSize: 14,
          height: 1.5,
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: darkCard,
        modalBackgroundColor: darkCard,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          side: BorderSide(color: darkBorder),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: darkStone,
        contentTextStyle: const TextStyle(color: darkInk),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: gold,
        linearTrackColor: darkStone,
        circularTrackColor: darkStone,
      ),
    );
  }

  /// Tema claro: aparência de manuscrito, pedra aquecida e dourado antigo.
  /// Mantém os mesmos movimentos cinematográficos do modo escuro.
  static ThemeData get light {
    final base = ThemeData(
      brightness: Brightness.light,
      colorScheme: ColorScheme.fromSeed(
        seedColor: accent,
        brightness: Brightness.light,
      ).copyWith(
        primary: accent,
        onPrimary: Colors.white,
        secondary: accentSoft,
        onSecondary: Colors.white,
        surface: lightCard,
        onSurface: lightInk,
        error: const Color(0xFF9D2C35),
        onError: Colors.white,
      ),
      scaffoldBackgroundColor: lightPaper,
      useMaterial3: true,
    );

    return base.copyWith(
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: _ImmersivePageTransitionsBuilder(),
          TargetPlatform.iOS: _ImmersivePageTransitionsBuilder(),
          TargetPlatform.macOS: _ImmersivePageTransitionsBuilder(),
          TargetPlatform.windows: _ImmersivePageTransitionsBuilder(),
          TargetPlatform.linux: _ImmersivePageTransitionsBuilder(),
        },
      ),
      canvasColor: lightPaper,
      cardColor: lightCard,
      dividerColor: lightBorder,
      splashColor: accent.withValues(alpha: 0.10),
      highlightColor: accent.withValues(alpha: 0.07),
      cardTheme: CardThemeData(
        color: lightCard,
        elevation: 3,
        shadowColor: wine.withValues(alpha: 0.10),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(26),
          side: const BorderSide(color: lightBorder, width: 0.8),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: lightBorder,
        thickness: 0.8,
        space: 1,
      ),
      textTheme: base.textTheme.copyWith(
        headlineSmall: const TextStyle(
          fontFamily: _serif, fontSize: 27, fontWeight: FontWeight.w600,
          color: lightInk, height: 1.2,
        ),
        titleLarge: const TextStyle(
          fontFamily: _serif, fontSize: 21, fontWeight: FontWeight.w600,
          color: lightInk, height: 1.25,
        ),
        titleMedium: const TextStyle(
          fontSize: 16, fontWeight: FontWeight.w700,
          color: lightInk, height: 1.25,
        ),
        bodyMedium: const TextStyle(fontSize: 15.5, color: lightInk, height: 1.55),
        bodySmall: const TextStyle(fontSize: 13, color: lightMuted, height: 1.45),
      ),
      iconTheme: IconThemeData(color: accent),
      primaryIconTheme: IconThemeData(color: accent),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: accent,
          foregroundColor: Colors.white,
          minimumSize: const Size(0, 50),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w800),
          elevation: 3,
          shadowColor: wine.withValues(alpha: 0.14),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: const BorderSide(color: goldPatina, width: 0.65),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: accent,
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          side: BorderSide(color: accent, width: 1),
          textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w700),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(17)),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: accent,
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: lightCard,
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 15),
        hintStyle: const TextStyle(color: lightMuted, fontSize: 14),
        labelStyle: TextStyle(color: accent),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(17),
          borderSide: const BorderSide(color: lightBorder),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(17),
          borderSide: const BorderSide(color: lightBorder),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(17),
          borderSide: BorderSide(color: accent, width: 1.5),
        ),
      ),
      floatingActionButtonTheme: FloatingActionButtonThemeData(
        backgroundColor: accent,
        foregroundColor: darkPaper,
        elevation: 8,
      ),
      chipTheme: base.chipTheme.copyWith(
        backgroundColor: lightCream,
        selectedColor: accent,
        side: const BorderSide(color: lightBorder),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        labelStyle: const TextStyle(color: lightInk, fontSize: 12, fontWeight: FontWeight.w600),
        secondaryLabelStyle: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w700),
      ),
      dialogTheme: DialogThemeData(
        backgroundColor: lightCard,
        surfaceTintColor: Colors.transparent,
        elevation: 18,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
          side: const BorderSide(color: lightBorder),
        ),
        titleTextStyle: const TextStyle(
          fontFamily: _serif, color: lightInk, fontSize: 22, fontWeight: FontWeight.w600,
        ),
        contentTextStyle: const TextStyle(color: lightInk, fontSize: 14, height: 1.5),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: lightCard,
        modalBackgroundColor: lightCard,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          side: BorderSide(color: lightBorder),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: wine,
        contentTextStyle: const TextStyle(color: Colors.white),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: goldDeep,
        linearTrackColor: lightStone,
        circularTrackColor: lightStone,
      ),
    );
  }
}

/// Movimento de câmera curto e contínuo nas trocas de página.
class _ImmersivePageTransitionsBuilder extends PageTransitionsBuilder {
  const _ImmersivePageTransitionsBuilder();

  @override
  Widget buildTransitions<T>(
    PageRoute<T> route,
    BuildContext context,
    Animation<double> animation,
    Animation<double> secondaryAnimation,
    Widget child,
  ) {
    if (MediaQuery.of(context).disableAnimations) return child;
    final curved = CurvedAnimation(
      parent: animation,
      curve: Curves.easeInOutCubic,
      reverseCurve: Curves.easeInCubic,
    );
    final slide = Tween<Offset>(
      begin: const Offset(0.035, 0.012),
      end: Offset.zero,
    ).animate(curved);
    final scale = Tween<double>(begin: 0.982, end: 1).animate(curved);

    return FadeTransition(
      opacity: curved,
      child: SlideTransition(
        position: slide,
        child: ScaleTransition(scale: scale, child: child),
      ),
    );
  }
}
