import '../models/models.dart';
import 'bible_text.dart';

/// Cânone católico completo: 73 livros.
///
/// Antigo Testamento: 46 livros (incluindo os 7 deuterocanônicos).
/// Novo Testamento: 27 livros. Os números de capítulos seguem a
/// numeração tradicional do cânone católico.
const List<BibleBook> bibleCanon = [
  // Pentateuco.
  BibleBook(id: 'gen', name: 'Gênesis', testament: 'AT', group: 'Pentateuco', chapters: 50),
  BibleBook(id: 'exo', name: 'Êxodo', testament: 'AT', group: 'Pentateuco', chapters: 40),
  BibleBook(id: 'lev', name: 'Levítico', testament: 'AT', group: 'Pentateuco', chapters: 27),
  BibleBook(id: 'num', name: 'Números', testament: 'AT', group: 'Pentateuco', chapters: 36),
  BibleBook(id: 'deu', name: 'Deuteronômio', testament: 'AT', group: 'Pentateuco', chapters: 34),
  // Históricos.
  BibleBook(id: 'jos', name: 'Josué', testament: 'AT', group: 'Históricos', chapters: 24),
  BibleBook(id: 'jdg', name: 'Juízes', testament: 'AT', group: 'Históricos', chapters: 21),
  BibleBook(id: 'rut', name: 'Rute', testament: 'AT', group: 'Históricos', chapters: 4),
  BibleBook(id: '1sa', name: '1 Samuel', testament: 'AT', group: 'Históricos', chapters: 31),
  BibleBook(id: '2sa', name: '2 Samuel', testament: 'AT', group: 'Históricos', chapters: 24),
  BibleBook(id: '1ki', name: '1 Reis', testament: 'AT', group: 'Históricos', chapters: 22),
  BibleBook(id: '2ki', name: '2 Reis', testament: 'AT', group: 'Históricos', chapters: 25),
  BibleBook(id: '1ch', name: '1 Crônicas', testament: 'AT', group: 'Históricos', chapters: 29),
  BibleBook(id: '2ch', name: '2 Crônicas', testament: 'AT', group: 'Históricos', chapters: 36),
  BibleBook(id: 'ezr', name: 'Esdras', testament: 'AT', group: 'Históricos', chapters: 10),
  BibleBook(id: 'neh', name: 'Neemias', testament: 'AT', group: 'Históricos', chapters: 13),
  BibleBook(id: 'tob', name: 'Tobias', testament: 'AT', group: 'Históricos', chapters: 14, deuterocanonical: true),
  BibleBook(id: 'jdt', name: 'Judite', testament: 'AT', group: 'Históricos', chapters: 16, deuterocanonical: true),
  BibleBook(id: 'est', name: 'Ester', testament: 'AT', group: 'Históricos', chapters: 10),
  BibleBook(id: '1ma', name: '1 Macabeus', testament: 'AT', group: 'Históricos', chapters: 16, deuterocanonical: true),
  BibleBook(id: '2ma', name: '2 Macabeus', testament: 'AT', group: 'Históricos', chapters: 15, deuterocanonical: true),
  // Sapienciais.
  BibleBook(id: 'job', name: 'Jó', testament: 'AT', group: 'Sapienciais', chapters: 42),
  BibleBook(id: 'psa', name: 'Salmos', testament: 'AT', group: 'Sapienciais', chapters: 150),
  BibleBook(id: 'pro', name: 'Provérbios', testament: 'AT', group: 'Sapienciais', chapters: 31),
  BibleBook(id: 'ecc', name: 'Eclesiastes', testament: 'AT', group: 'Sapienciais', chapters: 12),
  BibleBook(id: 'sng', name: 'Cântico dos Cânticos', testament: 'AT', group: 'Sapienciais', chapters: 8),
  BibleBook(id: 'wis', name: 'Sabedoria', testament: 'AT', group: 'Sapienciais', chapters: 19, deuterocanonical: true),
  BibleBook(id: 'sir', name: 'Eclesiástico', testament: 'AT', group: 'Sapienciais', chapters: 51, deuterocanonical: true),
  // Proféticos.
  BibleBook(id: 'isa', name: 'Isaías', testament: 'AT', group: 'Proféticos', chapters: 66),
  BibleBook(id: 'jer', name: 'Jeremias', testament: 'AT', group: 'Proféticos', chapters: 52),
  BibleBook(id: 'lam', name: 'Lamentações', testament: 'AT', group: 'Proféticos', chapters: 5),
  BibleBook(id: 'bar', name: 'Baruc', testament: 'AT', group: 'Proféticos', chapters: 6, deuterocanonical: true),
  BibleBook(id: 'eze', name: 'Ezequiel', testament: 'AT', group: 'Proféticos', chapters: 48),
  BibleBook(id: 'dan', name: 'Daniel', testament: 'AT', group: 'Proféticos', chapters: 14),
  BibleBook(id: 'hos', name: 'Oseias', testament: 'AT', group: 'Proféticos', chapters: 14),
  BibleBook(id: 'joe', name: 'Joel', testament: 'AT', group: 'Proféticos', chapters: 3),
  BibleBook(id: 'amo', name: 'Amós', testament: 'AT', group: 'Proféticos', chapters: 9),
  BibleBook(id: 'oba', name: 'Abdias', testament: 'AT', group: 'Proféticos', chapters: 1),
  BibleBook(id: 'jon', name: 'Jonas', testament: 'AT', group: 'Proféticos', chapters: 4),
  BibleBook(id: 'mic', name: 'Miqueias', testament: 'AT', group: 'Proféticos', chapters: 7),
  BibleBook(id: 'nah', name: 'Naum', testament: 'AT', group: 'Proféticos', chapters: 3),
  BibleBook(id: 'hab', name: 'Habacuque', testament: 'AT', group: 'Proféticos', chapters: 3),
  BibleBook(id: 'zep', name: 'Sofonias', testament: 'AT', group: 'Proféticos', chapters: 3),
  BibleBook(id: 'hag', name: 'Ageu', testament: 'AT', group: 'Proféticos', chapters: 2),
  BibleBook(id: 'zec', name: 'Zacarias', testament: 'AT', group: 'Proféticos', chapters: 14),
  BibleBook(id: 'mal', name: 'Malaquias', testament: 'AT', group: 'Proféticos', chapters: 3),
  // Evangelhos.
  BibleBook(id: 'mat', name: 'Mateus', testament: 'NT', group: 'Evangelhos', chapters: 28),
  BibleBook(id: 'mrk', name: 'Marcos', testament: 'NT', group: 'Evangelhos', chapters: 16),
  BibleBook(id: 'luk', name: 'Lucas', testament: 'NT', group: 'Evangelhos', chapters: 24),
  BibleBook(id: 'jhn', name: 'João', testament: 'NT', group: 'Evangelhos', chapters: 21),
  // Atos.
  BibleBook(id: 'act', name: 'Atos dos Apóstolos', testament: 'NT', group: 'Atos', chapters: 28),
  // Cartas.
  BibleBook(id: 'rom', name: 'Romanos', testament: 'NT', group: 'Cartas', chapters: 16),
  BibleBook(id: '1co', name: '1 Coríntios', testament: 'NT', group: 'Cartas', chapters: 16),
  BibleBook(id: '2co', name: '2 Coríntios', testament: 'NT', group: 'Cartas', chapters: 13),
  BibleBook(id: 'gal', name: 'Gálatas', testament: 'NT', group: 'Cartas', chapters: 6),
  BibleBook(id: 'eph', name: 'Efésios', testament: 'NT', group: 'Cartas', chapters: 6),
  BibleBook(id: 'php', name: 'Filipenses', testament: 'NT', group: 'Cartas', chapters: 4),
  BibleBook(id: 'col', name: 'Colossenses', testament: 'NT', group: 'Cartas', chapters: 4),
  BibleBook(id: '1th', name: '1 Tessalonicenses', testament: 'NT', group: 'Cartas', chapters: 5),
  BibleBook(id: '2th', name: '2 Tessalonicenses', testament: 'NT', group: 'Cartas', chapters: 3),
  BibleBook(id: '1ti', name: '1 Timóteo', testament: 'NT', group: 'Cartas', chapters: 6),
  BibleBook(id: '2ti', name: '2 Timóteo', testament: 'NT', group: 'Cartas', chapters: 4),
  BibleBook(id: 'tit', name: 'Tito', testament: 'NT', group: 'Cartas', chapters: 3),
  BibleBook(id: 'phm', name: 'Filemon', testament: 'NT', group: 'Cartas', chapters: 1),
  BibleBook(id: 'heb', name: 'Hebreus', testament: 'NT', group: 'Cartas', chapters: 13),
  BibleBook(id: 'jas', name: 'Tiago', testament: 'NT', group: 'Cartas', chapters: 5),
  BibleBook(id: '1pe', name: '1 Pedro', testament: 'NT', group: 'Cartas', chapters: 5),
  BibleBook(id: '2pe', name: '2 Pedro', testament: 'NT', group: 'Cartas', chapters: 3),
  BibleBook(id: '1jn', name: '1 João', testament: 'NT', group: 'Cartas', chapters: 5),
  BibleBook(id: '2jn', name: '2 João', testament: 'NT', group: 'Cartas', chapters: 1),
  BibleBook(id: '3jn', name: '3 João', testament: 'NT', group: 'Cartas', chapters: 1),
  BibleBook(id: 'jud', name: 'Judas', testament: 'NT', group: 'Cartas', chapters: 1),
  // Apocalipse.
  BibleBook(id: 'rev', name: 'Apocalipse', testament: 'NT', group: 'Apocalipse', chapters: 22),
];

/// Busca um livro do cânone pelo id.
BibleBook bibleBookById(String id) {
  return bibleCanon.firstWhere(
    (b) => b.id == id,
    orElse: () => bibleCanon.first,
  );
}

/// Capítulos com texto integral disponível.
/// A lista é derivada diretamente do corpus gerado para evitar divergência
/// entre os livros/capítulos do cânone e o conteúdo efetivamente embarcado.
final List<String> bibleTextCoverage = List.unmodifiable(
  bibleChapters.map((chapter) => '${chapter.bookId}:${chapter.chapter}'),
);

/// Palavras dos santos sobre a Escritura (citações certas e atribuídas).
const List<Quote> saintsOnScripture = [
  Quote(
    text: 'Ignorar as Escrituras é ignorar a Cristo.',
    reference: 'São Jerônimo, Prólogo ao Comentário sobre Isaías',
  ),
  Quote(
    text: 'Tarde te amei, ó Beleza tão antiga e tão nova, tarde te amei!',
    reference: 'Santo Agostinho, Confissões, X, 27',
  ),
];
