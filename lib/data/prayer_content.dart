import '../models/models.dart';

/// Conteúdo de oração da Rede Católica.
///
/// Orações clássicas da tradição da Igreja (texto integral, de domínio
/// público), o terço completo com os quatro conjuntos de mistérios,
/// a novena ao Espírito Santo, o guia da Liturgia das Horas e a oração
/// do dia, que gira conforme o dia da semana. As referências bíblicas
/// são as tradicionalmente associadas a cada mistério e a cada dia da
/// novena; as meditações são textos curtos escritos para o aplicativo.

/// Orações tradicionais e litúrgicas, com texto integral.
const List<ClassicPrayer> classicPrayers = [
  ClassicPrayer(
    id: 'pai-nosso',
    title: 'Pai Nosso',
    category: 'Orações fundamentais',
    reference: 'Mt 6,9-13',
    latin:
        'Pater noster, qui es in caelis, sanctificetur nomen tuum. Adveniat regnum tuum. Fiat voluntas tua, sicut in caelo et in terra. Panem nostrum quotidianum da nobis hodie, et dimitte nobis debita nostra sicut et nos dimittimus debitoribus nostris. Et ne nos inducas in tentationem, sed libera nos a malo. Amen.',
    body:
        'Pai nosso, que estais nos céus, santificado seja o vosso nome; venha a nós o vosso Reino; seja feita a vossa vontade, assim na terra como no céu. O pão nosso de cada dia nos dai hoje; perdoai-nos as nossas ofensas, assim como nós perdoamos a quem nos tem ofendido; e não nos deixeis cair em tentação, mas livrai-nos do mal. Amém.',
  ),
  ClassicPrayer(
    id: 'ave-maria',
    title: 'Ave Maria',
    category: 'Orações marianas',
    reference: 'Lc 1,28.42',
    latin:
        'Ave Maria, gratia plena, Dominus tecum. Benedicta tu in mulieribus, et benedictus fructus ventris tui, Iesus. Sancta Maria, Mater Dei, ora pro nobis peccatoribus, nunc et in hora mortis nostrae. Amen.',
    body:
        'Ave Maria, cheia de graça, o Senhor é convosco; bendita sois vós entre as mulheres e bendito é o fruto do vosso ventre, Jesus. Santa Maria, Mãe de Deus, rogai por nós, pecadores, agora e na hora de nossa morte. Amém.',
  ),
  ClassicPrayer(
    id: 'gloria',
    title: 'Glória ao Pai',
    category: 'Louvor e adoração',
    reference: 'Tradição da Igreja',
    latin:
        'Gloria Patri, et Filio, et Spiritui Sancto. Sicut erat in principio, et nunc, et semper, et in saecula saeculorum. Amen.',
    body:
        'Glória ao Pai, e ao Filho, e ao Espírito Santo. Como era no princípio, agora e sempre. Amém.',
  ),
  ClassicPrayer(
    id: 'credo',
    title: 'Credo — Símbolo dos Apóstolos',
    category: 'Profissão de fé',
    reference: 'Símbolo batismal da Igreja antiga',
    latin:
        'Credo in Deum Patrem omnipotentem, Creatorem caeli et terrae. Et in Iesum Christum, Filium eius unicum, Dominum nostrum, qui conceptus est de Spiritu Sancto, natus ex Maria Virgine, passus sub Pontio Pilato, crucifixus, mortuus, et sepultus, descendit ad inferos, tertia die resurrexit a mortuis, ascendit ad caelos, sedet ad dexteram Dei Patris omnipotentis, inde venturus est iudicare vivos et mortuos. Credo in Spiritum Sanctum, sanctam Ecclesiam catholicam, sanctorum communionem, remissionem peccatorum, carnis resurrectionem, vitam aeternam. Amen.',
    body:
        'Creio em Deus Pai todo-poderoso, criador do céu e da terra. E em Jesus Cristo, seu único Filho, nosso Senhor, que foi concebido pelo poder do Espírito Santo, nasceu da Virgem Maria, padeceu sob Pôncio Pilatos, foi crucificado, morto e sepultado; desceu à mansão dos mortos; ressuscitou ao terceiro dia; subiu aos céus, está sentado à direita de Deus Pai todo-poderoso, donde há de vir a julgar os vivos e os mortos. Creio no Espírito Santo, na santa Igreja Católica, na comunhão dos santos, na remissão dos pecados, na ressurreição da carne, na vida eterna. Amém.',
  ),
  ClassicPrayer(
    id: 'credo-niceno',
    title: 'Credo Niceno-Constantinopolitano',
    category: 'Profissão de fé',
    reference: 'Concílios de Niceia (325) e Constantinopla (381)',
    latin:
        'Credo in unum Deum, Patrem omnipotentem, factorem caeli et terrae, visibilium omnium et invisibilium. Et in unum Dominum Iesum Christum, Filium Dei unigenitum, et ex Patre natum ante omnia saecula. Deum de Deo, Lumen de Lumine, Deum verum de Deo vero, genitum, non factum, consubstantialem Patri: per quem omnia facta sunt. Qui propter nos homines et propter nostram salutem descendit de caelis. Et incarnatus est de Spiritu Sancto ex Maria Virgine, et homo factus est. Crucifixus etiam pro nobis sub Pontio Pilato; passus et sepultus est, et resurrexit tertia die, secundum Scripturas, et ascendit in caelum, sedet ad dexteram Patris. Et iterum venturus est cum gloria, iudicare vivos et mortuos, cuius regni non erit finis. Et in Spiritum Sanctum, Dominum et vivificantem: qui ex Patre Filioque procedit. Qui cum Patre et Filio simul adoratur et conglorificatur: qui locutus est per prophetas. Et unam, sanctam, catholicam et apostolicam Ecclesiam. Confiteor unum baptisma in remissionem peccatorum. Et exspecto resurrectionem mortuorum, et vitam venturi saeculi. Amen.',
    body:
        'Creio em um só Deus, Pai todo-poderoso, criador do céu e da terra, de todas as coisas visíveis e invisíveis. E em um só Senhor, Jesus Cristo, Filho unigênito de Deus, nascido do Pai antes de todos os séculos. Deus de Deus, Luz da Luz, Deus verdadeiro de Deus verdadeiro, gerado, não criado, consubstancial ao Pai, por quem todas as coisas foram feitas. E por nós, homens, e para nossa salvação, desceu dos céus. E encarnou-se pelo Espírito Santo, da Virgem Maria, e se fez homem. E foi crucificado também por nós sob Pôncio Pilatos, padeceu e foi sepultado, e ressuscitou ao terceiro dia, conforme as Escrituras, e subiu aos céus, onde está sentado à direita do Pai. E de novo há de vir, em sua glória, para julgar os vivos e os mortos, e o seu Reino não terá fim. E no Espírito Santo, Senhor que dá a vida, e procede do Pai e do Filho; e com o Pai e o Filho é adorado e glorificado: Ele que falou pelos profetas. E na Igreja, una, santa, católica e apostólica. Confesso um só batismo para a remissão dos pecados. E espero a ressurreição dos mortos e a vida do mundo que há de vir. Amém.',
  ),
  ClassicPrayer(
    id: 'salve-rainha',
    title: 'Salve Rainha',
    category: 'Orações marianas',
    reference: 'Tradição da Igreja',
    latin:
        'Salve, Regina, Mater misericordiae, vita, dulcedo, et spes nostra, salve. Ad te clamamus, exsules filii Evae. Ad te suspiramus, gementes et flentes in hac lacrimarum valle. Eia ergo, Advocata nostra, illos tuos misericordes oculos ad nos converte. Et Iesum, benedictum fructum ventris tui, nobis post hoc exsilium ostende. O clemens, O pia, O dulcis Virgo Maria. Ora pro nobis, sancta Dei Genetrix. Ut digni efficiamur promissionibus Christi. Amen.',
    body:
        'Salve, Rainha, Mãe de misericórdia, vida, doçura e esperança nossa, salve! A vós bradamos, os degredados filhos de Eva. A vós suspiramos, gemendo e chorando neste vale de lágrimas. Eia, pois, advogada nossa, esses vossos olhos misericordiosos a nós volvei. E depois deste desterro, mostrai-nos Jesus, bendito fruto do vosso ventre. Ó clemente, ó piedosa, ó doce sempre Virgem Maria. Rogai por nós, Santa Mãe de Deus, para que sejamos dignos das promessas de Cristo. Amém.',
  ),
  ClassicPrayer(
    id: 'ato-contricao',
    title: 'Ato de Contrição',
    category: 'Conversão e confiança',
    reference: 'Tradição da Igreja',
    latin:
        'Deus meus, ex toto corde paenitet me omnium meorum peccatorum, eaque detestor, quia peccando, non solum poenas a te iuste statutas promeritus sum, sed praesertim quia offendi te, summum bonum, ac dignum qui super omnia diligaris. Ideo firmiter propono, adiuvante gratia tua, de cetero me non peccaturum peccandique occasiones proximas fugiturum. Amen.',
    body:
        'Meu Deus, eu me arrependo de todo o coração de vos ter ofendido, porque sois tão bom e amável. Prometo, com a vossa graça, não mais pecar e fugir das ocasiões de pecado. Amém.',
  ),
  ClassicPrayer(
    id: 'anjo-guarda',
    title: 'Anjo da Guarda',
    category: 'Conversão e confiança',
    reference: 'Tradição da Igreja',
    latin:
        'Angele Dei, qui custos es mei, me tibi commissum pietate superna, illumina, custodi, rege et guberna. Amen.',
    body:
        'Santo Anjo do Senhor, meu zeloso guardador, se a ti me confiou a piedade divina, sempre me rege, me guarda, me governa, me ilumina. Amém.',
  ),
  ClassicPrayer(
    id: 'vinde-espirito',
    title: 'Vinde, Espírito Santo',
    category: 'Espírito Santo',
    reference: 'Tradição da Igreja',
    latin:
        'Veni, Sancte Spiritus, reple tuorum corda fidelium et tui amoris in eis ignem accende. Emitte Spiritum tuum et creabuntur, et renovabis faciem terrae.',
    body:
        'Vinde, Espírito Santo, enchei os corações dos vossos fiéis e acendei neles o fogo do vosso amor. Enviai o vosso Espírito e tudo será criado, e renovareis a face da terra.\n\nÓ Deus, que instruístes os corações dos vossos fiéis com a luz do Espírito Santo, concedei-nos que, pelo mesmo Espírito, tenhamos o reto juízo em todas as coisas e gozemos sempre da sua consolação. Por Cristo, nosso Senhor. Amém.',
  ),
  ClassicPrayer(
    id: 'angelus',
    title: 'Angelus',
    category: 'Orações marianas',
    reference: 'Tradição da Igreja (reza-se às 6h, 12h e 18h)',
    latin:
        'Angelus Domini nuntiavit Mariae. Et concepit de Spiritu Sancto. Ave Maria, gratia plena, Dominus tecum. Benedicta tu in mulieribus, et benedictus fructus ventris tui, Iesus. Sancta Maria, Mater Dei, ora pro nobis peccatoribus, nunc et in hora mortis nostrae. Amen. Ecce ancilla Domini. Fiat mihi secundum verbum tuum. Ave Maria, gratia plena, Dominus tecum. Benedicta tu in mulieribus, et benedictus fructus ventris tui, Iesus. Sancta Maria, Mater Dei, ora pro nobis peccatoribus, nunc et in hora mortis nostrae. Amen. Et Verbum caro factum est. Et habitavit in nobis. Ave Maria, gratia plena, Dominus tecum. Benedicta tu in mulieribus, et benedictus fructus ventris tui, Iesus. Sancta Maria, Mater Dei, ora pro nobis peccatoribus, nunc et in hora mortis nostrae. Amen. Ora pro nobis, sancta Dei Genetrix. Ut digni efficiamur promissionibus Christi. Oremus. Gratiam tuam, quaesumus, Domine, mentibus nostris infunde; ut qui, Angelo nuntiante, Christi Filii tui incarnationem cognovimus, per passionem eius et crucem, ad resurrectionis gloriam perducamur. Per eundem Christum Dominum nostrum. Amen.',
    body:
        'O Anjo do Senhor anunciou a Maria. E Ela concebeu do Espírito Santo. Ave Maria, cheia de graça, o Senhor é convosco; bendita sois vós entre as mulheres e bendito é o fruto do vosso ventre, Jesus. Santa Maria, Mãe de Deus, rogai por nós, pecadores, agora e na hora de nossa morte. Amém. Eis aqui a escrava do Senhor. Faça-se em mim segundo a vossa palavra. Ave Maria, cheia de graça, o Senhor é convosco; bendita sois vós entre as mulheres e bendito é o fruto do vosso ventre, Jesus. Santa Maria, Mãe de Deus, rogai por nós, pecadores, agora e na hora de nossa morte. Amém. E o Verbo se fez carne. E habitou entre nós. Ave Maria, cheia de graça, o Senhor é convosco; bendita sois vós entre as mulheres e bendito é o fruto do vosso ventre, Jesus. Santa Maria, Mãe de Deus, rogai por nós, pecadores, agora e na hora de nossa morte. Amém. Rogai por nós, Santa Mãe de Deus. Para que sejamos dignos das promessas de Cristo. Oremos. Infundi, Senhor, a vossa graça em nossas almas, para que, conhecendo pela anunciação do Anjo a encarnação de vosso Filho, cheguemos, por sua Paixão e Cruz, à glória da Ressurreição. Por Cristo, nosso Senhor. Amém.',
  ),
  ClassicPrayer(
    id: 'magnificat',
    title: 'Magnificat',
    category: 'Orações marianas',
    reference: 'Lc 1,46-55',
    latin:
        'Magnificat anima mea Dominum, et exsultavit spiritus meus in Deo salutari meo, quia respexit humilitatem ancillae suae. Ecce enim ex hoc beatam me dicent omnes generationes, quia fecit mihi magna, qui potens est, et sanctum nomen eius, et misericordia eius in progenies et progenies timentibus eum. Fecit potentiam in brachio suo, dispersit superbos mente cordis sui; deposuit potentes de sede et exaltavit humiles; esurientes implevit bonis et divites dimisit inanes. Suscepit Israel puerum suum, recordatus misericordiae suae, sicut locutus est ad patres nostros, Abraham et semini eius in saecula.',
    body:
        'A minha alma engrandece o Senhor, e o meu espírito se alegra em Deus, meu Salvador, porque olhou para a humildade de sua serva. Doravante, todas as gerações me chamarão bem-aventurada, porque o Todo-Poderoso fez grandes coisas em meu favor. O seu nome é santo, e sua misericórdia se estende de geração em geração sobre aqueles que o temem. Manifestou o poder do seu braço: dispersou os soberbos de coração. Derrubou do trono os poderosos e elevou os humildes. Encheu de bens os famintos e despediu os ricos de mãos vazias. Socorreu Israel, seu servo, lembrando-se de sua misericórdia, conforme prometera a nossos pais, em favor de Abraão e de sua descendência, para sempre.',
  ),
  ClassicPrayer(
    id: 'benedictus',
    title: 'Benedictus',
    category: 'Louvor e adoração',
    reference: 'Lc 1,68-79',
    latin:
        'Benedictus Dominus Deus Israel, quia visitavit et fecit redemptionem plebis suae: et erexit cornu salutis nobis in domo David pueri sui, sicut locutus est per os sanctorum, qui a saeculo sunt, prophetarum eius: salutem ex inimicis nostris et de manu omnium qui oderunt nos: ad faciendam misericordiam cum patribus nostris, et memorari testamenti sui sancti: iusiurandum, quod iuravit ad Abraham patrem nostrum, daturum se nobis: ut sine timore, de manu inimicorum nostrorum liberati, serviamus illi in sanctitate et iustitia coram ipso, omnibus diebus nostris. Et tu, puer, propheta Altissimi vocaberis: praeibis enim ante faciem Domini parare vias eius: ad dandam scientiam salutis plebi eius: in remissionem peccatorum eorum: per viscera misericordiae Dei nostri: in quibus visitavit nos, oriens ex alto: illuminare his qui in tenebris et in umbra mortis sedent: ad dirigendos pedes nostros in viam pacis.',
    body:
        'Bendito seja o Senhor, Deus de Israel, porque visitou e redimiu o seu povo. E nos suscitou um poderoso Salvador, na casa de Davi, seu servo, como havia anunciado pela boca dos seus santos profetas, desde os tempos antigos: para nos salvar de nossos inimigos e das mãos de todos os que nos odeiam. Assim, ele manifestou a sua misericórdia para com os nossos pais, lembrando-se de sua santa aliança: do juramento que fez a Abraão, nosso pai, de nos conceder que, libertados das mãos dos inimigos, nós o sirvamos sem temor, em santidade e justiça, diante dele, todos os nossos dias. E tu, menino, serás chamado profeta do Altíssimo, pois irás adiante do Senhor para preparar os seus caminhos, anunciando ao seu povo a salvação, pelo perdão dos seus pecados, graças à misericórdia entranhada do nosso Deus, pela qual nos visitará o Sol nascente, para iluminar os que jazem nas trevas e na sombra da morte, e dirigir os nossos passos no caminho da paz.',
  ),
  ClassicPrayer(
    id: 'nunc-dimittis',
    title: 'Nunc Dimittis',
    category: 'Louvor e adoração',
    reference: 'Lc 2,29-32',
    latin:
        'Nunc dimittis servum tuum, Domine, secundum verbum tuum in pace: quia viderunt oculi mei salutare tuum, quod parasti ante faciem omnium populorum: lumen ad revelationem gentium, et gloriam plebis tuae Israel.',
    body:
        'Agora, Senhor, podeis deixar o vosso servo ir em paz, segundo a vossa palavra, porque os meus olhos viram a vossa salvação, que preparastes diante de todos os povos: luz para iluminar as nações e glória do vosso povo, Israel.',
  ),
  ClassicPrayer(
    id: 'veni-creator',
    title: 'Veni Creator Spiritus',
    category: 'Espírito Santo',
    reference: 'Hino ao Espírito Santo (séc. IX)',
    latin:
        'Veni, Creator Spiritus, mentes tuorum visita, imple superna gratia quae tu creasti pectora. Qui diceris Paraclitus, altissimi donum Dei, fons vivus, ignis, caritas, et spiritalis unctio. Tu septiformis munere, digitus paternae dexterae, tu rite promissum Patris, sermone ditans guttura. Accende lumen sensibus, infunde amorem cordibus, infirma nostri corporis virtute firmans perpeti. Hostem repellas longius, pacemque dones protinus; ductore sic te praevio, vitemus omne noxium. Per te sciamus da Patrem, noscamus atque Filium, teque utriusque Spiritum credamus omni tempore. Deo Patri sit gloria, et Filio, qui a mortuis surrexit, ac Paraclito, in saeculorum saecula. Amen.',
    body:
        'Vinde, Espírito Criador, visitai as almas dos vossos fiéis e enchei com a vossa graça os corações que criastes. Vós sois o Paráclito, o dom do Deus Altíssimo, fonte viva, fogo, caridade e unção espiritual. Vós, com os sete dons, sois o dedo da destra do Pai, a promessa do Pai, que dais a palavra aos nossos lábios. Acendei a luz aos nossos sentidos, infundi o amor nos corações e fortalecei com a vossa virtude a fraqueza do nosso corpo. Afastai para longe o inimigo e dai-nos a paz sem demora; guiados por vós, evitemos todo o mal. Por vós, conheçamos o Pai e o Filho, e creiamos em vós, Espírito de ambos, em todo o tempo. Glória a Deus Pai, e ao Filho, que ressuscitou dos mortos, e ao Paráclito, pelos séculos dos séculos. Amém.',
  ),
  ClassicPrayer(
    id: 'anima-christi',
    title: 'Anima Christi',
    category: 'Conversão e confiança',
    reference: 'Tradição da Igreja (séc. XIV)',
    latin:
        'Anima Christi, sanctifica me. Corpus Christi, salva me. Sanguis Christi, inebria me. Aqua lateris Christi, lava me. Passio Christi, conforta me. O bone Iesu, exaudi me. Intra tua vulnera absconde me. Ne permittas me separari a te. Ab hoste maligno defende me. In hora mortis meae voca me. Et iube me venire ad te, ut cum Sanctis tuis laudem te in saecula saeculorum. Amen.',
    body:
        'Alma de Cristo, santificai-me. Corpo de Cristo, salvai-me. Sangue de Cristo, inebriai-me. Água do lado de Cristo, lavai-me. Paixão de Cristo, confortai-me. Ó bom Jesus, ouvi-me. Dentro de vossas chagas, escondei-me. Não permitais que eu me separe de vós. Do inimigo maligno, defendei-me. Na hora de minha morte, chamai-me. E mandai-me ir para vós, para que com os vossos santos vos louve pelos séculos dos séculos. Amém.',
  ),
  ClassicPrayer(
    id: 'memorare',
    title: 'Memorare',
    category: 'Orações marianas',
    reference: 'Tradição da Igreja',
    latin:
        'Memorare, o piissima Virgo Maria, non esse auditum a saeculo, quemquam ad tua currentem praesidia, tua implorantem auxilia, tua petentem suffragia, esse derelictum. Ego tali animatus confidentia, ad te, Virgo Virginum, Mater, curro, ad te venio, coram te gemens peccator assisto. Noli, Mater Verbi, verba mea despicere; sed audi propitia et exaudi. Amen.',
    body:
        'Lembrai-vos, ó piíssima Virgem Maria, de que nunca se ouviu dizer que alguém, tendo recorrido à vossa proteção, implorado o vosso auxílio e reclamado o vosso socorro, tenha sido por vós abandonado. Animado com esta confiança, a vós, ó Virgem das virgens, ó Mãe, recorro; a vós venho e, gemendo, como pecador, me prostro diante de vós. Não desprezeis as minhas palavras, ó Mãe do Verbo; ouvi-me com bondade e atendei-me. Amém.',
  ),
  ClassicPrayer(
    id: 'oracao-fatima',
    title: 'Oração de Fátima — Ó meu Jesus',
    category: 'Orações marianas',
    body:
        'Ó meu Jesus, perdoai-nos, livrai-nos do fogo do inferno; levai as almas todas para o Céu e socorrei principalmente as que mais precisarem.',
    reference: 'Oração tradicional de Fátima — memória da aparição de 13 de julho de 1917',
  ),


  ClassicPrayer(
    id: 'sub-tuum-praesidium',
    title: 'À vossa proteção (Sub tuum praesidium)',
    category: 'Orações marianas',
    reference: 'Antiga oração mariana; testemunho citado por João Paulo II em 5 nov. 1997 e pela Santa Sé em 29 set. 2018',
    latin: 'Sub tuum praesidium confugimus, sancta Dei Genetrix; nostras deprecationes ne despicias in necessitatibus, sed a periculis cunctis libera nos semper, Virgo gloriosa et benedicta.',
    body: 'À vossa proteção recorremos, Santa Mãe de Deus; não desprezeis as nossas súplicas nas necessidades, mas livrai-nos sempre de todos os perigos, ó Virgem gloriosa e bendita.',
  ),
  ClassicPrayer(
    id: 'sao-miguel-arcanjo',
    title: 'São Miguel Arcanjo',
    category: 'Intercessão e proteção',
    reference: 'Oração tradicional associada às preces leoninas de Leão XIII (1886)',
    latin: 'Sancte Michael Archangele, defende nos in proelio; contra nequitiam et insidias diaboli esto praesidium. Imperet illi Deus, supplices deprecamur; tuque, Princeps militiae caelestis, Satanam aliosque spiritus malignos, qui ad perditionem animarum pervagantur in mundo, divina virtute, in infernum detrude. Amen.',
    body: 'São Miguel Arcanjo, defendei-nos no combate; sede nosso refúgio contra as maldades e ciladas do demônio. Ordene-lhe Deus, instantemente o pedimos; e vós, Príncipe da milícia celeste, pela virtude divina, precipitai no inferno a Satanás e aos outros espíritos malignos que vagueiam pelo mundo para perder as almas. Amém.',
  ),
  ClassicPrayer(
    id: 'regina-caeli',
    title: 'Rainha do Céu (Regina Caeli)',
    category: 'Orações marianas',
    reference: 'Antífona mariana do Tempo Pascal',
    latin: 'Regina caeli, laetare, alleluia. Quia quem meruisti portare, alleluia. Resurrexit, sicut dixit, alleluia. Ora pro nobis Deum, alleluia.',
    body: 'Rainha do Céu, alegrai-vos, aleluia! Porque Aquele que merecestes trazer em vosso seio, aleluia, ressuscitou como disse, aleluia. Rogai a Deus por nós, aleluia.\n\nOremos: Ó Deus, que vos dignastes alegrar o mundo com a Ressurreição do vosso Filho, nosso Senhor Jesus Cristo, concedei-nos, vos rogamos, que por sua Mãe, a Virgem Maria, alcancemos as alegrias da vida eterna. Por Cristo, nosso Senhor. Amém.',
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
        meditation: "O anjo Gabriel anuncia que o Filho do Altíssimo será concebido pelo Espírito Santo. Maria não recebe um roteiro completo, mas confia na palavra de Deus e responde livremente: faça-se em mim segundo a tua palavra. Contemple a humildade, a escuta e a obediência da Virgem. Peça a graça de acolher a vontade de Deus mesmo quando ainda não compreende todo o caminho.",
      ),
      RosaryMystery(
        title: 'A Visitação de Maria a Isabel',
        scripture: 'Lc 1,39-56',
        meditation: "Maria, tendo recebido a Palavra, põe-se a caminho e vai servir Isabel. O encontro das duas mulheres torna-se louvor: João estremece, Isabel reconhece a Mãe do Senhor e Maria proclama as maravilhas de Deus no Magnificat. Contemple uma fé que se transforma em caridade concreta. Peça um coração disponível para visitar, escutar e servir quem precisa.",
      ),
      RosaryMystery(
        title: 'O Nascimento de Jesus em Belém',
        scripture: 'Lc 2,1-20',
        meditation: "O Filho eterno entra na história na pobreza de Belém. O sinal oferecido aos pastores não é um palácio, mas uma criança envolta em faixas e deitada numa manjedoura. Os primeiros a acolher a notícia são pessoas simples, que glorificam a Deus e partilham o que viram. Contemple a humildade da Encarnação e peça desapego, simplicidade e atenção à presença de Cristo nos pequenos.",
      ),
      RosaryMystery(
        title: 'A Apresentação de Jesus no Templo',
        scripture: 'Lc 2,22-40',
        meditation: "Maria e José apresentam Jesus ao Senhor, em fidelidade à Lei, e encontram Simeão e Ana, que esperavam a consolação de Israel. Simeão reconhece a salvação preparada para todos os povos e anuncia que a missão do Menino será também sinal de contradição. Contemple a fidelidade cotidiana da Sagrada Família e peça a graça de oferecer a Deus sua vida, seus planos e aqueles que ama.",
      ),
      RosaryMystery(
        title: 'A Perda e o Encontro de Jesus no Templo',
        scripture: 'Lc 2,41-52',
        meditation: "Depois de três dias de procura, Maria e José encontram Jesus entre os doutores, ocupado com as coisas do Pai. A angústia dos pais não é desprezada: Jesus regressa com eles e lhes permanece obediente. O mistério une a prioridade da missão do Filho e a vida escondida de Nazaré. Contemple a busca perseverante de Deus e peça que Cristo seja sempre o centro de sua família.",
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
        meditation: "Jesus, sem pecado, entra nas águas do Jordão e solidariza-se com a humanidade que veio salvar. O céu se abre, o Espírito desce e a voz do Pai manifesta o Filho amado. O Batismo do Senhor ilumina também a dignidade do nosso Batismo e a vocação de viver como filhos no Filho. Contemple sua identidade batismal e peça fidelidade às promessas que recebeu.",
      ),
      RosaryMystery(
        title: 'As Bodas de Caná',
        scripture: 'Jo 2,1-12',
        meditation: "Em uma festa de casamento, Maria percebe a necessidade dos noivos e a apresenta a Jesus. Sua orientação permanece como síntese da vida cristã: fazei tudo o que ele vos disser. Jesus transforma a água em vinho e manifesta sua glória, suscitando a fé dos discípulos. Contemple a intercessão de Maria e a abundância dos dons de Cristo. Peça confiança para obedecer à sua palavra.",
      ),
      RosaryMystery(
        title: 'O Anúncio do Reino de Deus',
        scripture: 'Mc 1,14-15',
        meditation: "Jesus percorre a Galileia anunciando que o Reino de Deus está próximo e chamando à conversão e à fé no Evangelho. O Reino não é apenas uma promessa futura: começa onde a pessoa acolhe o senhorio de Deus, recebe a misericórdia e aprende a viver segundo a justiça e o amor. Contemple a urgência da conversão e peça coragem para mudar atitudes concretas.",
      ),
      RosaryMystery(
        title: 'A Transfiguração de Jesus',
        scripture: 'Mt 17,1-9',
        meditation: "No alto do monte, Jesus manifesta sua glória diante de Pedro, Tiago e João. A presença de Moisés e Elias mostra a unidade da história da salvação, e a voz do Pai ordena: escutai-o. A luz da Transfiguração prepara os discípulos para a cruz e antecipa a glória da Ressurreição. Contemple Cristo como centro da Lei e dos Profetas e peça perseverança na fé nos momentos difíceis.",
      ),
      RosaryMystery(
        title: 'A Instituição da Eucaristia',
        scripture: 'Mt 26,26-28',
        meditation: "Na Última Ceia, Jesus toma o pão e o cálice, dá graças e os entrega como seu Corpo e Sangue. A Eucaristia é memorial sacramental de sua entrega e presença real, alimento para a Igreja peregrina. O dom recebido torna-se também chamado a oferecer a própria vida. Contemple o amor que se faz alimento e sacrifício e peça reverência, gratidão e comunhão com Cristo e seus irmãos.",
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
        meditation: "No Getsêmani, Jesus experimenta a angústia diante da Paixão e reza ao Pai com confiança: não se faça a minha vontade, mas a tua. Os discípulos adormecem, mas o Filho permanece em oração e entrega-se livremente. Contemple a humanidade verdadeira de Cristo e sua obediência amorosa. Apresente a Deus seus medos e peça força para permanecer fiel nas horas de provação.",
      ),
      RosaryMystery(
        title: 'A Flagelação de Jesus',
        scripture: 'Mt 27,26',
        meditation: "Jesus é entregue à violência e sofre a flagelação, embora seja inocente. A contemplação deste mistério não busca o sofrimento por si mesmo: recorda o preço do pecado e o amor com que Cristo se entrega para nos reconciliar com o Pai. Contemple a dignidade do corpo humano e a compaixão de Deus pelos feridos. Peça conversão, respeito pela vida e compromisso contra toda violência.",
      ),
      RosaryMystery(
        title: 'A Coroação de Espinhos',
        scripture: 'Mt 27,27-31',
        meditation: "Os soldados vestem Jesus com um manto de púrpura, colocam-lhe uma coroa de espinhos e zombam de sua realeza. Aquele que é Rei não domina pela força: reina entregando-se e permanecendo fiel ao Pai. Contemple a humildade de Cristo diante da humilhação e peça liberdade diante da vaidade, do orgulho e da necessidade de aprovação.",
      ),
      RosaryMystery(
        title: 'A Subida de Jesus ao Calvário',
        scripture: 'Jo 19,17',
        meditation: "Jesus carrega a cruz até o lugar da execução. No caminho, encontra pessoas que o acompanham e recebe a ajuda de Simão de Cirene. O discípulo não contempla a cruz de longe: é chamado a seguir Cristo e a carregar, com amor e esperança, os pesos da vida. Peça paciência nas provações e disponibilidade para aliviar o sofrimento do próximo.",
      ),
      RosaryMystery(
        title: 'A Crucificação e a Morte de Jesus',
        scripture: 'Jo 19,25-30',
        meditation: "No Calvário, Jesus entrega a vida por amor. Do alto da cruz perdoa, confia sua Mãe ao discípulo amado e entrega o espírito nas mãos do Pai. Seu lado aberto torna-se sinal do amor que salva e fonte da vida sacramental da Igreja. Contemple a misericórdia que vai até o extremo e peça fidelidade, perdão e esperança diante da morte.",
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
        meditation: "O túmulo está vazio: o Crucificado vive. As mulheres recebem o anúncio e são enviadas a comunicar aos discípulos que Jesus os precede. A Ressurreição não é retorno à vida anterior, mas vitória definitiva sobre o pecado e a morte, fundamento da esperança cristã. Contemple o Senhor vivo e peça que a alegria pascal transforme suas escolhas e sua maneira de enfrentar as dificuldades.",
      ),
      RosaryMystery(
        title: 'A Ascensão de Jesus ao Céu',
        scripture: 'At 1,6-11',
        meditation: "O Ressuscitado sobe ao Pai e não abandona os discípulos: promete o Espírito Santo e os envia como testemunhas até os confins da terra. A Ascensão revela a humanidade de Cristo glorificada e abre para nós a esperança de participar de sua vida. Contemple a missão recebida no Batismo e peça que seu coração permaneça voltado para o céu sem fugir das responsabilidades da terra.",
      ),
      RosaryMystery(
        title: 'A Descida do Espírito Santo',
        scripture: 'At 2,1-11',
        meditation: "Reunidos em oração, Maria e os discípulos recebem o Espírito Santo em Pentecostes. O medo dá lugar à coragem, e a Igreja começa a anunciar as maravilhas de Deus a todos os povos. O Espírito cria comunhão sem apagar a diversidade e capacita os cristãos para testemunhar. Contemple o nascimento missionário da Igreja e peça seus dons para viver e anunciar o Evangelho.",
      ),
      RosaryMystery(
        title: 'A Assunção de Maria ao Céu',
        scripture: 'Ap 12,1',
        meditation: "A Igreja contempla Maria, Mãe de Jesus, glorificada em corpo e alma. Nela aparece, por antecipação, o destino prometido a todos os que pertencem a Cristo: a vida plena junto de Deus. O sinal da mulher revestida de sol recorda a esperança da vitória do Senhor sobre o mal. Contemple a fidelidade de Deus e peça perseverança na esperança da ressurreição.",
      ),
      RosaryMystery(
        title: 'A Coroação de Maria no Céu',
        scripture: 'Ap 12,1',
        meditation: "A tradição contempla Maria exaltada por Deus como Rainha, não por poder terreno, mas por sua união singular com Cristo e por sua humilde disponibilidade. Sua grandeza permanece a de serva do Senhor, que reconhece que o Todo-Poderoso fez nela maravilhas. Contemple a comunhão dos santos e peça que a intercessão materna de Maria conduza sua vida sempre a Jesus.",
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
