import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'logo.dart';

/// Cabeçalho translúcido com a marca centralizada e ações equilibradas.
class FloatingHeader extends StatelessWidget {
  const FloatingHeader({super.key, this.leading, this.trailing});

  final Widget? leading;
  final Widget? trailing;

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
        child: Container(
          height: height,
          padding: const EdgeInsets.symmetric(horizontal: 7),
          decoration: BoxDecoration(
            color: AppTheme.card.withValues(alpha: 0.93),
            borderRadius: BorderRadius.circular(18),
            border: Border.all(
              color: AppTheme.gold.withValues(alpha: 0.32),
              width: 0.9,
            ),
            boxShadow: [
              BoxShadow(
                color: AppTheme.wine.withValues(alpha: 0.09),
                blurRadius: 18,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: Stack(
            alignment: Alignment.center,
            children: [
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const RedeCatolicaLogo(size: 34),
                  const SizedBox(width: 9),
                  const RedeCatolicaWordmark(
                    fontSize: 18,
                    color: AppTheme.wine,
                    accent: AppTheme.goldDeep,
                    showRule: false,
                  ),
                ],
              ),
              if (leading != null)
                Positioned(left: 0, child: leading!),
              if (trailing != null)
                Positioned(right: 0, child: trailing!),
            ],
          ),
        ),
      ),
    );
  }
}

/// Ação circular consistente com o cabeçalho flutuante.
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
        backgroundColor: AppTheme.cream,
        side: const BorderSide(color: AppTheme.border, width: 0.8),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(13),
        ),
      ),
    );
  }
}
