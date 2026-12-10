import 'dart:math';

import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

import '../data/bible_canon.dart';
import '../data/bible_text.dart';
import '../data/liturgical_calendar.dart';
import '../data/store.dart';
import '../data/saints_content.dart';
import '../data/study_content.dart';
import '../models/models.dart';
import '../services/daily_liturgy_service.dart';
import '../theme/app_theme.dart';
import '../widgets/animated_entrance.dart';
import '../widgets/floating_header.dart';
import '../widgets/motion.dart';
import 'bible_reader_screen.dart';
import 'lesson_reader_screen.dart';
import 'prayer_reader_screen.dart';
import 'prayer_screen.dart';
import 'saint_detail_screen.dart';

/// Tela inicial "Hoje": o dia litúrgico e o calendário de 2026.
///
/// O aplicativo gira em torno do calendário litúrgico: aqui aparecem
/// a data, o tempo litúrgico, a festa ou memória do dia, a cor
/// litúrgica, as leituras da missa (quando conhecidas), o jejum ou a
/// abstinência do dia, a hora de oração do momento e o que continuar
/// ("continuar de onde parei"). Abaixo, o calendário navegável de 2026
/// marca os dias de festa com a cor litúrgica.
class TodayScreen extends StatefulWidget {
  const TodayScreen({super.key, required this.store});

  final LocalStore store;

  @override
  State<TodayScreen> createState() => _TodayScreenState();
}

class _TodayScreenState extends State<TodayScreen> {
  final DailyLiturgyService _liturgyService = DailyLiturgyService();
  late Future<DailyLiturgy> _dailyLiturgy;

  @override
  void initState() {
    super.initState();
    _dailyLiturgy = _liturgyService.fetchFor(DateTime.now());
  }

  @override
  void dispose() {
    _liturgyService.close();
    super.dispose();
  }

