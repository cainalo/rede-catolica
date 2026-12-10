import 'package:flutter/material.dart';

import '../theme/app_theme.dart';
import 'logo.dart';

/// Cabeçalho flutuante com a logo e a wordmark da Rede Católica.
///
/// Substitui a barra superior tradicional do aplicativo: flutua sobre
/// o conteúdo, com fundo translúcido de papel, borda fina dourada e
/// sombra suave. A logo e a wordmark ficam centralizadas, com a versão
/// escura da wordmark (azul-petróleo e dourado escuro) para legibilidade
/// sobre o fundo claro.
///
/// Nas telas internas, [leading] recebe o botão de voltar e [trailing]
/// uma ação (por exemplo, favoritar), mantendo a marca centralizada.
///
/// O conteúdo das telas usa um preenchimento superior (veja
/// [floatingHeaderTopPadding]) para não ficar escondido atrás dele.
class FloatingHeader extends StatelessWidget {
  const FloatingHeader({super.key, this.leading, this.trailing});

  final Widget? leading;
  final Widget? trailing;

  /// Altura aproximada do cabeçalho (sem a área segura).
  static const double height = 58;

  /// Preenchimento superior que as telas devem usar para o conteúdo
  /// não ficar escondido atrás do cabeçalho flutuante.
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
          padding: const EdgeInsets.symmetric(horizontal: 8),
          decoration: BoxDecoration(
            color: AppTheme.paper.withValues(alpha: 0.88),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(
              color: AppTheme.gold.withValues(alpha: 0.45),
            ),
            boxShadow: [
              BoxShadow(
                color: AppTheme.wine.withValues(alpha: 0.12),
                blurRadius: 14,
                offset: const Offset(0, 4),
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
                  const SizedBox(width: 10),
                  const RedeCatolicaWordmark(
                    fontSize: 19,
                    color: AppTheme.crimson,
                    accent: AppTheme.goldDeep,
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

/// Botão circular discreto para o cabeçalho flutuante (voltar, favoritar).
class FloatingHeaderButton extends StatelessWidget {
  const FloatingHeaderButton({
    super.key,
    required this.icon,
    required this.onPressed,
    this.tooltip,
    this.color = AppTheme.crimson,
  });

  final IconData icon;
  final VoidCallback onPressed;
  final String? tooltip;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(icon, color: color, size: 22),
      tooltip: tooltip,
      onPressed: onPressed,
      style: IconButton.styleFrom(
        backgroundColor: AppTheme.paper,
        side: const BorderSide(color: Color(0xFFE4DCC8)),
      ),
    );
  }
}
