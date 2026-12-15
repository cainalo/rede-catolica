import 'package:flutter/material.dart';
import 'dart:ui';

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
      duration: const Duration(milliseconds: 340),
      curve: Curves.easeOutCubic,
      child: AnimatedOpacity(
        opacity: show ? 1 : 0,
        duration: const Duration(milliseconds: 240),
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
                ClipRRect(
                  borderRadius: BorderRadius.circular(40),
                  child: BackdropFilter(
                    filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
                    child: AnimatedContainer(
                      duration: const Duration(milliseconds: 220),
                      curve: Curves.easeOutCubic,
                      padding: EdgeInsets.symmetric(horizontal: visible ? 18 : 20, vertical: visible ? 10 : 9),
                      decoration: BoxDecoration(
                        color: AppTheme.card.withValues(alpha: visible ? 0.82 : 0.72),
                        borderRadius: BorderRadius.circular(40),
                        border: Border.all(color: AppTheme.gold.withValues(alpha: 0.56), width: 1),
                        boxShadow: [BoxShadow(color: Colors.black.withValues(alpha: 0.42), blurRadius: 26, offset: const Offset(0, 9)), BoxShadow(color: AppTheme.gold.withValues(alpha: 0.07), blurRadius: 18, spreadRadius: 1)],
                      ),
                      child: RedeCatolicaWordmark(
                        fontSize: 18,
                        color: AppTheme.lightModeEnabled
                            ? AppTheme.crimson
                            : AppTheme.goldLight,
                        accent: AppTheme.goldDeep,
                        showRule: false,
                      ),
                    ),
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
    this.color = AppTheme.goldSoft,
  });

  final IconData icon;
  final VoidCallback onPressed;
  final String? tooltip;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        icon,
        color: AppTheme.lightModeEnabled ? AppTheme.crimson : color,
        size: 20,
      ),
      tooltip: tooltip,
      onPressed: onPressed,
      style: IconButton.styleFrom(
        minimumSize: const Size(40, 40),
        maximumSize: const Size(40, 40),
        padding: EdgeInsets.zero,
        backgroundColor: AppTheme.glass.withValues(alpha: 0.92),
        side: BorderSide(
          color: AppTheme.gold.withValues(alpha: 0.56),
          width: 0.8,
        ),
        shape: const CircleBorder(),
        elevation: 3,
        shadowColor: AppTheme.wine.withValues(alpha: 0.12),
      ),
    );
  }
}
