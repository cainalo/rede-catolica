import 'package:flutter/material.dart';

import '../data/bible_canon.dart';
import '../data/saint_profiles.dart';
import '../data/store.dart';
import '../models/models.dart';
import '../theme/app_theme.dart';
import '../widgets/floating_header.dart';
import '../widgets/immersive_reading.dart';
import 'bible_reader_screen.dart';

class SaintSectionScreen extends StatelessWidget {
  const SaintSectionScreen({
    super.key,
    required this.store,
    required this.saint,
    required this.sectionId,
  });

  final LocalStore store;
  final Saint saint;
  final String sectionId;

  static const _months = [
    'janeiro','fevereiro','março','abril','maio','junho',
    'julho','agosto','setembro','outubro','novembro','dezembro',
  ];

  String get _title => switch (sectionId) {
    'biografia' => 'Biografia',
    'espiritualidade' => 'Espiritualidade',
    'citacoes' => 'Citações e ensinamentos',
    'obras' => 'Obras e missão',
    'devocao' => 'Festa e devoção',
    'legado' => 'Legado na Igreja',
    'escritura' => 'Na Sagrada Escritura',
    'fontes' => 'Fontes e referências',
    _ => 'Dossiê do santo',
  };

  Map<String, String> get _bookIds => const {
    'Gn':'gen','Ex':'exo','Lv':'lev','Nm':'num','Dt':'deu','Js':'jos','Jz':'jdg',
    'Rt':'rut','1Sm':'1sa','2Sm':'2sa','1Rs':'1ki','2Rs':'2ki','1Cr':'1ch',
    '2Cr':'2ch','Esd':'ezr','Ne':'neh','Tb':'tob','Jt':'jdt','Est':'est',
    '1Mc':'1ma','2Mc':'2ma','Jó':'job','Sl':'psa','Pr':'pro','Ecl':'ecc',
    'Ct':'sng','Sb':'wis','Eclo':'sir','Is':'isa','Jr':'jer','Lm':'lam',
    'Br':'bar','Ez':'eze','Dn':'dan','Os':'hos','Jl':'joe','Am':'amo',
    'Ab':'oba','Jn':'jon','Mq':'mic','Na':'nah','Hab':'hab','Sf':'zep',
    'Ag':'hag','Zc':'zec','Ml':'mal','Mt':'mat','Mc':'mrk','Lc':'luk',
    'Jo':'jhn','At':'act','Rm':'rom','1Cor':'1co','2Cor':'2co','1Co':'1co',
    '2Co':'2co','Gl':'gal','Ef':'eph','Fl':'php','Cl':'col','1Ts':'1th',
    '2Ts':'2th','1Tm':'1ti','2Tm':'2ti','Tt':'tit','Fm':'phm','Hb':'heb',
    'Tg':'jas','1Pd':'1pe','2Pd':'2pe','1Jo':'1jn','2Jo':'2jn','3Jo':'3jn',
    'Jd':'jud','Ap':'rev',
  };

  List<_ScriptureReference> get _scriptureReferences {
    final profile = saintProfileFor(saint);
    final text = [
      ...saint.bio,
      ...profile.sections.expand((section) => section.paragraphs),
    ].join(' ');
    final pattern = RegExp(
      r'\b(1Cor|2Cor|1Co|2Co|1Sm|2Sm|1Rs|2Rs|1Cr|2Cr|1Mc|2Mc|1Ts|2Ts|1Tm|2Tm|1Pd|2Pd|1Jo|2Jo|3Jo|Gn|Ex|Lv|Nm|Dt|Js|Jz|Rt|Esd|Ne|Tb|Jt|Est|Jó|Sl|Pr|Eclo|Ecl|Ct|Sb|Is|Jr|Lm|Br|Ez|Dn|Os|Jl|Am|Ab|Jn|Mq|Na|Hab|Sf|Ag|Zc|Ml|Mt|Mc|Lc|Jo|At|Rm|Gl|Ef|Fl|Cl|Tt|Fm|Hb|Tg|Jd|Ap)\s+(\d+),(\d+)(?:[-–](\d+))?',
    );
    final found = <String, _ScriptureReference>{};
    for (final match in pattern.allMatches(text)) {
      final id = _bookIds[match.group(1)];
      final chapter = int.tryParse(match.group(2) ?? '');
      final start = int.tryParse(match.group(3) ?? '');
      final end = int.tryParse(match.group(4) ?? '') ?? start;
      if (id == null || chapter == null || start == null || end == null) continue;
      final key = '$id:$chapter:$start:$end';
      found.putIfAbsent(key, () => _ScriptureReference(
        bookId: id, chapter: chapter, start: start, end: end, label: match.group(0)!,
      ));
    }
    return found.values.toList();
  }

