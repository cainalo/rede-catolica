import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// Identidade visual da Rede Católica.
///
/// Azul-petróleo profundo, dourado quente e fundo de papel claro.
/// Os títulos usam uma família serifada do sistema (Georgia no iOS/macOS,
/// serif padrão no Android/Web) para o toque editorial clássico.
///
/// Na fase 2 a paleta ganhou cores de apoio (terracota, verde-oliva,
/// azul-céu e rosa antigo) para os módulos de estudo e os gradientes,
/// sempre com o azul-petróleo e o dourado como base.
class AppTheme {
  static const Color deepBlue = Color(0xFF004666);
  static const Color deepBlueDark = Color(0xFF00344C);
  static const Color deepBlueLight = Color(0xFF0E6B8C);
  static const Color gold = Color(0xFFC98A2B);
  static const Color goldSoft = Color(0xFFE2C48A);
  static const Color goldDeep = Color(0xFF9A6420);
  static const Color paper = Color(0xFFFAF6EC);
  static const Color card = Color(0xFFFFFFFF);
  static const Color ink = Color(0xFF1D211A);
  static const Color muted = Color(0xFF5D6457);

  // Cores de apoio (módulos de estudo, detalhes e gradientes).
  static const Color terracotta = Color(0xFFC96F4A);
  static const Color olive = Color(0xFF6B7C4F);
  static const Color sky = Color(0xFF5B8FA8);
  static const Color rose = Color(0xFFB85C6E);
  static const Color violet = Color(0xFF6E5A8E);
  static const Color teal = Color(0xFF2E7D6B);

  /// Uma cor de destaque por módulo de estudo, em harmonia com a base.
  static const List<Color> moduleAccents = [
    gold,
    terracotta,
    sky,
    olive,
    rose,
    violet,
    teal,
    goldDeep,
  ];

  static const LinearGradient heroGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [deepBlueDark, deepBlue, deepBlueLight],
  );

  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [goldSoft, gold, goldDeep],
  );

  /// Gradiente escuro para legibilidade de texto sobre imagens.
  static const LinearGradient scrimGradient = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Colors.transparent, Color(0xCC00293D), Color(0xE600293D)],
  );

  static const String _serif = 'Georgia';

  static ThemeData get light {
    final base = ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: deepBlue,
        primary: deepBlue,
        secondary: gold,
        surface: paper,
      ),
      scaffoldBackgroundColor: paper,
      useMaterial3: true,
    );
    return base.copyWith(
      pageTransitionsTheme: const PageTransitionsTheme(
        builders: {
          TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.macOS: CupertinoPageTransitionsBuilder(),
          TargetPlatform.windows: FadeUpwardsPageTransitionsBuilder(),
          TargetPlatform.linux: FadeUpwardsPageTransitionsBuilder(),
        },
      ),
      appBarTheme: const AppBarTheme(
        backgroundColor: deepBlue,
        foregroundColor: Colors.white,
        centerTitle: false,
        titleTextStyle: TextStyle(
          fontFamily: _serif,
          fontSize: 22,
          fontWeight: FontWeight.w600,
          color: Colors.white,
        ),
      ),
      cardTheme: const CardThemeData(
        color: card,
        elevation: 1,
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(20)),
        ),
      ),
      textTheme: base.textTheme.copyWith(
        headlineSmall: const TextStyle(
          fontFamily: _serif,
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: ink,
        ),
        titleLarge: const TextStyle(
          fontFamily: _serif,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: ink,
        ),
        titleMedium: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: ink,
        ),
        bodyMedium: const TextStyle(fontSize: 15, color: ink, height: 1.45),
        bodySmall: const TextStyle(fontSize: 13, color: muted),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: deepBlue,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: deepBlue,
          side: const BorderSide(color: deepBlue),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: gold,
        foregroundColor: Colors.white,
      ),
      chipTheme: base.chipTheme.copyWith(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }
}
