import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'logo.dart';

/// Cabeçalho composto por três superfícies independentes:
/// a assinatura visual no centro e as ações nas extremidades.
class FloatingHeader extends StatelessWidget {
  const FloatingHeader({
    super.key,
    this.leading,
    this.trailing,
    this.visible = true,
  });

  final Widget? leading;
  final Widget? trailing;
  final bool visible;

  static const double height = 58;
  static const double topPadding = 112;

  @override
  Widget build(BuildContext context) {
    return Positioned(
      top: 0,
      left: 16,
      right: 16,
      child: SafeArea(
        bottom: false,
        child: SizedBox(
          height: height,
          child: AnimatedSlide(
            offset: visible ? Offset.zero : const Offset(0, -1.25),
            duration: const Duration(milliseconds: 240),
            curve: Curves.easeOutCubic,
            child: AnimatedOpacity(
              opacity: visible ? 1 : 0,
              duration: const Duration(milliseconds: 180),
              child: IgnorePointer(
                ignoring: !visible,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppTheme.card.withValues(alpha: 0.96),
                        borderRadius: BorderRadius.circular(17),
                        border: Border.all(
                          color: AppTheme.gold.withValues(alpha: 0.34),
                          width: 0.9,
                        ),
                        boxShadow: [
                          BoxShadow(
                            color: AppTheme.wine.withValues(alpha: 0.10),
                            blurRadius: 16,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: const Padding(
                        padding: EdgeInsets.symmetric(
                          horizontal: 11,
                          vertical: 7,
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            RedeCatolicaLogo(size: 32),
                            SizedBox(width: 8),
                            RedeCatolicaWordmark(
                              fontSize: 17,
                              color: AppTheme.wine,
                              accent: AppTheme.goldDeep,
                              showRule: false,
                            ),
                          ],
                        ),
                      ),
                    ),
                    if (leading != null)
                      Positioned(left: 0, top: 9, child: leading!),
                    if (trailing != null)
                      Positioned(right: 0, top: 9, child: trailing!),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Ação circular consistente com as superfícies flutuantes do cabeçalho.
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
      icon: Icon(icon, color: color, size: 21),
      tooltip: tooltip,
      onPressed: onPressed,
      style: IconButton.styleFrom(
        minimumSize: const Size(40, 40),
        maximumSize: const Size(40, 40),
        padding: EdgeInsets.zero,
        backgroundColor: AppTheme.card.withValues(alpha: 0.96),
        side: BorderSide(
          color: AppTheme.gold.withValues(alpha: 0.34),
          width: 0.9,
        ),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(14),
        ),
        elevation: 3,
        shadowColor: AppTheme.wine.withValues(alpha: 0.10),
      ),
    );
  }
}
