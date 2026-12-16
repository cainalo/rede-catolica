import 'package:flutter/material.dart';

/// Fundo fotográfico imersivo para leitura, oração e formação.
class ImmersiveBackdrop extends StatelessWidget {
  const ImmersiveBackdrop({
    super.key,
    required this.image,
    this.darkness = 0.80,
    this.alignment = Alignment.center,
  });

  final String image;
  final double darkness;
  final Alignment alignment;

  @override
  Widget build(BuildContext context) {
    final opacity = darkness.clamp(0.0, 1.0).toDouble();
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
              if (currentChild != null) currentChild,
            ],
          ),
          transitionBuilder: (child, animation) => FadeTransition(
            opacity: animation,
            child: child,
          ),
          child: Stack(
            key: ValueKey(image),
            fit: StackFit.expand,
            children: [
              Positioned.fill(
                child: Image.asset(
                  image,
                  fit: BoxFit.cover,
                  alignment: alignment,
                  errorBuilder: (_, _, _) =>
                      const ColoredBox(color: Color(0xFF120D13)),
                ),
              ),
              ColoredBox(color: Colors.black.withValues(alpha: opacity)),
              const DecoratedBox(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [
                      Color(0x77000000),
                      Colors.transparent,
                      Color(0x99000000),
                    ],
                    stops: [0, 0.45, 1],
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
