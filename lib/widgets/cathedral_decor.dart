import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class CathedralBackdrop extends StatelessWidget {
  const CathedralBackdrop({super.key});
  @override
  Widget build(BuildContext context) => const Positioned.fill(
    child: IgnorePointer(child: CustomPaint(painter: _CathedralBackdropPainter())),
  );
}

class _CathedralBackdropPainter extends CustomPainter {
  const _CathedralBackdropPainter();
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = AppTheme.goldDeep.withValues(alpha: 0.065)..style = PaintingStyle.stroke..strokeWidth = 1.0;
    for (final side in [0, 1]) {
      canvas.save();
      if (side == 1) { canvas.translate(size.width, 0); canvas.scale(-1, 1); }
      for (var i = 0; i < 3; i++) {
        final x = 8.0 + i * 14;
        final path = Path()..moveTo(x, 255)..lineTo(x, 115)
          ..cubicTo(x, 62, x + 18, 28, x + 45, 9)
          ..cubicTo(x + 72, 28, x + 90, 62, x + 90, 115)
          ..lineTo(x + 90, 255);
        canvas.drawPath(path, paint);
      }
      canvas.restore();
    }
    final rosette = Paint()..color = AppTheme.goldDeep.withValues(alpha: 0.048)..style = PaintingStyle.stroke..strokeWidth = 0.9;
    canvas.save();
    canvas.translate(size.width - 34, size.height * 0.56);
    for (var i = 0; i < 8; i++) {
      canvas.save(); canvas.rotate(i * math.pi / 4);
      canvas.drawOval(Rect.fromCenter(center: const Offset(0, -18), width: 17, height: 34), rosette);
      canvas.restore();
    }
    canvas.drawCircle(Offset.zero, 8, rosette);
    canvas.restore();

    // Ramos de canto quase imperceptíveis enriquecem o papel sem disputar
    // atenção com títulos, retratos ou texto corrido.
    final corner = Paint()
      ..color = AppTheme.goldDeep.withValues(alpha: 0.055)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.85
      ..strokeCap = StrokeCap.round;
    for (final side in [0, 1]) {
      canvas.save();
      canvas.translate(side == 0 ? 12 : size.width - 12, size.height - 16);
      canvas.scale(side == 0 ? 1 : -1, 1);
      final vine = Path()
        ..moveTo(0, 0)
        ..cubicTo(18, -12, 27, -27, 23, -43)
        ..cubicTo(20, -56, 7, -59, 3, -49)
        ..cubicTo(0, -41, 9, -38, 14, -45)
        ..moveTo(7, -19)
        ..cubicTo(20, -22, 30, -14, 33, -4)
        ..moveTo(18, -32)
        ..cubicTo(28, -36, 37, -33, 41, -25);
      canvas.drawPath(vine, corner);
      canvas.restore();
    }

    // Traceria lateral: pequenos arcos ogivais e rosáceas ao longo da página.
    // A decoração permanece junto às margens para não competir com a leitura.
    final tracery = Paint()
      ..color = AppTheme.goldDeep.withValues(alpha: 0.052)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.85
      ..strokeCap = StrokeCap.round;
    final nodes = <double>[
      size.height * 0.18,
      size.height * 0.50,
      size.height * 0.82,
    ];
    for (final side in [0, 1]) {
      final x = side == 0 ? 21.0 : size.width - 21.0;
      canvas.save();
      canvas.translate(x, 0);
      for (final y in nodes) {
        canvas.save();
        canvas.translate(0, y);
        final arch = Path()
          ..moveTo(-13, 30)
          ..lineTo(-13, 0)
          ..cubicTo(-13, -19, -5, -31, 0, -37)
          ..cubicTo(5, -31, 13, -19, 13, 0)
          ..lineTo(13, 30)
          ..moveTo(-7, 22)
          ..lineTo(-7, 2)
          ..cubicTo(-7, -10, -2, -19, 0, -22)
          ..cubicTo(2, -19, 7, -10, 7, 2)
          ..lineTo(7, 22);
        canvas.drawPath(arch, tracery);
        for (var petal = 0; petal < 4; petal++) {
          canvas.save();
          canvas.rotate(petal * math.pi / 2);
          canvas.drawOval(
            Rect.fromCenter(center: const Offset(0, -4), width: 5, height: 9),
            tracery,
          );
          canvas.restore();
        }
        canvas.drawCircle(Offset.zero, 2.2, tracery);
        canvas.restore();
      }
      final rail = Path()
        ..moveTo(0, size.height * 0.10)
        ..lineTo(0, size.height * 0.90)
        ..moveTo(-4, size.height * 0.10)
        ..lineTo(-4, size.height * 0.90)
        ..moveTo(4, size.height * 0.10)
        ..lineTo(4, size.height * 0.90);
      canvas.drawPath(rail, tracery);
      canvas.restore();
    }