  void _openScripture(BuildContext context, _ScriptureReference reference) {
    final book = bibleCanon.firstWhere((item) => item.id == reference.bookId);
    Navigator.of(context).push(MaterialPageRoute(
      builder: (_) => BibleReaderScreen(
        store: store, book: book, chapter: reference.chapter,
        startVerse: reference.start, endVerse: reference.end,
      ),
    ));
  }

  List<String> get _sources {
    final profile = saintProfileFor(saint);
    return <String>{...saint.sources, ...profile.sources}.toList();
  }

  @override
  Widget build(BuildContext context) {
    final profile = saintProfileFor(saint);
    final refs = _scriptureReferences;
    final content = switch (sectionId) {
      'biografia' => _biography(profile),
      'espiritualidade' => _spirituality(profile),
      'citacoes' => _quotes(context, profile, refs),
      'obras' => _works(context, profile),
      'devocao' => _devotion(),
      'legado' => _legacy(profile),
      'escritura' => _scripture(context, refs),
      'fontes' => _bibliography(profile),
      _ => <Widget>[_NoteBox('Seção não encontrada.')],
    };

    return Scaffold(
      backgroundColor: AppTheme.paper,
      body: Stack(children: [
        ImmersiveBackdrop(
          image: saint.image ?? 'assets/images/capa-comunidade.webp',
          lightImage: saint.image ?? 'assets/images/capa-comunidade.webp',
          lightDarkness: 0.08,
          darkness: 0.88,
        ),
        ListView(
          padding: const EdgeInsets.only(
            top: FloatingHeader.topPadding,
            bottom: 40,
          ),
          children: [
            SizedBox(
              height: 236,
              child: Stack(
                fit: StackFit.expand,
                children: [
                  Image.asset(
                    saint.image ?? 'assets/images/capa-comunidade.webp',
                    fit: BoxFit.cover,
                    alignment: Alignment(0, -0.25),
                    errorBuilder: (_, _, _) =>
                        const ColoredBox(color: AppTheme.wine),
                  ),
                  const ColoredBox(color: Color(0x8C100D13)),
                  const DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Color(0x55000000),
                          Color(0x44000000),
                          Color(0xE6100D13),
                        ],
                      ),
                    ),
                  ),
                  Positioned(
                    left: 24,
                    right: 24,
                    bottom: 24,
                    child: Column(
                      children: [
                        Text(
                          saint.name.toUpperCase(),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: AppTheme.goldSoft,
                            fontSize: 10,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 1.5,
                          ),
                        ),
                        const SizedBox(height: 7),
                        Text(
                          _title,
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            color: Colors.white,
                            fontFamily: 'Georgia',
                            fontSize: 26,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 18),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 20),
                  ...content,
                ],
              ),
            ),
          ],
        ),
        FloatingHeader(
          leading: FloatingHeaderButton(icon: Icons.arrow_back, tooltip: 'Voltar',
            onPressed: () => Navigator.of(context).pop()),
        ),
      ]),
    );
  }

  List<Widget> _biography(SaintProfile? profile) => [
    _IntroBox(title: 'Trajetória biográfica',
      text: 'Uma leitura da vida de ${saint.name}, situada no contexto histórico e eclesial.'),
    if (profile != null && profile.sections.isNotEmpty)
      for (final section in profile.sections)
        _EditorialText(title: section.title, paragraphs: section.paragraphs),
    if (profile == null)
      for (var i = 0; i < saint.bio.length; i++)
        _TimelineParagraph(number: i + 1, text: saint.bio[i]),
    _NoteBox('As informações históricas e os pontos de incerteza devem ser lidos à luz das referências listadas em Fontes.'),
  ];

  List<Widget> _quotes(BuildContext context, SaintProfile? profile, List<_ScriptureReference> refs) => [
    _IntroBox(title: 'Palavras preservadas',
      text: 'Os trechos aparecem acompanhados de sua origem. Textos bíblicos, escritos próprios e testemunhos históricos não são tratados como se fossem a mesma coisa.'),
    if (profile != null && profile.quotes.isNotEmpty)
      for (final quote in profile.quotes)
        Container(
          margin: const EdgeInsets.only(bottom: 12),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(color: AppTheme.wine,
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: AppTheme.gold.withValues(alpha: 0.38))),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Icon(Icons.format_quote_rounded, color: AppTheme.goldSoft, size: 27),
            SizedBox(height: 8),
            Text(quote.text, style: TextStyle(fontFamily: 'Georgia',
              fontSize: 18, height: 1.5, fontStyle: FontStyle.italic, color: Colors.white)),
            SizedBox(height: 10),
            Text(quote.source, style: TextStyle(
              color: AppTheme.goldSoft, fontWeight: FontWeight.w800, fontSize: 11)),
            if (quote.note != null) ...[
              SizedBox(height: 6),
              Text(quote.note!, style: TextStyle(color: Colors.white70, fontSize: 11.5, height: 1.4)),
            ],
          ]),
        )
    else
      _NoteBox('Não há citações textuais atribuídas a este santo com segurança documental.'),
    if (refs.isNotEmpty) ...[
      _SectionHeading('Passagens bíblicas relacionadas'),
      for (final ref in refs)
        _ReferenceButton(label: ref.label, onTap: () => _openScripture(context, ref)),
    ],
    _SectionHeading('Fontes para conferência'),
    for (final source in _sources.take(6)) _SourceLine(text: source),
  ];

  List<Widget> _works(BuildContext context, SaintProfile? profile) => [
    _IntroBox(title: 'Obras, escritos e missão',
      text: 'Nem todo santo deixou livros ou tratados. Quando há escritos conhecidos, eles são identificados; em outros casos, o testemunho é conhecido por fontes biográficas e históricas.'),
    if (profile != null && profile.works.isNotEmpty)
      for (final work in profile.works)
        Card(
          margin: const EdgeInsets.only(bottom: 10),
          child: Padding(
            padding: const EdgeInsets.all(15),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text(work.kind.toUpperCase(), style: TextStyle(
                color: AppTheme.goldDeep, fontSize: 9.5, fontWeight: FontWeight.w800, letterSpacing: 1.0)),
              SizedBox(height: 5),
              Text(work.title, style: Theme.of(context).textTheme.titleMedium),
              SizedBox(height: 5),
              Text(work.description, style: TextStyle(height: 1.5)),
            ]),
          ),
        )
    else ...[
      _NoteBox('Não há obras escritas atribuídas a este santo com segurança documental. A ausência de livros conhecidos não diminui o valor de sua vida, missão ou testemunho.'),
      _EditorialText(title: 'A vida como testemunho', paragraphs: saint.bio.take(3).toList()),
    ],
    if (profile != null && profile.sections.isNotEmpty) ...[
      _SectionHeading('Atuação e contexto'),
      for (final section in profile.sections.where((s) =>
        s.id == 'ensino' || s.id == 'obras' || s.id == 'missao' || s.id == 'roma'))
        _EditorialText(title: section.title, paragraphs: section.paragraphs),
    ],
  ];

  List<Widget> _spirituality(SaintProfile? profile) => [
    _IntroBox(title: 'Um caminho de vida cristã',
      text: 'A espiritualidade é apresentada como leitura interpretativa da trajetória, não como uma coleção de frases supostamente pronunciadas pelo santo.'),
    if (profile != null && profile.legacy.isNotEmpty)
      for (var i = 0; i < profile.legacy.length; i++)
        _NumberedTheme(number: i + 1, text: profile.legacy[i])
    else ...[
      _NoteBox('Síntese editorial baseada na categoria, na biografia e nas fontes desta ficha. Não constitui citação direta nem substitui um estudo especializado.'),
      _EditorialText(title: 'Testemunho e contexto', paragraphs: saint.bio.take(3).toList()),
    ],
    if (profile != null && profile.sections.isNotEmpty) ...[
      _SectionHeading('Capítulos para aprofundar'),
      for (final section in profile.sections.take(4))
        _EditorialText(title: section.title, paragraphs: section.paragraphs.take(1).toList()),
    ],
  ];

  List<Widget> _devotion() => [
    _IntroBox(title: 'Memória litúrgica',
      text: 'A memória litúrgica pode ser celebrada de modo diferente conforme o calendário universal, nacional ou próprio de cada diocese.'),
    Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(color: AppTheme.wine, borderRadius: BorderRadius.circular(20)),
      child: Column(children: [
        Icon(Icons.calendar_month_rounded, size: 30, color: AppTheme.goldSoft),
        SizedBox(height: 8),
        Text('${saint.feastDay} de ${_months[saint.feastMonth - 1]}',
          style: TextStyle(color: Colors.white, fontFamily: 'Georgia', fontSize: 24)),
        SizedBox(height: 5),
        Text(saint.category, style: TextStyle(color: AppTheme.goldSoft, fontWeight: FontWeight.w700)),
        SizedBox(height: 4),
        Text(saint.years, style: TextStyle(color: Colors.white70, fontSize: 12)),
      ]),
    ),
    SizedBox(height: 14),
    _EditorialText(title: 'Memória e testemunho', paragraphs: [saint.bio.last]),
    _NoteBox('Patrocínios e invocações locais exigem fonte histórica ou reconhecimento eclesiástico verificável.'),
    _SectionHeading('Fontes da memória'),
    for (final source in _sources) _SourceLine(text: source),
  ];

  List<Widget> _legacy(SaintProfile? profile) => [
    _IntroBox(title: 'Contribuição para a Igreja',
      text: 'O legado é considerado no contexto da época, das obras ou ações e da recepção posterior pela comunidade cristã.'),
    if (profile != null && profile.legacy.isNotEmpty)
      for (var i = 0; i < profile.legacy.length; i++)
        _NumberedTheme(number: i + 1, text: profile.legacy[i]),
    _EditorialText(
      title: 'Percurso e recepção',
      paragraphs: profile == null
          ? saint.bio.skip(saint.bio.length > 2 ? saint.bio.length - 2 : 0).toList()
          : profile.sections.isNotEmpty
              ? profile.sections.last.paragraphs
              : saint.bio.skip(saint.bio.length > 2 ? saint.bio.length - 2 : 0).toList(),
    ),
    _SectionHeading('Fontes utilizadas'),
    for (final source in _sources) _SourceLine(text: source),
  ];

  List<Widget> _scripture(BuildContext context, List<_ScriptureReference> refs) => [
    _IntroBox(title: 'A vida do santo à luz da Escritura',
      text: 'As referências abaixo aparecem na biografia ou nos capítulos ampliados. São atalhos para o texto bíblico, não afirmações de que cada passagem narra diretamente a vida do santo.'),
    if (refs.isEmpty)
      _NoteBox('Não foram localizadas referências bíblicas específicas, com capítulo e versículo, para esta biografia.'),
    for (final ref in refs)
      _ReferenceButton(label: ref.label, onTap: () => _openScripture(context, ref)),
  ];

  List<Widget> _bibliography(SaintProfile? profile) => [
    for (var i = 0; i < _sources.length; i++)
      _SourceLine(number: i + 1, text: _sources[i]),
    if (profile != null && profile.quotes.isNotEmpty) ...[
      _SectionHeading('Fontes das citações'),
      for (final quote in profile.quotes) _SourceLine(text: quote.source),
    ],
  ];
}

