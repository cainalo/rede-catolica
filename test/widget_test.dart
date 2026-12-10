import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rede_catolica/app.dart';
import 'package:rede_catolica/data/store.dart';
import 'package:rede_catolica/widgets/floating_nav.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<LocalStore> _testStore() async {
  SharedPreferences.setMockInitialValues({});
  return LocalStore.load();
}

void main() {
  testWidgets('mostra as 5 abas da navegação flutuante', (tester) async {
    final store = await _testStore();
    await tester.pumpWidget(RedeCatolicaApp(store: store));
    await tester.pumpAndSettle();

    expect(find.byType(FloatingNavBar), findsOneWidget);
    expect(find.text('Feed'), findsOneWidget);
    expect(find.text('Comunidades'), findsOneWidget);
    expect(find.text('Estudo'), findsOneWidget);
    expect(find.text('Oração'), findsOneWidget);
    expect(find.text('Perfil'), findsOneWidget);
  });

  testWidgets('feed mostra publicações de exemplo', (tester) async {
    final store = await _testStore();
    await tester.pumpWidget(RedeCatolicaApp(store: store));
    await tester.pumpAndSettle();

    expect(find.text('Ana Clara'), findsOneWidget);
    expect(find.text('Palavra'), findsOneWidget);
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

    expect(find.text('Oração da manhã'), findsOneWidget);
    expect(find.text('Terço'), findsOneWidget);
    expect(find.text('Intenções de oração'), findsOneWidget);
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

    expect(find.text('A Palavra'), findsOneWidget);
    expect(find.text('Liturgia'), findsOneWidget);
    expect(find.text('História e origem'), findsOneWidget);
    expect(find.text('O Caminho Neocatecumenal'), findsOneWidget);
    // O último módulo só é construído ao rolar a lista.
    await tester.scrollUntilVisible(
      find.text('Oração e missão'),
      300,
    );
    await tester.pumpAndSettle();
    expect(find.text('Oração e missão'), findsOneWidget);
    // Deixa os timers de entrada escalonada dos últimos itens
    // dispararem antes do fim do teste.
    await tester.pump(const Duration(milliseconds: 600));
    await tester.pumpAndSettle();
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

    await tester.tap(find.text('O que é o Caminho').first);
    await tester.pumpAndSettle();

    expect(find.text('Palavra para guardar'), findsOneWidget);
    expect(find.text('Para refletir'), findsOneWidget);
    expect(find.text('Marcar como concluída'), findsOneWidget);
  });
}
