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
  static const Color stone = Color(0xFF332A32);
  static const Color glass = Color(0xCC211922);

  static const Color paper = Color(0xFF100D13);
  static const Color cream = Color(0xFF211922);
  static const Color card = Color(0xFF251D28);
  static const Color border = Color(0xFF4A3847);
  static const Color ink = Color(0xFFF4EEE5);
  static const Color muted = Color(0xFFB9AAB5);

  static const Color nightBackground = Color(0xFF100D13);
  static const Color nightSurface = Color(0xFF2A202D);
  static const Color nightText = Color(0xFFF4EEE5);
  static const Color nightMuted = Color(0xFFB9AAB5);

  static const Color tealAccent = Color(0xFF73A99A);
  static const Color forest = Color(0xFF5B947A);
  static const Color forestPale = Color(0xFF1B302B);
  static const Color terracotta = Color(0xFFD17B62);
  static const Color indigo = Color(0xFF8996C4);
  static const Color lilacPale = Color(0xFF30283C);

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
        seedColor: crimson,
        brightness: Brightness.dark,
      ).copyWith(
        primary: gold,
        onPrimary: wine,
        secondary: crimsonBright,
        onSecondary: Colors.white,
        surface: card,
        onSurface: ink,
        error: const Color(0xFFFF8A80),
        onError: const Color(0xFF350D12),
      ),
      scaffoldBackgroundColor: paper,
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
      canvasColor: paper,
      cardColor: card,
      dividerColor: border,
      splashColor: gold.withValues(alpha: 0.12),
      highlightColor: gold.withValues(alpha: 0.055),
      cardTheme: CardThemeData(
        color: card,
        elevation: 5,
        shadowColor: Colors.black.withValues(alpha: 0.45),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(26),
          side: const BorderSide(color: border, width: 0.8),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: border,
        thickness: 0.8,
        space: 1,
      ),
      textTheme: base.textTheme.copyWith(
        headlineSmall: const TextStyle(
          fontFamily: _serif,
          fontSize: 27,
          fontWeight: FontWeight.w600,
          color: ink,
          height: 1.2,
        ),
        titleLarge: const TextStyle(
          fontFamily: _serif,
          fontSize: 21,
          fontWeight: FontWeight.w600,
          color: ink,
          height: 1.25,
        ),
        titleMedium: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: ink,
          height: 1.25,
        ),
        bodyMedium: const TextStyle(
          fontSize: 15.5,
          color: ink,
          height: 1.55,
        ),
        bodySmall: const TextStyle(
          fontSize: 13,
          color: muted,
          height: 1.45,
        ),
      ),
      iconTheme: const IconThemeData(color: goldSoft),
      primaryIconTheme: const IconThemeData(color: goldSoft),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: crimson,
          foregroundColor: goldLight,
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
          foregroundColor: goldSoft,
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
          foregroundColor: goldSoft,
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: nightSurface,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 15,
        ),
        hintStyle: const TextStyle(color: muted, fontSize: 14),
        labelStyle: const TextStyle(color: goldSoft),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(17),
          borderSide: const BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(17),
          borderSide: const BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(17),
          borderSide: const BorderSide(color: gold, width: 1.5),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: gold,
        foregroundColor: wine,
        elevation: 8,
      ),
      chipTheme: base.chipTheme.copyWith(
        backgroundColor: stone,
        selectedColor: crimson,
        side: const BorderSide(color: border),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        labelStyle: const TextStyle(
          color: ink,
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
        backgroundColor: card,
        surfaceTintColor: Colors.transparent,
        elevation: 20,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(28),
          side: const BorderSide(color: border),
        ),
        titleTextStyle: const TextStyle(
          fontFamily: _serif,
          color: ink,
          fontSize: 22,
          fontWeight: FontWeight.w600,
        ),
        contentTextStyle: const TextStyle(
          color: ink,
          fontSize: 14,
          height: 1.5,
        ),
      ),
      bottomSheetTheme: const BottomSheetThemeData(
        backgroundColor: card,
        modalBackgroundColor: card,
        surfaceTintColor: Colors.transparent,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
          side: BorderSide(color: border),
        ),
      ),
      snackBarTheme: SnackBarThemeData(
        backgroundColor: stone,
        contentTextStyle: const TextStyle(color: ink),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      ),
      progressIndicatorTheme: const ProgressIndicatorThemeData(
        color: gold,
        linearTrackColor: stone,
        circularTrackColor: stone,
      ),
    );
  }

  /// Compatibilidade com chamadas antigas enquanto os módulos são migrados.
  static ThemeData get light => dark;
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
