import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// Sistema visual da Rede Católica: bordô, ouro antigo e papel marfim.
/// A hierarquia editorial combina títulos serifados, corpo sem serifa,
/// cartões claros com contorno discreto e superfícies de cor chapada.
class AppTheme {
  static const Color crimson = Color(0xFF7D273D);
  static const Color crimsonBright = Color(0xFF9A344B);
  static const Color wine = Color(0xFF4F1828);

  static const Color gold = Color(0xFFC9A64B);
  static const Color goldLight = Color(0xFFDDBB6A);
  static const Color goldSoft = Color(0xFFE8D7AE);
  static const Color goldDeep = Color(0xFF9B7632);
  static const Color goldPatina = Color(0xFFB48A3B);
  static const Color stone = Color(0xFFE5D8C2);
  static const Color glass = Color(0xDFFFFCF6);

  static const Color paper = Color(0xFFF7F3EA);
  static const Color cream = Color(0xFFEFE6D5);
  static const Color card = Color(0xFFFFFCF6);
  static const Color border = Color(0xFFE8DECD);
  static const Color ink = Color(0xFF251D1B);
  static const Color muted = Color(0xFF73685D);

  static const Color nightBackground = Color(0xFF1E1410);
  static const Color nightSurface = Color(0xFF2A1D16);
  static const Color nightText = Color(0xFFF5EFE0);
  static const Color nightMuted = Color(0xFFB9A98F);

  /// Mantido para compatibilidade com componentes antigos; o acento
  /// secundário agora permanece dentro da paleta bordô e dourado.
  static const Color tealAccent = Color(0xFF42685A);
  static const Color forest = Color(0xFF355D4B);
  static const Color forestPale = Color(0xFFE8EFE8);
  static const Color terracotta = Color(0xFFB45D47);
  static const Color indigo = Color(0xFF4B5578);
  static const Color lilacPale = Color(0xFFEEEAF4);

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
        elevation: 0.7,
        shadowColor: wine.withValues(alpha: 0.07),
        margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(26),
          side: const BorderSide(color: border, width: 0.7),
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
            borderRadius: BorderRadius.circular(18),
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
          shape: const StadiumBorder(),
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
          borderRadius: BorderRadius.circular(17),
          borderSide: const BorderSide(color: border),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(17),
          borderSide: const BorderSide(color: border),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(17),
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
