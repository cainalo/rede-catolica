import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/models.dart';

/// Persistência local (v4). Tudo fica no aparelho, em JSON.
///
/// A fase 3 removeu os dados da rede social (curtidas de publicações e
/// comunidades) e acrescentou os favoritos de orações. Lições concluídas
/// e favoritas, intenções, contador do terço e nome do usuário continuam
/// com as mesmas chaves da versão anterior. A ampliação da fase 3
/// acrescenta: última lição e última leitura bíblica (continuar de onde
/// parou), favoritos de santos, marcadores/destaques/anotações da
/// Bíblia e as preferências de leitura (tamanho da fonte e modo noturno).
class LocalStore {
  static const _doneLessonsKey = 'done_lessons_v1';
  static const _favoriteLessonsKey = 'favorite_lessons_v1';
  static const _favoritePrayersKey = 'favorite_prayers_v1';
  static const _intentionsKey = 'intentions_v1';
  static const _rosaryCountKey = 'rosary_count_v1';
  static const _userNameKey = 'user_name_v1';
  static const _lastLessonKey = 'last_lesson_v1';
  static const _lastBibleKey = 'last_bible_v1';
  static const _favoriteSaintsKey = 'favorite_saints_v1';
  static const _bibleBookmarksKey = 'bible_bookmarks_v1';
  static const _bibleHighlightsKey = 'bible_highlights_v1';
  static const _bibleNotesKey = 'bible_notes_v1';
  static const _fontScaleKey = 'font_scale_v1';
  static const _nightModeKey = 'night_mode_v1';

  final SharedPreferences prefs;

  LocalStore(this.prefs);

  static Future<LocalStore> load() async {
    final prefs = await SharedPreferences.getInstance();
    return LocalStore(prefs);
  }

  Set<String> _stringSet(String key) =>
      prefs.getStringList(key)?.toSet() ?? <String>{};

  Future<void> _saveSet(String key, Set<String> values) =>
      prefs.setStringList(key, values.toList());

  Set<String> get doneLessons => _stringSet(_doneLessonsKey);

  Future<void> toggleLesson(String lessonId) async {
    final done = doneLessons;
    if (done.contains(lessonId)) {
      done.remove(lessonId);
    } else {
      done.add(lessonId);
    }
    await _saveSet(_doneLessonsKey, done);
  }

  Set<String> get favoriteLessons => _stringSet(_favoriteLessonsKey);

  Future<void> toggleFavoriteLesson(String lessonId) async {
    final favs = favoriteLessons;
    if (favs.contains(lessonId)) {
      favs.remove(lessonId);
    } else {
      favs.add(lessonId);
    }
    await _saveSet(_favoriteLessonsKey, favs);
  }

  Set<String> get favoritePrayers => _stringSet(_favoritePrayersKey);

  Future<void> toggleFavoritePrayer(String prayerId) async {
    final favs = favoritePrayers;
    if (favs.contains(prayerId)) {
      favs.remove(prayerId);
    } else {
      favs.add(prayerId);
    }
    await _saveSet(_favoritePrayersKey, favs);
  }

  List<PrayerIntention> get intentions {
    final raw = prefs.getString(_intentionsKey);
    if (raw == null || raw.isEmpty) return [];
    final list = jsonDecode(raw) as List<dynamic>;
    return list
        .map((e) => PrayerIntention.fromJson(e as Map<String, dynamic>))
        .toList();
  }

  Future<void> addIntention(String text) async {
    final items = intentions;
    items.add(PrayerIntention(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      text: text.trim(),
      createdAt: DateTime.now(),
    ));
    await prefs.setString(
      _intentionsKey,
      jsonEncode(items.map((i) => i.toJson()).toList()),
    );
  }

  Future<void> removeIntention(String id) async {
    final items = intentions.where((i) => i.id != id).toList();
    await prefs.setString(
      _intentionsKey,
      jsonEncode(items.map((i) => i.toJson()).toList()),
    );
  }

  int get rosaryCount => prefs.getInt(_rosaryCountKey) ?? 0;

  Future<void> incrementRosary() async {
    await prefs.setInt(_rosaryCountKey, rosaryCount + 1);
  }

  Future<void> resetRosary() async {
    await prefs.setInt(_rosaryCountKey, 0);
  }

  String get userName => prefs.getString(_userNameKey) ?? 'Cainã';

  Future<void> setUserName(String name) =>
      prefs.setString(_userNameKey, name.trim());

  /// Última lição aberta (id), para "continuar de onde parei".
  String? get lastLesson => prefs.getString(_lastLessonKey);

  Future<void> setLastLesson(String lessonId) =>
      prefs.setString(_lastLessonKey, lessonId);

  /// Última leitura bíblica, no formato 'livro:capítulo' (ex.: 'joa:3').
  String? get lastBible => prefs.getString(_lastBibleKey);

  Future<void> setLastBible(String bookId, int chapter) =>
      prefs.setString(_lastBibleKey, '$bookId:$chapter');

  Set<String> get favoriteSaints => _stringSet(_favoriteSaintsKey);

  Future<void> toggleFavoriteSaint(String saintId) async {
    final favs = favoriteSaints;
    if (favs.contains(saintId)) {
      favs.remove(saintId);
    } else {
      favs.add(saintId);
    }
    await _saveSet(_favoriteSaintsKey, favs);
  }

  /// Marcadores da Bíblia: chaves 'livro:capítulo:versículo'.
  Set<String> get bibleBookmarks => _stringSet(_bibleBookmarksKey);

  Future<void> toggleBibleBookmark(String key) async {
    final marks = bibleBookmarks;
    if (marks.contains(key)) {
      marks.remove(key);
    } else {
      marks.add(key);
    }
    await _saveSet(_bibleBookmarksKey, marks);
  }

  /// Destaques da Bíblia: chaves 'livro:capítulo:versículo'.
  Set<String> get bibleHighlights => _stringSet(_bibleHighlightsKey);

  Future<void> toggleBibleHighlight(String key) async {
    final marks = bibleHighlights;
    if (marks.contains(key)) {
      marks.remove(key);
    } else {
      marks.add(key);
    }
    await _saveSet(_bibleHighlightsKey, marks);
  }

  /// Anotações da Bíblia: mapa 'livro:capítulo:versículo' -> texto.
  Map<String, String> get bibleNotes {
    final raw = prefs.getString(_bibleNotesKey);
    if (raw == null || raw.isEmpty) return {};
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return decoded.map((k, v) => MapEntry(k, v as String));
  }

  Future<void> setBibleNote(String key, String text) async {
    final notes = bibleNotes;
    if (text.trim().isEmpty) {
      notes.remove(key);
    } else {
      notes[key] = text.trim();
    }
    await prefs.setString(_bibleNotesKey, jsonEncode(notes));
  }

  /// Tamanho da fonte de leitura (0.9 a 1.4; 1.0 é o padrão).
  double get fontScale => prefs.getDouble(_fontScaleKey) ?? 1.0;

  Future<void> setFontScale(double value) =>
      prefs.setDouble(_fontScaleKey, value.clamp(0.9, 1.4));

  /// Modo de leitura noturno (fundo escuro quente).
  bool get nightMode => prefs.getBool(_nightModeKey) ?? false;

  Future<void> setNightMode(bool value) =>
      prefs.setBool(_nightModeKey, value);
}
