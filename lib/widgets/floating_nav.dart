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
        padding: const EdgeInsets.fromLTRB(14, 0, 14, 5),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(42),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 14, sigmaY: 14),
            child: Container(
              height: 50,
              padding: const EdgeInsets.symmetric(horizontal: 5, vertical: 3),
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
        : (AppTheme.lightModeEnabled ? AppTheme.muted : Colors.white70);

    return Semantics(
      label: label,
      button: true,
      selected: selected,
      child: Tooltip(
        message: label,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(24),
            child: SizedBox(
              height: 44,
              child: Center(
                child: AnimatedScale(
                  scale: selected ? 1.06 : 1,
                  duration: const Duration(milliseconds: 200),
                  curve: Curves.easeOutCubic,
                  child: AppTabIconWidget(
                    icon: icon,
                    color: color,
                    size: 23,
                    selected: selected,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
