import '../models/models.dart';

/// Conteúdo de exemplo para a primeira versão.
///
/// Estes textos são amostras neutras, escritas para demonstrar o app.
/// Não representam pessoas reais nem publicações reais de nenhuma rede.
/// Quando o backend existir, este arquivo será substituído por dados reais.
const List<Post> samplePosts = [
  Post(
    id: 'p1',
    author: 'Ana Clara',
    community: 'Comunidade São José',
    timeAgo: 'há 2 h',
    tag: 'Palavra',
    text:
        'Na celebração da Palavra desta semana, meditamos o chamado de Abraão. '
        'Sair da própria terra é difícil, mas é assim que a fé amadurece. '
        'Alguém mais sentiu isso na caminhada?',
    likes: 24,
    comments: 6,
  ),
  Post(
    id: 'p2',
    author: 'Pedro Henrique',
    community: 'Comunidade Nossa Senhora Aparecida',
    timeAgo: 'há 5 h',
    tag: 'Liturgia',
    text:
        'A Vigília Pascal se aproxima e a comunidade já está preparando os cantos. '
        'Quem quiser ajudar com a liturgia, fala com os catequistas depois da celebração de sábado.',
    likes: 31,
    comments: 9,
  ),
  Post(
    id: 'p3',
    author: 'Mariana Lopes',
    community: 'Comunidade Santa Teresa',
    timeAgo: 'ontem',
    tag: 'Vida diária',
    text:
        'Comecei a rezar o terço no caminho para o trabalho. São vinte minutos '
        'que mudaram completamente o meu dia. Recomendo a quem ainda não tentou.',
    likes: 48,
    comments: 12,
  ),
  Post(
    id: 'p4',
    author: 'João Batista',
    community: 'Comunidade São José',
    timeAgo: 'ontem',
    tag: 'Estudo',
    text:
        'Terminei a trilha sobre a história da Igreja e fiquei impressionado com '
        'a história dos primeiros cristãos. A próxima aula é sobre os Padres da Igreja.',
    likes: 19,
    comments: 4,
  ),
];

const List<Community> sampleCommunities = [
  Community(
    id: 'c1',
    name: 'Comunidade São José',
    place: 'Paróquia São José · São Carlos (SP)',
    description:
        'Comunidade do Caminho Neocatecumenal. Celebrações aos sábados e encontros semanais de Palavra.',
    members: 42,
    meeting: 'Sábados, 20h',
  ),
  Community(
    id: 'c2',
    name: 'Comunidade Nossa Senhora Aparecida',
    place: 'Paróquia Nossa Senhora Aparecida · São Carlos (SP)',
    description:
        'Comunidade do Caminho Neocatecumenal em formação, com catequeses abertas a novos irmãos.',
    members: 28,
    meeting: 'Sábados, 19h30',
  ),
  Community(
    id: 'c3',
    name: 'Comunidade Santa Teresa',
    place: 'Paróquia Santa Teresa · Araraquara (SP)',
    description:
        'Comunidade do Caminho Neocatecumenal. Celebração da Eucaristia e convivências mensais.',
    members: 35,
    meeting: 'Sábados, 20h',
  ),
  Community(
    id: 'c4',
    name: 'Grupo de Estudo da Liturgia',
    place: 'Online · toda a rede',
    description:
        'Grupo aberto para estudar a liturgia da Igreja: missa, sacramentos e o ano litúrgico.',
    members: 120,
    meeting: 'Quartas, 20h (online)',
  ),
];

const List<StudyTrack> sampleTracks = [
  StudyTrack(
    id: 't-palavra',
    title: 'A Palavra',
    description:
        'Como ouvir, meditar e viver a Escritura no dia a dia da comunidade.',
    lessons: [
      Lesson(id: 't-palavra-1', title: 'O que é a celebração da Palavra', minutes: 12),
      Lesson(id: 't-palavra-2', title: 'A leitura orante da Bíblia', minutes: 15),
      Lesson(id: 't-palavra-3', title: 'Abraão: o pai da fé', minutes: 18),
      Lesson(id: 't-palavra-4', title: 'Os Salmos na oração', minutes: 14),
    ],
  ),
  StudyTrack(
    id: 't-liturgia',
    title: 'Liturgia',
    description:
        'A Eucaristia, os sacramentos e o ano litúrgico explicados passo a passo.',
    lessons: [
      Lesson(id: 't-liturgia-1', title: 'A missa, parte por parte', minutes: 16),
      Lesson(id: 't-liturgia-2', title: 'Os sacramentos da iniciação', minutes: 20),
      Lesson(id: 't-liturgia-3', title: 'O ano litúrgico', minutes: 14),
      Lesson(id: 't-liturgia-4', title: 'A Vigília Pascal', minutes: 18),
    ],
  ),
  StudyTrack(
    id: 't-historia',
    title: 'História da Igreja',
    description:
        'Dois mil anos de fé: os primeiros cristãos, os santos e os concílios.',
    lessons: [
      Lesson(id: 't-historia-1', title: 'Os primeiros cristãos', minutes: 15),
      Lesson(id: 't-historia-2', title: 'Os Padres da Igreja', minutes: 17),
      Lesson(id: 't-historia-3', title: 'São Francisco e a renovação', minutes: 13),
      Lesson(id: 't-historia-4', title: 'O Concílio Vaticano II', minutes: 19),
    ],
  ),
  StudyTrack(
    id: 't-caminho',
    title: 'O Caminho Neocatecumenal',
    description:
        'Origem, etapas e o sentido do itinerário de iniciação cristã para adultos.',
    lessons: [
      Lesson(id: 't-caminho-1', title: '1964: o início em Madri', minutes: 12),
      Lesson(id: 't-caminho-2', title: 'Palavra, Liturgia e Comunidade', minutes: 15),
      Lesson(id: 't-caminho-3', title: 'As etapas do itinerário', minutes: 18),
      Lesson(id: 't-caminho-4', title: 'O Caminho no Brasil', minutes: 14),
    ],
  ),
];

/// Oração do dia (texto litúrgico tradicional, de domínio público).
const String dailyPrayerTitle = 'Oração da manhã';
const String dailyPrayerText =
    'Senhor, no silêncio deste dia que começa, venho pedir-te a paz, '
    'a sabedoria e a força. Quero olhar hoje o mundo com os olhos cheios '
    'de amor, ser paciente, compreensivo e prudente. Amém.';