class _ScriptureReference {
  const _ScriptureReference({required this.bookId, required this.chapter,
    required this.start, required this.end, required this.label});
  final String bookId, label;
  final int chapter, start, end;
}

class _IntroBox extends StatelessWidget {
  const _IntroBox({required this.title, required this.text});
  final String title, text;
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 16),
    padding: const EdgeInsets.all(17),
    decoration: BoxDecoration(color: AppTheme.cream, borderRadius: BorderRadius.circular(18),
      border: Border.all(color: AppTheme.border)),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(title, style: Theme.of(context).textTheme.titleLarge),
      SizedBox(height: 6),
      Text(text, style: TextStyle(color: AppTheme.muted, height: 1.5, fontSize: 12.5)),
    ]),
  );
}

class _TimelineParagraph extends StatelessWidget {
  const _TimelineParagraph({required this.number, required this.text});
  final int number;
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 12),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Container(width: 28, height: 28,
        decoration: BoxDecoration(color: AppTheme.wine, borderRadius: BorderRadius.circular(10)),
        child: Center(child: Text(number.toString(), style: TextStyle(
          color: AppTheme.goldSoft, fontSize: 11, fontWeight: FontWeight.w800)))),
      SizedBox(width: 10),
      Expanded(
        child: JustifiedLastLineText(
          text,
          style: TextStyle(
            fontFamily: 'Georgia',
            fontSize: 15.5,
            height: 1.78,
            color: Colors.white.withValues(alpha: 0.94),
          ),
        ),
      ),
    ]),
  );
}

