import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rede_catolica/app.dart';
import 'package:rede_catolica/screens/bible_screen.dart';
import 'package:rede_catolica/screens/today_screen.dart';
import 'package:rede_catolica/screens/study_screen.dart';
import 'package:rede_catolica/screens/lesson_reader_screen.dart';
import 'package:rede_catolica/data/store.dart';
import 'package:rede_catolica/screens/saint_detail_screen.dart';
import 'package:rede_catolica/screens/course_detail_screen.dart';
import 'package:rede_catolica/data/saints_content.dart';
import 'package:rede_catolica/data/study_content.dart';
import 'package:rede_catolica/data/prayer_content.dart';
import 'package:rede_catolica/screens/prayer_screen.dart';
import 'package:rede_catolica/screens/rosary_screen.dart';
import 'package:rede_catolica/screens/journey_screen.dart';
import 'package:rede_catolica/theme/app_theme.dart';
import 'package:rede_catolica/widgets/floating_header.dart';
import 'package:rede_catolica/widgets/floating_nav.dart';
import 'package:rede_catolica/widgets/cathedral_decor.dart';
import 'package:rede_catolica/widgets/immersive_reading.dart';
import 'package:rede_catolica/widgets/logo.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<LocalStore> _testStore() async {
  SharedPreferences.setMockInitialValues({});
  return LocalStore.load();
}

