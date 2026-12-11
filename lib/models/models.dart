/// Modelos de dados da Rede Católica (v3: estudo e oração, sem rede social).
///
/// A fase 3 removeu os modelos de rede social (Post e Community) e
/// acrescentou os modelos de oração: orações clássicas, terço, novena,
/// Liturgia das Horas e oração do dia. Os modelos de estudo (Lesson e
/// StudyTrack) continuam como na fase 2, com texto completo, citações
/// com referência real e perguntas de reflexão.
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

/// Uma oração clássica da tradição da Igreja (texto integral).
class ClassicPrayer {
  const ClassicPrayer({
    required this.id,
    required this.title,
    required this.body,
    this.category = 'Orações fundamentais',
    this.reference,
    this.latin,
  });

  final String id;
  final String title;

  /// Grupo temático para organizar a biblioteca de orações.
  final String category;

  /// Texto integral da oração, em português.
  final String body;

  /// Fonte ou indicação de uso (ex.: 'Mt 6,9-13', 'Tradição da Igreja').
  final String? reference;

  /// Versão oficial em latim, quando existe.
  final String? latin;
}

/// Um mistério do terço: título, passagem bíblica e meditação curta.
class RosaryMystery {
  const RosaryMystery({
    required this.title,
    required this.scripture,
    required this.meditation,
  });

  final String title;

  /// Referência bíblica do mistério (ex.: 'Lc 1,26-38').
  final String scripture;

  /// Meditação curta para acompanhar as dezenas.
  final String meditation;
}

/// Um conjunto de mistérios do terço (Gozosos, Luminosos, Dolorosos
/// ou Gloriosos), com os dias da semana em que tradicionalmente se reza.
class RosarySet {
  const RosarySet({
    required this.id,
    required this.title,
    required this.days,
    required this.mysteries,
  });

  final String id;
  final String title;

  /// Dias da semana em que se reza este conjunto (ex.: 'Segunda e sábado').
  final String days;

  /// Os cinco mistérios, na ordem tradicional.
  final List<RosaryMystery> mysteries;
}

/// Um dia de novena: tema, meditação e referência bíblica.
class NovenaDay {
  const NovenaDay({
    required this.day,
    required this.title,
    required this.body,
    required this.scripture,
  });

  /// Dia da novena (1 a 9).
  final int day;
  final String title;

  /// Meditação do dia.
  final String body;

  /// Referência bíblica do dia.
  final String scripture;
}

/// Uma hora da Liturgia das Horas: nome, horário e estrutura.
class LiturgyHourInfo {
  const LiturgyHourInfo({
    required this.name,
    required this.time,
    required this.description,
    required this.structure,
  });

  final String name;

  /// Quando se reza (ex.: 'Ao amanhecer').
  final String time;

  /// O que é esta hora e qual o seu sentido.
  final String description;

  /// Estrutura da celebração (hino, salmos, leitura, cântico...).
  final String structure;
}

/// A oração do dia: uma oração clássica para cada dia da semana.
class DailyPrayer {
  const DailyPrayer({
    required this.weekday,
    required this.title,
    required this.prayerId,
    required this.intro,
  });

  /// Dia da semana (1 = segunda-feira ... 7 = domingo, como DateTime.weekday).
  final int weekday;
  final String title;

  /// Id da oração clássica correspondente, em [classicPrayers].
  final String prayerId;

  /// Apresentação curta do dia.
  final String intro;
}

/// Um livro do cânone católico (73 livros).
class BibleBook {
  const BibleBook({
    required this.id,
    required this.name,
    required this.testament,
    required this.group,
    required this.chapters,
    this.deuterocanonical = false,
  });

  /// Id curto (ex.: 'gen', 'psa', 'mat', '1co').
  final String id;

  /// Nome em português (ex.: 'Gênesis', 'Salmos', 'Mateus').
  final String name;

  /// 'AT' (Antigo Testamento) ou 'NT' (Novo Testamento).
  final String testament;

