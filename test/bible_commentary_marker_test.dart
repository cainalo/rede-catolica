import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:rede_catolica/data/bible_canon.dart';
import 'package:rede_catolica/data/bible_text.dart';
import 'package:rede_catolica/data/gospel_commentary.dart';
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
    final notes = biblicalCommentariesFor('mat', 1);
    expect(notes, isNotEmpty);
    final chapter = bibleChapters.firstWhere(
      (item) => item.bookId == 'mat' && item.chapter == 1,
    );
    final commentedVerse = chapter.verses.firstWhere((verse) => notes.any(
      (note) =>
          note.startVerse <= (verse.endNumber ?? verse.number) &&
          note.endVerse >= verse.number,
    ));

    await tester.pumpWidget(MaterialApp(
      home: BibleReaderScreen(
        store: store,
        book: bibleBookById('mat'),
        chapter: 1,
      ),
    ));
    await tester.pumpAndSettle();

    final marker = find.byKey(
      ValueKey('commentary-marker-${commentedVerse.number}'),
    );
    await tester.scrollUntilVisible(
      marker,
      240,
      scrollable: find.byType(Scrollable).first,
    );
    expect(marker, findsOneWidget);
  });

  testWidgets('não marca capítulos sem comentários cadastrados', (tester) async {
    tester.view.physicalSize = const Size(390, 844);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);

    final store = await _testStore();
    expect(biblicalCommentariesFor('mat', 3), isEmpty);

    await tester.pumpWidget(MaterialApp(
      home: BibleReaderScreen(
        store: store,
        book: bibleBookById('mat'),
        chapter: 3,
      ),
    ));
    await tester.pumpAndSettle();

    expect(
      find.byWidgetPredicate((widget) =>
          widget.key is ValueKey<String> &&
          (widget.key as ValueKey<String>).value.startsWith('commentary-marker-')),
      findsNothing,
    );
  });
}