    final rose = Paint()
      ..color = AppTheme.goldDeep.withValues(alpha: 0.034)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.85;
    for (final side in [0, 1]) {
      canvas.save();
      canvas.translate(side == 0 ? 13 : size.width - 13, size.height * 0.69);
      for (var i = 0; i < 8; i++) {
        canvas.save();
        canvas.rotate(i * math.pi / 4);
        canvas.drawOval(
          Rect.fromCenter(center: const Offset(0, -13), width: 12, height: 26),
          rose,
        );
        canvas.restore();
      }
      canvas.drawCircle(Offset.zero, 4.2, rose);
      canvas.restore();
    }
  }
  @override
  bool shouldRepaint(covariant _CathedralBackdropPainter oldDelegate) => false;
}

class CathedralHero extends StatelessWidget {
  const CathedralHero({
    super.key, required this.image, required this.eyebrow, required this.title,
    this.subtitle, this.footer, this.detail, this.height = 252,
    this.accent = AppTheme.goldSoft, this.alignment = Alignment.center,
  });
  final String image, eyebrow, title;
  final String? subtitle, footer, detail;
  final double height;
  final Color accent;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
    child: Container(
      height: height, padding: const EdgeInsets.all(1.2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(27),
        border: Border.all(color: AppTheme.gold.withValues(alpha: 0.82)),
        boxShadow: [BoxShadow(color: AppTheme.wine.withValues(alpha: 0.19), blurRadius: 24, offset: const Offset(0, 10))],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25.5),
        child: Stack(fit: StackFit.expand, children: [
          TweenAnimationBuilder<double>(
            tween: Tween(begin: 1.07, end: 1),
            duration: const Duration(milliseconds: 1050),
            curve: Curves.easeOutCubic,
            builder: (context, scale, child) => Transform(
              alignment: Alignment.center,
              transform: Matrix4.identity()..setEntry(3, 2, 0.001)..rotateX(0.012),
              child: Transform.scale(scale: scale, child: child),
            ),
            child: Image.asset(image, fit: BoxFit.cover, alignment: alignment,
              errorBuilder: (_, _, _) => const ColoredBox(color: AppTheme.wine)),
          ),
          ColoredBox(color: AppTheme.wine.withValues(alpha: 0.74)),
          Positioned(right: -18, top: -24, child: CustomPaint(
            size: const Size(190, 190), painter: _RoseWindowPainter(accent: accent),
          )),
          Positioned.fill(child: IgnorePointer(child: CustomPaint(painter: _FiligreePainter(color: accent)))),
          Positioned(left: 15, right: 15, top: 13, bottom: 13, child: DecoratedBox(
            decoration: BoxDecoration(
              border: Border.all(color: accent.withValues(alpha: 0.28), width: 0.65),
              borderRadius: BorderRadius.circular(16),
            ),
          )),
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 20, 22, 18),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(children: [
                  Container(width: 6, height: 6, decoration: BoxDecoration(
                    color: accent, shape: BoxShape.circle,
                    boxShadow: [BoxShadow(color: accent.withValues(alpha: 0.7), blurRadius: 9)],
                  )),
                  const SizedBox(width: 9),
                  Expanded(child: Text(eyebrow.toUpperCase(), maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: accent, fontSize: 9.5, fontWeight: FontWeight.w900, letterSpacing: 1.9))),
                  if (detail != null && detail!.isNotEmpty)
                    Text(detail!.toUpperCase(), style: TextStyle(
                      color: accent.withValues(alpha: 0.94), fontSize: 8.2,
                      fontWeight: FontWeight.w800, letterSpacing: 1,
                    )),
                ]),
                Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
                  Text(title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(
                    fontFamily: 'Georgia', fontSize: 29, height: 1.05,
                    fontWeight: FontWeight.w600, color: Colors.white,
                    shadows: [Shadow(color: Color(0x66000000), blurRadius: 12, offset: Offset(0, 2))],
                  )),
                  if (subtitle != null && subtitle!.isNotEmpty) ...[
                    const SizedBox(height: 9),
                    Text(subtitle!, maxLines: 3, overflow: TextOverflow.ellipsis,
                      style: TextStyle(color: Colors.white.withValues(alpha: 0.9), fontSize: 12.3, height: 1.42)),
                  ],
                ]),
                Row(children: [
                  Expanded(child: Text(footer ?? 'REDE CATÓLICA', maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: TextStyle(color: accent.withValues(alpha: 0.96), fontSize: 9, fontWeight: FontWeight.w800, letterSpacing: 1.15))),
                  Icon(Icons.auto_awesome, color: accent.withValues(alpha: 0.92), size: 17),
                ]),
              ],
            ),
          ),
        ]),
      ),
    ),
  );
}

