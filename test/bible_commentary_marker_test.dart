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

    expect(
      find.byTooltip('Este versículo possui comentário bíblico'),
      findsWidgets,
    );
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

    expect(
      find.byTooltip('Este versículo possui comentário bíblico'),
      findsNothing,
    );
  });
}
