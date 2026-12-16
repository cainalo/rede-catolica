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
  static const _bibleFontFamilyKey = 'bible_font_family_v1';
  static const _bibleTextAlignmentKey = 'bible_text_alignment_v1';
  static const _liturgicalAccentsKey = 'liturgical_accents_v1';
  static const _lightThemeKey = 'app_light_theme_v1';
  static const _journeyEventsKey = 'journey_events_v1';
  static const _courseScoresKey = 'course_scores_v1';
  static const _completedCoursesKey = 'completed_courses_v1';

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

  /// Tema da Bíblia: o modo claro/escuro é sempre herdado do aplicativo.
  /// A chave antiga de modo noturno é mantida apenas para compatibilidade.
  bool get nightMode => !isLightTheme;

  /// Família tipográfica persistida para a leitura bíblica.
  String get bibleFontFamily => prefs.getString(_bibleFontFamilyKey) ?? 'serif';

  Future<void> setBibleFontFamily(String value) =>
      prefs.setString(_bibleFontFamilyKey, value == 'sans' ? 'sans' : 'serif');

  /// Alinhamento: 'justify' ou 'left'.
  String get bibleTextAlignment =>
      prefs.getString(_bibleTextAlignmentKey) ?? 'justify';

  Future<void> setBibleTextAlignment(String value) =>
      prefs.setString(_bibleTextAlignmentKey, value == 'left' ? 'left' : 'justify');

  bool get liturgicalAccents => prefs.getBool(_liturgicalAccentsKey) ?? true;

  Future<void> setLiturgicalAccents(bool value) =>
      prefs.setBool(_liturgicalAccentsKey, value);

  /// Aparência geral do aplicativo; o padrão permanece cinematográfico escuro.
  bool get isLightTheme => prefs.getBool(_lightThemeKey) ?? false;

  Future<void> setLightTheme(bool value) =>
      prefs.setBool(_lightThemeKey, value);

  /// Histórico local das três trilhas da Jornada.
  List<Map<String, String>> get journeyEvents {
    final raw = prefs.getString(_journeyEventsKey);
    if (raw == null || raw.isEmpty) return [];
    final decoded = jsonDecode(raw) as List<dynamic>;
    return decoded.map((item) => Map<String, String>.from(item as Map)).toList();
  }

  static const Set<String> journeyKinds = {'word', 'prayer', 'study'};

  String _journeyDateKey(DateTime date) =>
      '${date.year.toString().padLeft(4, '0')}-'
      '${date.month.toString().padLeft(2, '0')}-'
      '${date.day.toString().padLeft(2, '0')}';

  Set<String> journeyKindsForDay(DateTime date) {
    final key = _journeyDateKey(date);
    return journeyEvents.where((event) => event['day'] == key)
        .map((event) => event['kind']!).toSet();
  }

  bool journeyKindCompletedToday(String kind) =>
      journeyKindsForDay(DateTime.now()).contains(kind);

  /// Cada trilha concede pontos no máximo uma vez por dia.
  Future<bool> recordJourneyActivity({
    required String kind,
    required String sourceId,
    DateTime? at,
  }) async {
    if (!journeyKinds.contains(kind)) {
      throw ArgumentError.value(kind, 'kind', 'Trilha desconhecida.');
    }
    final day = _journeyDateKey(at ?? DateTime.now());
    final events = journeyEvents;
    if (events.any((event) => event['day'] == day && event['kind'] == kind)) {
      return false;
    }
    events.add({'kind': kind, 'sourceId': sourceId, 'day': day});
    await prefs.setString(_journeyEventsKey, jsonEncode(events));
    return true;
  }

  int journeyDaysForKind(String kind) => journeyEvents
      .where((event) => event['kind'] == kind)
      .map((event) => event['day'])
      .toSet()
      .length;

  int get journeyDaysWithAllPaths {
    final byDay = <String, Set<String>>{};
    for (final event in journeyEvents) {
      byDay.putIfAbsent(event['day']!, () => <String>{}).add(event['kind']!);
    }
    return byDay.values.where((kinds) => kinds.containsAll(journeyKinds)).length;
  }

  int get journeyActiveDays =>
      journeyEvents.map((event) => event['day']).toSet().length;

  int journeyXpAt(DateTime date) {
    final kinds = journeyKindsForDay(date);
    if (kinds.isEmpty) return 0;
    return kinds.length * 10 + (kinds.containsAll(journeyKinds) ? 15 : 0);
  }

  int get journeyXp {
    final days = journeyEvents.map((event) => event['day']!).toSet();
    return days.fold<int>(
      0,
      (total, day) => total + journeyXpAt(DateTime.parse('${day}T12:00:00')),
    );
  }

  int get journeyLevel => journeyXp ~/ 120 + 1;
  int get journeyLevelProgress => journeyXp % 120;

  int get journeyBestStreak {
    final days = journeyEvents.map((event) => event['day']!).toSet().toList()..sort();
    if (days.isEmpty) return 0;
    var best = 1;
    var current = 1;
    var previous = DateTime.parse('${days.first}T00:00:00Z');
    for (final key in days.skip(1)) {
      final date = DateTime.parse('${key}T00:00:00Z');
      current = date.difference(previous).inDays == 1 ? current + 1 : 1;
      if (current > best) best = current;
      previous = date;
    }
    return best;
  }

  int journeyDaysInLastWeek([DateTime? reference]) {
    final now = reference ?? DateTime.now();
    final today = DateTime.utc(now.year, now.month, now.day);
    var count = 0;
    for (var offset = 0; offset < 7; offset++) {
      if (journeyKindsForDay(today.subtract(Duration(days: offset))).isNotEmpty) count++;
    }
    return count;
  }



  /// Melhor nota obtida em cada avaliação final de curso.
  Map<String, int> get courseBestScores {
    final raw = prefs.getString(_courseScoresKey);
    if (raw == null || raw.isEmpty) return {};
    final decoded = jsonDecode(raw) as Map<String, dynamic>;
    return decoded.map((key, value) => MapEntry(key, (value as num).toInt()));
  }

  int courseBestScore(String courseId) => courseBestScores[courseId] ?? 0;

  Set<String> get completedCourses => _stringSet(_completedCoursesKey);

  bool courseCompleted(String courseId) => completedCourses.contains(courseId);

  /// Guarda a melhor nota e registra a aprovação com 80% ou mais.
  Future<bool> recordCourseAssessment(
    String courseId,
    int score, {
    required int totalQuestions,
  }) async {
    if (courseId.trim().isEmpty || totalQuestions <= 0 ||
        score < 0 || score > totalQuestions) {
      throw ArgumentError('Resultado de avaliação inválido.');
    }
    final scores = courseBestScores;
    if (score > (scores[courseId] ?? -1)) {
      scores[courseId] = score;
      await prefs.setString(_courseScoresKey, jsonEncode(scores));
    }
    final passed = score * 5 >= totalQuestions * 4;
    if (passed) {
      final completed = completedCourses..add(courseId);
      await _saveSet(_completedCoursesKey, completed);
    }
    return passed;
  }


}
