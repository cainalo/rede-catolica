import 'package:flutter/material.dart';

import '../theme/app_theme.dart';

class WhatsNewTour extends StatefulWidget {
  const WhatsNewTour({super.key, required this.onFinish});

  final Future<void> Function() onFinish;

  @override
  State<WhatsNewTour> createState() => _WhatsNewTourState();
}

class _WhatsNewTourState extends State<WhatsNewTour> {
  late final PageController _controller;
  int _page = 0;
  bool _finishing = false;

  static const _slides = <_WhatsNewSlide>[
    _WhatsNewSlide(
      image: 'assets/images/capa-igreja.webp',
      eyebrow: 'ESTUDOS',
      title: 'Cada tema ganhou sua própria composição.',
      body: 'Os slides agora alternam pinturas, fotografias e diferentes posições de imagem. O texto é dividido para caber na tela, sem precisar rolar.',
      accent: 'Pinturas, detalhes e layouts editoriais.',
      icon: Icons.auto_awesome_mosaic_rounded,
    ),
    _WhatsNewSlide(
      image: 'assets/images/capa-oracao.webp',
      eyebrow: 'TERÇO',
      title: 'As intenções acompanham a sua oração.',
      body: 'Cadastre suas intenções na área Orações. Quando chegar a esse momento do terço, elas aparecem automaticamente, numeradas e prontas para serem lembradas.',
      accent: 'Sem campo de texto durante o terço.',
      icon: Icons.favorite_rounded,
    ),
    _WhatsNewSlide(
      image: 'assets/images/capa-palavra.webp',
      eyebrow: 'NAVEGAÇÃO',
      title: 'Passe de uma área para outra com um gesto.',
      body: 'Deslize para a esquerda ou direita para percorrer Hoje, Bíblia, Estudos, Oração e Santos. A tela acompanha o movimento do seu dedo.',
      accent: 'A barra inferior continua disponível.',
      icon: Icons.swipe_rounded,
    ),
    _WhatsNewSlide(
      image: 'assets/images/capa-velas.webp',
      eyebrow: 'ATUALIZAÇÕES',
      title: 'As novidades agora vêm acompanhadas.',
      body: 'Quando uma atualização Android estiver disponível, o aplicativo apresenta uma tela própria e solicita a instalação. Ao abrir a nova versão, este tour mostra o que mudou.',
      accent: 'Você pode rever as novidades na primeira abertura de cada versão.',
      icon: Icons.system_update_alt_rounded,
    ),
  ];

