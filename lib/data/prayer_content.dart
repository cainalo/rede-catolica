import '../models/models.dart';

/// Conteúdo de oração da Rede Católica.
///
/// Orações clássicas da tradição da Igreja (texto integral, de domínio
/// público), o terço completo com os quatro conjuntos de mistérios,
/// a novena ao Espírito Santo, o guia da Liturgia das Horas e a oração
/// do dia, que gira conforme o dia da semana. As referências bíblicas
/// são as tradicionalmente associadas a cada mistério e a cada dia da
/// novena; as meditações são textos curtos escritos para o aplicativo.

/// Orações clássicas, com texto integral.
const List<ClassicPrayer> classicPrayers = [
  ClassicPrayer(
    id: 'pai-nosso',
    title: 'Pai Nosso',
    reference: 'Mt 6,9-13',
    latin:
        'Pater noster, qui es in caelis, sanctificetur nomen tuum. Adveniat regnum tuum. Fiat voluntas tua, sicut in caelo et in terra. Panem nostrum quotidianum da nobis hodie, et dimitte nobis debita nostra sicut et nos dimittimus debitoribus nostris. Et ne nos inducas in tentationem, sed libera nos a malo. Amen.',
    body:
        'Pai nosso, que estais nos céus, santificado seja o vosso nome; venha a nós o vosso Reino; seja feita a vossa vontade, assim na terra como no céu. O pão nosso de cada dia nos dai hoje; perdoai-nos as nossas ofensas, assim como nós perdoamos a quem nos tem ofendido; e não nos deixeis cair em tentação, mas livrai-nos do mal. Amém.',
  ),
  ClassicPrayer(
    id: 'ave-maria',
    title: 'Ave Maria',
    reference: 'Lc 1,28.42',
    latin:
        'Ave Maria, gratia plena, Dominus tecum. Benedicta tu in mulieribus, et benedictus fructus ventris tui, Iesus. Sancta Maria, Mater Dei, ora pro nobis peccatoribus, nunc et in hora mortis nostrae. Amen.',
    body:
        'Ave Maria, cheia de graça, o Senhor é convosco; bendita sois vós entre as mulheres e bendito é o fruto do vosso ventre, Jesus. Santa Maria, Mãe de Deus, rogai por nós, pecadores, agora e na hora de nossa morte. Amém.',
  ),
  ClassicPrayer(
    id: 'gloria',
    title: 'Glória ao Pai',
    reference: 'Tradição da Igreja',
    latin:
        'Gloria Patri, et Filio, et Spiritui Sancto. Sicut erat in principio, et nunc, et semper, et in saecula saeculorum. Amen.',
    body:
        'Glória ao Pai, e ao Filho, e ao Espírito Santo. Como era no princípio, agora e sempre. Amém.',
  ),
  ClassicPrayer(
    id: 'credo',
    title: 'Credo — Símbolo dos Apóstolos',
    reference: 'Símbolo batismal da Igreja antiga',
    latin:
        'Credo in Deum Patrem omnipotentem, Creatorem caeli et terrae. Et in Iesum Christum, Filium eius unicum, Dominum nostrum, qui conceptus est de Spiritu Sancto, natus ex Maria Virgine, passus sub Pontio Pilato, crucifixus, mortuus, et sepultus, descendit ad inferos, tertia die resurrexit a mortuis, ascendit ad caelos, sedet ad dexteram Dei Patris omnipotentis, inde venturus est iudicare vivos et mortuos. Credo in Spiritum Sanctum, sanctam Ecclesiam catholicam, sanctorum communionem, remissionem peccatorum, carnis resurrectionem, vitam aeternam. Amen.',
    body:
        'Creio em Deus Pai todo-poderoso, criador do céu e da terra. E em Jesus Cristo, seu único Filho, nosso Senhor, que foi concebido pelo poder do Espírito Santo, nasceu da Virgem Maria, padeceu sob Pôncio Pilatos, foi crucificado, morto e sepultado; desceu à mansão dos mortos; ressuscitou ao terceiro dia; subiu aos céus, está sentado à direita de Deus Pai todo-poderoso, donde há de vir a julgar os vivos e os mortos. Creio no Espírito Santo, na santa Igreja Católica, na comunhão dos santos, na remissão dos pecados, na ressurreição da carne, na vida eterna. Amém.',
  ),
  ClassicPrayer(
    id: 'credo-niceno',
    title: 'Credo Niceno-Constantinopolitano',
    reference: 'Concílios de Niceia (325) e Constantinopla (381)',
    latin:
        'Credo in unum Deum, Patrem omnipotentem, factorem caeli et terrae, visibilium omnium et invisibilium. Et in unum Dominum Iesum Christum, Filium Dei unigenitum, et ex Patre natum ante omnia saecula. Deum de Deo, Lumen de Lumine, Deum verum de Deo vero, genitum, non factum, consubstantialem Patri: per quem omnia facta sunt. Qui propter nos homines et propter nostram salutem descendit de caelis. Et incarnatus est de Spiritu Sancto ex Maria Virgine, et homo factus est. Crucifixus etiam pro nobis sub Pontio Pilato; passus et sepultus est, et resurrexit tertia die, secundum Scripturas, et ascendit in caelum, sedet ad dexteram Patris. Et iterum venturus est cum gloria, iudicare vivos et mortuos, cuius regni non erit finis. Et in Spiritum Sanctum, Dominum et vivificantem: qui ex Patre Filioque procedit. Qui cum Patre et Filio simul adoratur et conglorificatur: qui locutus est per prophetas. Et unam, sanctam, catholicam et apostolicam Ecclesiam. Confiteor unum baptisma in remissionem peccatorum. Et exspecto resurrectionem mortuorum, et vitam venturi saeculi. Amen.',
    body:
        'Creio em um só Deus, Pai todo-poderoso, criador do céu e da terra, de todas as coisas visíveis e invisíveis. E em um só Senhor, Jesus Cristo, Filho unigênito de Deus, nascido do Pai antes de todos os séculos. Deus de Deus, Luz da Luz, Deus verdadeiro de Deus verdadeiro, gerado, não criado, consubstancial ao Pai, por quem todas as coisas foram feitas. E por nós, homens, e para nossa salvação, desceu dos céus. E encarnou-se pelo Espírito Santo, da Virgem Maria, e se fez homem. E foi crucificado também por nós sob Pôncio Pilatos, padeceu e foi sepultado, e ressuscitou ao terceiro dia, conforme as Escrituras, e subiu aos céus, onde está sentado à direita do Pai. E de novo há de vir, em sua glória, para julgar os vivos e os mortos, e o seu Reino não terá fim. E no Espírito Santo, Senhor que dá a vida, e procede do Pai e do Filho; e com o Pai e o Filho é adorado e glorificado: Ele que falou pelos profetas. E na Igreja, una, santa, católica e apostólica. Confesso um só batismo para a remissão dos pecados. E espero a ressurreição dos mortos e a vida do mundo que há de vir. Amém.',
  ),
  ClassicPrayer(
    id: 'salve-rainha',
    title: 'Salve Rainha',
    reference: 'Tradição da Igreja',
    latin:
        'Salve, Regina, Mater misericordiae, vita, dulcedo, et spes nostra, salve. Ad te clamamus, exsules filii Evae. Ad te suspiramus, gementes et flentes in hac lacrimarum valle. Eia ergo, Advocata nostra, illos tuos misericordes oculos ad nos converte. Et Iesum, benedictum fructum ventris tui, nobis post hoc exsilium ostende. O clemens, O pia, O dulcis Virgo Maria. Ora pro nobis, sancta Dei Genetrix. Ut digni efficiamur promissionibus Christi. Amen.',
    body:
        'Salve, Rainha, Mãe de misericórdia, vida, doçura e esperança nossa, salve! A vós bradamos, os degredados filhos de Eva. A vós suspiramos, gemendo e chorando neste vale de lágrimas. Eia, pois, advogada nossa, esses vossos olhos misericordiosos a nós volvei. E depois deste desterro, mostrai-nos Jesus, bendito fruto do vosso ventre. Ó clemente, ó piedosa, ó doce sempre Virgem Maria. Rogai por nós, Santa Mãe de Deus, para que sejamos dignos das promessas de Cristo. Amém.',
  ),
  ClassicPrayer(
    id: 'ato-contricao',
    title: 'Ato de Contrição',
    reference: 'Tradição da Igreja',
    latin:
        'Deus meus, ex toto corde paenitet me omnium meorum peccatorum, eaque detestor, quia peccando, non solum poenas a te iuste statutas promeritus sum, sed praesertim quia offendi te, summum bonum, ac dignum qui super omnia diligaris. Ideo firmiter propono, adiuvante gratia tua, de cetero me non peccaturum peccandique occasiones proximas fugiturum. Amen.',
    body:
        'Meu Deus, eu me arrependo de todo o coração de vos ter ofendido, porque sois tão bom e amável. Prometo, com a vossa graça, não mais pecar e fugir das ocasiões de pecado. Amém.',
  ),
  ClassicPrayer(
    id: 'anjo-guarda',
    title: 'Anjo da Guarda',
    reference: 'Tradição da Igreja',
    latin:
        'Angele Dei, qui custos es mei, me tibi commissum pietate superna, illumina, custodi, rege et guberna. Amen.',
    body:
        'Santo Anjo do Senhor, meu zeloso guardador, se a ti me confiou a piedade divina, sempre me rege, me guarda, me governa, me ilumina. Amém.',
  ),
  ClassicPrayer(
    id: 'vinde-espirito',
    title: 'Vinde, Espírito Santo',
    reference: 'Tradição da Igreja',
    latin:
        'Veni, Sancte Spiritus, reple tuorum corda fidelium et tui amoris in eis ignem accende. Emitte Spiritum tuum et creabuntur, et renovabis faciem terrae.',
    body:
        'Vinde, Espírito Santo, enchei os corações dos vossos fiéis e acendei neles o fogo do vosso amor. Enviai o vosso Espírito e tudo será criado, e renovareis a face da terra.\n\nÓ Deus, que instruístes os corações dos vossos fiéis com a luz do Espírito Santo, concedei-nos que, pelo mesmo Espírito, tenhamos o reto juízo em todas as coisas e gozemos sempre da sua consolação. Por Cristo, nosso Senhor. Amém.',
  ),
  ClassicPrayer(
    id: 'angelus',
    title: 'Angelus',
    reference: 'Tradição da Igreja (reza-se às 6h, 12h e 18h)',
    latin:
        'Angelus Domini nuntiavit Mariae. Et concepit de Spiritu Sancto. Ave Maria, gratia plena, Dominus tecum. Benedicta tu in mulieribus, et benedictus fructus ventris tui, Iesus. Sancta Maria, Mater Dei, ora pro nobis peccatoribus, nunc et in hora mortis nostrae. Amen. Ecce ancilla Domini. Fiat mihi secundum verbum tuum. Ave Maria, gratia plena, Dominus tecum. Benedicta tu in mulieribus, et benedictus fructus ventris tui, Iesus. Sancta Maria, Mater Dei, ora pro nobis peccatoribus, nunc et in hora mortis nostrae. Amen. Et Verbum caro factum est. Et habitavit in nobis. Ave Maria, gratia plena, Dominus tecum. Benedicta tu in mulieribus, et benedictus fructus ventris tui, Iesus. Sancta Maria, Mater Dei, ora pro nobis peccatoribus, nunc et in hora mortis nostrae. Amen. Ora pro nobis, sancta Dei Genetrix. Ut digni efficiamur promissionibus Christi. Oremus. Gratiam tuam, quaesumus, Domine, mentibus nostris infunde; ut qui, Angelo nuntiante, Christi Filii tui incarnationem cognovimus, per passionem eius et crucem, ad resurrectionis gloriam perducamur. Per eundem Christum Dominum nostrum. Amen.',
    body:
        'O Anjo do Senhor anunciou a Maria. E Ela concebeu do Espírito Santo. Ave Maria, cheia de graça, o Senhor é convosco; bendita sois vós entre as mulheres e bendito é o fruto do vosso ventre, Jesus. Santa Maria, Mãe de Deus, rogai por nós, pecadores, agora e na hora de nossa morte. Amém. Eis aqui a escrava do Senhor. Faça-se em mim segundo a vossa palavra. Ave Maria, cheia de graça, o Senhor é convosco; bendita sois vós entre as mulheres e bendito é o fruto do vosso ventre, Jesus. Santa Maria, Mãe de Deus, rogai por nós, pecadores, agora e na hora de nossa morte. Amém. E o Verbo se fez carne. E habitou entre nós. Ave Maria, cheia de graça, o Senhor é convosco; bendita sois vós entre as mulheres e bendito é o fruto do vosso ventre, Jesus. Santa Maria, Mãe de Deus, rogai por nós, pecadores, agora e na hora de nossa morte. Amém. Rogai por nós, Santa Mãe de Deus. Para que sejamos dignos das promessas de Cristo. Oremos. Infundi, Senhor, a vossa graça em nossas almas, para que, conhecendo pela anunciação do Anjo a encarnação de vosso Filho, cheguemos, por sua Paixão e Cruz, à glória da Ressurreição. Por Cristo, nosso Senhor. Amém.',
  ),
  ClassicPrayer(
    id: 'magnificat',
    title: 'Magnificat',
    reference: 'Lc 1,46-55',
    latin:
        'Magnificat anima mea Dominum, et exsultavit spiritus meus in Deo salutari meo, quia respexit humilitatem ancillae suae. Ecce enim ex hoc beatam me dicent omnes generationes, quia fecit mihi magna, qui potens est, et sanctum nomen eius, et misericordia eius in progenies et progenies timentibus eum. Fecit potentiam in brachio suo, dispersit superbos mente cordis sui; deposuit potentes de sede et exaltavit humiles; esurientes implevit bonis et divites dimisit inanes. Suscepit Israel puerum suum, recordatus misericordiae suae, sicut locutus est ad patres nostros, Abraham et semini eius in saecula.',
    body:
        'A minha alma engrandece o Senhor, e o meu espírito se alegra em Deus, meu Salvador, porque olhou para a humildade de sua serva. Doravante, todas as gerações me chamarão bem-aventurada, porque o Todo-Poderoso fez grandes coisas em meu favor. O seu nome é santo, e sua misericórdia se estende de geração em geração sobre aqueles que o temem. Manifestou o poder do seu braço: dispersou os soberbos de coração. Derrubou do trono os poderosos e elevou os humildes. Encheu de bens os famintos e despediu os ricos de mãos vazias. Socorreu Israel, seu servo, lembrando-se de sua misericórdia, conforme prometera a nossos pais, em favor de Abraão e de sua descendência, para sempre.',
  ),
  ClassicPrayer(
    id: 'benedictus',
    title: 'Benedictus',
    reference: 'Lc 1,68-79',
    latin:
        'Benedictus Dominus Deus Israel, quia visitavit et fecit redemptionem plebis suae: et erexit cornu salutis nobis in domo David pueri sui, sicut locutus est per os sanctorum, qui a saeculo sunt, prophetarum eius: salutem ex inimicis nostris et de manu omnium qui oderunt nos: ad faciendam misericordiam cum patribus nostris, et memorari testamenti sui sancti: iusiurandum, quod iuravit ad Abraham patrem nostrum, daturum se nobis: ut sine timore, de manu inimicorum nostrorum liberati, serviamus illi in sanctitate et iustitia coram ipso, omnibus diebus nostris. Et tu, puer, propheta Altissimi vocaberis: praeibis enim ante faciem Domini parare vias eius: ad dandam scientiam salutis plebi eius: in remissionem peccatorum eorum: per viscera misericordiae Dei nostri: in quibus visitavit nos, oriens ex alto: illuminare his qui in tenebris et in umbra mortis sedent: ad dirigendos pedes nostros in viam pacis.',
    body:
        'Bendito seja o Senhor, Deus de Israel, porque visitou e redimiu o seu povo. E nos suscitou um poderoso Salvador, na casa de Davi, seu servo, como havia anunciado pela boca dos seus santos profetas, desde os tempos antigos: para nos salvar de nossos inimigos e das mãos de todos os que nos odeiam. Assim, ele manifestou a sua misericórdia para com os nossos pais, lembrando-se de sua santa aliança: do juramento que fez a Abraão, nosso pai, de nos conceder que, libertados das mãos dos inimigos, nós o sirvamos sem temor, em santidade e justiça, diante dele, todos os nossos dias. E tu, menino, serás chamado profeta do Altíssimo, pois irás adiante do Senhor para preparar os seus caminhos, anunciando ao seu povo a salvação, pelo perdão dos seus pecados, graças à misericórdia entranhada do nosso Deus, pela qual nos visitará o Sol nascente, para iluminar os que jazem nas trevas e na sombra da morte, e dirigir os nossos passos no caminho da paz.',
  ),
  ClassicPrayer(
    id: 'nunc-dimittis',
    title: 'Nunc Dimittis',
    reference: 'Lc 2,29-32',
    latin:
        'Nunc dimittis servum tuum, Domine, secundum verbum tuum in pace: quia viderunt oculi mei salutare tuum, quod parasti ante faciem omnium populorum: lumen ad revelationem gentium, et gloriam plebis tuae Israel.',
    body:
        'Agora, Senhor, podeis deixar o vosso servo ir em paz, segundo a vossa palavra, porque os meus olhos viram a vossa salvação, que preparastes diante de todos os povos: luz para iluminar as nações e glória do vosso povo, Israel.',
  ),
  ClassicPrayer(
    id: 'veni-creator',
    title: 'Veni Creator Spiritus',
    reference: 'Hino ao Espírito Santo (séc. IX)',
    latin:
        'Veni, Creator Spiritus, mentes tuorum visita, imple superna gratia quae tu creasti pectora. Qui diceris Paraclitus, altissimi donum Dei, fons vivus, ignis, caritas, et spiritalis unctio. Tu septiformis munere, digitus paternae dexterae, tu rite promissum Patris, sermone ditans guttura. Accende lumen sensibus, infunde amorem cordibus, infirma nostri corporis virtute firmans perpeti. Hostem repellas longius, pacemque dones protinus; ductore sic te praevio, vitemus omne noxium. Per te sciamus da Patrem, noscamus atque Filium, teque utriusque Spiritum credamus omni tempore. Deo Patri sit gloria, et Filio, qui a mortuis surrexit, ac Paraclito, in saeculorum saecula. Amen.',
    body:
        'Vinde, Espírito Criador, visitai as almas dos vossos fiéis e enchei com a vossa graça os corações que criastes. Vós sois o Paráclito, o dom do Deus Altíssimo, fonte viva, fogo, caridade e unção espiritual. Vós, com os sete dons, sois o dedo da destra do Pai, a promessa do Pai, que dais a palavra aos nossos lábios. Acendei a luz aos nossos sentidos, infundi o amor nos corações e fortalecei com a vossa virtude a fraqueza do nosso corpo. Afastai para longe o inimigo e dai-nos a paz sem demora; guiados por vós, evitemos todo o mal. Por vós, conheçamos o Pai e o Filho, e creiamos em vós, Espírito de ambos, em todo o tempo. Glória a Deus Pai, e ao Filho, que ressuscitou dos mortos, e ao Paráclito, pelos séculos dos séculos. Amém.',
  ),
  ClassicPrayer(
    id: 'anima-christi',
    title: 'Anima Christi',
    reference: 'Tradição da Igreja (séc. XIV)',
    latin:
        'Anima Christi, sanctifica me. Corpus Christi, salva me. Sanguis Christi, inebria me. Aqua lateris Christi, lava me. Passio Christi, conforta me. O bone Iesu, exaudi me. Intra tua vulnera absconde me. Ne permittas me separari a te. Ab hoste maligno defende me. In hora mortis meae voca me. Et iube me venire ad te, ut cum Sanctis tuis laudem te in saecula saeculorum. Amen.',
    body:
        'Alma de Cristo, santificai-me. Corpo de Cristo, salvai-me. Sangue de Cristo, inebriai-me. Água do lado de Cristo, lavai-me. Paixão de Cristo, confortai-me. Ó bom Jesus, ouvi-me. Dentro de vossas chagas, escondei-me. Não permitais que eu me separe de vós. Do inimigo maligno, defendei-me. Na hora de minha morte, chamai-me. E mandai-me ir para vós, para que com os vossos santos vos louve pelos séculos dos séculos. Amém.',
  ),
  ClassicPrayer(
    id: 'memorare',
    title: 'Memorare',
    reference: 'Tradição da Igreja',
    latin:
        'Memorare, o piissima Virgo Maria, non esse auditum a saeculo, quemquam ad tua currentem praesidia, tua implorantem auxilia, tua petentem suffragia, esse derelictum. Ego tali animatus confidentia, ad te, Virgo Virginum, Mater, curro, ad te venio, coram te gemens peccator assisto. Noli, Mater Verbi, verba mea despicere; sed audi propitia et exaudi. Amen.',
    body:
        'Lembrai-vos, ó piíssima Virgem Maria, de que nunca se ouviu dizer que alguém, tendo recorrido à vossa proteção, implorado o vosso auxílio e reclamado o vosso socorro, tenha sido por vós abandonado. Animado com esta confiança, a vós, ó Virgem das virgens, ó Mãe, recorro; a vós venho e, gemendo, como pecador, me prostro diante de vós. Não desprezeis as minhas palavras, ó Mãe do Verbo; ouvi-me com bondade e atendei-me. Amém.',
  ),
  ClassicPrayer(
    id: 'oracao-manha',
    title: 'Oração da manhã',
    reference: 'Tradição da Igreja',
    body:
        'Senhor, no silêncio deste dia que começa, venho pedir-te a paz, a sabedoria e a força. Quero olhar hoje o mundo com os olhos cheios de amor, ser paciente, compreensivo e prudente. Amém.',
  ),
  ClassicPrayer(
    id: 'oracao-noite',
    title: 'Oração da noite',
    reference: 'Tradição da Igreja',
    body:
        'Senhor, antes de dormir, entrego-vos este dia: o que fiz de bom, as minhas falhas e as pessoas que encontrei. Perdoai-me, guardai o meu sono e acordai-me amanhã com o coração disposto a recomeçar. Amém.',
  ),
  ClassicPrayer(
    id: 'sao-jose',
    title: 'Oração a São José',
    reference: 'Tradição da Igreja',
    body:
        'São José, guardião da Sagrada Família e padroeiro da Igreja, vós que cuidastes de Jesus e de Maria com silêncio e fidelidade, olhai por nós e por nossas famílias. Ensinai-nos a trabalhar com honestidade, a obedecer a Deus nas coisas simples e a confiar nele quando não entendemos os seus caminhos. Rogai por nós. Amém.',
  ),
  ClassicPrayer(
    id: 'adoracao',
    title: 'Oração diante do Santíssimo',
    reference: 'Tradição da Igreja',
    body:
        'Jesus, presente no Santíssimo Sacramento, eu vos adoro. Ficai comigo neste silêncio: não tenho muitas palavras, mas trago o meu coração. Fazei-me ouvir a vossa voz, curai o que está ferido em mim e ensinai-me a amar como vós amais. Amém.',
  ),
];

