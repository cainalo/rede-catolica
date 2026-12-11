import 'package:flutter/material.dart';

/// Entrada discreta de lista: todos os itens ficam visíveis imediatamente,
/// sem cascata, transparência inicial ou temporizadores por posição.
/// A animação é apenas um pequeno deslocamento e ajuste de escala.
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
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: 1),
      duration: const Duration(milliseconds: 170),
      curve: Curves.easeOutCubic,
      child: child,
      builder: (context, progress, child) {
        return Transform.translate(
          offset: Offset(0, (1 - progress) * 7),
          child: Transform.scale(
            scale: 0.985 + (progress * 0.015),
            alignment: Alignment.center,
            child: child,
          ),
        );
      },
    );
  }
}
