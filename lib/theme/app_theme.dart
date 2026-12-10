import 'package:flutter/material.dart';

/// Identidade visual da Rede Católica.
///
/// Azul-petróleo profundo, dourado quente e fundo de papel claro.
/// Os títulos usam uma família serifada do sistema (Georgia no iOS/macOS,
/// serif padrão no Android/Web) para o toque editorial clássico.
class AppTheme {
  static const Color deepBlue = Color(0xFF004666);
  static const Color deepBlueDark = Color(0xFF00344C);
  static const Color gold = Color(0xFFC98A2B);
  static const Color goldSoft = Color(0xFFE2C48A);
  static const Color paper = Color(0xFFFAF6EC);
  static const Color card = Color(0xFFFFFFFF);
  static const Color ink = Color(0xFF1D211A);
  static const Color muted = Color(0xFF5D6457);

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
      navigationBarTheme: NavigationBarThemeData(
        backgroundColor: Colors.white,
        indicatorColor: gold.withValues(alpha: 0.25),
        labelTextStyle: WidgetStateProperty.resolveWith((states) {
          final selected =
              states.contains(WidgetState.selected);
          return TextStyle(
            fontSize: 11,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
            color: selected ? deepBlue : muted,
          );
        }),
      ),
      cardTheme: const CardThemeData(
        color: card,
        elevation: 1,
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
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
    );
  }
}