class CathedralImageTile extends StatelessWidget {
  const CathedralImageTile({
    super.key, required this.image, required this.title, this.kicker,
    this.width = 132, this.height = 166, this.onTap, this.alignment = Alignment.center,
    this.subtleOrnaments = false,
  });
  final String image, title;
  final String? kicker;
  final double width, height;
  final VoidCallback? onTap;
  final Alignment alignment;
  final bool subtleOrnaments;
  @override
  Widget build(BuildContext context) => SizedBox(
    width: width, height: height,
    child: Container(
      padding: const EdgeInsets.all(1),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(21),
        border: Border.all(color: AppTheme.gold.withValues(alpha: 0.78)),
        boxShadow: [BoxShadow(color: AppTheme.wine.withValues(alpha: 0.13), blurRadius: 12, offset: const Offset(0, 5))],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20),
        child: Material(
          color: AppTheme.wine,
          child: InkWell(
            onTap: onTap,
            child: Stack(fit: StackFit.expand, children: [
              Image.asset(image, fit: BoxFit.cover, alignment: alignment,
                errorBuilder: (_, _, _) => const ColoredBox(color: AppTheme.wine)),
              ColoredBox(color: subtleOrnaments ? const Color(0x1835111C) : const Color(0x3435111C)),
              const DecoratedBox(decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter, end: Alignment.bottomCenter,
                  colors: [Color(0x00000000), Color(0x1A000000), Color(0xD9000000)],
                  stops: [0, 0.48, 1],
                ),
              )),
              Positioned.fill(child: IgnorePointer(child: CustomPaint(
                painter: _FiligreePainter(
                  color: AppTheme.goldSoft.withValues(alpha: 0.9),
                  inset: 8,
                  scale: subtleOrnaments ? 0.38 : 0.66,
                  opacity: subtleOrnaments ? 0.30 : 0.46,
                  strokeWidth: subtleOrnaments ? 0.7 : 0.9,
                ),
              ))),
              Positioned(left: 11, right: 9, bottom: 12, child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (kicker != null) Text(kicker!.toUpperCase(), maxLines: 1, overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: AppTheme.goldSoft, fontSize: 7.5, fontWeight: FontWeight.w900, letterSpacing: 1.2)),
                  const SizedBox(height: 4),
                  Text(title, maxLines: 2, overflow: TextOverflow.ellipsis,
                    style: const TextStyle(color: Colors.white, fontFamily: 'Georgia', fontSize: 15, height: 1.05, fontWeight: FontWeight.w600)),
                ],
              )),
              if (!subtleOrnaments)
                Positioned(top: 9, right: 9, child: Icon(Icons.auto_awesome, color: AppTheme.goldSoft.withValues(alpha: 0.72), size: 13)),
            ]),
          ),
        ),
      ),
    ),
  );
}

class CathedralGlassPanel extends StatelessWidget {
  const CathedralGlassPanel({
    super.key, required this.child,
    this.padding = const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
    this.radius = 30, this.tint,
  });
  final Widget child;
  final EdgeInsetsGeometry padding;
  final double radius;
  final Color? tint;
  @override
  Widget build(BuildContext context) => ClipRRect(
    borderRadius: BorderRadius.circular(radius),
    child: BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
      child: Container(
        padding: padding,
        decoration: BoxDecoration(
          color: (tint ?? AppTheme.card).withValues(alpha: 0.78),
          borderRadius: BorderRadius.circular(radius),
          border: Border.all(color: AppTheme.gold.withValues(alpha: 0.48), width: 1),
          boxShadow: [BoxShadow(color: AppTheme.wine.withValues(alpha: 0.1), blurRadius: 20, offset: const Offset(0, 7))],
        ),
        child: child,
      ),
    ),
  );
}

class CathedralRule extends StatelessWidget {
  const CathedralRule({super.key, this.width = 138});
  final double width;
  @override
  Widget build(BuildContext context) => SizedBox(
    width: width, height: 18,
    child: Row(children: [
      Expanded(child: _line()), const SizedBox(width: 7),
      const CustomPaint(size: Size(20, 18), painter: _QuatrefoilPainter()),
      const SizedBox(width: 7), Expanded(child: _line()),
    ]),
  );
  Widget _line() => Container(height: 1, decoration: BoxDecoration(
    color: AppTheme.gold.withValues(alpha: 0.72),
    boxShadow: [BoxShadow(color: AppTheme.gold.withValues(alpha: 0.18), blurRadius: 4)],
  ));
}