/// O terço completo: os quatro conjuntos de mistérios.
const List<RosarySet> rosarySets = [
  RosarySet(
    id: 'gozosos',
    title: 'Mistérios Gozosos',
    days: 'Segunda-feira e sábado',
    mysteries: [
      RosaryMystery(
        title: 'A Anunciação do Anjo a Maria',
        scripture: 'Lc 1,26-38',
        meditation:
            'Maria escuta o anúncio e responde com um sim. Peçamos a graça de acolher a vontade de Deus com a mesma disponibilidade.',
      ),
      RosaryMystery(
        title: 'A Visitação de Maria a Isabel',
        scripture: 'Lc 1,39-56',
        meditation:
            'Maria sai apressada para servir a prima. Peçamos um coração pronto a ajudar quem precisa, sem esperar recompensa.',
      ),
      RosaryMystery(
        title: 'O Nascimento de Jesus em Belém',
        scripture: 'Lc 2,1-20',
        meditation:
            'Deus nasce pobre, numa manjedoura. Peçamos a simplicidade de coração para reconhecer Deus nas coisas pequenas.',
      ),
      RosaryMystery(
        title: 'A Apresentação de Jesus no Templo',
        scripture: 'Lc 2,22-40',
        meditation:
            'Maria e José oferecem o Menino a Deus. Peçamos a graça de entregar a Deus o que temos de mais precioso.',
      ),
      RosaryMystery(
        title: 'A Perda e o Encontro de Jesus no Templo',
        scripture: 'Lc 2,41-52',
        meditation:
            'Depois de três dias de busca, Maria encontra Jesus na casa do Pai. Peçamos perseverança para procurar Deus também quando parece distante.',
      ),
    ],
  ),
  RosarySet(
    id: 'luminosos',
    title: 'Mistérios Luminosos',
    days: 'Quinta-feira',
    mysteries: [
      RosaryMystery(
        title: 'O Batismo de Jesus no Jordão',
        scripture: 'Mt 3,13-17',
        meditation:
            'O céu se abre e o Pai declara: "Este é o meu Filho amado". Recordemos o nosso Batismo e a nossa identidade de filhos de Deus.',
      ),
      RosaryMystery(
        title: 'As Bodas de Caná',
        scripture: 'Jo 2,1-12',
        meditation:
            'Maria diz aos serventes: "Fazei tudo o que ele vos disser". Peçamos a obediência confiante à palavra de Jesus.',
      ),
      RosaryMystery(
        title: 'O Anúncio do Reino de Deus',
        scripture: 'Mc 1,14-15',
        meditation:
            '"Convertei-vos e crede no Evangelho." Peçamos um coração convertido, capaz de mudar de vida a cada dia.',
      ),
      RosaryMystery(
        title: 'A Transfiguração de Jesus',
        scripture: 'Mt 17,1-9',
        meditation:
            'No alto do monte, Jesus mostra a sua glória. Peçamos a fé que enxerga, por trás das dificuldades, a luz da Ressurreição.',
      ),
      RosaryMystery(
        title: 'A Instituição da Eucaristia',
        scripture: 'Mt 26,26-28',
        meditation:
            '"Isto é o meu corpo." Jesus se entrega como alimento. Peçamos amor à Eucaristia e gratidão por tão grande dom.',
      ),
    ],
  ),
  RosarySet(
    id: 'dolorosos',
    title: 'Mistérios Dolorosos',
    days: 'Terça-feira e sexta-feira',
    mysteries: [
      RosaryMystery(
        title: 'A Agonia de Jesus no Horto',
        scripture: 'Mt 26,36-46',
        meditation:
            '"Pai, não seja como eu quero, mas como tu queres." Peçamos a força de rezar também nas horas de angústia.',
      ),
      RosaryMystery(
        title: 'A Flagelação de Jesus',
        scripture: 'Mt 27,26',
        meditation:
            'Jesus é ferido por nossos pecados. Peçamos a contrição sincera e a vontade de não pecar mais.',
      ),
      RosaryMystery(
        title: 'A Coroação de Espinhos',
        scripture: 'Mt 27,27-31',
        meditation:
            'O Rei do universo é coroado de espinhos e escarnecido. Peçamos humildade para aceitar as humilhações sem revolta.',
      ),
      RosaryMystery(
        title: 'A Subida de Jesus ao Calvário',
        scripture: 'Jo 19,17',
        meditation:
            'Jesus carrega a cruz e cai sob o seu peso. Peçamos paciência para carregar a nossa cruz de cada dia.',
      ),
      RosaryMystery(
        title: 'A Crucificação e a Morte de Jesus',
        scripture: 'Jo 19,25-30',
        meditation:
            'Na cruz, Jesus entrega o espírito e nos dá Maria como Mãe. Peçamos a graça de permanecer fiéis até o fim.',
      ),
    ],
  ),
  RosarySet(
    id: 'gloriosos',
    title: 'Mistérios Gloriosos',
    days: 'Quarta-feira e domingo',
    mysteries: [
      RosaryMystery(
        title: 'A Ressurreição de Jesus',
        scripture: 'Mt 28,1-10',
        meditation:
            '"Ele não está aqui: ressuscitou!" Peçamos a alegria da Páscoa e a certeza de que a morte não tem a última palavra.',
      ),
      RosaryMystery(
        title: 'A Ascensão de Jesus ao Céu',
        scripture: 'At 1,6-11',
        meditation:
            'Jesus sobe ao céu e promete o Espírito Santo. Peçamos a esperança do céu e o desejo das coisas do alto.',
      ),
      RosaryMystery(
        title: 'A Descida do Espírito Santo',
        scripture: 'At 2,1-11',
        meditation:
            'O Espírito desce sobre os apóstolos e a Igreja nasce. Peçamos os dons do Espírito para a nossa vida e missão.',
      ),
      RosaryMystery(
        title: 'A Assunção de Maria ao Céu',
        scripture: 'Ap 12,1',
        meditation:
            'Maria, Mãe de Deus, é elevada ao céu de corpo e alma. Peçamos a graça de viver já aqui a vida do céu.',
      ),
      RosaryMystery(
        title: 'A Coroação de Maria no Céu',
        scripture: 'Ap 12,1',
        meditation:
            'Maria é coroada Rainha do céu e da terra. Peçamos a sua intercessão de Mãe em todas as nossas necessidades.',
      ),
    ],
  ),
];

