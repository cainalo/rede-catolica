import 'package:flutter/material.dart';

import 'motion.dart';

/// Entrada animada escalonada para itens de lista.
///
/// O item surge com fade + leve subida, com atraso proporcional ao
/// índice, criando o efeito de cascata nas listas do app. O atraso é
/// limitado (no máximo 420 ms) para os últimos itens não demorarem
/// demais, e o efeito acontece só no carregamento inicial da tela.
class AnimatedEntrance extends StatefulWidget {
  const AnimatedEntrance({
    super.key,
    required this.index,
    required this.child,
    this.delayStep = const Duration(milliseconds: 60),
    this.maxDelay = const Duration(milliseconds: 420),
  });

  final int index;
  final Widget child;
  final Duration delayStep;
  final Duration maxDelay;

  @override
  State<AnimatedEntrance> createState() => _AnimatedEntranceState();
}

class _AnimatedEntranceState extends State<AnimatedEntrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _fade;
  late final Animation<Offset> _slide;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 450),
    );
    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeOut);
    _slide = Tween<Offset>(
      begin: const Offset(0, 0.18),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Motion.standard));
    final delay = widget.delayStep * widget.index;
    final capped =
        delay > widget.maxDelay ? widget.maxDelay : delay;
    Future.delayed(capped, () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return FadeTransition(
      opacity: _fade,
      child: SlideTransition(position: _slide, child: widget.child),
    );
  }
}