  Future<void> _openExternal(String url) async {
    final opened = await launchUrl(
      Uri.parse(url),
      mode: LaunchMode.externalApplication,
    );
    if (!opened && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Não foi possível abrir o endereço.')),
      );
    }
  }

  Saint? _saintFor(DateTime date) {
    for (final saint in saints) {
      if (saint.feastMonth == date.month && saint.feastDay == date.day) {
        return saint;
      }
    }
    return null;
  }

  void _openSaintOfDay(DateTime date) {
    final saint = _saintFor(date);
    if (saint == null) {
      _openExternal('https://santo.cancaonova.com/');
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => SaintDetailScreen(store: widget.store, saint: saint),
      ),
    );
  }

  void _openPrayer(String prayerId) {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PrayerReaderScreen(
          store: widget.store,
          prayerId: prayerId,
        ),
      ),
    );
  }

  void _openPrayerArea() {
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => PrayerScreen(store: widget.store),
      ),
    );
  }

  void _openRandomReading({required bool gospelOnly}) {
    const gospelIds = {'mat', 'mrk', 'luk', 'jhn'};
    final choices = bibleChapters
        .where((chapter) => !gospelOnly || gospelIds.contains(chapter.bookId))
        .toList();
    if (choices.isEmpty) return;
    final chosen = choices[Random().nextInt(choices.length)];
    final book = _bookById(chosen.bookId);
    if (book == null) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BibleReaderScreen(
          store: widget.store,
          book: book,
          chapter: chosen.chapter,
        ),
      ),
    );
  }

  Widget _dailyLiturgyCard(LiturgicalDay day) {
    return FutureBuilder<DailyLiturgy>(
      future: _dailyLiturgy,
      builder: (context, snapshot) {
        final liturgy = snapshot.data;
        final readings = liturgy?.readings ?? const <DailyReading>[];
        return Padding(
          padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(17),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SectionLabel('LITURGIA DIÁRIA'),
                  const SizedBox(height: 7),
                  Text(
                    liturgy?.celebration ?? day.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'Georgia',
                      fontSize: 19,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (liturgy?.color.isNotEmpty == true)
                    Padding(
                      padding: const EdgeInsets.only(top: 4),
                      child: Text(
                        'Cor litúrgica: ${liturgy!.color}',
                        textAlign: TextAlign.center,
                        style: const TextStyle(color: AppTheme.muted),
                      ),
                    ),
                  const SizedBox(height: 12),
                  if (snapshot.connectionState == ConnectionState.waiting)
                    const Center(
                      child: Padding(
                        padding: EdgeInsets.all(8),
                        child: CircularProgressIndicator(strokeWidth: 2),
                      ),
                    )
                  else if (snapshot.hasError)
                    Text(
                      day.readings == null
                          ? 'Não foi possível consultar as referências agora.'
                          : 'Referências locais: ${day.readings}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(height: 1.5),
                    )
                  else if (readings.isEmpty)
                    const Text(
                      'As referências desta celebração não foram retornadas pelo serviço.',
                      textAlign: TextAlign.center,
                      style: TextStyle(height: 1.5),
                    )
                  else
                    for (final reading in readings)
                      Padding(
                        padding: const EdgeInsets.only(bottom: 6),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            SizedBox(
                              width: 92,
                              child: Text(
                                reading.label,
                                style: const TextStyle(
                                  color: AppTheme.goldDeep,
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            Expanded(
                              child: Text(
                                reading.reference,
                                style: const TextStyle(height: 1.4),
                              ),
                            ),
                          ],
                        ),
                      ),
                  const SizedBox(height: 8),
                  OutlinedButton.icon(
                    onPressed: () => _openExternal(
                      'https://liturgiadiaria.edicoescnbb.com.br/app/user/user/UserView.php',
                    ),
                    icon: const Icon(Icons.open_in_new, size: 17),
                    label: const Text('Abrir lecionário oficial da CNBB'),
                  ),
                  const Text(
                    'As referências são consultadas em um serviço comunitário; o texto litúrgico integral e a confirmação ficam no lecionário das Edições CNBB.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      color: AppTheme.muted,
                      fontSize: 11.5,
                      height: 1.45,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _saintOfDayCard(DateTime date) {
    final saint = _saintFor(date);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 10, 16, 0),
      child: Card(
        child: ListTile(
          leading: const Icon(Icons.wb_sunny_outlined, color: AppTheme.goldDeep),
          title: const Text(
            'Santo do dia',
            style: TextStyle(fontWeight: FontWeight.w700),
          ),
          subtitle: Text(
            saint?.name ?? 'Consultar o calendário dos santos de hoje',
          ),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => _openSaintOfDay(date),
        ),
      ),
    );
  }

  Widget _readingAndPrayerCard() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
      child: Card(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const SectionLabel('PALAVRA E ORAÇÃO'),
              const SizedBox(height: 7),
              const Text(
                'Separe alguns minutos para escutar a Palavra e responder a Deus em oração.',
                textAlign: TextAlign.center,
                style: TextStyle(height: 1.5),
              ),
              const SizedBox(height: 12),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: [
                  OutlinedButton.icon(
                    onPressed: () => _openRandomReading(gospelOnly: true),
                    icon: const Icon(Icons.auto_stories, size: 17),
                    label: const Text('Evangelho ao acaso'),
                  ),
                  OutlinedButton.icon(
                    onPressed: () => _openRandomReading(gospelOnly: false),
                    icon: const Icon(Icons.shuffle, size: 17),
                    label: const Text('Leitura ao acaso'),
                  ),
                ],
              ),
              const Divider(height: 24),
              const Align(
                alignment: Alignment.centerLeft,
                child: Text(
                  'Uma pequena rotina diária',
                  style: TextStyle(fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(height: 8),
              Wrap(
                alignment: WrapAlignment.center,
                spacing: 8,
                runSpacing: 8,
                children: [
                  TextButton(
                    onPressed: () => _openPrayer('pai-nosso'),
                    child: const Text('Manhã · Pai-Nosso'),
                  ),
                  TextButton(
                    onPressed: () => _openPrayer('angelus'),
                    child: const Text('Meio-dia · Angelus'),
                  ),
                  TextButton(
                    onPressed: () => _openPrayer('credo'),
                    child: const Text('Noite · Credo'),
                  ),
                ],
              ),
              TextButton.icon(
                onPressed: _openPrayerArea,
                icon: const Icon(Icons.self_improvement, size: 17),
                label: const Text('Ver todas as orações'),
              ),
            ],
          ),
        ),
      ),
    );
  }
  DateTime _selected = DateTime(2026, DateTime.now().month, DateTime.now().day);
  DateTime _visibleMonth = DateTime(2026, DateTime.now().month, 1);

  static const _months = [
    'janeiro', 'fevereiro', 'março', 'abril', 'maio', 'junho', 'julho',
    'agosto', 'setembro', 'outubro', 'novembro', 'dezembro',
  ];
  static const _weekdays = ['D', 'S', 'T', 'Q', 'Q', 'S', 'S'];

  String _longDate(DateTime date) {
    final weekday = [
      'segunda-feira', 'terça-feira', 'quarta-feira', 'quinta-feira',
      'sexta-feira', 'sábado', 'domingo',
    ][date.weekday - 1];
    return '$weekday, ${date.day} de ${_months[date.month - 1]} de ${date.year}';
  }

  Color _liturgicalColor(String color) {
    switch (color) {
      case 'vermelho':
        return AppTheme.crimsonBright;
      case 'verde':
        return const Color(0xFF2E6B34);
      case 'roxo':
        return const Color(0xFF5B2D8E);
      default:
        return AppTheme.goldDeep;
    }
  }

  /// Hora da Liturgia das Horas para o momento do dia.
  (String, String) _currentHour() {
    final hour = DateTime.now().hour;
    if (hour >= 5 && hour < 8) {
      return ('Laudes', 'Oração da manhã — o louvor do dia que nasce.');
    }
    if (hour >= 8 && hour < 12) {
      return ('Hora Média — Terça', 'Pequena pausa de oração no meio da manhã.');
    }
    if (hour >= 12 && hour < 15) {
      return ('Hora Média — Sexta', 'Pausa do meio-dia. Às 12h, reza-se o Angelus.');
    }
    if (hour >= 15 && hour < 18) {
      return ('Hora Média — Noa', 'Pausa da tarde, na hora da Paixão do Senhor.');
    }
    if (hour >= 18 && hour < 21) {
      return ('Vésperas', 'Oração da tarde — o louvor do fim do dia.');
    }
    if (hour >= 21 || hour < 5) {
      return ('Completas', 'Oração da noite, antes do descanso.');
    }
    return ('Ofício das Leituras', 'A oração da Palavra, em qualquer hora.');
  }

  bool get _isAngelusHour {
    final hour = DateTime.now().hour;
    return hour == 6 || hour == 12 || hour == 18;
  }

  BibleBook? _bookById(String id) {
    for (final book in bibleCanon) {
      if (book.id == id) return book;
    }
    return null;
  }

  Lesson? _lessonById(String id) {
    for (final track in studyModules) {
      for (final lesson in track.lessons) {
        if (lesson.id == id) return lesson;
      }
    }
    return null;
  }

  StudyTrack? _trackOfLesson(String id) {
    for (final track in studyModules) {
      if (track.lessons.any((l) => l.id == id)) return track;
    }
    return null;
  }

  void _openLesson(String lessonId) {
    final lesson = _lessonById(lessonId);
    final track = _trackOfLesson(lessonId);
    if (lesson == null || track == null) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => LessonReaderScreen(
          store: widget.store,
          track: track,
          lesson: lesson,
          onProgressChanged: () => setState(() {}),
        ),
      ),
    );
  }

  void _openBible(String lastBible) {
    final parts = lastBible.split(':');
    if (parts.length != 2) return;
    final book = _bookById(parts[0]);
    final chapter = int.tryParse(parts[1]);
    if (book == null || chapter == null) return;
    Navigator.of(context).push(
      MaterialPageRoute(
        builder: (_) => BibleReaderScreen(
          store: widget.store,
          book: book,
          chapter: chapter,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final today = liturgicalDayFor(DateTime.now());
    final selected = liturgicalDayFor(_selected);
    final hour = _currentHour();
    final lastLesson = widget.store.lastLesson;
    final lastBible = widget.store.lastBible;

    return ListView(
      padding: const EdgeInsets.only(
        top: FloatingHeader.topPadding,
        bottom: 120,
      ),
      children: [
        const SectionTitle(title: 'Hoje'),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 32),
          child: Text(
            _longDate(DateTime.now()),
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: AppTheme.muted,
              height: 1.45,
            ),
          ),
        ),
        const SizedBox(height: 16),
        // Cartão do dia litúrgico.
        AnimatedEntrance(
          index: 0,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppTheme.wine,
                borderRadius: BorderRadius.circular(22),
                border: Border.all(
                  color: AppTheme.gold.withValues(alpha: 0.35),
                  width: 0.9,
                ),
                boxShadow: [
                  BoxShadow(
                    color: AppTheme.wine.withValues(alpha: 0.16),
                    blurRadius: 18,
                    offset: const Offset(0, 7),
                  ),
                ],
              ),
              child: Column(
                children: [
                  const SectionLabel('TEMPO LITÚRGICO'),
                  const SizedBox(height: 8),
                  Text(
                    today.season,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'Georgia',
                      fontSize: 20,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                    ),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    today.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'Georgia',
                      fontSize: 24,
                      fontWeight: FontWeight.w600,
                      color: Colors.white,
                      height: 1.22,
                    ),
                    maxLines: 3,
                    overflow: TextOverflow.ellipsis,
                  ),
                  if (today.rank.isNotEmpty) ...[
                    const SizedBox(height: 6),
                    Text(
                      today.rank,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppTheme.goldSoft,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.5,
                        fontSize: 12,
                      ),
                    ),
                  ],
                  const SizedBox(height: 14),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Container(
                        width: 14,
                        height: 14,
                        decoration: BoxDecoration(
                          color: _liturgicalColor(today.color),
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white54),
                        ),
                      ),
                      const SizedBox(width: 8),
                      Flexible(
                        child: Text(
                          'Cor litúrgica: ${today.color}',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          softWrap: false,
                          style: const TextStyle(color: Colors.white),
                        ),
                      ),
                    ],
                  ),
                  if (today.readings != null) ...[
                    const SizedBox(height: 14),
                    Text(
                      'Leituras: ${today.readings!}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: Colors.white,
                        height: 1.6,
                      ),
                    ),
                  ] else ...[
                    const SizedBox(height: 14),
                    const Text(
                      'Leituras do dia: consulte o Lecionário da sua paróquia.',
                      textAlign: TextAlign.center,
                      style: TextStyle(color: Colors.white70, height: 1.6),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
        // Leituras do dia, santo do dia e rotina de oração.
        _dailyLiturgyCard(today),
        _saintOfDayCard(DateTime.now()),
        _readingAndPrayerCard(),
        // Jejum e abstinência.
        if (today.fasting != null)
          AnimatedEntrance(
            index: 1,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Row(
                    children: [
                      const Icon(
                        Icons.no_food,
                        color: AppTheme.crimson,
                        size: 28,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Jejum e abstinência',
                              style: TextStyle(fontWeight: FontWeight.w700),
                            ),
                            Text(
                              today.fasting!,
                              style: const TextStyle(height: 1.5),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        // Hora de oração do momento.
        AnimatedEntrance(
          index: 2,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Row(
                  children: [
                    const Icon(
                      Icons.schedule,
                      color: AppTheme.crimson,
                      size: 28,
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            _isAngelusHour
                                ? 'Hora do Angelus — ${hour.$1}'
                                : hour.$1,
                            style: const TextStyle(fontWeight: FontWeight.w700),
                          ),
                          Text(hour.$2, style: const TextStyle(height: 1.5)),
                        ],
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        Navigator.of(context).push(
                          MaterialPageRoute(
                            builder: (_) => PrayerReaderScreen(
                              store: widget.store,
                              prayerId: 'angelus',
                            ),
                          ),
                        );
                      },
                      child: const Text('Rezar'),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        // Continuar de onde parei.
        if (lastLesson != null || lastBible != null)
          AnimatedEntrance(
            index: 3,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text(
                        'CONTINUAR DE ONDE PAREI',
                        style: TextStyle(
                          color: AppTheme.goldDeep,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 2,
                          fontSize: 11,
                        ),
                      ),
                      const SizedBox(height: 8),
                      if (lastLesson != null)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(
                            Icons.menu_book,
                            color: AppTheme.crimson,
                          ),
                          title: Text(
                            _lessonById(lastLesson)?.title ?? 'Lição',
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          subtitle: const Text('Última lição aberta'),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => _openLesson(lastLesson),
                        ),
                      if (lastBible != null)
                        ListTile(
                          contentPadding: EdgeInsets.zero,
                          leading: const Icon(
                            Icons.book,
                            color: AppTheme.crimson,
                          ),
                          title: Text(
                            () {
                              final parts = lastBible.split(':');
                              final book = _bookById(parts[0]);
                              return book == null
                                  ? 'Bíblia'
                                  : '${book.name} ${parts[1]}';
                            }(),
                            style: const TextStyle(fontWeight: FontWeight.w600),
                          ),
                          subtitle: const Text('Última leitura bíblica'),
                          trailing: const Icon(Icons.chevron_right),
                          onTap: () => _openBible(lastBible),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        // Calendário de 2026.
        const SizedBox(height: 24),
        const SectionTitle(title: 'Calendário litúrgico 2026'),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Row(
                    children: [
                      IconButton(
                        constraints: const BoxConstraints.tightFor(
                          width: 40,
                          height: 40,
                        ),
                        padding: EdgeInsets.zero,
                        icon: const Icon(Icons.chevron_left),
                        onPressed: _visibleMonth.month > 1
                            ? () => setState(() {
                                  _visibleMonth = DateTime(
                                    2026,
                                    _visibleMonth.month - 1,
                                    1,
                                  );
                                })
                            : null,
                        tooltip: 'Mês anterior',
                      ),
                      Expanded(
                        child: Text(
                          '${_months[_visibleMonth.month - 1][0].toUpperCase()}${_months[_visibleMonth.month - 1].substring(1)} de 2026',
                          maxLines: 1,
                          softWrap: false,
                          overflow: TextOverflow.ellipsis,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontFamily: 'Georgia',
                            fontSize: 16,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      IconButton(
                        constraints: const BoxConstraints.tightFor(
                          width: 40,
                          height: 40,
                        ),
                        padding: EdgeInsets.zero,
                        icon: const Icon(Icons.chevron_right),
                        onPressed: _visibleMonth.month < 12
                            ? () => setState(() {
                                  _visibleMonth = DateTime(
                                    2026,
                                    _visibleMonth.month + 1,
                                    1,
                                  );
                                })
                            : null,
                        tooltip: 'Próximo mês',
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      for (final day in _weekdays)
                        Expanded(
                          child: Center(
                            child: Text(
                              day,
                              style: const TextStyle(
                                fontWeight: FontWeight.w700,
                                color: AppTheme.muted,
                                fontSize: 12,
                              ),
                            ),
                          ),
                        ),
                    ],
                  ),
                  const SizedBox(height: 6),
                  ..._monthRows(),
                  const SizedBox(height: 12),
                  const Divider(),
                  const SizedBox(height: 8),
                  Text(
                    selected.title,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontFamily: 'Georgia',
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  if (selected.rank.isNotEmpty)
                    Text(
                      selected.rank,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppTheme.goldDeep,
                        fontWeight: FontWeight.w700,
                        letterSpacing: 1.5,
                        fontSize: 12,
                      ),
                    ),
                  const SizedBox(height: 6),
                  Text(
                    '${selected.season} · cor ${selected.color}',
                    textAlign: TextAlign.center,
                    style: const TextStyle(color: AppTheme.muted),
                  ),
                  if (selected.readings != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      'Leituras: ${selected.readings!}',
                      textAlign: TextAlign.center,
                      style: const TextStyle(height: 1.5),
                    ),
                  ],
                  if (selected.fasting != null) ...[
                    const SizedBox(height: 6),
                    Text(
                      selected.fasting!,
                      textAlign: TextAlign.center,
                      style: const TextStyle(
                        color: AppTheme.crimson,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  List<Widget> _monthRows() {
    final first = DateTime(2026, _visibleMonth.month, 1);
    final daysInMonth = DateTime(2026, _visibleMonth.month + 1, 0).day;
    // Domingo = 0 no calendário.
    final startOffset = first.weekday % 7;
    final cells = <Widget>[];
    final total = startOffset + daysInMonth;
    final rows = (total / 7).ceil();
    var day = 1;
    for (var row = 0; row < rows; row++) {
      final rowCells = <Widget>[];
      for (var col = 0; col < 7; col++) {
        final index = row * 7 + col;
        if (index < startOffset || day > daysInMonth) {
          rowCells.add(const Expanded(child: SizedBox(height: 40)));
        } else {
          final date = DateTime(2026, _visibleMonth.month, day);
          final info = liturgicalDayFor(date);
          final isSelected = _selected.year == date.year &&
              _selected.month == date.month &&
              _selected.day == date.day;
          final isToday = DateTime.now().year == date.year &&
              DateTime.now().month == date.month &&
              DateTime.now().day == date.day;
          final currentDay = day;
          rowCells.add(
            Expanded(
              child: GestureDetector(
                onTap: () => setState(() => _selected = date),
                child: Container(
                  height: 40,
                  decoration: BoxDecoration(
                    color: isSelected
                        ? AppTheme.crimson
                        : isToday
                            ? AppTheme.gold.withValues(alpha: 0.25)
                            : null,
                    shape: BoxShape.circle,
                  ),
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Text(
                        '$currentDay',
                        style: TextStyle(
                          fontWeight: isSelected || isToday
                              ? FontWeight.w800
                              : FontWeight.w400,
                          color: isSelected
                              ? Colors.white
                              : AppTheme.ink,
                        ),
                      ),
                      if (info.rank.isNotEmpty)
                        Positioned(
                          bottom: 4,
                          child: Container(
                            width: 5,
                            height: 5,
                            decoration: BoxDecoration(
                              color: isSelected
                                  ? AppTheme.goldSoft
                                  : _liturgicalColor(info.color),
                              shape: BoxShape.circle,
                            ),
                          ),
                        ),
                    ],
                  ),
                ),
              ),
            ),
          );
          day++;
        }
      }
      cells.add(Row(children: rowCells));
    }
    return cells;
  }
}
