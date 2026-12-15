import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import '../theme/app_theme.dart';

class CathedralBackdrop extends StatefulWidget {
  const CathedralBackdrop({super.key});

  @override
  State<CathedralBackdrop> createState() => _CathedralBackdropState();
}

class _CathedralBackdropState extends State<CathedralBackdrop>
    with SingleTickerProviderStateMixin {
  late final AnimationController _atmosphere;

  @override
  void initState() {
    super.initState();
    _atmosphere = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 720),
    )..forward();
  }

  @override
  void dispose() {
    _atmosphere.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => Positioned.fill(
    child: IgnorePointer(
      child: RepaintBoundary(
        child: Stack(
          fit: StackFit.expand,
          children: [
            const CustomPaint(painter: _CathedralBackdropPainter()),
            RepaintBoundary(
              child: CustomPaint(
                painter: _CathedralAtmospherePainter(_atmosphere),
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

class _CathedralBackdropPainter extends CustomPainter {
  const _CathedralBackdropPainter();

  @override
  void paint(Canvas canvas, Size size) {
    final bounds = Offset.zero & size;

    // No modo claro, a luz repousa sobre pergaminho aquecido; no escuro,
    // preserva o campo carvão-vinho da experiência noturna.
    final light = AppTheme.lightModeEnabled;
    canvas.drawRect(bounds, Paint()..color = AppTheme.paper);
    final crownGradient = light
        ? const RadialGradient(
            center: Alignment(0.12, -0.9),
            radius: 1.15,
            colors: [
              Color(0x24C9A64B),
              Color(0x147D273D),
              Colors.transparent,
            ],
            stops: [0, 0.42, 1],
          )
        : const RadialGradient(
            center: Alignment(0.12, -0.9),
            radius: 1.15,
            colors: [
              Color(0x5576263F),
              Color(0x2226101D),
              Colors.transparent,
            ],
            stops: [0, 0.42, 1],
          );
    final crownGlow = Paint()..shader = crownGradient.createShader(bounds);
    canvas.drawRect(bounds, crownGlow);

    final sideGradient = light
        ? const RadialGradient(
            center: Alignment(1.0, -0.18),
            radius: 0.9,
            colors: [
              Color(0x1BC9A64B),
              Color(0x0D9A344B),
              Colors.transparent,
            ],
            stops: [0, 0.34, 1],
          )
        : const RadialGradient(
            center: Alignment(1.0, -0.18),
            radius: 0.9,
            colors: [
              Color(0x1F9D7740),
              Color(0x1276263F),
              Colors.transparent,
            ],
            stops: [0, 0.34, 1],
          );
    final sideGlow = Paint()..shader = sideGradient.createShader(bounds);
    canvas.drawRect(bounds, sideGlow);

    // Estampa damascena repetida por toda a página: medalhões, pétalas,
    // losangos, folhas e volutas. A tinta ganha um pouco mais de presença
    // nas bordas e permanece ligeiramente mais leve atrás do texto.
    final outline = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.9
      ..strokeCap = StrokeCap.round
      ..strokeJoin = StrokeJoin.round
      ..isAntiAlias = true;
    final fill = Paint()
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    final fine = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.7
      ..strokeCap = StrokeCap.round
      ..isAntiAlias = true;

    void drawMedallion(double x, double y, double edgeStrength, bool alternate) {
      outline.color = AppTheme.goldDeep.withValues(
        alpha: 0.048 + edgeStrength * 0.022,
      );
      fill.color = AppTheme.goldDeep.withValues(
        alpha: 0.014 + edgeStrength * 0.008,
      );
      fine.color = AppTheme.goldDeep.withValues(
        alpha: 0.030 + edgeStrength * 0.014,
      );

      canvas.save();
      canvas.translate(x, y);
      if (alternate) canvas.rotate(math.pi / 8);

      final outer = Path()
        ..moveTo(0, -29)
        ..cubicTo(11, -28, 24, -13, 27, 0)
        ..cubicTo(24, 13, 11, 28, 0, 29)
        ..cubicTo(-11, 28, -24, 13, -27, 0)
        ..cubicTo(-24, -13, -11, -28, 0, -29)
        ..close();
      final inner = Path()
        ..moveTo(0, -20)
        ..lineTo(18, 0)
        ..lineTo(0, 20)
        ..lineTo(-18, 0)
        ..close();
      canvas.drawPath(outer, outline);
      canvas.drawPath(inner, fine);

      // Oito pétalas formam uma pequena rosácea central.
      for (var petal = 0; petal < 8; petal++) {
        canvas.save();
        canvas.rotate(petal * math.pi / 4);
        final petalRect = Rect.fromCenter(
          center: const Offset(0, -13),
          width: 8,
          height: 16,
        );
        canvas.drawOval(petalRect, fill);
        canvas.drawOval(petalRect, outline);
        canvas.restore();
      }

      canvas.drawCircle(Offset.zero, 4.2, fill);
      canvas.drawCircle(Offset.zero, 4.2, outline);
      canvas.drawCircle(Offset.zero, 1.4, outline);

      // Volutas em quatro direções, como folhas de uma estampa antiga.
      final scroll = Path()
        ..moveTo(0, 3)
        ..cubicTo(-9, 7, -18, 2, -19, -7)
        ..cubicTo(-20, -16, -11, -21, -6, -15)
        ..cubicTo(-2, -10, -8, -6, -11, -10)
        ..moveTo(-2, 12)
        ..cubicTo(-12, 17, -17, 25, -14, 28);
      for (var arm = 0; arm < 4; arm++) {
        canvas.save();
        canvas.rotate(arm * math.pi / 2);
        canvas.drawPath(scroll, fine);
        canvas.restore();
      }

      // Pequenas folhas preenchidas dão densidade sem formar uma mancha.
      for (var leaf = 0; leaf < 4; leaf++) {
        canvas.save();
        canvas.rotate(leaf * math.pi / 2 + math.pi / 4);
        final leafPath = Path()
          ..moveTo(0, -23)
          ..cubicTo(-7, -31, -5, -37, 0, -39)
          ..cubicTo(5, -37, 7, -31, 0, -23)
          ..close();
        canvas.drawPath(leafPath, fill);
        canvas.drawPath(leafPath, outline);
        canvas.restore();
      }

      // Pérolas nas pontas dos losangos reforçam o ritmo da malha.
      for (final point in const [
        Offset(0, -25),
        Offset(25, 0),
        Offset(0, 25),
        Offset(-25, 0),
      ]) {
        canvas.drawCircle(point, 1.35, fill);
        canvas.drawCircle(point, 1.35, outline);
      }
      canvas.restore();
    }

    // Malha alternada e contínua: cobre a folha inteira, não apenas os cantos.
    const stepX = 66.0;
    const stepY = 78.0;
    final rows = (size.height / stepY).ceil() + 2;
    final columns = (size.width / stepX).ceil() + 2;
    for (var row = -1; row < rows; row++) {
      final y = -8.0 + row * stepY;
      final stagger = row.isOdd ? stepX / 2 : 0.0;
      for (var column = -1; column < columns; column++) {
        final x = -16.0 + column * stepX + stagger;
        final double distanceToEdge = math
            .max(0.0, math.min(x, size.width - x))
            .toDouble();
        final double edgeStrength = (1.0 -
                math.min(1.0, distanceToEdge / (size.width * 0.42)))
            .toDouble();
        drawMedallion(x, y, edgeStrength, (row + column).isOdd);
      }
    }

    // Filetes duplos e pequenas ogivas enquadram a estampa como papel de
    // guarda de um manuscrito, mantendo a mesma linguagem em todas as telas.
    final border = Paint()
      ..color = AppTheme.goldDeep.withValues(alpha: 0.075)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.8;
    canvas.drawLine(const Offset(5, 0), Offset(5, size.height), border);
    canvas.drawLine(Offset(size.width - 5, 0), Offset(size.width - 5, size.height), border);
    canvas.drawLine(const Offset(9, 0), Offset(9, size.height), border);
    canvas.drawLine(Offset(size.width - 9, 0), Offset(size.width - 9, size.height), border);

    final archPaint = Paint()
      ..color = AppTheme.goldDeep.withValues(alpha: 0.065)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 0.85
      ..strokeCap = StrokeCap.round;
    for (final side in [0, 1]) {
      final x = side == 0 ? 17.0 : size.width - 17.0;
      for (var y = 38.0; y < size.height + 100; y += 156) {
        canvas.save();
        canvas.translate(x, y);
        final arch = Path()
          ..moveTo(-8, 29)
          ..lineTo(-8, 0)
          ..cubicTo(-8, -14, -3, -24, 0, -29)
          ..cubicTo(3, -24, 8, -14, 8, 0)
          ..lineTo(8, 29);
        canvas.drawPath(arch, archPaint);
        canvas.drawCircle(Offset.zero, 2.2, archPaint);
        canvas.restore();
      }
    }
  }

  @override
  bool shouldRepaint(covariant _CathedralBackdropPainter oldDelegate) =>
      false;
}

class _CathedralAtmospherePainter extends CustomPainter {
  _CathedralAtmospherePainter(this.atmosphere) : super(repaint: atmosphere);

  final Animation<double> atmosphere;

  @override
  void paint(Canvas canvas, Size size) {
    final phase = atmosphere.value * math.pi * 2;
    final bounds = Offset.zero & size;

    final movingGlow = Paint()
      ..shader = RadialGradient(
        center: Alignment(
          0.42 + math.sin(phase) * 0.16,
          -0.66 + math.cos(phase * 0.7) * 0.08,
        ),
        radius: 1.12,
        colors: [
          (AppTheme.lightModeEnabled ? AppTheme.goldDeep : AppTheme.crimson)
              .withValues(alpha: AppTheme.lightModeEnabled ? 0.055 : 0.13),
          AppTheme.goldPatina.withValues(
            alpha: AppTheme.lightModeEnabled ? 0.025 : 0.035,
          ),
          Colors.transparent,
        ],
        stops: const [0, 0.38, 1],
      ).createShader(bounds);
    canvas.drawRect(bounds, movingGlow);

    // Três feixes suaves oscilam lentamente sobre a arquitetura.
    for (var ray = 0; ray < 3; ray++) {
      final drift = math.sin(phase + ray * 1.7) * 13;
      final x = size.width * (0.24 + ray * 0.25) + drift;
      final beam = Path()
        ..moveTo(x - 5, 0)
        ..lineTo(x + 8, 0)
        ..lineTo(x + size.width * 0.12, size.height * 0.62)
        ..lineTo(x - size.width * 0.035, size.height * 0.62)
        ..close();
      final beamPaint = Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [
            AppTheme.goldLight.withValues(
              alpha: AppTheme.lightModeEnabled ? 0.022 : 0.035,
            ),
            AppTheme.gold.withValues(
              alpha: AppTheme.lightModeEnabled ? 0.008 : 0.012,
            ),
            Colors.transparent,
          ],
        ).createShader(
          Rect.fromLTWH(x - 8, 0, size.width * 0.16, size.height * 0.62),
        );
      canvas.drawPath(beam, beamPaint);
    }

    // Poeira dourada muito discreta, suspensa no campo de luz.
    for (var mote = 0; mote < 18; mote++) {
      final seed = mote * 2.399;
      final x = (0.08 + ((mote * 37) % 83) / 100) * size.width;
      final travel = (atmosphere.value + mote * 0.071) % 1.0;
      final y = (0.08 + travel * 0.76) * size.height;
      final pulse = 0.35 + 0.65 * ((math.sin(phase + seed) + 1) / 2);
      final motePaint = Paint()
        ..color = AppTheme.goldLight.withValues(
          alpha: (AppTheme.lightModeEnabled ? 0.07 : 0.10) * pulse,
        );
      canvas.drawCircle(
        Offset(x + math.sin(phase + seed) * 4, y),
        0.7 + pulse * 0.65,
        motePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _CathedralAtmospherePainter oldDelegate) =>
      oldDelegate.atmosphere != atmosphere;
}

class CathedralHero extends StatefulWidget {
  const CathedralHero({
    super.key,
    required this.image,
    required this.eyebrow,
    required this.title,
    this.subtitle,
    this.footer,
    this.detail,
    this.height = 252,
    this.accent = AppTheme.goldSoft,
    this.alignment = Alignment.center,
  });

  final String image, eyebrow, title;
  final String? subtitle, footer, detail;
  final double height;
  final Color accent;
  final Alignment alignment;

  @override
  State<CathedralHero> createState() => _CathedralHeroState();
}

class _CathedralHeroState extends State<CathedralHero>
    with SingleTickerProviderStateMixin {
  late final AnimationController _camera;

  @override
  void initState() {
    super.initState();
    _camera = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 860),
    )..forward();
  }

  @override
  void dispose() {
    _camera.dispose();
    super.dispose();
  }

  void _openImmersiveScene() {
    showGeneralDialog<void>(
      context: context,
      barrierDismissible: true,
      barrierLabel: 'Fechar experiência visual',
      barrierColor: const Color(0xE908060C),
      transitionDuration: const Duration(milliseconds: 460),
      pageBuilder: (dialogContext, animation, secondaryAnimation) {
        return _ImmersiveHeroScene(
          image: widget.image,
          eyebrow: widget.eyebrow,
          title: widget.title,
          subtitle: widget.subtitle,
          footer: widget.footer,
          accent: widget.accent,
          alignment: widget.alignment,
        );
      },
      transitionBuilder: (dialogContext, animation, secondaryAnimation, child) {
        final curved = CurvedAnimation(
          parent: animation,
          curve: Curves.easeInOutCubic,
          reverseCurve: Curves.easeInCubic,
        );
        return FadeTransition(
          opacity: curved,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.94, end: 1).animate(curved),
            child: child,
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) => GestureDetector(
    behavior: HitTestBehavior.opaque,
    onTap: _openImmersiveScene,
    child: Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
    child: Container(
      height: widget.height,
      padding: const EdgeInsets.all(1.2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(27),
        border: Border.all(color: widget.accent.withValues(alpha: 0.88)),
        boxShadow: [
          BoxShadow(
            color: AppTheme.wine.withValues(alpha: 0.62),
            blurRadius: 30,
            offset: const Offset(0, 13),
          ),
          BoxShadow(
            color: widget.accent.withValues(alpha: 0.09),
            blurRadius: 26,
            spreadRadius: 1,
          ),
        ],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(25.5),
        child: Stack(
          fit: StackFit.expand,
          children: [
            AnimatedBuilder(
              animation: _camera,
              child: Image.asset(
                widget.image,
                fit: BoxFit.cover,
                alignment: widget.alignment,
                errorBuilder: (_, _, _) =>
                    const ColoredBox(color: AppTheme.wine),
              ),
              builder: (context, image) {
                final movement = Curves.easeInOutSine.transform(_camera.value);
                return Transform(
                  alignment: Alignment.center,
                  transform: Matrix4.identity()
                    ..setEntry(3, 2, 0.0012)
                    ..rotateX(math.sin(movement * math.pi * 2) * 0.009)
                    ..rotateY(math.cos(movement * math.pi * 2) * 0.012)
                    ..translate(-7 + movement * 14, -5 + movement * 10),
                  child: Transform.scale(
                    scale: 1.045 + movement * 0.025,
                    child: image,
                  ),
                );
              },
            ),
            ColoredBox(
              color: AppTheme.wine.withValues(alpha: 0.33),
            ),
            const Positioned.fill(
              child: DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0x24000000),
                      Color(0x17000000),
                      Color(0xD90B0710),
                    ],
                    stops: [0, 0.42, 1],
                  ),
                ),
              ),
            ),
            Positioned(
              right: -18,
              top: -24,
              child: CustomPaint(
                size: const Size(190, 190),
                painter: _RoseWindowPainter(accent: widget.accent),
              ),
            ),
            Positioned(
              right: -62,
              top: -68,
              child: Container(
                width: 225,
                height: 225,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      widget.accent.withValues(alpha: 0.15),
                      widget.accent.withValues(alpha: 0.035),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
            Positioned.fill(
              child: IgnorePointer(
                child: CustomPaint(
                  painter: _FiligreePainter(color: widget.accent),
                ),
              ),
            ),
            Positioned(
              left: 15,
              right: 15,
              top: 13,
              bottom: 13,
              child: DecoratedBox(
                decoration: BoxDecoration(
                  border: Border.all(
                    color: widget.accent.withValues(alpha: 0.34),
                    width: 0.65,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(22, 20, 22, 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      Container(
                        width: 6,
                        height: 6,
                        decoration: BoxDecoration(
                          color: widget.accent,
                          shape: BoxShape.circle,
                          boxShadow: [
                            BoxShadow(
                              color: widget.accent.withValues(alpha: 0.85),
                              blurRadius: 11,
                              spreadRadius: 1,
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 9),
                      Expanded(
                        child: Text(
                          widget.eyebrow.toUpperCase(),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: widget.accent,
                            fontSize: 9.5,
                            fontWeight: FontWeight.w900,
                            letterSpacing: 1.9,
                          ),
                        ),
                      ),
                      if (widget.detail != null && widget.detail!.isNotEmpty)
                        Text(
                          widget.detail!.toUpperCase(),
                          style: TextStyle(
                            color: widget.accent.withValues(alpha: 0.94),
                            fontSize: 8.2,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1,
                          ),
                        ),
                    ],
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        widget.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: const TextStyle(
                          fontFamily: 'Georgia',
                          fontSize: 29,
                          height: 1.05,
                          fontWeight: FontWeight.w600,
                          color: Colors.white,
                          shadows: [
                            Shadow(
                              color: Color(0xAA000000),
                              blurRadius: 16,
                              offset: Offset(0, 3),
                            ),
                          ],
                        ),
                      ),
                      if (widget.subtitle != null &&
                          widget.subtitle!.isNotEmpty) ...[
                        const SizedBox(height: 9),
                        Text(
                          widget.subtitle!,
                          maxLines: 3,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.94),
                            fontSize: 12.3,
                            height: 1.42,
                          ),
                        ),
                      ],
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          widget.footer ?? 'REDE CATÓLICA',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            color: widget.accent.withValues(alpha: 0.98),
                            fontSize: 9,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.15,
                          ),
                        ),
                      ),
                      Icon(
                        Icons.auto_awesome,
                        color: widget.accent.withValues(alpha: 0.96),
                        size: 17,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ),
    ),
  );
}

class _ImmersiveHeroScene extends StatelessWidget {
  const _ImmersiveHeroScene({
    required this.image,
    required this.eyebrow,
    required this.title,
    required this.accent,
    this.subtitle,
    this.footer,
    this.alignment = Alignment.center,
  });

  final String image;
  final String eyebrow;
  final String title;
  final String? subtitle;
  final String? footer;
  final Color accent;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.sizeOf(context);
    return Scaffold(
      backgroundColor: const Color(0xFF09070C),
      body: Stack(
        fit: StackFit.expand,
        children: [
          InteractiveViewer(
            minScale: 1,
            maxScale: 2.4,
            boundaryMargin: const EdgeInsets.all(120),
            clipBehavior: Clip.none,
            child: SizedBox(
              width: size.width,
              height: size.height,
              child: Image.asset(
                image,
                fit: BoxFit.cover,
                alignment: alignment,
                errorBuilder: (_, _, _) =>
                    const ColoredBox(color: AppTheme.wine),
              ),
            ),
          ),
          const Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  colors: [
                    Color(0xA609070C),
                    Color(0x1609070C),
                    Color(0x3309070C),
                    Color(0xF209070C),
                  ],
                  stops: [0, 0.24, 0.48, 1],
                ),
              ),
            ),
          ),
          Positioned(
            right: -80,
            top: 70,
            child: IgnorePointer(
              child: Container(
                width: 290,
                height: 290,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: RadialGradient(
                    colors: [
                      accent.withValues(alpha: 0.19),
                      accent.withValues(alpha: 0.045),
                      Colors.transparent,
                    ],
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Align(
              alignment: Alignment.topRight,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Material(
                  color: AppTheme.glass.withValues(alpha: 0.94),
                  shape: const CircleBorder(
                    side: BorderSide(color: AppTheme.border),
                  ),
                  child: IconButton(
                    tooltip: 'Fechar experiência',
                    onPressed: () => Navigator.of(context).pop(),
                    icon: const Icon(Icons.close_rounded),
                    color: AppTheme.goldSoft,
                  ),
                ),
              ),
            ),
          ),
          SafeArea(
            child: Align(
              alignment: Alignment.bottomCenter,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(22, 44, 22, 16),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          width: 7,
                          height: 7,
                          decoration: BoxDecoration(
                            color: accent,
                            shape: BoxShape.circle,
                            boxShadow: [
                              BoxShadow(
                                color: accent.withValues(alpha: 0.7),
                                blurRadius: 12,
                              ),
                            ],
                          ),
                        ),
                        const SizedBox(width: 9),
                        Expanded(
                          child: Text(
                            eyebrow.toUpperCase(),
                            style: TextStyle(
                              color: accent,
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 2,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    Text(
                      title,
                      style: const TextStyle(
                        color: Colors.white,
                        fontFamily: 'Georgia',
                        fontWeight: FontWeight.w600,
                        fontSize: 36,
                        height: 1.04,
                        shadows: [
                          Shadow(color: Colors.black87, blurRadius: 18),
                        ],
                      ),
                    ),
                    if (subtitle != null && subtitle!.isNotEmpty) ...[
                      const SizedBox(height: 12),
                      Text(
                        subtitle!,
                        style: const TextStyle(
                          color: Color(0xFFE4DCE5),
                          fontSize: 15,
                          height: 1.55,
                        ),
                      ),
                    ],
                    const SizedBox(height: 14),
                    Row(
                      children: [
                        Icon(Icons.pan_tool_alt_rounded,
                            color: accent, size: 16),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Text(
                            'Arraste para explorar · aproxime para observar',
                            style: TextStyle(
                              color: Color(0xFFC5B8C7),
                              fontSize: 11,
                              letterSpacing: 0.2,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 10),
                    Container(
                      height: 1,
                      color: accent.withValues(alpha: 0.38),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      footer ?? 'REDE CATÓLICA',
                      style: TextStyle(
                        color: accent,
                        fontSize: 9,
                        fontWeight: FontWeight.w800,
                        letterSpacing: 1.5,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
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
