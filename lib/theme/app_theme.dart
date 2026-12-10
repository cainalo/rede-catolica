import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// Identidade visual da Rede Católica (fase 3: tradição da Igreja).
///
/// Paleta de vermelho profundo e dourado, como as cores da tradição
/// litúrgica: bordô e carmesim, dourado quente e fundo de marfim claro.
/// O azul-petróleo sobrevive apenas como acento mínimo secundário
/// (detalhes de link), nunca como cor dominante. O modo noturno usa
/// um tom escuro quente, quase preto. Os títulos usam uma família
/// serifada do sistema (Georgia no iOS/macOS, serif padrão no
/// Android/Web) para o toque editorial clássico.
class AppTheme {
  // Vermelhos da tradição: bordô profundo, carmesim e vinho.
  static const Color crimson = Color(0xFF7A1F1F);
  static const Color crimsonBright = Color(0xFF8B1A1A);
  static const Color wine = Color(0xFF6E1423);

  // Dourados.
  static const Color gold = Color(0xFFC9A227);
  static const Color goldLight = Color(0xFFD4AF37);
  static const Color goldSoft = Color(0xFFE2C48A);
  static const Color goldDeep = Color(0xFFB8860B);

  // Fundos claros e tinta.
  static const Color paper = Color(0xFFFAF6EC);
  static const Color cream = Color(0xFFF5EFE0);
  static const Color card = Color(0xFFFFFDF7);
  static const Color ink = Color(0xFF1E1410);
  static const Color muted = Color(0xFF6B5D4F);

  // Modo noturno: fundo escuro quente e texto de marfim.
  static const Color nightBackground = Color(0xFF1E1410);
  static const Color nightSurface = Color(0xFF2A1D16);
  static const Color nightText = Color(0xFFF5EFE0);
  static const Color nightMuted = Color(0xFFB9A98F);

  /// Acento mínimo secundário (links e detalhes pontuais).
  static const Color tealAccent = Color(0xFF004666);

  /// Filete dourado fino, usado sob títulos e como divisor.
  static const LinearGradient goldGradient = LinearGradient(
    begin: Alignment.centerLeft,
    end: Alignment.centerRight,
    colors: [goldSoft, gold, goldDeep],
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
      cardTheme: const CardThemeData(
        color: card,
        elevation: 0,
        margin: EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.all(Radius.circular(16)),
          side: BorderSide(color: Color(0xFFE7DCC3)),
        ),
      ),
      dividerTheme: const DividerThemeData(
        color: Color(0xFFE7DCC3),
        thickness: 1,
      ),
      textTheme: base.textTheme.copyWith(
        headlineSmall: const TextStyle(
          fontFamily: _serif,
          fontSize: 24,
          fontWeight: FontWeight.w600,
          color: ink,
          height: 1.25,
        ),
        titleLarge: const TextStyle(
          fontFamily: _serif,
          fontSize: 20,
          fontWeight: FontWeight.w600,
          color: ink,
          height: 1.3,
        ),
        titleMedium: const TextStyle(
          fontSize: 16,
          fontWeight: FontWeight.w700,
          color: ink,
        ),
        bodyMedium: const TextStyle(
          fontSize: 15,
          color: ink,
          height: 1.6,
        ),
        bodySmall: const TextStyle(fontSize: 13, color: muted, height: 1.5),
      ),
      elevatedButtonTheme: ElevatedButtonThemeData(
        style: ElevatedButton.styleFrom(
          backgroundColor: crimson,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),
      outlinedButtonTheme: OutlinedButtonThemeData(
        style: OutlinedButton.styleFrom(
          foregroundColor: crimson,
          side: const BorderSide(color: crimson),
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
