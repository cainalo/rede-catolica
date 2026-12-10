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
    cover: 'assets/images/capa-palavra.webp',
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
    cover: 'assets/images/capa-igreja.webp',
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
    cover: 'assets/images/capa-oracao.webp',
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
    cover: 'assets/images/capa-amanhecer.webp',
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
    cover: 'assets/images/capa-comunidade.webp',
  ),
  Community(
    id: 'c2',
    name: 'Comunidade Nossa Senhora Aparecida',
    place: 'Paróquia Nossa Senhora Aparecida · São Carlos (SP)',
    description:
        'Comunidade do Caminho Neocatecumenal em formação, com catequeses abertas a novos irmãos.',
    members: 28,
    meeting: 'Sábados, 19h30',
    cover: 'assets/images/capa-igreja.webp',
  ),
  Community(
    id: 'c3',
    name: 'Comunidade Santa Teresa',
    place: 'Paróquia Santa Teresa · Araraquara (SP)',
    description:
        'Comunidade do Caminho Neocatecumenal. Celebração da Eucaristia e convivências mensais.',
    members: 35,
    meeting: 'Sábados, 20h',
    cover: 'assets/images/capa-comunidade.webp',
  ),
  Community(
    id: 'c4',
    name: 'Grupo de Estudo da Liturgia',
    place: 'Online · toda a rede',
    description:
        'Grupo aberto para estudar a liturgia da Igreja: missa, sacramentos e o ano litúrgico.',
    members: 120,
    meeting: 'Quartas, 20h (online)',
    cover: 'assets/images/capa-palavra.webp',
  ),
];

/// Oração do dia (texto litúrgico tradicional, de domínio público).
const String dailyPrayerTitle = 'Oração da manhã';
const String dailyPrayerText =
    'Senhor, no silêncio deste dia que começa, venho pedir-te a paz, '
    'a sabedoria e a força. Quero olhar hoje o mundo com os olhos cheios '
    'de amor, ser paciente, compreensivo e prudente. Amém.';
