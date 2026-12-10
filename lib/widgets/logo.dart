import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Logo da Rede Católica desenhada em código.
///
/// O símbolo combina três elementos: a cruz dourada, a chama de luz
/// no centro e o caminho sinuoso que sobe até ela — a mesma marca da
/// imagem gerada em `assets/images/logo.webp`, que é usada como
/// ícone do app. Aqui, a versão em código serve para os tamanhos
/// pequenos (cabeçalho flutuante, Perfil) sem depender do asset.
class RedeCatolicaLogo extends StatelessWidget {
  const RedeCatolicaLogo({super.key, this.size = 40, this.background});

  final double size;
  final Color? background;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: background ?? AppTheme.crimson,
        borderRadius: BorderRadius.circular(size * 0.28),
      ),
      child: CustomPaint(
        painter: _LogoPainter(),
      ),
    );
  }
}

class _LogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final gold = Paint()
      ..color = AppTheme.goldSoft
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round;

    final w = size.width;
    final h = size.height;
    final cx = w / 2;

    // Caminho sinuoso (da base até a chama).
    gold.strokeWidth = w * 0.055;
    final path = Path()
      ..moveTo(w * 0.18, h * 0.92)
      ..cubicTo(w * 0.75, h * 0.88, w * 0.15, h * 0.78, w * 0.55, h * 0.70)
      ..cubicTo(w * 0.85, h * 0.64, w * 0.30, h * 0.58, cx, h * 0.52);
    canvas.drawPath(path, gold);

    // Chama (pequena gota de luz).
    final flame = Paint()
      ..color = AppTheme.gold
      ..style = PaintingStyle.fill;
    final flamePath = Path()
      ..moveTo(cx, h * 0.36)
      ..quadraticBezierTo(cx + w * 0.055, h * 0.44, cx, h * 0.50)
      ..quadraticBezierTo(cx - w * 0.055, h * 0.44, cx, h * 0.36);
    canvas.drawPath(flamePath, flame);

    // Cruz.
    final cross = Paint()
      ..color = AppTheme.goldSoft
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeWidth = w * 0.075;
    canvas.drawLine(Offset(cx, h * 0.08), Offset(cx, h * 0.34), cross);
    canvas.drawLine(
      Offset(cx - w * 0.13, h * 0.17),
      Offset(cx + w * 0.13, h * 0.17),
      cross,
    );
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

/// Wordmark estilizada e minimalista da Rede Católica.
///
/// "Rede" na cor base e "Católica" em dourado, com um filete em
/// gradiente dourado por baixo. Na versão clara (fundo escuro) a base
/// é branca e o destaque é o dourado claro; na versão escura (fundo
/// claro, como no cabeçalho flutuante) a base é azul-petróleo e o
/// destaque é o dourado escuro.
class RedeCatolicaWordmark extends StatelessWidget {
  const RedeCatolicaWordmark({
    super.key,
    this.fontSize = 22,
    this.color,
    this.accent,
    this.showRule = true,
  });

  final double fontSize;
  final Color? color;

  /// Cor de "Católica" (padrão: dourado claro).
  final Color? accent;
  final bool showRule;

  @override
  Widget build(BuildContext context) {
    final base = color ?? Colors.white;
    final accentColor = accent ?? AppTheme.goldSoft;
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        RichText(
          textAlign: TextAlign.center,
          text: TextSpan(
            style: TextStyle(
              fontFamily: 'Georgia',
              fontSize: fontSize,
              fontWeight: FontWeight.w600,
              color: base,
              letterSpacing: 0.2,
            ),
            children: [
              const TextSpan(text: 'Rede '),
              TextSpan(
                text: 'Católica',
                style: TextStyle(color: accentColor),
              ),
            ],
          ),
        ),
        if (showRule)
          Container(
            margin: const EdgeInsets.only(top: 2),
            height: 2,
            width: fontSize * 4.6,
            decoration: const BoxDecoration(
              gradient: AppTheme.goldGradient,
              borderRadius: BorderRadius.all(Radius.circular(1)),
            ),
          ),
      ],
    );
  }
}
