import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Fundo fotográfico imersivo para leitura, oração e formação.
class ImmersiveBackdrop extends StatelessWidget {
  const ImmersiveBackdrop({
    super.key,
    required this.image,
    this.darkness = 0.80,
    this.lightImage = 'assets/images/capa-amanhecer.webp',
    this.lightDarkness = 0.08,
    this.alignment = Alignment.center,
  });

  final String image;
  final double darkness;
  final String? lightImage;
  final double lightDarkness;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final isLight = AppTheme.lightModeEnabled;
    final displayedImage = isLight ? (lightImage ?? image) : image;
    final opacity = (isLight ? lightDarkness : darkness)
        .clamp(0.0, 1.0)
        .toDouble();
    return Positioned.fill(
      child: IgnorePointer(
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 620),
          switchInCurve: Curves.easeOutCubic,
          switchOutCurve: Curves.easeInCubic,
          layoutBuilder: (currentChild, previousChildren) => Stack(
            fit: StackFit.expand,
            children: [
              ...previousChildren,
              ?currentChild,
            ],
          ),
          transitionBuilder: (child, animation) => FadeTransition(
            opacity: animation,
            child: child,
          ),
          child: Stack(
            key: ValueKey(displayedImage),
            fit: StackFit.expand,
            children: [
              Positioned.fill(
                child: Image.asset(
                  displayedImage,
                  fit: BoxFit.cover,
                  alignment: alignment,
                  errorBuilder: (_, _, _) =>
                      const ColoredBox(color: Color(0xFF120D13)),
                ),
              ),
              ColoredBox(
                color: (isLight ? Colors.white : Colors.black)
                    .withValues(alpha: opacity),
              ),
              DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: isLight
                        ? const [
                            Color(0x22FFF9EE),
                            Colors.transparent,
                            Color(0x44FFF9EE),
                          ]
                        : const [
                            Color(0x77000000),
                            Colors.transparent,
                            Color(0x99000000),
                          ],
                    stops: const [0, 0.45, 1],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// Texto editorial em serifada, justificado até a última linha.
class JustifiedLastLineText extends StatelessWidget {
  const JustifiedLastLineText(
    this.value, {
    super.key,
    required this.style,
    this.textAlign = TextAlign.justify,
  });

  final String value;
  final TextStyle style;
  final TextAlign textAlign;

  @override
  Widget build(BuildContext context) {
    final content = '${value.trimRight()}${String.fromCharCode(10)}';
    return Text(content, textAlign: textAlign, softWrap: true, style: style);
  }
}