class _QuatrefoilPainter extends CustomPainter {
  const _QuatrefoilPainter();
  @override
  void paint(Canvas canvas, Size size) {
    final stroke = Paint()..color = AppTheme.goldDeep.withValues(alpha: 0.84)..style = PaintingStyle.stroke..strokeWidth = 1;
    final fill = Paint()..color = AppTheme.gold.withValues(alpha: 0.24);
    final center = Offset(size.width / 2, size.height / 2);
    for (var i = 0; i < 4; i++) {
      canvas.save(); canvas.translate(center.dx, center.dy); canvas.rotate(i * math.pi / 2);
      final rect = Rect.fromCenter(center: const Offset(0, -4.1), width: 5.2, height: 8.2);
      canvas.drawOval(rect, fill); canvas.drawOval(rect, stroke); canvas.restore();
    }
    canvas.drawCircle(center, 1.7, fill); canvas.drawCircle(center, 1.7, stroke);
  }
  @override
  bool shouldRepaint(covariant _QuatrefoilPainter oldDelegate) => false;
}

class _RoseWindowPainter extends CustomPainter {
  const _RoseWindowPainter({required this.accent});
  final Color accent;
  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final stroke = Paint()..color = accent.withValues(alpha: 0.3)..style = PaintingStyle.stroke..strokeWidth = 1.1;
    final softFill = Paint()..color = accent.withValues(alpha: 0.045)..style = PaintingStyle.fill;
    canvas.drawCircle(center, 70, stroke); canvas.drawCircle(center, 57, stroke); canvas.drawCircle(center, 25, stroke);
    for (var i = 0; i < 12; i++) {
      canvas.save(); canvas.translate(center.dx, center.dy); canvas.rotate(i * math.pi / 6);
      canvas.drawLine(const Offset(0, -24), const Offset(0, -69), stroke);
      final petal = Rect.fromCenter(center: const Offset(0, -44), width: 13, height: 37);
      canvas.drawOval(petal, softFill); canvas.drawOval(petal, stroke); canvas.restore();
    }
    canvas.drawCircle(center, 10, softFill); canvas.drawCircle(center, 10, stroke);
  }
  @override
  bool shouldRepaint(covariant _RoseWindowPainter oldDelegate) => oldDelegate.accent != accent;
}

class _FiligreePainter extends CustomPainter {
  const _FiligreePainter({
    required this.color,
    this.inset = 18,
    this.scale = 1,
    this.opacity = 0.72,
    this.strokeWidth = 1,
  });
  final Color color;
  final double inset;
  final double scale;
  final double opacity;
  final double strokeWidth;
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..color = color.withValues(alpha: opacity)..style = PaintingStyle.stroke..strokeWidth = strokeWidth..strokeCap = StrokeCap.round;
    final leafPaint = Paint()..color = color.withValues(alpha: opacity * 0.32)..style = PaintingStyle.fill;
    void corner({required bool right, required bool bottom}) {
      canvas.save();
      canvas.translate(right ? size.width - inset : inset, bottom ? size.height - inset : inset);
      canvas.scale(right ? -1 : 1, bottom ? -1 : 1);
      canvas.scale(scale);
      final path = Path()
        ..moveTo(0, 43)..cubicTo(0, 17, 10, 3, 31, 0)
        ..cubicTo(48, -2, 57, 11, 48, 22)..cubicTo(42, 30, 29, 25, 32, 17)
        ..cubicTo(34, 11, 42, 12, 44, 17)..moveTo(3, 31)
        ..cubicTo(17, 34, 23, 45, 20, 56)..cubicTo(18, 65, 8, 68, 3, 60)
        ..moveTo(24, 5)..cubicTo(27, 16, 22, 22, 13, 24)
        ..moveTo(9, 45)..cubicTo(22, 42, 31, 48, 34, 60);
      canvas.drawPath(path, paint);
      final leaf = Path()..moveTo(11, 21)..cubicTo(15, 8, 27, 8, 31, 13)..cubicTo(28, 25, 19, 28, 11, 21)..close();
      canvas.drawPath(leaf, leafPaint); canvas.drawPath(leaf, paint);
      canvas.drawCircle(const Offset(4, 4), 2, leafPaint);
      canvas.restore();
    }
    corner(right: false, bottom: false); corner(right: true, bottom: false);
    corner(right: false, bottom: true); corner(right: true, bottom: true);
  }
  @override
  bool shouldRepaint(covariant _FiligreePainter oldDelegate) =>
      oldDelegate.color != color ||
      oldDelegate.inset != inset ||
      oldDelegate.scale != scale ||
      oldDelegate.opacity != opacity ||
      oldDelegate.strokeWidth != strokeWidth;
}
