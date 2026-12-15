import '../models/models.dart';
import 'prayer_content.dart';

enum RosaryStepType { prayer, mystery, intentions, devotion, closing }

/// Uma etapa individual do roteiro. Cada Ave-Maria é uma etapa própria.
class RosaryStep {
  const RosaryStep({
    required this.type,
    required this.title,
    required this.portuguese,
    this.prayerId,
    this.latin,
    this.intro,
    this.scripture,
    this.mystery,
    this.mysteryNumber,
    this.aveMariaNumber,
    this.aveMariaTotal,
    this.completedBeads = 0,
  });

  final RosaryStepType type;
  final String title;
  final String portuguese;
  final String? prayerId;
  final String? latin;
  final String? intro;
  final String? scripture;
  final RosaryMystery? mystery;
  final int? mysteryNumber;
  final int? aveMariaNumber;
  final int? aveMariaTotal;
  final int completedBeads;

  bool get isAveMaria => prayerId == 'ave-maria';
  bool get isMystery => type == RosaryStepType.mystery;
  bool get isIntentions => type == RosaryStepType.intentions;
}

const String rosaryOMeuJesus =
    'Ó meu Jesus, perdoai-nos e livrai-nos do fogo do inferno, '
    'levai as almas todas para o céu e socorrei principalmente aquelas '
    'que mais precisarem. Abençoai o Santo Padre o Papa, nosso bispo e '
    'todo o clero. Abençoai e santificai as nossas famílias e dai-nos a paz.';

const String rosaryImaculada =
    'Imaculada do Espírito Santo, pelo poder que o eterno Pai te deu '
    'sobre os anjos e arcanjos, enviai fileiras de anjos com o chefe '
    'São Miguel Arcanjo para livrar-nos do maligno e curar-nos, amém.';

const String rosaryInfinitasGracas =
    'Infinitas graças vos damos, Soberana Rainha, pelos benefícios que '
    'todos os dias recebemos de vossas mãos liberais. Dignai-vos, agora '
    'e para sempre, tomar-nos debaixo do vosso poderoso amparo e, para '
    'mais vos obrigar, vos saudamos com uma Salve-Rainha.';

const String rosaryProvidencia =
    'Providência Santíssima do Eterno Onipotente e misericordiosíssimo '
    'Deus, que tudo tendes providenciado, providenciareis para o nosso '
    'bem. Providenciai em todas as nossas necessidades, assim creio, '
    'assim espero. Seja sempre feita a vossa santíssima vontade. Amém.';

