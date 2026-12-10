import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../models/models.dart';

/// Persistência local (v1). Tudo fica no aparelho, em JSON.
/// Quando o backend existir, esta classe vira uma camada de cache.
class LocalStore {
  static const _likedPostsKey = 'liked_posts_v1';
  static const _joinedCommunitiesKey = 'joined_communities_v1';
  static const _doneLessonsKey = 'done_lessons_v1';
  static const _favoriteLessonsKey = 'favorite_lessons_v1';
  static const _intentionsKey = 'intentions_v1';
  static const _rosaryCountKey = 'rosary_count_v1';
  static const _userNameKey = 'user_name_v1';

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

  Set<String> get likedPosts => _stringSet(_likedPostsKey);

  Future<void> toggleLike(String postId) async {
    final liked = likedPosts;
    if (liked.contains(postId)) {
      liked.remove(postId);
    } else {
      liked.add(postId);
    }
    await _saveSet(_likedPostsKey, liked);
  }

  Set<String> get joinedCommunities => _stringSet(_joinedCommunitiesKey);

  Future<void> toggleJoin(String communityId) async {
    final joined = joinedCommunities;
    if (joined.contains(communityId)) {
      joined.remove(communityId);
    } else {
      joined.add(communityId);
    }
    await _saveSet(_joinedCommunitiesKey, joined);
  }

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
}