/// Como se reza o terço, passo a passo.
const List<String> rosarySteps = [
  'Sinal da Cruz e o Credo, segurando a cruz do terço.',
  'Um Pai Nosso, três Ave Marias e um Glória ao Pai.',
  'Anunciar o primeiro mistério e rezar um Pai Nosso.',
  'Rezar dez Ave Marias, meditando o mistério.',
  'Rezar um Glória ao Pai e a oração "Ó meu Jesus".',
  'Repetir os passos para os outros quatro mistérios.',
  'Encerrar com a Salve Rainha.',
];

/// Novena ao Espírito Santo: nove dias de preparação para Pentecostes.
///
/// Os sete primeiros dias pedem os sete dons do Espírito (Is 11,2);
/// o oitavo, os seus frutos (Gl 5,22-23); o nono, a sua vinda (At 2,1-4).
const List<NovenaDay> pentecostNovena = [
  NovenaDay(
    day: 1,
    title: 'O dom da sabedoria',
    scripture: 'Is 11,2',
    body:
        'A sabedoria é o dom de ver as coisas como Deus as vê: não pelo que parecem, mas pelo que valem diante da eternidade. Quem tem sabedoria não troca o essencial pelo urgente. Neste primeiro dia, peçamos ao Espírito Santo que nos dê o seu olhar sobre a nossa vida, as nossas decisões e as pessoas que amamos.',
  ),
  NovenaDay(
    day: 2,
    title: 'O dom do entendimento',
    scripture: 'Is 11,2',
    body:
        'O entendimento é o dom de penetrar o sentido da Palavra de Deus e dos mistérios da fé. Não é saber muito: é compreender por dentro aquilo que se crê. Peçamos ao Espírito Santo que abra a nossa inteligência para a Escritura, para que a Palavra deixe de ser letra e se torne luz.',
  ),
  NovenaDay(
    day: 3,
    title: 'O dom do conselho',
    scripture: 'Is 11,2',
    body:
        'O conselho é o dom de discernir, nas situações concretas, o que Deus quer de nós. Quantas decisões tomamos no escuro! Peçamos ao Espírito Santo que nos ajude a escolher bem — no trabalho, na família, nas amizades — e que nos torne também bons conselheiros para quem nos procura.',
  ),
  NovenaDay(
    day: 4,
    title: 'O dom da fortaleza',
    scripture: 'Is 11,2',
    body:
        'A fortaleza é o dom de permanecer firmes nas dificuldades e de não desistir do bem por medo ou cansaço. A vida cristã pede coragem todos os dias: para perdoar, para dizer a verdade, para recomeçar. Peçamos ao Espírito Santo a força que não vem de nós, mas dele.',
  ),
  NovenaDay(
    day: 5,
    title: 'O dom da ciência',
    scripture: 'Is 11,2',
    body:
        'A ciência é o dom de conhecer as coisas criadas à luz de Deus: ver a mão do Criador na natureza, no trabalho e nas pessoas, e usar bem o que ele nos confiou. Peçamos ao Espírito Santo que nos ensine a cuidar da criação e a reconhecer a sua presença em tudo o que existe.',
  ),
  NovenaDay(
    day: 6,
    title: 'O dom da piedade',
    scripture: 'Is 11,2',
    body:
        'A piedade é o dom de rezar como filhos: com confiança, ternura e constância. Quem tem piedade não reza por obrigação, mas por amor — como um filho fala com o pai. Peçamos ao Espírito Santo que renove a nossa oração e nos ensine a chamar Deus de Pai, de coração.',
  ),
  NovenaDay(
    day: 7,
    title: 'O dom do temor de Deus',
    scripture: 'Is 11,2',
    body:
        'O temor de Deus não é medo: é o respeito amoroso de quem não quer ofender a quem ama. É o dom que nos guarda do pecado e nos mantém humildes diante de Deus. Peçamos ao Espírito Santo esse santo temor, que nos afasta do mal sem nos afastar do Pai.',
  ),
  NovenaDay(
    day: 8,
    title: 'Os frutos do Espírito',
    scripture: 'Gl 5,22-23',
    body:
        'Quando o Espírito age em nós, a vida muda por dentro: nascem o amor, a alegria, a paz, a paciência, a benignidade, a bondade, a fidelidade, a mansidão e o domínio de si. Os frutos são o sinal de que o Espírito está presente. Neste dia, examinemos a nossa vida: que frutos têm aparecido em mim?',
  ),
  NovenaDay(
    day: 9,
    title: 'A vinda do Espírito Santo',
    scripture: 'At 2,1-4',
    body:
        'No Pentecostes, o Espírito desceu sobre os apóstolos reunidos com Maria, e a Igreja nasceu para a missão. O mesmo Espírito que desceu naquele dia quer descer sobre nós hoje. Neste último dia da novena, peçamos com confiança: vinde, Espírito Santo, renovai a nossa vida, a nossa comunidade e a face da terra.',
  ),
];