  /// Grupo (ex.: 'Pentateuco', 'Evangelhos', 'Cartas').
  final String group;

  /// Número de capítulos.
  final int chapters;

  /// Livro deuterocanônico (presente no cânone católico).
  final bool deuterocanonical;
}

/// Um versículo com texto integral.
class BibleVerse {
  const BibleVerse(
    this.number,
    this.text, {
    this.endNumber,
    this.sectionTitle,
    this.paragraphStart = false,
  });

  /// Primeiro número do versículo ou intervalo.
  final int number;

  /// Último número quando a fonte reúne mais de um versículo.
  final int? endNumber;

  /// Título de seção preservado da edição USFM, quando disponível.
  final String? sectionTitle;

  /// Início de parágrafo/estrofe conforme a marcação editorial da fonte.
  final bool paragraphStart;

  final String text;

  String get label => endNumber != null && endNumber != number
      ? '$number–$endNumber'
      : '$number';
}

/// Um capítulo com texto integral incluído no aplicativo.
class BibleChapter {
  const BibleChapter({
    required this.bookId,
    required this.chapter,
    required this.verses,
  });

  final String bookId;
  final int chapter;
  final List<BibleVerse> verses;
}

/// Um santo: festa litúrgica, biografia e imagem.
class Saint {
  const Saint({
    required this.id,
    required this.name,
    required this.feastMonth,
    required this.feastDay,
    required this.category,
    required this.years,
    required this.bio,
    this.sources = const <String>[],
    required this.image,
  });

  /// Id curto (ex.: 'pedro', 'dulce').
  final String id;
  final String name;

  /// Mês (1-12) e dia da festa litúrgica.
  final int feastMonth;
  final int feastDay;

  /// Categoria (ex.: 'Apóstolo', 'Mártir', 'Doutor da Igreja').
  final String category;

  /// Anos de vida (ex.: 'c. 1 – 67', '1873–1897').
  final String years;

  /// Biografia em parágrafos (fatos reais e verificáveis).
  final List<String> bio;

  /// Referências bíblicas, fontes antigas e biografias institucionais consultadas.
  final List<String> sources;

  /// Caminho do asset da imagem (ex.: 'assets/images/santos/pedro.webp').
  final String image;

  /// Data da festa, para ordenação e filtro.
  DateTime feastDate(int year) => DateTime(year, feastMonth, feastDay);
}

/// Um documento da Igreja: resumo fiel e trechos com referência exata.
class ChurchDocument {
  const ChurchDocument({
    required this.id,
    required this.title,
    required this.kind,
    required this.year,
    required this.summary,
    this.excerpts = const <Quote>[],
  });

  final String id;
  final String title;

  /// Tipo: 'Catecismo', 'Concílio Vaticano II' ou 'Encíclica'.
  final String kind;

  /// Ano de publicação/promulgação.
  final int year;

  /// Resumo fiel do documento, em parágrafos.
  final List<String> summary;

  /// Trechos curtos com referência exata (documento + parágrafo).
  final List<Quote> excerpts;
}

/// Um dia do calendário litúrgico de 2026.
class LiturgicalDay {
  const LiturgicalDay({
    required this.date,
    required this.season,
    required this.title,
    required this.rank,
    required this.color,
    this.readings,
    this.fasting,
  });

  final DateTime date;

  /// Tempo litúrgico (ex.: 'Quaresma', 'Tempo Comum', 'Advento').
  final String season;

  /// Nome do dia (festa, memória ou dia da semana do tempo).
  final String title;

  /// Grau da celebração (ex.: 'Solenidade', 'Festa', 'Memória', '').
  final String rank;

  /// Cor litúrgica ('branco', 'vermelho', 'verde' ou 'roxo').
  final String color;

  /// Referências das leituras da missa, quando conhecidas.
  final String? readings;

  /// Jejum/abstinência do dia, quando houver.
  final String? fasting;
}
