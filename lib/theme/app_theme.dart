import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// Sistema visual da Rede Católica: bordô, ouro antigo e papel marfim.
/// A hierarquia editorial combina títulos serifados, corpo sem serifa,
/// cartões claros com contorno discreto e superfícies de cor chapada.
class AppTheme {
  static const Color crimson = Color(0xFF7A1F1F);
  static const Color crimsonBright = Color(0xFF8B1A1A);
  static const Color wine = Color(0xFF6E1423);

  static const Color gold = Color(0xFFC9A227);
  static const Color goldLight = Color(0xFFD4AF37);
  static const Color goldSoft = Color(0xFFE2C48A);
  static const Color goldDeep = Color(0xFFB8860B);

  static const Color paper = Color(0xFFFAF6EC);
  static const Color cream = Color(0xFFF5EFE0);
  static const Color card = Color(0xFFFFFDF7);
  static const Color border = Color(0xFFE7DCC3);
  static const Color ink = Color(0xFF1E1410);
  static const Color muted = Color(0xFF6B5D4F);

  static const Color nightBackground = Color(0xFF1E1410);
  static const Color nightSurface = Color(0xFF2A1D16);
  static const Color nightText = Color(0xFFF5EFE0);
  static const Color nightMuted = Color(0xFFB9A98F);

  /// Mantido para compatibilidade com componentes antigos; o acento
  /// secundário agora permanece dentro da paleta bordô e dourado.
  static const Color tealAccent = crimsonBright;

  /// Token legado sem transição cromática: mantém a cor chapada.
  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [gold, gold],
  );

  static const String _serif = 'Georgia';

  static ThemeData get light {
    final base = ThemeData(
      colorScheme: ColorScheme.fromSeed(
        seedColor: crimson,
        primary: crimson,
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
      cardTheme: CardThemeData(
        color: card,
        elevation: 1,
        shadowColor: wine.withValues(alpha: 0.07),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
          side: const BorderSide(color: border, width: 0.8),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: border,
        thickness: 1,
        space: 1,
      ),
      textTheme: base.textTheme.copyWith(
        headlineSmall: const TextStyle(
          fontFamily: _serif,
          fontSize: 25,
          fontWeight: FontWeight.w600,
          color: ink,
          height: 1.2,
        ),
        titleLarge: const TextStyle(
          fontFamily: _serif,
          fontSize: 20,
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
          fontSize: 15,
          color: ink,
          height: 1.55,
        ),
        bodySmall: const TextStyle(
          fontSize: 13,
          color: muted,
          height: 1.45,
        ),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: crimson,
          foregroundColor: Colors.white,
          minimumSize: const Size(0, 48),
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 13),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: crimson,
          minimumSize: const Size(0, 46),
          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
          side: const BorderSide(color: crimson, width: 1),
          textStyle: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w700,
          ),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(14),
          ),
        ),
      ),
      textButtonTheme: TextButtonThemeData(
        style: TextButton.styleFrom(
          foregroundColor: crimson,
          textStyle: const TextStyle(fontWeight: FontWeight.w700),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      inputDecorationTheme: InputDecorationTheme(
        filled: true,
        fillColor: card,
        contentPadding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 15,
        ),
        hintStyle: const TextStyle(color: muted, fontSize: 14),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(14),
          borderSide: const BorderSide(color: goldDeep, width: 1.5),
        ),
      ),
      floatingActionButtonTheme: const FloatingActionButtonThemeData(
        backgroundColor: gold,
        foregroundColor: wine,
      ),
      chipTheme: base.chipTheme.copyWith(
        backgroundColor: cream,
        selectedColor: wine,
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
          color: Colors.white,
          fontSize: 12,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