/// Guia da Liturgia das Horas: a oração oficial da Igreja ao longo do dia.
const List<LiturgyHourInfo> liturgyHours = [
  LiturgyHourInfo(
    name: 'Ofício das Leituras',
    time: 'De madrugada ou à noite',
    description:
        'A hora mais longa e meditativa: uma vigília de leitura da Escritura e dos Padres da Igreja, para alimentar a oração do dia inteiro.',
    structure:
        'Invitatório · hino · salmos com antífonas · leitura longa da Escritura · leitura dos Padres ou de um santo · responsório · oração conclusiva.',
  ),
  LiturgyHourInfo(
    name: 'Laudes',
    time: 'Ao amanhecer',
    description:
        'A oração da manhã, a mais querida das comunidades: o dia começa louvando a Deus, com o cântico de Zacarias, o Benedictus.',
    structure:
        'Invitatório · hino · salmos com antífonas · leitura breve · responsório · Benedictus (Lc 1,68-79) · preces · Pai Nosso · oração conclusiva.',
  ),
  LiturgyHourInfo(
    name: 'Hora Média — Terça, Sexta e Nona',
    time: 'Meio da manhã, do dia e da tarde',
    description:
        'Três pausas curtas ao longo do dia de trabalho, para lembrar que Deus acompanha todas as horas: às nove, ao meio-dia e às três da tarde.',
    structure:
        'Hino · salmos com antífonas · leitura breve · responsório · oração conclusiva.',
  ),
  LiturgyHourInfo(
    name: 'Vésperas',
    time: 'Ao entardecer',
    description:
        'A oração da tarde, com o cântico de Maria, o Magnificat: o dia é entregue a Deus em ação de graças, e a noite é confiada a ele.',
    structure:
        'Hino · salmos com antífonas · leitura breve · responsório · Magnificat (Lc 1,46-55) · preces · Pai Nosso · oração conclusiva.',
  ),
  LiturgyHourInfo(
    name: 'Completas',
    time: 'Antes de dormir',
    description:
        'A última oração do dia, breve e serena: um exame de consciência, a confiança em Deus durante a noite e o cântico de Simeão, o Nunc dimittis.',
    structure:
        'Exame de consciência · hino · salmos · leitura breve · responsório · Nunc dimittis (Lc 2,29-32) · oração conclusiva · antífona de Nossa Senhora.',
  ),
];

