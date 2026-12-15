import 'package:flutter/material.dart';

/// Entrada cinematográfica de conteúdo: opacidade, profundidade e deslocamento
/// suave revelam os elementos sem uma cascata agressiva.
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
    final duration = Duration(
      milliseconds: 420 + (index < 0 ? 0 : index > 3 ? 135 : index * 45),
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
            offset: Offset(0, (1 - progress) * 16),
            child: Transform.scale(
              scale: 0.972 + (progress * 0.028),
              alignment: Alignment.center,
              child: child,
            ),
          ),
        );
      },
    );
  }
}
