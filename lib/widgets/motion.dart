import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

/// Tokens de movimento do aplicativo.
///
/// Referências pesquisadas (2025–2026): motion como sistema — poucas
/// curvas e durações consistentes; micro-interações de 100–150 ms;
/// transições de componente de 200–300 ms; transições de página de
/// 300–400 ms; Hero/shared-element para continuidade espacial;
/// entradas escalonadas só no carregamento inicial, com atraso
/// limitado; e contenção — o movimento aqui é sereno e reverente,
/// nunca agitado, a serviço da liturgia e da leitura.
class Motion {
  /// Micro-interação (toque, favoritar): rápida e discreta.
  static const Duration micro = Duration(milliseconds: 150);

  /// Transição de componente (cartão, indicador): 200–300 ms.
  static const Duration component = Duration(milliseconds: 280);

  /// Transição de página / Hero: 300–400 ms.
  static const Duration page = Duration(milliseconds: 350);

  /// Entrada escalonada de lista: passo entre itens.
  static const Duration staggerStep = Duration(milliseconds: 60);

  /// Curva padrão: suave, com leve aceleração no fim.
  static const Curve standard = Curves.easeOutCubic;

  /// Curva de retorno (mola suave) para micro-interações.
  static const Curve springy = Curves.easeOutBack;
}

/// Barra de progresso animada: o valor desliza suavemente em vez de
/// saltar, com trilha creme e preenchimento dourado.
class AnimatedProgressBar extends StatelessWidget {
  const AnimatedProgressBar({
    super.key,
    required this.value,
    this.height = 6,
  });

  final double value;
  final double height;

  @override
  Widget build(BuildContext context) {
    return TweenAnimationBuilder<double>(
      tween: Tween<double>(begin: 0, end: value),
      duration: const Duration(milliseconds: 600),
      curve: Motion.standard,
      builder: (context, animatedValue, _) {
        return ClipRRect(
          borderRadius: BorderRadius.circular(4),
          child: LinearProgressIndicator(
            value: animatedValue,
            backgroundColor: AppTheme.gold.withValues(alpha: 0.2),
            color: AppTheme.gold,
            minHeight: height,
          ),
        );
      },
    );
  }
}

/// Botão de favoritar com micro-interação: ao tocar, o ícone dá um
/// pequeno salto (escala) antes de trocar de estado.
class FavoriteButton extends StatefulWidget {
  const FavoriteButton({
    super.key,
    required this.favorite,
    required this.onPressed,
    this.size = 22,
  });

  final bool favorite;
  final VoidCallback onPressed;
  final double size;

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _scale;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: Motion.micro,
    );
    _scale = TweenSequence<double>([
      TweenSequenceItem(tween: Tween(begin: 1.0, end: 1.35), weight: 1),
      TweenSequenceItem(tween: Tween(begin: 1.35, end: 1.0), weight: 1),
    ]).animate(
      CurvedAnimation(parent: _controller, curve: Motion.springy),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ScaleTransition(
      scale: _scale,
      child: IconButton(
        icon: Icon(
          widget.favorite ? Icons.bookmark : Icons.bookmark_border,
          color:
              widget.favorite ? AppTheme.goldDeep : AppTheme.crimson,
          size: widget.size,
        ),
        tooltip: widget.favorite ? 'Remover dos favoritos' : 'Favoritar',
        onPressed: () {
          _controller.forward(from: 0);
          widget.onPressed();
        },
      ),
    );
  }
}

/// Imagem de cabeçalho com parallax sutil: ao rolar, a imagem se
/// desloca devagar para dentro do quadro, como um vitral que se revela.
///
/// Usa [controller] (o mesmo da lista rolável) para acompanhar o
/// deslocamento. O efeito é limitado a 30% da altura, para continuar
/// discreto.
class ParallaxImage extends StatelessWidget {
  const ParallaxImage({
    super.key,
    required this.controller,
    required this.image,
    this.height = 260,
  });

  final ScrollController controller;
  final String image;
  final double height;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: height,
      child: AnimatedBuilder(
        animation: controller,
        builder: (context, child) {
          final offset = controller.hasClients
              ? controller.offset.clamp(0.0, height)
              : 0.0;
          return Stack(
            fit: StackFit.expand,
            children: [
              Transform.translate(
                offset: Offset(0, offset * 0.3),
                child: Image.asset(image, fit: BoxFit.cover),
              ),
            ],
          );
        },
      ),
    );
  }
}

/// Título de seção centralizado, com filete dourado abaixo.
///
/// Usado em todas as telas para manter a mesma assinatura visual:
/// simetria, serifada e o filete dourado.
class SectionTitle extends StatelessWidget {
  const SectionTitle({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 12, 20, 8),
      child: Column(
        children: [
          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.headlineSmall,
          ),
          const SizedBox(height: 8),
          Container(
            height: 2,
            width: 48,
            decoration: const BoxDecoration(
              gradient: AppTheme.goldGradient,
              borderRadius: BorderRadius.all(Radius.circular(1)),
            ),
          ),
        ],
      ),
    );
  }
}

/// Rótulo pequeno em caixa alta, centralizado, para as subseções.
class SectionLabel extends StatelessWidget {
  const SectionLabel(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      textAlign: TextAlign.center,
      style: const TextStyle(
        color: AppTheme.goldDeep,
        fontWeight: FontWeight.w700,
        letterSpacing: 2,
        fontSize: 11,
      ),
    );
  }
}