void main() {
  testWidgets('página inicial apresenta liturgia, santo e oração do horário', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final store = await _testStore();
    await tester.pumpWidget(RedeCatolicaApp(store: store));
    await tester.pumpAndSettle();

    expect(find.byType(CathedralBackdrop), findsOneWidget);
    expect(find.byType(CathedralHero), findsNothing);
    expect(find.text('TEMPO LITÚRGICO'), findsOneWidget);
    expect(find.text('SANTO DO DIA'), findsOneWidget);
    expect(find.textContaining('ORAÇÃO PARA ESTE HORÁRIO'), findsOneWidget);
    expect(find.text('Rezar um terço'), findsOneWidget);
  });

  testWidgets('atalhos da página inicial abrem as abas corretas', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final store = await _testStore();
    await tester.pumpWidget(RedeCatolicaApp(store: store));
    await tester.pumpAndSettle();

    expect(find.byType(CathedralHero), findsNothing);
    expect(find.text('Conheça os santos'), findsOneWidget);
    expect(find.text('Explore as orações'), findsOneWidget);
    expect(find.text('Rezar um terço'), findsOneWidget);

    final prayerShortcut = find.text('Explore as orações');
    await tester.drag(
      find.byType(ListView).first,
      const Offset(0, -640),
    );
    await tester.pumpAndSettle();
    expect(tester.getCenter(prayerShortcut).dy, lessThan(844));
    await tester.tap(prayerShortcut);
    await tester.pumpAndSettle();
    expect(find.text('TERÇO'), findsOneWidget);
    expect(find.text('ORAÇÕES DA TRADIÇÃO DA IGREJA'), findsOneWidget);
  });

  testWidgets('mostra as 5 abas da navegação flutuante', (tester) async {
    final store = await _testStore();
    await tester.pumpWidget(RedeCatolicaApp(store: store));
    await tester.pumpAndSettle();

    expect(find.byType(FloatingNavBar), findsOneWidget);
    final nav = find.byType(FloatingNavBar);
    for (final label in const ['Hoje', 'Bíblia', 'Estudo', 'Oração', 'Santos']) {
      expect(find.descendant(of: nav, matching: find.byTooltip(label)),
          findsOneWidget);
      expect(find.descendant(of: nav, matching: find.text(label)),
          findsNothing);
    }
    // Sem rede social: não há Feed nem Comunidades. O Perfil não é
    // aba: abre pelo botão do cabeçalho flutuante.
    expect(find.descendant(of: nav, matching: find.text('Perfil')),
        findsNothing);
    expect(find.text('Feed'), findsNothing);
    expect(find.text('Comunidades'), findsNothing);
  });

  testWidgets('troca as abas acompanhando o gesto horizontal', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final store = await _testStore();

    await tester.pumpWidget(RedeCatolicaApp(store: store));
    await tester.pumpAndSettle();

    final pager = find.byKey(const ValueKey('main-tab-pager'));
    expect(pager, findsOneWidget);
    expect(find.byType(TodayScreen), findsOneWidget);

    await tester.drag(pager, const Offset(-310, 0));
    await tester.pumpAndSettle();
    expect(find.byType(BibleScreen), findsOneWidget);

    await tester.drag(pager, const Offset(-310, 0));
    await tester.pumpAndSettle();
    expect(find.byType(StudyScreen), findsOneWidget);

    await tester.drag(pager, const Offset(310, 0));
    await tester.pumpAndSettle();
    expect(find.byType(BibleScreen), findsOneWidget);

    await tester.drag(pager, const Offset(310, 0));
    await tester.pumpAndSettle();
    expect(find.byType(TodayScreen), findsOneWidget);
  });

  testWidgets('cabeçalho flutuante mostra somente a wordmark', (tester) async {
    final store = await _testStore();
    await tester.pumpWidget(RedeCatolicaApp(store: store));
    await tester.pumpAndSettle();

    expect(find.byType(FloatingHeader), findsOneWidget);
    expect(find.byType(RedeCatolicaLogo), findsNothing);
    expect(find.byType(RedeCatolicaWordmark), findsOneWidget);
  });

  testWidgets('recolhe e reapresenta as barras conforme a direção da rolagem', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final store = await _testStore();
    await tester.pumpWidget(RedeCatolicaApp(store: store));
    await tester.pumpAndSettle();

    final list = find.byType(ListView).first;
    await tester.fling(list, const Offset(0, -520), 1400);
    await tester.pumpAndSettle();

    final header = tester.widget<FloatingHeader>(find.byType(FloatingHeader));
    expect(header.visible, isFalse);

    final navSlide = tester.widget<AnimatedSlide>(
      find.ancestor(
        of: find.byType(FloatingNavBar),
        matching: find.byType(AnimatedSlide),
      ).first,
    );
    expect(navSlide.offset.dy, greaterThan(0));

    await tester.drag(list, const Offset(0, 280));
    await tester.pumpAndSettle();

    expect(
      tester.widget<FloatingHeader>(find.byType(FloatingHeader)).visible,
      isTrue,
    );
    final restoredNav = tester.widget<AnimatedSlide>(
      find.ancestor(
        of: find.byType(FloatingNavBar),
        matching: find.byType(AnimatedSlide),
      ).first,
    );
    expect(restoredNav.offset, Offset.zero);
  });

  testWidgets('navega para a aba de Oração', (tester) async {
    tester.view.physicalSize = const Size(800, 3000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final store = await _testStore();
    await tester.pumpWidget(RedeCatolicaApp(store: store));
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(
        of: find.byType(FloatingNavBar),
        matching: find.byTooltip('Oração'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('TERÇO'), findsOneWidget);
    expect(find.text('ORAÇÕES DA TRADIÇÃO DA IGREJA'), findsOneWidget);
    expect(find.text('INTENÇÕES DE ORAÇÃO'), findsOneWidget);
  });

  testWidgets('atalho de orações mantém o fundo texturizado da aba', (tester) async {
    tester.view.physicalSize = const Size(800, 3000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final store = await _testStore();
    await tester.pumpWidget(RedeCatolicaApp(store: store));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Explore as orações'));
    await tester.pumpAndSettle();

    final prayer = find.byType(PrayerScreen);
    expect(prayer, findsOneWidget);
    expect(tester.widget<PrayerScreen>(prayer).standalone, isFalse);
    expect(find.byType(CathedralBackdrop), findsOneWidget);
    expect(find.byType(ImmersiveBackdrop), findsNothing);

    await tester.scrollUntilVisible(
      find.text('ORAÇÕES DA TRADIÇÃO DA IGREJA'),
      300,
      scrollable: find.descendant(
        of: prayer,
        matching: find.byType(Scrollable),
      ).first,
    );
    expect(find.text('ORAÇÕES DA TRADIÇÃO DA IGREJA'), findsOneWidget);
  });

  testWidgets('abre o terço a partir da aba de Oração', (tester) async {
    tester.view.physicalSize = const Size(800, 3000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final store = await _testStore();
    await tester.pumpWidget(RedeCatolicaApp(store: store));
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(
        of: find.byType(FloatingNavBar),
        matching: find.byTooltip('Oração'),
      ),
    );
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));

    await tester.tap(find.text('Rezar o terço'));
    await tester.pumpAndSettle();

    final todayMysteries = rosarySetFor(DateTime.now());
    expect(find.text('TERÇO GUIADO'), findsNothing);
    expect(find.text(todayMysteries.title), findsOneWidget);
    expect(find.text('ETAPA 1 DE 89'), findsOneWidget);
    expect(find.text('Sinal da Cruz'), findsOneWidget);
    for (final mysterySet in rosarySets) {
      if (mysterySet.id == todayMysteries.id) {
        expect(find.text(mysterySet.title), findsOneWidget);
      } else {
        expect(find.text(mysterySet.title), findsNothing);
      }
    }
  });


  testWidgets('terço segue a sequência personalizada e mantém o avanço fixo', (tester) async {
    tester.view.physicalSize = const Size(390, 740);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final store = await _testStore();
    await store.addIntention('Pelas famílias.');
    await tester.pumpWidget(
      MaterialApp(
        theme: AppTheme.dark,
        home: RosaryScreen(store: store),
      ),
    );
    await tester.pumpAndSettle();

    final previous = find.byKey(const ValueKey('rosary-previous'));
    final next = find.byKey(const ValueKey('rosary-next')).last;
    expect(previous, findsOneWidget);
    expect(next, findsOneWidget);
    expect(tester.getCenter(previous).dx, closeTo(97.5, 2));
    expect(tester.getCenter(next).dx, closeTo(292.5, 2));
    expect(find.byType(LinearProgressIndicator), findsNothing);
    expect(find.text('Sinal da Cruz'), findsOneWidget);
    expect(find.text('ETAPA 1 DE 89'), findsOneWidget);

    final fixedDrawing = find.byKey(const ValueKey('rosary-fixed-drawing'));
    final rosaryRect = tester.getRect(fixedDrawing);
    expect(tester.getSize(previous), const Size(60, 60));
    expect(tester.getCenter(previous).dy, closeTo(rosaryRect.bottom - 102, 2));
    expect(
      find.ancestor(of: fixedDrawing, matching: find.byType(AnimatedSwitcher)),
      findsNothing,
    );

    Future<void> advance() async {
      await tester.tap(next);
      await tester.pump(const Duration(milliseconds: 420));
      await tester.pump();
    }

    await advance();
    expect(find.text('Credo'), findsOneWidget);
    expect(tester.getRect(fixedDrawing), rosaryRect);
    await advance();
    expect(find.text('Pai-Nosso'), findsOneWidget);

    final fatherPrayer = find.textContaining('Pai nosso, que estais nos céus');
    expect(fatherPrayer, findsOneWidget);
    expect(tester.widget<Text>(fatherPrayer).textAlign, TextAlign.justify);

    await advance();
    expect(find.text('Ave-Maria'), findsOneWidget);
    expect(find.text('O anjo anunciou a Maria e ela concebeu do Espírito Santo.'),
        findsOneWidget);
    await advance();
    expect(find.text('Eis aqui a escrava do Senhor. Faça-se em mim segundo a vossa palavra.'),
        findsOneWidget);
    await advance();
    expect(find.text('E o Verbo divino se fez carne e habitou entre nós.'),
        findsOneWidget);
    await advance();
    expect(find.text('Glória'), findsOneWidget);
    await advance();
    expect(find.text('Ó meu Jesus'), findsOneWidget);
    await advance();
    expect(find.text('Imaculada do Espírito Santo'), findsOneWidget);
    await advance();
    expect(find.textContaining('1º mistério'), findsWidgets);
    await advance();
    expect(find.text('Intenções de oração'), findsOneWidget);
    expect(find.text('Pelas famílias.'), findsOneWidget);
    expect(find.byType(TextField), findsNothing);

    await advance();
    expect(find.text('Pai-Nosso'), findsOneWidget);
    await advance();
    expect(find.text('Ave-Maria'), findsOneWidget);
    expect(next, findsOneWidget);
  });

  testWidgets('tocar na medalha do terço abre diretamente o primeiro mistério', (tester) async {
    tester.view.physicalSize = const Size(390, 740);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final store = await _testStore();
    await tester.pumpWidget(
      MaterialApp(theme: AppTheme.dark, home: RosaryScreen(store: store)),
    );
    await tester.pumpAndSettle();

    expect(find.byTooltip('Voltar'), findsOneWidget);
    final drawing = find.byKey(const ValueKey('rosary-fixed-drawing'));
    final rect = tester.getRect(drawing);
    final medal = Offset(rect.center.dx, rect.bottom - 278);
    await tester.tapAt(medal);
    await tester.pump(const Duration(milliseconds: 420));
    await tester.pump();

    expect(find.textContaining('1º mistério'), findsWidgets);
  });

  testWidgets('navega para a aba de Estudo', (tester) async {
    tester.view.physicalSize = const Size(800, 3000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final store = await _testStore();
    await tester.pumpWidget(RedeCatolicaApp(store: store));
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(
        of: find.byType(FloatingNavBar),
        matching: find.byTooltip('Estudo'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('Estudos'), findsOneWidget);
    expect(find.text('Explore por assunto'), findsOneWidget);
    expect(find.text('O Credo e os Sacramentos'), findsOneWidget);

    final studyScroll = find.descendant(
      of: find.byType(StudyScreen),
      matching: find.byType(Scrollable),
    ).first;
    await tester.scrollUntilVisible(
      find.text('Temas da fé'),
      300,
      scrollable: studyScroll,
    );
    expect(find.text('Temas da fé'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Documentos'),
      300,
      scrollable: studyScroll,
    );
    expect(find.text('Documentos'), findsOneWidget);
  });

  testWidgets('abre um tema diretamente na apresentação em slides', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final store = await _testStore();
    await tester.pumpWidget(RedeCatolicaApp(store: store));
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(
        of: find.byType(FloatingNavBar),
        matching: find.byTooltip('Estudo'),
      ),
    );
    await tester.pumpAndSettle();

    await tester.tap(find.text('O Credo e os Sacramentos').first);
    await tester.pumpAndSettle();

    expect(find.text('Temas para explorar'), findsOneWidget);
    final courseScroll = find.descendant(
      of: find.byType(CourseDetailScreen),
      matching: find.byType(Scrollable),
    ).first;
    await tester.scrollUntilVisible(
      find.text('Os sete sacramentos').first,
      240,
      scrollable: courseScroll,
    );
    await tester.tap(find.text('Os sete sacramentos').first);
    await tester.pumpAndSettle();

    expect(find.text('Temas para explorar'), findsNothing);
    expect(find.text('Batismo: nascer da água e do Espírito'), findsWidgets);
    await tester.pumpAndSettle();

    expect(find.text('ESTUDO TEMÁTICO'), findsOneWidget);
    expect(find.text('Batismo: nascer da água e do Espírito'), findsWidgets);
    expect(find.text('AULA VISUAL · REDE CATÓLICA'), findsNothing);
    expect(find.text('MIN DE ESTUDO'), findsNothing);
    expect(find.byTooltip('Adicionar aos favoritos'), findsOneWidget);

    await tester.tap(find.text('Avançar'));
    await tester.pumpAndSettle();
    expect(find.text('PONTO DE PARTIDA'), findsOneWidget);
    expect(
      find.descendant(
        of: find.byType(LessonReaderScreen),
        matching: find.byType(SingleChildScrollView),
      ),
      findsNothing,
    );
  });

  testWidgets('o terço mostra as intenções salvas sem campo de texto', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final store = await _testStore();
    await store.addIntention('Pela saúde da minha família.');
    await store.addIntention('Pelos que estão doentes.');

    await tester.pumpWidget(
      MaterialApp(home: RosaryScreen(store: store)),
    );
    await tester.pumpAndSettle();

    for (var step = 0; step < 10; step++) {
      final next = find.byTooltip('Próxima oração');
      expect(next, findsOneWidget);
      await tester.tap(next);
      await tester.pumpAndSettle();
    }

    expect(find.text('Intenções de oração'), findsOneWidget);
    expect(find.text('PRIMEIRA INTENÇÃO'), findsOneWidget);
    expect(find.text('Pela saúde da minha família.'), findsOneWidget);
    expect(find.text('SEGUNDA INTENÇÃO'), findsOneWidget);
    expect(find.text('Pelos que estão doentes.'), findsOneWidget);
    expect(find.byType(TextField), findsNothing);
    expect(find.text('Escreva uma intenção (opcional)'), findsNothing);
  });

  testWidgets('a jornada mostra missões, progresso e conquistas', (tester) async {
    tester.view.physicalSize = const Size(800, 1800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final store = await _testStore();
    await tester.pumpWidget(MaterialApp(home: JourneyScreen(store: store)));
    await tester.pumpAndSettle();
    expect(find.text('Jornada da fé'), findsOneWidget);
    expect(find.text('Missões de hoje'), findsOneWidget);
    expect(find.text('Palavra'), findsOneWidget);
    expect(find.text('Oração'), findsOneWidget);
    expect(find.text('Estudo livre'), findsOneWidget);
    expect(find.text('Conquistas'), findsOneWidget);
    expect(find.textContaining('Não medem santidade'), findsNothing);
  });



  testWidgets('estudo apresenta núcleos temáticos sem plano ou avaliação', (tester) async {
    tester.view.physicalSize = const Size(800, 2200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final store = await _testStore();
    final track = studyModules.firstWhere((item) => item.id == 'm-credo');
    await tester.pumpWidget(
      MaterialApp(home: CourseDetailScreen(store: store, track: track)),
    );
    await tester.pumpAndSettle();

    expect(find.text('Temas para explorar'), findsOneWidget);
    expect(find.text('A profissão de fé'), findsOneWidget);
    expect(find.text('Fontes e leituras'), findsOneWidget);
    expect(find.text('Avaliação final'), findsNothing);
    expect(find.text('Plano de estudo'), findsNothing);
    expect(find.textContaining('min'), findsNothing);
  });

  testWidgets('página do santo abre secções independentes e não inventa citações', (tester) async {
    tester.view.physicalSize = const Size(800, 2200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final store = await _testStore();
    final saint = saints.firstWhere((item) => item.id == 'clara');
    await tester.pumpWidget(MaterialApp(home: SaintDetailScreen(store: store, saint: saint)));
    await tester.pumpAndSettle();
    expect(find.text('Conheça sua história'), findsOneWidget);
    expect(find.byType(CathedralBackdrop), findsOneWidget);
    expect(find.byType(ImmersiveBackdrop), findsNothing);
    expect(find.text('Biografia'), findsOneWidget);
    expect(find.text('Citações'), findsOneWidget);
    await tester.tap(find.text('Citações').first);
    await tester.pumpAndSettle();
    expect(find.text('Citações e ensinamentos'), findsOneWidget);
    expect(find.textContaining('Não há citações textuais atribuídas'), findsOneWidget);
  });


  testWidgets('a aba Santos preserva retratos nas fichas compactas', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final store = await _testStore();
    await tester.pumpWidget(RedeCatolicaApp(store: store));
    await tester.pumpAndSettle();

    await tester.tap(find.byTooltip('Santos'));
    await tester.pumpAndSettle();

    expect(find.text('Buscar santo por nome…'), findsOneWidget);
    expect(find.byType(Image), findsWidgets);
    expect(find.byType(CathedralHero), findsNothing);
  });


  testWidgets('tema claro e escuro podem ser alternados e a escolha fica salva', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final store = await _testStore();
    await tester.pumpWidget(RedeCatolicaApp(store: store));
    await tester.pumpAndSettle();

    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp).first).themeMode,
      ThemeMode.dark,
    );
    expect(AppTheme.lightModeEnabled, isFalse);

    await tester.tap(find.byTooltip('Perfil'));
    await tester.pumpAndSettle();
    expect(find.text('APARÊNCIA'), findsOneWidget);

    await tester.tap(find.text('Claro'));
    await tester.pumpAndSettle();

    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp).first).themeMode,
      ThemeMode.light,
    );
    expect(AppTheme.lightModeEnabled, isTrue);
    expect(store.isLightTheme, isTrue);

    await tester.tap(find.text('Escuro'));
    await tester.pumpAndSettle();

    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp).first).themeMode,
      ThemeMode.dark,
    );
    expect(AppTheme.lightModeEnabled, isFalse);
    expect(store.isLightTheme, isFalse);
  });

}
