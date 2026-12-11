import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'logo.dart';

/// Cabeçalho flutuante: ações recolhem na rolagem, mas a wordmark
/// permanece como assinatura discreta no topo.
class FloatingHeader extends StatelessWidget {
  const FloatingHeader({
    super.key,
    this.leading,
    this.trailing,
    this.visible = true,
    this.showWordmark = true,
  });

  final Widget? leading;
  final Widget? trailing;
  final bool visible;
  final bool showWordmark;

  static const double height = 60;
  static const double topPadding = 112;

  Widget _action(Widget child, bool show) {
    return AnimatedSlide(
      offset: show ? Offset.zero : const Offset(0, -0.65),
      duration: const Duration(milliseconds: 220),
      curve: Curves.easeOutCubic,
      child: AnimatedOpacity(
        opacity: show ? 1 : 0,
        duration: const Duration(milliseconds: 160),
        child: IgnorePointer(ignoring: !show, child: child),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 15,
      right: 15,
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: height,
          child: Stack(
            alignment: Alignment.center,
            children: [
              if (showWordmark)
                AnimatedContainer(
                  duration: const Duration(milliseconds: 220),
                  curve: Curves.easeOutCubic,
                  padding: EdgeInsets.symmetric(
                    horizontal: visible ? 17 : 19,
                    vertical: visible ? 10 : 9,
                  ),
                  decoration: BoxDecoration(
                    color: AppTheme.card.withValues(
                      alpha: visible ? 0.96 : 0.90,
                    ),
                    borderRadius: BorderRadius.circular(40),
                    border: Border.all(
                      color: AppTheme.gold.withValues(alpha: 0.30),
                      width: 0.8,
                    ),
                    boxShadow: [
                      BoxShadow(
                        color: AppTheme.wine.withValues(alpha: 0.10),
                        blurRadius: 18,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: const RedeCatolicaWordmark(
                    fontSize: 18,
                    color: AppTheme.wine,
                    accent: AppTheme.goldDeep,
                    showRule: false,
                  ),
                ),
              if (leading != null)
                Positioned(left: 0, top: 10, child: _action(leading!, visible)),
              if (trailing != null)
                Positioned(right: 0, top: 10, child: _action(trailing!, visible)),
            ],
          ),
        ),
      ),
    );
  }
}

/// Ações circulares, equilibradas e discretas nas extremidades.
class FloatingHeaderButton extends StatelessWidget {
  const FloatingHeaderButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.tooltip,
    this.color = AppTheme.wine,
  });

  final IconData icon;
  final VoidCallback onPressed;
  final String? tooltip;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(icon, color: color, size: 20),
      tooltip: tooltip,
      onPressed: onPressed,
      style: IconButton.styleFrom(
        minimumSize: const Size(40, 40),
        maximumSize: const Size(40, 40),
        padding: EdgeInsets.zero,
        backgroundColor: AppTheme.card.withValues(alpha: 0.96),
        side: BorderSide(
          color: AppTheme.gold.withValues(alpha: 0.32),
          width: 0.8,
        ),
        shape: const CircleBorder(),
        elevation: 3,
        shadowColor: AppTheme.wine.withValues(alpha: 0.12),
      ),
    );
  }
}