class _EditorialText extends StatelessWidget {
  const _EditorialText({required this.title, required this.paragraphs});
  final String title;
  final List<String> paragraphs;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 17),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Text(
        title,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          color: AppTheme.goldLight,
        ),
      ),
      SizedBox(height: 8),
      for (final paragraph in paragraphs)
        Padding(
          padding: const EdgeInsets.only(bottom: 11),
          child: JustifiedLastLineText(
            paragraph,
            style: TextStyle(
              fontFamily: 'Georgia',
              fontSize: 15.5,
              height: 1.78,
              color: Colors.white.withValues(alpha: 0.94),
            ),
          ),
        ),
    ]),
  );
}

class _NumberedTheme extends StatelessWidget {
  const _NumberedTheme({required this.number, required this.text});
  final int number;
  final String text;
  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.only(bottom: 9),
    child: Padding(
      padding: const EdgeInsets.all(14),
      child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Text(number.toString().padLeft(2, '0'),
          style: TextStyle(color: AppTheme.goldDeep, fontWeight: FontWeight.w900)),
        SizedBox(width: 12),
        Expanded(child: Text(text, style: TextStyle(height: 1.5))),
      ]),
    ),
  );
}

class _NoteBox extends StatelessWidget {
  _NoteBox(this.text);
  final String text;
  @override
  Widget build(BuildContext context) => Container(
    margin: const EdgeInsets.only(bottom: 14),
    padding: const EdgeInsets.all(15),
    decoration: BoxDecoration(color: AppTheme.lilacPale, borderRadius: BorderRadius.circular(16)),
    child: Text(text, style: TextStyle(color: AppTheme.ink, fontSize: 12.5, height: 1.5)),
  );
}

