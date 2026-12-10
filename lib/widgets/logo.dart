import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Símbolo vetorial da Rede Católica: arco da Igreja, cruz e livro aberto.
/// O desenho é feito em Canvas para permanecer nítido em qualquer escala.
class RedeCatolicaLogo extends StatelessWidget {
  const RedeCatolicaLogo({super.key, this.size = 40, this.background});

  final double size;
  final Color? background;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: size,
      child: DecoratedBox(
        decoration: BoxDecoration(
          color: background ?? AppTheme.wine,
          borderRadius: BorderRadius.circular(size * 0.22),
        ),
        child: CustomPaint(painter: _LogoPainter()),
      ),
    );
  }
}

class _LogoPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    canvas.save();
    canvas.scale(size.width / 256, size.height / 256);

    final inset = Paint()
      ..color = AppTheme.gold.withValues(alpha: 0.28)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5;
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(10, 10, 236, 236),
        const Radius.circular(48),
      ),
      inset,
    );

    final arch = Paint()
      ..color = AppTheme.goldSoft
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final archPath = Path()
      ..moveTo(67, 198)
      ..lineTo(67, 119)
      ..cubicTo(67, 80, 92, 51, 128, 36)
      ..cubicTo(164, 51, 189, 80, 189, 119)
      ..lineTo(189, 198);
    canvas.drawPath(archPath, arch);

    final cross = Paint()
      ..color = const Color(0xFFF5E8C7)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(128, 72), const Offset(128, 160), cross);
    canvas.drawLine(const Offset(103, 101), const Offset(153, 101), cross);

    final book = Paint()
      ..color = AppTheme.gold
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4.5
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round;
    final bookPath = Path()
      ..moveTo(80, 175)
      ..cubicTo(98, 167, 114, 169, 128, 180)
      ..cubicTo(142, 169, 158, 167, 176, 175)
      ..lineTo(176, 199)
      ..cubicTo(158, 191, 142, 193, 128, 204)
      ..cubicTo(114, 193, 98, 191, 80, 199)
      ..close();
    canvas.drawPath(bookPath, book);
    canvas.drawLine(const Offset(128, 180), const Offset(128, 204), book);

    final page = Paint()
      ..color = AppTheme.goldSoft
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2
      ..strokeCap = StrokeCap.round;
    final leftPage = Path()
      ..moveTo(91, 184)
      ..cubicTo(103, 181, 113, 183, 120, 188);
    final rightPage = Path()
      ..moveTo(165, 184)
      ..cubicTo(153, 181, 143, 183, 136, 188);
    canvas.drawPath(leftPage, page);
    canvas.drawPath(rightPage, page);
    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _LogoPainter oldDelegate) => false;
}

/// Wordmark tipográfica com contraste entre bordô e ouro antigo.
/// O SVG correspondente, em assets/brand, é a versão vetorial exportável.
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
  final Color? accent;
  final bool showRule;

  @override
  Widget build(BuildContext context) {
    final base = color ?? Colors.white;
    final highlight = accent ?? AppTheme.goldSoft;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        RichText(
          maxLines: 1,
          softWrap: false,
          textAlign: TextAlign.center,
          text: TextSpan(
            style: TextStyle(
              fontFamily: 'Georgia',
              fontSize: fontSize,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.35,
              height: 1.05,
              color: base,
            ),
            children: [
              const TextSpan(text: 'Rede '),
              TextSpan(
                text: 'Católica',
                style: TextStyle(color: highlight),
              ),
            ],
          ),
        ),
        if (showRule)
          Container(
            margin: const EdgeInsets.only(top: 5),
            height: 1.5,
            width: fontSize * 3.2,
            decoration: BoxDecoration(
              color: highlight,
              borderRadius: BorderRadius.circular(2),
            ),
          ),
      ],
    );
  }
}
