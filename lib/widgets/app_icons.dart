import 'package:flutter/material.dart';

/// Ícones próprios da Rede Católica, desenhados em código.
///
/// Um ícone por aba: Hoje (calendário), Bíblia (livro com cruz),
/// Estudo (livro aberto), Oração (chama) e Santos (pessoa com auréola).
/// Desenhados com traços simples, em uma só cor, para ficarem
/// legíveis em qualquer tamanho.
enum AppTabIcon { today, bible, study, prayer, saints, profile }

class AppTabIconWidget extends StatelessWidget {
  const AppTabIconWidget({
    super.key,
    required this.icon,
    required this.color,
    this.size = 24,
    this.selected = false,
  });

  final AppTabIcon icon;
  final Color color;
  final double size;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    return CustomPaint(
      size: Size(size, size),
      painter: _TabIconPainter(icon, color, selected),
    );
  }
}

class _TabIconPainter extends CustomPainter {
  _TabIconPainter(this.icon, this.color, this.selected);

  final AppTabIcon icon;
  final Color color;
  final bool selected;

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.stroke
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..strokeWidth = size.width * 0.09;
    final fill = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    final w = size.width;
    final h = size.height;

    switch (icon) {
      case AppTabIcon.today:
        // Calendário.
        final rect = RRect.fromRectAndRadius(
          Rect.fromLTWH(w * 0.12, h * 0.2, w * 0.76, h * 0.7),
          Radius.circular(w * 0.08),
        );
        canvas.drawRRect(rect, paint);
        canvas.drawLine(
          Offset(w * 0.12, h * 0.38),
          Offset(w * 0.88, h * 0.38),
          paint,
        );
        canvas.drawLine(
          Offset(w * 0.32, h * 0.08),
          Offset(w * 0.32, h * 0.28),
          paint,
        );
        canvas.drawLine(
          Offset(w * 0.68, h * 0.08),
          Offset(w * 0.68, h * 0.28),
          paint,
        );
        if (selected) {
          canvas.drawCircle(Offset(w * 0.5, h * 0.62), w * 0.09, fill);
        }
      case AppTabIcon.bible:
        // Livro com cruz.
        final book = Path()
          ..moveTo(w * 0.14, h * 0.14)
          ..lineTo(w * 0.86, h * 0.14)
          ..lineTo(w * 0.86, h * 0.86)
          ..lineTo(w * 0.14, h * 0.86)
          ..close();
        canvas.drawPath(book, paint);
        canvas.drawLine(
          Offset(w * 0.32, h * 0.14),
          Offset(w * 0.32, h * 0.86),
          paint,
        );
        // Cruz dourada no centro da capa.
        final crossPaint = Paint()
          ..color = color
          ..style = PaintingStyle.stroke
          ..strokeCap = StrokeCap.round
          ..strokeWidth = size.width * 0.11;
        canvas.drawLine(
          Offset(w * 0.6, h * 0.3),
          Offset(w * 0.6, h * 0.68),
          crossPaint,
        );
        canvas.drawLine(
          Offset(w * 0.48, h * 0.42),
          Offset(w * 0.72, h * 0.42),
          crossPaint,
        );
      case AppTabIcon.saints:
        // Pessoa com auréola.
        canvas.drawCircle(Offset(w * 0.5, h * 0.4), w * 0.15, paint);
        final shoulders = Path()
          ..moveTo(w * 0.2, h * 0.9)
          ..arcTo(
            Rect.fromCircle(center: Offset(w * 0.5, h * 0.9), radius: w * 0.3),
            3.1416,
            3.1416,
            false,
          );
        canvas.drawPath(shoulders, paint);
        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(w * 0.5, h * 0.12),
            width: w * 0.4,
            height: h * 0.1,
          ),
          paint,
        );
      case AppTabIcon.study:
        // Livro aberto.
        final book = Path()
          ..moveTo(w * 0.08, h * 0.2)
          ..quadraticBezierTo(w * 0.3, h * 0.12, w * 0.5, h * 0.22)
          ..quadraticBezierTo(w * 0.7, h * 0.12, w * 0.92, h * 0.2)
          ..lineTo(w * 0.92, h * 0.82)
          ..quadraticBezierTo(w * 0.7, h * 0.74, w * 0.5, h * 0.84)
          ..quadraticBezierTo(w * 0.3, h * 0.74, w * 0.08, h * 0.82)
          ..close();
        canvas.drawPath(book, paint);
        canvas.drawLine(
          Offset(w * 0.5, h * 0.22),
          Offset(w * 0.5, h * 0.84),
          paint,
        );
      case AppTabIcon.prayer:
        // Chama.
        final flame = Path()
          ..moveTo(w * 0.5, h * 0.08)
          ..quadraticBezierTo(w * 0.78, h * 0.38, w * 0.72, h * 0.62)
          ..quadraticBezierTo(w * 0.68, h * 0.86, w * 0.5, h * 0.9)
          ..quadraticBezierTo(w * 0.32, h * 0.86, w * 0.28, h * 0.62)
          ..quadraticBezierTo(w * 0.24, h * 0.42, w * 0.5, h * 0.08);
        canvas.drawPath(flame, paint);
        if (selected) {
          final inner = Path()
            ..moveTo(w * 0.5, h * 0.42)
            ..quadraticBezierTo(w * 0.62, h * 0.58, w * 0.58, h * 0.7)
            ..quadraticBezierTo(w * 0.54, h * 0.78, w * 0.5, h * 0.78)
            ..quadraticBezierTo(w * 0.42, h * 0.7, w * 0.5, h * 0.42);
          canvas.drawPath(inner, fill);
        }
      case AppTabIcon.profile:
        // Pessoa.
        canvas.drawCircle(Offset(w * 0.5, h * 0.32), w * 0.16, paint);
        final shoulders = Path()
          ..moveTo(w * 0.18, h * 0.9)
          ..arcTo(
            Rect.fromCircle(center: Offset(w * 0.5, h * 0.9), radius: w * 0.32),
            3.1416,
            3.1416,
            false,
          );
        canvas.drawPath(shoulders, paint);
    }
  }

  @override
  bool shouldRepaint(covariant _TabIconPainter oldDelegate) =>
      oldDelegate.icon != icon ||
      oldDelegate.color != color ||
      oldDelegate.selected != selected;
}
