import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rede_catolica/app.dart';
import 'package:rede_catolica/data/store.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<LocalStore> _testStore() async {
  SharedPreferences.setMockInitialValues({});
  return LocalStore.load();
}

void main() {
  testWidgets('mostra as 5 abas da navegação', (tester) async {
    final store = await _testStore();
    await tester.pumpWidget(RedeCatolicaApp(store: store));
    await tester.pumpAndSettle();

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
        of: find.byType(NavigationBar),
        matching: find.text('Oração'),
      ),
    );
    await tester.pumpAndSettle();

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
        of: find.byType(NavigationBar),
        matching: find.text('Estudo'),
      ),
    );
    await tester.pumpAndSettle();

    expect(find.text('A Palavra'), findsOneWidget);
    expect(find.text('Liturgia'), findsOneWidget);
    expect(find.text('História da Igreja'), findsOneWidget);
    expect(find.text('O Caminho Neocatecumenal'), findsOneWidget);
  });
}