class _SourceLine extends StatelessWidget {
  const _SourceLine({this.number, required this.text});
  final int? number;
  final String text;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Icon(number == null ? Icons.menu_book_rounded : Icons.library_books_rounded,
        color: AppTheme.goldDeep, size: 17),
      SizedBox(width: 9),
      Expanded(child: Text('${number == null ? '' : '$number. '}$text',
        style: TextStyle(color: AppTheme.muted, fontSize: 12.5, height: 1.45))),
    ]),
  );
}

class _SectionHeading extends StatelessWidget {
  _SectionHeading(this.title);
  final String title;
  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(0, 18, 0, 10),
    child: Text(title, style: Theme.of(context).textTheme.titleLarge),
  );
}

class _ReferenceButton extends StatelessWidget {
  const _ReferenceButton({required this.label, required this.onTap});
  final String label;
  final VoidCallback onTap;
  @override
  Widget build(BuildContext context) => Card(
    margin: const EdgeInsets.only(bottom: 8),
    child: ListTile(
      dense: true,
      leading: Icon(Icons.menu_book_rounded, color: AppTheme.crimson),
      title: Text(label, style: TextStyle(fontWeight: FontWeight.w700)),
      trailing: Icon(Icons.open_in_new_rounded, size: 17),
      onTap: onTap,
    ),
  );
}
