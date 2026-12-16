import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rede_catolica/app.dart';
import 'package:rede_catolica/data/store.dart';
import 'package:rede_catolica/screens/saint_detail_screen.dart';
import 'package:rede_catolica/screens/course_assessment_screen.dart';
import 'package:rede_catolica/screens/course_detail_screen.dart';
import 'package:rede_catolica/data/saints_content.dart';
import 'package:rede_catolica/data/course_curriculum.dart';
import 'package:rede_catolica/data/study_content.dart';
import 'package:rede_catolica/data/prayer_content.dart';
import 'package:rede_catolica/screens/prayer_screen.dart';
import 'package:rede_catolica/screens/rosary_screen.dart';
import 'package:rede_catolica/screens/lectio_divina_screen.dart';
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
  testWidgets('tela inicial aplica a linguagem ornamental de catedral', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final store = await _testStore();
    await tester.pumpWidget(RedeCatolicaApp(store: store));
    await tester.pumpAndSettle();
    expect(find.byType(CathedralBackdrop), findsOneWidget);
    expect(find.byType(CathedralHero), findsOneWidget);
    expect(find.text('GALERIA DOS SANTOS'), findsOneWidget);
    expect(find.byType(CathedralImageTile), findsWidgets);
  });

  testWidgets('banner abre uma cena imersiva que permite explorar a imagem', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final store = await _testStore();
    await tester.pumpWidget(RedeCatolicaApp(store: store));
    await tester.pumpAndSettle();

    await tester.tap(find.byType(CathedralHero).first);
    await tester.pumpAndSettle();

    expect(find.text('Arraste para explorar · aproxime para observar'),
        findsOneWidget);
    expect(find.byType(InteractiveViewer), findsOneWidget);
    await tester.tap(find.byTooltip('Fechar experiência'));
    await tester.pumpAndSettle();
    expect(find.byType(InteractiveViewer), findsNothing);
  });

  testWidgets('oratório abre pop-ups funcionais para Palavra, oração e terço', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final store = await _testStore();
    await tester.pumpWidget(RedeCatolicaApp(store: store));
    await tester.pumpAndSettle();

    expect(find.text('Escolha por onde começar.'), findsOneWidget);
    await tester.tap(find.byKey(const ValueKey('oratory-object-word')));
    await tester.pumpAndSettle();
    expect(find.text('Bíblia aberta'), findsOneWidget);
    expect(find.text('Abrir leitura orante'), findsOneWidget);
    await tester.tap(find.text('Permanecer aqui'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('oratory-object-prayer')));
    await tester.pumpAndSettle();
    expect(find.text('Vela acesa'), findsOneWidget);
    await tester.tap(find.text('Permanecer aqui'));
    await tester.pumpAndSettle();

    await tester.tap(find.byKey(const ValueKey('oratory-object-rosary')));
    await tester.pumpAndSettle();
    expect(find.text('Rosário'), findsOneWidget);
    expect(find.text('Rezar o terço'), findsOneWidget);
  });

  testWidgets('mostra as 5 abas da navegação flutuante', (tester) async {
    final store = await _testStore();
    await tester.pumpWidget(RedeCatolicaApp(store: store));
    await tester.pumpAndSettle();

    expect(find.byType(FloatingNavBar), findsOneWidget);
    final nav = find.byType(FloatingNavBar);
    expect(find.descendant(of: nav, matching: find.text('Hoje')),
        findsOneWidget);
    expect(find.descendant(of: nav, matching: find.text('Bíblia')),
        findsOneWidget);
    expect(find.descendant(of: nav, matching: find.text('Estudo')),
        findsOneWidget);
    expect(find.descendant(of: nav, matching: find.text('Oração')),
        findsOneWidget);
    expect(find.descendant(of: nav, matching: find.text('Santos')),
        findsOneWidget);
    // Sem rede social: não há Feed nem Comunidades. O Perfil não é
    // aba: abre pelo botão do cabeçalho flutuante.
    expect(find.descendant(of: nav, matching: find.text('Perfil')),
        findsNothing);
    expect(find.text('Feed'), findsNothing);
    expect(find.text('Comunidades'), findsNothing);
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
        matching: find.text('Oração'),
      ),
    );
    // A tela de Oração tem uma animação de respiração contínua, que
    // nunca "assenta"; por isso avançamos o relógio manualmente.
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));

    expect(find.text('TERÇO'), findsOneWidget);
    expect(find.text('ORAÇÕES DA TRADIÇÃO DA IGREJA'), findsOneWidget);
    expect(find.text('INTENÇÕES DE ORAÇÃO'), findsOneWidget);
  });

  testWidgets('Explorar todas as orações abre a página clara de oração', (tester) async {
    tester.view.physicalSize = const Size(800, 3000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final store = await _testStore();
    await tester.pumpWidget(RedeCatolicaApp(store: store));
    await tester.pumpAndSettle();

    final button = find.text('Explorar todas as orações');
    await tester.ensureVisible(button);
    await tester.tap(button);
    await tester.pump(const Duration(seconds: 1));
    await tester.pump(const Duration(seconds: 1));

    final prayer = find.byType(PrayerScreen);
    expect(prayer, findsOneWidget);
    expect(tester.widget<PrayerScreen>(prayer).standalone, isTrue);

    final scaffold = find.descendant(
      of: prayer,
      matching: find.byType(Scaffold),
    );
    expect(scaffold, findsOneWidget);
    expect(tester.widget<Scaffold>(scaffold).backgroundColor, AppTheme.paper);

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

  testWidgets('Evangelho ao acaso abre a Lectio Divina guiada', (tester) async {
    tester.view.physicalSize = const Size(800, 3000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final store = await _testStore();
    await tester.pumpWidget(RedeCatolicaApp(store: store));
    await tester.pumpAndSettle();

    final button = find.text('Evangelho ao acaso');
    await tester.ensureVisible(button);
    await tester.tap(button);
    await tester.pumpAndSettle();

    expect(find.byType(LectioDivinaScreen), findsOneWidget);
    expect(find.text('LEITURA ORANTE DA PALAVRA'), findsOneWidget);
    expect(find.text('ETAPA 1 DE 4'), findsOneWidget);
    expect(find.text('O que o texto diz?'), findsOneWidget);
    expect(find.text('Abrir este trecho na Bíblia'), findsOneWidget);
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
        matching: find.text('Oração'),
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
    expect(find.text('Intenções deste terço'), findsOneWidget);

    await tester.enterText(find.byType(TextField).last, 'Pelas famílias.');
    await advance();
    expect(store.intentions.any((item) => item.text == 'Pelas famílias.'),
        isTrue);
    expect(find.text('Pai-Nosso'), findsOneWidget);
    await advance();
    expect(find.text('Ave-Maria'), findsOneWidget);
    expect(next, findsOneWidget);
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
        matching: find.text('Estudo'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('ESCOLA DA FÉ'), findsOneWidget);
    expect(find.text('Biblioteca de cursos'), findsOneWidget);
    expect(find.text('O Credo e os Sacramentos'), findsOneWidget);

    await tester.scrollUntilVisible(find.text('Os sete sacramentos').first, 300);
    expect(find.text('Os sete sacramentos'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('História da Igreja'), 300);
    expect(find.text('História da Igreja'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Documentos'), 300);
    expect(find.text('Documentos'), findsOneWidget);
  });

  testWidgets('abre a leitura de uma lição', (tester) async {
    tester.view.physicalSize = const Size(800, 3000);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final store = await _testStore();
    await tester.pumpWidget(RedeCatolicaApp(store: store));
    await tester.pumpAndSettle();

    await tester.tap(
      find.descendant(
        of: find.byType(FloatingNavBar),
        matching: find.text('Estudo'),
      ),
    );
    await tester.pumpAndSettle();

    await tester.ensureVisible(find.text('Os sete sacramentos').first);
    await tester.tap(find.text('Os sete sacramentos').first);
    await tester.pumpAndSettle();

    expect(find.text('Percurso didático'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Batismo: nascer da água e do Espírito'),
      300,
    );
    await tester.tap(find.text('Batismo: nascer da água e do Espírito').first);
    await tester.pumpAndSettle();

    await tester.scrollUntilVisible(find.text('Palavra para guardar'), 260);
    expect(find.text('Palavra para guardar'), findsOneWidget);
    await tester.scrollUntilVisible(find.text('Para refletir'), 260);
    expect(find.text('Para refletir'), findsOneWidget);
    final completionButton = find.byKey(
      const ValueKey('lesson-completion-button'),
    );
    await tester.scrollUntilVisible(completionButton, 240);
    expect(completionButton, findsOneWidget);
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
    expect(find.text('Formação'), findsOneWidget);
    expect(find.text('Conquistas'), findsOneWidget);
    expect(find.textContaining('Não medem santidade'), findsNothing);
  });



  testWidgets('curso apresenta ementa, unidades e avaliação bloqueada até concluir as aulas', (tester) async {
    tester.view.physicalSize = const Size(800, 2200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final store = await _testStore();
    final track = studyModules.firstWhere((item) => item.id == 'm-credo');
    await tester.pumpWidget(MaterialApp(home: CourseDetailScreen(store: store, track: track)));
    await tester.pumpAndSettle();
    expect(find.text('Percurso didático'), findsOneWidget);
    expect(find.text('A profissão de fé'), findsOneWidget);
    expect(find.text('Avaliação final'), findsOneWidget);
    expect(find.text('Conclua todas as aulas para liberar a avaliação do curso.'), findsOneWidget);
  });

  testWidgets('avaliação mostra questões e fontes de correção', (tester) async {
    tester.view.physicalSize = const Size(800, 2200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final store = await _testStore();
    await tester.pumpWidget(MaterialApp(home: CourseAssessmentScreen(
      store: store, curriculum: courseCurriculumFor('m-credo'))));
    await tester.pumpAndSettle();
    expect(find.text('AVALIAÇÃO DO CURSO'), findsOneWidget);
    expect(find.textContaining('O que a Igreja professa ao rezar o Credo?'), findsOneWidget);
    expect(find.text('Corrigir avaliação'), findsOneWidget);
  });

  testWidgets('página do santo abre secções independentes e não inventa citações', (tester) async {
    tester.view.physicalSize = const Size(800, 2200);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);
    final store = await _testStore();
    final saint = saints.firstWhere((item) => item.id == 'clara');
    await tester.pumpWidget(MaterialApp(home: SaintDetailScreen(store: store, saint: saint)));
    await tester.pumpAndSettle();
    expect(find.text('Explorar este santo'), findsOneWidget);
    expect(find.byType(ImmersiveBackdrop), findsOneWidget);
    expect(find.text('Biografia'), findsOneWidget);
    expect(find.text('Citações'), findsOneWidget);
    await tester.tap(find.text('Citações').first);
    await tester.pumpAndSettle();
    expect(find.text('Citações e ensinamentos'), findsOneWidget);
    expect(find.textContaining('Não há citações textuais atribuídas'), findsOneWidget);
  });


  testWidgets('galeria dos santos ultrapassa a coluna sem cortar os cards', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final store = await _testStore();
    await tester.pumpWidget(MaterialApp(home: HomeShell(store: store)));
    await tester.pumpAndSettle();

    final rail = find.byKey(const PageStorageKey<String>('saints-gallery-rail'));
    expect(rail, findsOneWidget);
    expect(tester.widget<ListView>(rail).clipBehavior, Clip.none);
    expect(tester.getSize(rail).width, greaterThan(390));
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
