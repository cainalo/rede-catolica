/// Modelos de dados da Rede Católica (v2: tudo local, sem backend).
///
/// A fase 2 ampliou os modelos com capas de imagem, texto completo das
/// lições, citações com referência e perguntas de reflexão. Todos os
/// campos novos são opcionais para não quebrar os dados existentes.
class Post {
  const Post({
    required this.id,
    required this.author,
    required this.community,
    required this.timeAgo,
    required this.text,
    required this.likes,
    required this.comments,
    this.tag,
    this.cover,
  });

  final String id;
  final String author;
  final String community;
  final String timeAgo;
  final String text;
  final int likes;
  final int comments;
  final String? tag;

  /// Caminho do asset de imagem de capa (ex.: 'assets/images/capa-velas.webp').
  final String? cover;

  Post copyWith({int? likes, int? comments}) => Post(
        id: id,
        author: author,
        community: community,
        timeAgo: timeAgo,
        text: text,
        likes: likes ?? this.likes,
        comments: comments ?? this.comments,
        tag: tag,
        cover: cover,
      );
}

class Community {
  const Community({
    required this.id,
    required this.name,
    required this.place,
    required this.description,
    required this.members,
    required this.meeting,
    this.cover,
  });

  final String id;
  final String name;
  final String place;
  final String description;
  final int members;
  final String meeting;

  /// Caminho do asset de imagem de capa.
  final String? cover;
}

/// Uma citação com referência real (Bíblia, Catecismo ou documento).
class Quote {
  const Quote({required this.text, required this.reference});

  /// Texto da citação.
  final String text;

  /// Referência (ex.: 'Jo 1,1', 'CIC 1324', 'SC 10').
  final String reference;
}

class Lesson {
  const Lesson({
    required this.id,
    required this.title,
    required this.minutes,
    this.body = const <String>[],
    this.quotes = const <Quote>[],
    this.questions = const <String>[],
    this.cover,
  });

  final String id;
  final String title;
  final int minutes;

  /// Texto completo da lição, em parágrafos.
  final List<String> body;

  /// Citações com referência real.
  final List<Quote> quotes;

  /// Perguntas para reflexão pessoal ou em comunidade.
  final List<String> questions;

  /// Caminho do asset de imagem de capa da lição.
  final String? cover;

  bool get hasContent => body.isNotEmpty;
}

class StudyTrack {
  const StudyTrack({
    required this.id,
    required this.title,
    required this.description,
    required this.lessons,
    this.cover,
  });

  final String id;
  final String title;
  final String description;
  final List<Lesson> lessons;

  /// Caminho do asset de imagem de capa do módulo.
  final String? cover;

  double progress(Set<String> done) {
    if (lessons.isEmpty) return 0;
    final completed = lessons.where((l) => done.contains(l.id)).length;
    return completed / lessons.length;
  }

  int get totalMinutes =>
      lessons.fold<int>(0, (sum, l) => sum + l.minutes);
}

class PrayerIntention {
  const PrayerIntention({
    required this.id,
    required this.text,
    required this.createdAt,
  });

  final String id;
  final String text;
  final DateTime createdAt;

  Map<String, dynamic> toJson() => {
        'id': id,
        'text': text,
        'createdAt': createdAt.toIso8601String(),
      };

  factory PrayerIntention.fromJson(Map<String, dynamic> json) =>
      PrayerIntention(
        id: json['id'] as String,
        text: json['text'] as String,
        createdAt: DateTime.parse(json['createdAt'] as String),
      );
}
