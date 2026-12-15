import 'dart:ui';

import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'app_icons.dart';

/// Barra inferior em formato de cápsula, com fundo translúcido,
/// borda integralmente arredondada e seleção discreta.
class FloatingNavBar extends StatelessWidget {
  const FloatingNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  final int currentIndex;
  final ValueChanged<int> onTap;

  static const _labels = ['Hoje', 'Bíblia', 'Estudo', 'Oração', 'Santos'];
  static const _icons = [
    AppTabIcon.today,
    AppTabIcon.bible,
    AppTabIcon.study,
    AppTabIcon.prayer,
    AppTabIcon.saints,
  ];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: const EdgeInsets.fromLTRB(14, 0, 14, 10),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(42),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 7),
              decoration: BoxDecoration(
                color: AppTheme.lightModeEnabled
                    ? AppTheme.card.withValues(alpha: 0.96)
                    : AppTheme.wine.withValues(alpha: 0.94),
                borderRadius: BorderRadius.circular(42),
                border: Border.all(
                  color: AppTheme.gold.withValues(alpha: 0.58),
                  width: 0.85,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.wine.withValues(
                      alpha: AppTheme.lightModeEnabled ? 0.09 : 0.22,
                    ),
                    blurRadius: 28,
                    offset: const Offset(0, 9),
                  ),
                ],
              ),
              child: Row(
                children: [
                  for (var i = 0; i < _labels.length; i++)
                    Expanded(
                      child: _NavItem(
                        label: _labels[i],
                        icon: _icons[i],
                        selected: i == currentIndex,
                        onTap: () => onTap(i),
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NavItem extends StatelessWidget {
  const _NavItem({
    required this.label,
    required this.icon,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final AppTabIcon icon;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final color = selected
        ? (AppTheme.lightModeEnabled ? AppTheme.crimson : AppTheme.goldSoft)
        : (AppTheme.lightModeEnabled
            ? AppTheme.muted
            : Colors.white.withValues(alpha: 0.82));

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(32),
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 320),
          curve: Curves.easeOutCubic,
          padding: const EdgeInsets.symmetric(horizontal: 1, vertical: 8),
          decoration: BoxDecoration(
            color: selected
                ? (AppTheme.lightModeEnabled
                    ? AppTheme.gold.withValues(alpha: 0.16)
                    : Colors.white.withValues(alpha: 0.12))
                : Colors.transparent,
            borderRadius: BorderRadius.circular(32),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              AnimatedScale(
                scale: selected ? 1.08 : 1,
                duration: const Duration(milliseconds: 210),
                curve: Curves.easeOutCubic,
                child: AppTabIconWidget(
                  icon: icon,
                  color: color,
                  size: 22,
                  selected: selected,
                ),
              ),
              const SizedBox(height: 4),
              FittedBox(
                fit: BoxFit.scaleDown,
                child: Text(
                  label,
                  maxLines: 1,
                  softWrap: false,
                  style: TextStyle(
                    fontSize: 10.5,
                    height: 1,
                    fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
                    letterSpacing: 0.05,
                    color: color,
                  ),
                ),
              ),
              const SizedBox(height: 3),
              AnimatedContainer(
                duration: const Duration(milliseconds: 210),
                width: selected ? 7 : 0,
                height: 5,
                decoration: BoxDecoration(
                  color: AppTheme.lightModeEnabled
                      ? AppTheme.goldDeep
                      : AppTheme.gold,
                  borderRadius: BorderRadius.circular(5),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
