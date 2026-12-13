import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rede_catolica/data/bible_canon.dart';
import 'package:rede_catolica/data/store.dart';
import 'package:rede_catolica/screens/bible_reader_screen.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<LocalStore> _testStore() async {
  SharedPreferences.setMockInitialValues({});
  return LocalStore.load();
}

void main() {
  testWidgets('marca versículos abrangidos por comentário bíblico', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final store = await _testStore();
    await tester.pumpWidget(MaterialApp(
      home: BibleReaderScreen(
        store: store,
        book: bibleBookById('mat'),
        chapter: 1,
      ),
    ));
    await tester.pumpAndSettle();

    final commentIcons = tester.widgetList<Icon>(
      find.byIcon(Icons.chat_bubble_outline_rounded),
    ).length;
    // A legenda contém um ícone; versículos comentados acrescentam outros.
    expect(commentIcons, greaterThan(1));
  });

  testWidgets('não marca capítulos sem comentários cadastrados', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final store = await _testStore();
    await tester.pumpWidget(MaterialApp(
      home: BibleReaderScreen(
        store: store,
        book: bibleBookById('mat'),
        chapter: 3,
      ),
    ));
    await tester.pumpAndSettle();

    final commentIcons = tester.widgetList<Icon>(
      find.byIcon(Icons.chat_bubble_outline_rounded),
    ).length;
    // Sem notas neste capítulo, resta somente o ícone da legenda.
    expect(commentIcons, 1);
  });
}