  @override
  void initState() {
    super.initState();
    _controller = PageController();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _finish() async {
    if (_finishing) return;
    setState(() => _finishing = true);
    await widget.onFinish();
  }

  void _next() {
    if (_page == _slides.length - 1) {
      _finish();
      return;
    }
    _controller.animateToPage(
      _page + 1,
      duration: const Duration(milliseconds: 390),
      curve: Curves.easeInOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final height = (MediaQuery.sizeOf(context).height * 0.82)
        .clamp(470.0, 720.0);

    return PopScope(
      canPop: false,
      child: Dialog(
        backgroundColor: Colors.transparent,
        insetPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 20),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxWidth: 540,
            maxHeight: height,
            minHeight: 460,
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(28),
            child: Stack(
              fit: StackFit.expand,
              children: [
                const ColoredBox(color: Color(0xFF171419)),
                Padding(
                  padding: const EdgeInsets.fromLTRB(19, 17, 19, 16),
                  child: Column(
                    children: [
                      Row(
                        children: [
                          Container(
                            width: 37,
                            height: 37,
                            decoration: BoxDecoration(
                              color: AppTheme.wine,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: AppTheme.gold.withValues(alpha: 0.6),
                              ),
                            ),
                            child: Icon(
                              Icons.auto_awesome_rounded,
                              size: 19,
                              color: AppTheme.goldSoft,
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'REDE CATÓLICA',
                                  style: TextStyle(
                                    color: AppTheme.goldSoft,
                                    fontSize: 9,
                                    letterSpacing: 1.55,
                                    fontWeight: FontWeight.w900,
                                  ),
                                ),
                                const SizedBox(height: 2),
                                const Text(
                                  'Novidades da versão 1.23.0',
                                  style: TextStyle(
                                    color: Color(0xFFF4EFE8),
                                    fontSize: 13,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          TextButton(
                            onPressed: _finishing ? null : _finish,
                            child: const Text('Pular'),
                          ),
                        ],
                      ),
                      const SizedBox(height: 13),
                      Row(
                        children: [
                          for (var index = 0; index < _slides.length; index++)
                            Expanded(
                              child: AnimatedContainer(
                                duration: const Duration(milliseconds: 220),
                                height: 3,
                                margin: EdgeInsets.only(
                                  right: index == _slides.length - 1 ? 0 : 5,
                                ),
                                decoration: BoxDecoration(
                                  color: index <= _page
                                      ? AppTheme.gold
                                      : Colors.white24,
                                  borderRadius: BorderRadius.circular(8),
                                ),
                              ),
                            ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Expanded(
                        child: PageView.builder(
                          controller: _controller,
                          itemCount: _slides.length,
                          physics: const BouncingScrollPhysics(),
                          onPageChanged: (value) => setState(() => _page = value),
                          itemBuilder: (context, index) =>
                              _WhatsNewPage(slide: _slides[index]),
                        ),
                      ),
                      const SizedBox(height: 13),
                      Row(
                        children: [
                          Text(
                            '${_page + 1} de ${_slides.length}',
                            style: const TextStyle(
                              color: Colors.white60,
                              fontSize: 10,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const Spacer(),
                          if (_page > 0)
                            TextButton(
                              onPressed: _finishing
                                  ? null
                                  : () => _controller.previousPage(
                                        duration: const Duration(milliseconds: 320),
                                        curve: Curves.easeInOutCubic,
                                      ),
                              child: const Text('Anterior'),
                            ),
                          const SizedBox(width: 5),
                          FilledButton.icon(
                            onPressed: _finishing ? null : _next,
                            style: FilledButton.styleFrom(
                              backgroundColor: AppTheme.wine,
                              foregroundColor: Colors.white,
                              side: BorderSide(
                                color: AppTheme.gold.withValues(alpha: 0.65),
                              ),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 15,
                                vertical: 12,
                              ),
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(15),
                              ),
                            ),
                            icon: Icon(
                              _page == _slides.length - 1
                                  ? Icons.check_rounded
                                  : Icons.arrow_forward_rounded,
                              size: 17,
                            ),
                            label: Text(
                              _page == _slides.length - 1
                                  ? 'Concluir tour'
                                  : 'Próxima novidade',
                              style: const TextStyle(
                                fontSize: 11,
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                if (_finishing)
                  const Positioned.fill(
                    child: ColoredBox(
                      color: Color(0x99000000),
                      child: Center(
                        child: CircularProgressIndicator(color: Color(0xFFE6C88D)),
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _WhatsNewSlide {
  const _WhatsNewSlide({
    required this.image,
    required this.eyebrow,
    required this.title,
    required this.body,
    required this.accent,
    required this.icon,
  });

  final String image;
  final String eyebrow;
  final String title;
  final String body;
  final String accent;
  final IconData icon;
}

class _WhatsNewPage extends StatelessWidget {
  const _WhatsNewPage({required this.slide});

  final _WhatsNewSlide slide;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(21),
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset(slide.image, fit: BoxFit.cover),
          const DecoratedBox(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Color(0x3309070C),
                  Color(0xB909070C),
                  Color(0xF209070C),
                ],
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 20, 22, 21),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                Text(
                  slide.eyebrow,
                  style: const TextStyle(
                    color: Color(0xFFF0D49A),
                    fontSize: 9,
                    letterSpacing: 1.6,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 13),
                Container(
                  width: 46,
                  height: 46,
                  decoration: BoxDecoration(
                    color: const Color(0xAA2A1D26),
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: const Color(0x99E6C88D)),
                  ),
                  child: Icon(slide.icon, color: const Color(0xFFF0D49A)),
                ),
                const SizedBox(height: 15),
                Text(
                  slide.title,
                  style: const TextStyle(
                    color: Colors.white,
                    fontFamily: 'Georgia',
                    fontSize: 25,
                    height: 1.13,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 12),
                Text(
                  slide.body,
                  style: const TextStyle(
                    color: Color(0xFFF1ECE4),
                    fontSize: 14,
                    height: 1.55,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.symmetric(
                    horizontal: 13,
                    vertical: 11,
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xAA241C22),
                    border: Border(
                      left: BorderSide(
                        color: AppTheme.gold,
                        width: 2.5,
                      ),
                    ),
                  ),
                  child: Text(
                    slide.accent,
                    style: const TextStyle(
                      color: Color(0xFFF0D49A),
                      fontSize: 11,
                      height: 1.4,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
