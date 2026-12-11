import 'package:flutter/material.dart';

/// Retrato vetorial de reserva para santos cuja iconografia não foi
/// incorporada ao pacote. É uma representação simbólica, não uma
/// reconstrução histórica da aparência física do santo.
class SaintPortraitPlaceholder extends StatelessWidget {
  const SaintPortraitPlaceholder({
    super.key,
    required this.name,
    this.compact = false,
  });

  final String name;
  final bool compact;

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: const Color(0xFFF0E5D2),
      child: CustomPaint(
        painter: _SaintPortraitPainter(),
        child: const SizedBox.expand(),
      ),
    );
  }
}

class _SaintPortraitPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    if (size.isEmpty) return;
    canvas.save();
    canvas.scale(size.width / 400, size.height / 560);

    final background = Paint()..color = const Color(0xFFF0E5D2);
    canvas.drawRect(const Rect.fromLTWH(0, 0, 400, 560), background);

    final fineLine = Paint()
      ..color = const Color(0xFFB48A46).withValues(alpha: 0.45)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;
    canvas.drawCircle(const Offset(200, 170), 115, fineLine);

    final halo = Paint()
      ..color = const Color(0xFFC6A25D).withValues(alpha: 0.34)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 12;
    canvas.drawCircle(const Offset(200, 165), 95, halo);

    final robe = Paint()..color = const Color(0xFF671C2A);
    final robePath = Path()
      ..moveTo(70, 560)
      ..cubicTo(78, 426, 105, 365, 154, 342)
      ..lineTo(246, 342)
      ..cubicTo(295, 365, 322, 426, 330, 560)
      ..close();
    canvas.drawPath(robePath, robe);

    final robeEdge = Paint()
      ..color = const Color(0xFFD2AD68)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8;
    canvas.drawPath(
      Path()
        ..moveTo(100, 560)
        ..cubicTo(114, 431, 138, 382, 180, 356)
        ..moveTo(300, 560)
        ..cubicTo(286, 431, 262, 382, 220, 356),
      robeEdge,
    );

    final neck = Paint()..color = const Color(0xFFB97859);
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        const Rect.fromLTWH(170, 285, 60, 82),
        const Radius.circular(16),
      ),
      neck,
    );

    final face = Paint()..color = const Color(0xFFDDAA82);
    canvas.drawOval(
      const Rect.fromCenter(
        center: Offset(200, 223),
        width: 112,
        height: 152,
      ),
      face,
    );

    final shadow = Paint()..color = const Color(0xFFB97859).withValues(alpha: 0.55);
    canvas.drawOval(
      const Rect.fromLTWH(146, 210, 16, 62),
      shadow,
    );
    canvas.drawOval(
      const Rect.fromLTWH(238, 210, 16, 62),
      shadow,
    );

    final mitre = Paint()..color = const Color(0xFFF1E6C9);
    final mitrePath = Path()
      ..moveTo(142, 175)
      ..lineTo(165, 55)
      ..quadraticBezierTo(200, 22, 235, 55)
      ..lineTo(258, 175)
      ..close();
    canvas.drawPath(mitrePath, mitre);

    final mitreTrim = Paint()
      ..color = const Color(0xFFB18B4F)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 7;
    canvas.drawPath(mitrePath, mitreTrim);
    canvas.drawLine(const Offset(200, 43), const Offset(200, 165), mitreTrim);
    canvas.drawCircle(const Offset(200, 95), 9, robe);

    final beard = Paint()..color = const Color(0xFFECE5D6);
    final beardPath = Path()
      ..moveTo(145, 235)
      ..quadraticBezierTo(148, 296, 200, 335)
      ..quadraticBezierTo(252, 296, 255, 235)
      ..quadraticBezierTo(231, 260, 200, 252)
      ..quadraticBezierTo(169, 260, 145, 235)
      ..close();
    canvas.drawPath(beardPath, beard);

    final hair = Paint()..color = const Color(0xFFEEE7D9);
    canvas.drawArc(
      const Rect.fromLTWH(132, 142, 136, 144),
      3.14,
      3.14,
      false,
      Paint()
        ..color = const Color(0xFFEEE7D9)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 15,
    );
    canvas.drawOval(const Rect.fromLTWH(132, 195, 18, 54), hair);
    canvas.drawOval(const Rect.fromLTWH(250, 195, 18, 54), hair);

    final line = Paint()
      ..color = const Color(0xFF694B3B)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(166, 210), const Offset(188, 210), line);
    canvas.drawLine(const Offset(212, 210), const Offset(234, 210), line);
    canvas.drawCircle(const Offset(178, 220), 3, line);
    canvas.drawCircle(const Offset(222, 220), 3, line);
    canvas.drawLine(const Offset(200, 224), const Offset(194, 250), line);
    canvas.drawLine(const Offset(187, 265), const Offset(213, 265), line);

    final collar = Paint()..color = const Color(0xFFF3EBD8);
    final collarPath = Path()
      ..moveTo(150, 328)
      ..lineTo(200, 378)
      ..lineTo(250, 328)
      ..lineTo(230, 315)
      ..lineTo(200, 340)
      ..lineTo(170, 315)
      ..close();
    canvas.drawPath(collarPath, collar);
    canvas.drawPath(collarPath, robeEdge);

    final cross = Paint()
      ..color = const Color(0xFFC6A25D)
      ..strokeWidth = 7
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(const Offset(200, 390), const Offset(200, 470), cross);
    canvas.drawLine(const Offset(176, 414), const Offset(224, 414), cross);

    final lowerBorder = Paint()
      ..color = const Color(0xFFB48A46)
      ..strokeWidth = 3
      ..style = PaintingStyle.stroke;
    canvas.drawArc(
      const Rect.fromLTWH(82, 435, 236, 190),
      3.2,
      3.0,
      false,
      lowerBorder,
    );

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _SaintPortraitPainter oldDelegate) => false;
}
