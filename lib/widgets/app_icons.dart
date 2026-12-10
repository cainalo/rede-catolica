import 'package:flutter/material.dart';

/// Ícones próprios da Rede Católica, desenhados em código.
///
/// Um ícone por aba: Feed (casa com coração), Comunidades (pessoas),
/// Estudo (livro aberto), Oração (chama) e Perfil (pessoa).
/// Desenhados com traços simples, em uma só cor, para ficarem
/// legíveis em qualquer tamanho.
enum AppTabIcon { feed, communities, study, prayer, profile }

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
      case AppTabIcon.feed:
        // Casa.
        final roof = Path()
          ..moveTo(w * 0.08, h * 0.52)
          ..lineTo(w * 0.5, h * 0.12)
          ..lineTo(w * 0.92, h * 0.52);
        canvas.drawPath(roof, paint);
        final body = Path()
          ..moveTo(w * 0.2, h * 0.48)
          ..lineTo(w * 0.2, h * 0.88)
          ..lineTo(w * 0.8, h * 0.88)
          ..lineTo(w * 0.8, h * 0.48);
        canvas.drawPath(body, paint);
        if (selected) {
          // Coração no centro quando selecionado.
          canvas.drawCircle(Offset(w * 0.5, h * 0.68), w * 0.06, fill);
        }
      case AppTabIcon.communities:
        // Três pessoas.
        canvas.drawCircle(Offset(w * 0.5, h * 0.32), w * 0.13, paint);
        canvas.drawCircle(Offset(w * 0.2, h * 0.4), w * 0.1, paint);
        canvas.drawCircle(Offset(w * 0.8, h * 0.4), w * 0.1, paint);
        final middle = Path()
          ..moveTo(w * 0.32, h * 0.88)
          ..arcTo(
            Rect.fromCircle(center: Offset(w * 0.5, h * 0.88), radius: w * 0.18),
            3.1416,
            3.1416,
            false,
          );
        canvas.drawPath(middle, paint);
        final left = Path()
          ..moveTo(w * 0.06, h * 0.88)
          ..arcTo(
            Rect.fromCircle(center: Offset(w * 0.2, h * 0.88), radius: w * 0.14),
            3.1416,
            3.1416,
            false,
          );
        canvas.drawPath(left, paint);
        final right = Path()
          ..moveTo(w * 0.66, h * 0.88)
          ..arcTo(
            Rect.fromCircle(center: Offset(w * 0.8, h * 0.88), radius: w * 0.14),
            3.1416,
            3.1416,
            false,
          );
        canvas.drawPath(right, paint);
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
