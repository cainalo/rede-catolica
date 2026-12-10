/// Modelos de dados da Rede Católica (v1: tudo local, sem backend).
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
  });

  final String id;
  final String author;
  final String community;
  final String timeAgo;
  final String text;
  final int likes;
  final int comments;
  final String? tag;

  Post copyWith({int? likes, int? comments}) => Post(
        id: id,
        author: author,
        community: community,
        timeAgo: timeAgo,
        text: text,
        likes: likes ?? this.likes,
        comments: comments ?? this.comments,
        tag: tag,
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
  });

  final String id;
  final String name;
  final String place;
  final String description;
  final int members;
  final String meeting;
}

class Lesson {
  const Lesson({required this.id, required this.title, required this.minutes});

  final String id;
  final String title;
  final int minutes;
}

class StudyTrack {
  const StudyTrack({
    required this.id,
    required this.title,
    required this.description,
    required this.lessons,
  });

  final String id;
  final String title;
  final String description;
  final List<Lesson> lessons;

  double progress(Set<String> done) {
    if (lessons.isEmpty) return 0;
    final completed = lessons.where((l) => done.contains(l.id)).length;
    return completed / lessons.length;
  }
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