/// Monta a sequência completa sem alterar a escolha dos mistérios do dia.
List<RosaryStep> buildRosarySequence(RosarySet set) {
  final steps = <RosaryStep>[];

  RosaryStep classicPrayer(
    String title,
    String prayerId, {
    String? intro,
    int? mysteryNumber,
    int? aveMariaNumber,
    int? aveMariaTotal,
    int completedBeads = 0,
    RosaryStepType type = RosaryStepType.prayer,
  }) {
    final prayer = classicPrayerById(prayerId);
    return RosaryStep(
      type: type,
      title: title,
      portuguese: prayer.body,
      prayerId: prayerId,
      latin: prayer.latin,
      intro: intro,
      mysteryNumber: mysteryNumber,
      aveMariaNumber: aveMariaNumber,
      aveMariaTotal: aveMariaTotal,
      completedBeads: completedBeads,
    );
  }

  RosaryStep devotion(
    String title,
    String body, {
    int? mysteryNumber,
    int completedBeads = 0,
    RosaryStepType type = RosaryStepType.devotion,
  }) {
    return RosaryStep(
      type: type,
      title: title,
      portuguese: body,
      mysteryNumber: mysteryNumber,
      completedBeads: completedBeads,
    );
  }

  steps.add(const RosaryStep(
    type: RosaryStepType.prayer,
    title: 'Sinal da Cruz',
    portuguese: 'Em nome do Pai, e do Filho, e do Espírito Santo. Amém.',
  ));
  steps.add(classicPrayer('Credo', 'credo'));
  steps.add(classicPrayer('Pai-Nosso', 'pai-nosso'));

  const invocations = [
    'O anjo anunciou a Maria e ela concebeu do Espírito Santo.',
    'Eis aqui a escrava do Senhor. Faça-se em mim segundo a vossa palavra.',
    'E o Verbo divino se fez carne e habitou entre nós.',
  ];

  for (var index = 0; index < invocations.length; index++) {
    final number = index + 1;
    steps.add(classicPrayer(
      'Ave Maria · $number de 3',
      'ave-maria',
      intro: invocations[index],
      aveMariaNumber: number,
      aveMariaTotal: 3,
    ));
  }

  // Depois das três Ave-Marias vêm as orações de louvor e devoção.
  // O Pai-Nosso da primeira dezena entra somente após a apresentação
  // do primeiro mistério, como acontece nas demais dezenas.
  steps.add(classicPrayer('Glória ao Pai', 'gloria'));
  steps.add(devotion('Ó meu Jesus', rosaryOMeuJesus));
  steps.add(devotion('Imaculada do Espírito Santo', rosaryImaculada));

  for (var index = 0; index < set.mysteries.length; index++) {
    final number = index + 1;
    final mystery = set.mysteries[index];
    final previousBeads = index * 10;

    steps.add(RosaryStep(
      type: RosaryStepType.mystery,
      title: '$numberº mistério',
      portuguese: mystery.meditation,
      scripture: mystery.scripture,
      mystery: mystery,
      mysteryNumber: number,
      completedBeads: previousBeads,
    ));

    if (index == 0) {
      steps.add(classicPrayer(
        'Pai-Nosso',
        'pai-nosso',
        mysteryNumber: number,
        completedBeads: previousBeads,
      ));
    }

    if (index == 0) {
      steps.add(const RosaryStep(
        type: RosaryStepType.intentions,
        title: 'Intenções deste terço',
        portuguese:
            'Apresente a Deus as intenções que deseja confiar a este terço.',
        mysteryNumber: 1,
        completedBeads: 0,
      ));
    }

    for (var count = 1; count <= 10; count++) {
      steps.add(classicPrayer(
        'Ave Maria · $count de 10',
        'ave-maria',
        mysteryNumber: number,
        aveMariaNumber: count,
        aveMariaTotal: 10,
        completedBeads: previousBeads + count - 1,
      ));
    }

    final completedAfterDecade = (index + 1) * 10;

    // Quatro Pai-Nossos separam as cinco dezenas. O quinto grupo
    // termina diretamente no entremeio, sem uma conta extra.
    if (index < set.mysteries.length - 1) {
      steps.add(classicPrayer(
        'Pai-Nosso',
        'pai-nosso',
        mysteryNumber: number,
        completedBeads: completedAfterDecade,
      ));
    }

    steps.add(classicPrayer(
      'Glória ao Pai',
      'gloria',
      mysteryNumber: number,
      completedBeads: completedAfterDecade,
    ));
    steps.add(devotion(
      'Ó meu Jesus',
      rosaryOMeuJesus,
      mysteryNumber: number,
      completedBeads: completedAfterDecade,
    ));
    steps.add(devotion(
      'Imaculada do Espírito Santo',
      rosaryImaculada,
      mysteryNumber: number,
      completedBeads: completedAfterDecade,
    ));
  }

  steps.add(devotion(
    'Infinitas graças vos damos',
    rosaryInfinitasGracas,
    mysteryNumber: 5,
    type: RosaryStepType.closing,
    completedBeads: 50,
  ));
  steps.add(classicPrayer(
    'Salve Rainha',
    'salve-rainha',
    mysteryNumber: 5,
    type: RosaryStepType.closing,
    completedBeads: 50,
  ));
  steps.add(devotion(
    'Providência Santíssima',
    rosaryProvidencia,
    mysteryNumber: 5,
    type: RosaryStepType.closing,
    completedBeads: 50,
  ));
  steps.add(const RosaryStep(
    type: RosaryStepType.closing,
    title: 'Sinal da Cruz',
    portuguese: 'Em nome do Pai, e do Filho, e do Espírito Santo. Amém.',
    mysteryNumber: 5,
    completedBeads: 50,
  ));
  return steps;
}
