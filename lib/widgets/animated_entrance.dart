import 'package:flutter/material.dart';

/// Entrada de conteúdo com linguagem de motion consistente:
/// opacidade, deslocamento curto e escala contida.
class AnimatedEntrance extends StatelessWidget {
  const AnimatedEntrance({
    super.key,
    required this.index,
    required this.child,
    this.delayStep = Duration.zero,
    this.maxDelay = Duration.zero,
  });

  final int index;
  final Widget child;
  final Duration delayStep;
  final Duration maxDelay;

  @override
  Widget build(BuildContext context) {
    if (MediaQuery.of(context).disableAnimations) return child;

    final safeIndex = index.clamp(0, 5).toInt();
    final requestedStagger = delayStep * safeIndex;
    final stagger = requestedStagger > maxDelay ? maxDelay : requestedStagger;
    final duration = Duration(
      milliseconds: 360 + stagger.inMilliseconds + safeIndex * 30,
    );

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: duration,
      curve: Curves.easeInOutCubic,
      child: child,
      builder: (context, progress, child) {
        return Opacity(
          opacity: progress,
          child: Transform.translate(
            offset: Offset(0, (1 - progress) * 14),
            child: Transform.scale(
              scale: 0.978 + (progress * 0.022),
              alignment: Alignment.center,
              child: child,
            ),
          ),
        );
      },
    );
  }
}