/// A oração do dia: uma oração clássica para cada dia da semana.
/// O dia da semana segue DateTime.weekday (1 = segunda ... 7 = domingo).
const List<DailyPrayer> dailyPrayers = [
  DailyPrayer(
    weekday: 1,
    title: 'Segunda-feira: sob a guarda do Anjo',
    prayerId: 'anjo-guarda',
    intro:
        'A semana começa. Antes de sair, confiemos o dia ao anjo que Deus nos deu como guardião.',
  ),
  DailyPrayer(
    weekday: 2,
    title: 'Terça-feira: pedir o Espírito Santo',
    prayerId: 'vinde-espirito',
    intro:
        'Peçamos ao Espírito Santo que ilumine as decisões desta terça-feira e acenda em nós o fogo do seu amor.',
  ),
  DailyPrayer(
    weekday: 3,
    title: 'Quarta-feira: com São José',
    prayerId: 'sao-jose',
    intro:
        'No meio da semana, recorramos a São José, homem do silêncio e do trabalho, padroeiro da Igreja.',
  ),
  DailyPrayer(
    weekday: 4,
    title: 'Quinta-feira: adoração',
    prayerId: 'adoracao',
    intro:
        'Na quinta-feira, dia da Eucaristia, façamos uma pausa diante do Senhor presente no Santíssimo Sacramento.',
  ),
  DailyPrayer(
    weekday: 5,
    title: 'Sexta-feira: contrição',
    prayerId: 'ato-contricao',
    intro:
        'Na sexta-feira, dia da Paixão do Senhor, examinemos o coração e peçamos perdão com sinceridade.',
  ),
  DailyPrayer(
    weekday: 6,
    title: 'Sábado: com Nossa Senhora',
    prayerId: 'salve-rainha',
    intro:
        'O sábado é o dia de Maria. Saudemos a Mãe de misericórdia e confiemos-lhe a semana que termina.',
  ),
  DailyPrayer(
    weekday: 7,
    title: 'Domingo: a manhã do Senhor',
    prayerId: 'oracao-manha',
    intro:
        'Domingo, dia do Senhor: comecemos o dia em silêncio, pedindo paz, sabedoria e força para a semana.',
  ),
];

/// Oração do dia de hoje, conforme o dia da semana.
DailyPrayer dailyPrayerFor(DateTime date) {
  return dailyPrayers.firstWhere(
    (d) => d.weekday == date.weekday,
    orElse: () => dailyPrayers.last,
  );
}

/// Conjunto de mistérios do terço para hoje, pela tradição da Igreja.
RosarySet rosarySetFor(DateTime date) {
  switch (date.weekday) {
    case DateTime.monday:
    case DateTime.saturday:
      return rosarySets[0]; // Gozosos
    case DateTime.thursday:
      return rosarySets[1]; // Luminosos
    case DateTime.tuesday:
    case DateTime.friday:
      return rosarySets[2]; // Dolorosos
    default:
      return rosarySets[3]; // Gloriosos (quarta e domingo)
  }
}

/// Busca uma oração clássica pelo id.
ClassicPrayer classicPrayerById(String id) {
  return classicPrayers.firstWhere(
    (p) => p.id == id,
    orElse: () => classicPrayers.first,
  );
}
