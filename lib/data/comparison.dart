import 'package:srpski_padezi/models/models.dart';

/// Прилагательное в трёх степенях сравнения.
class ComparisonEntry {
  const new(
    this.positive,
    this.comparative,
    this.superlative,
    this.ru, {
    this.irregular = false,
    this.note,
  });

  /// Положительная степень: lep.
  final String positive;

  /// Сравнительная степень: lepši.
  final String comparative;

  /// Превосходная степень: najlepši.
  final String superlative;

  final String ru;

  /// Форма образуется не по общему правилу.
  final bool irregular;

  final String? note;

  /// Основа сравнительной степени без родового окончания: lepš-, već-.
  String get comparativeStem =>
      comparative.substring(0, comparative.length - 1);

  /// Сравнительная степень, согласованная по роду и числу: veći, veća,
  /// veće - и во множественном числе veći, veće, veća.
  String comparativeFor(Gender gender, GramNumber number) =>
      comparativeStem + _ending(gender, number);

  /// Превосходная степень, согласованная по роду и числу.
  String superlativeFor(Gender gender, GramNumber number) =>
      'naj${comparativeFor(gender, number)}';

  static String _ending(Gender gender, GramNumber number) =>
      switch ((gender, number)) {
        (Gender.masculine, _) => 'i',
        (Gender.feminine, GramNumber.singular) => 'a',
        (Gender.feminine, GramNumber.plural) => 'e',
        (Gender.neuter, GramNumber.singular) => 'e',
        (Gender.neuter, GramNumber.plural) => 'a',
      };
}

/// Степени сравнения прилагательных.
const List<ComparisonEntry> kComparisons = [
  ComparisonEntry('lep', 'lepši', 'najlepši', 'красивый'),
  ComparisonEntry('nov', 'noviji', 'najnoviji', 'новый'),
  ComparisonEntry('star', 'stariji', 'najstariji', 'старый'),
  ComparisonEntry(
    'mlad',
    'mlađi',
    'najmlađi',
    'молодой',
    note: 'd + j → đ: mlad → mlađi.',
  ),
  ComparisonEntry('velik', 'veći', 'najveći', 'большой', irregular: true),
  ComparisonEntry('mali', 'manji', 'najmanji', 'маленький', irregular: true),
  ComparisonEntry('dobar', 'bolji', 'najbolji', 'хороший', irregular: true),
  ComparisonEntry('loš', 'gori', 'najgori', 'плохой', irregular: true),
  ComparisonEntry('visok', 'viši', 'najviši', 'высокий'),
  ComparisonEntry('nizak', 'niži', 'najniži', 'низкий'),
  ComparisonEntry('dug', 'duži', 'najduži', 'длинный'),
  ComparisonEntry('kratak', 'kraći', 'najkraći', 'короткий'),
  ComparisonEntry('jak', 'jači', 'najjači', 'сильный'),
  ComparisonEntry('slab', 'slabiji', 'najslabiji', 'слабый'),
  ComparisonEntry('brz', 'brži', 'najbrži', 'быстрый'),
  ComparisonEntry('spor', 'sporiji', 'najsporiji', 'медленный'),
  ComparisonEntry('težak', 'teži', 'najteži', 'тяжёлый, трудный'),
  ComparisonEntry('lak', 'lakši', 'najlakši', 'лёгкий'),
  ComparisonEntry(
    'skup',
    'skuplji',
    'najskuplji',
    'дорогой',
    note: 'p + j → plj: skup → skuplji.',
  ),
  ComparisonEntry('jeftin', 'jeftiniji', 'najjeftiniji', 'дешёвый'),
  ComparisonEntry('topao', 'topliji', 'najtopliji', 'тёплый'),
  ComparisonEntry('hladan', 'hladniji', 'najhladniji', 'холодный'),
  ComparisonEntry('pametan', 'pametniji', 'najpametniji', 'умный'),
  ComparisonEntry('zanimljiv', 'zanimljiviji', 'najzanimljiviji', 'интересный'),
  ComparisonEntry('čist', 'čistiji', 'najčistiji', 'чистый'),
  ComparisonEntry('bogat', 'bogatiji', 'najbogatiji', 'богатый'),
  ComparisonEntry('zdrav', 'zdraviji', 'najzdraviji', 'здоровый'),
  ComparisonEntry('važan', 'važniji', 'najvažniji', 'важный'),
  ComparisonEntry('srećan', 'srećniji', 'najsrećniji', 'счастливый'),
  ComparisonEntry('gladan', 'gladniji', 'najgladniji', 'голодный'),
  ComparisonEntry(
    'sladak',
    'slađi',
    'najslađi',
    'сладкий',
    note: 'Суффикс -ak выпадает, d + j → đ: sladak → slađi.',
  ),
  ComparisonEntry(
    'blizak',
    'bliži',
    'najbliži',
    'близкий',
    note: 'Суффикс -ak выпадает, z + j → ž: blizak → bliži.',
  ),
  ComparisonEntry(
    'dalek',
    'dalji',
    'najdalji',
    'далёкий',
    note: 'Суффикс -ek выпадает, l + j → lj: dalek → dalji.',
  ),
  ComparisonEntry(
    'širok',
    'širi',
    'najširi',
    'широкий',
    note: 'Суффикс -ok выпадает: širok → širi.',
  ),
  ComparisonEntry(
    'uzak',
    'uži',
    'najuži',
    'узкий',
    note: 'Суффикс -ak выпадает, z + j → ž: uzak → uži.',
  ),
  ComparisonEntry(
    'dubok',
    'dublji',
    'najdublji',
    'глубокий',
    note: 'Суффикс -ok выпадает, b + j → blj: dubok → dublji.',
  ),
  ComparisonEntry(
    'tanak',
    'tanji',
    'najtanji',
    'тонкий',
    note: 'Суффикс -ak выпадает, n + j → nj: tanak → tanji.',
  ),
  ComparisonEntry(
    'debeo',
    'deblji',
    'najdeblji',
    'толстый',
    note: 'Основа debl-, b + j → blj: debeo → deblji.',
  ),
  ComparisonEntry(
    'tih',
    'tiši',
    'najtiši',
    'тихий',
    note: 'h + j → š: tih → tiši.',
  ),
  ComparisonEntry(
    'gust',
    'gušći',
    'najgušći',
    'густой',
    note: 'st + j → šć: gust → gušći.',
  ),
  ComparisonEntry('mek', 'mekši', 'najmekši', 'мягкий'),
];

/// Наречие в трёх степенях сравнения.
///
/// Сравнительная степень наречия совпадает со средним родом сравнительной
/// степени прилагательного: brz → brže.
class AdverbComparison {
  const new(this.positive, this.comparative, this.ru, {this.irregular = false});

  /// Положительная степень: brzo.
  final String positive;

  /// Сравнительная степень: brže.
  final String comparative;

  final String ru;

  final bool irregular;

  /// Превосходная степень: najbrže.
  String get superlative => 'naj$comparative';
}

const List<AdverbComparison> kAdverbComparisons = [
  AdverbComparison('brzo', 'brže', 'быстро'),
  AdverbComparison('sporo', 'sporije', 'медленно'),
  AdverbComparison('dobro', 'bolje', 'хорошо', irregular: true),
  AdverbComparison('loše', 'gore', 'плохо', irregular: true),
  AdverbComparison('mnogo', 'više', 'много', irregular: true),
  AdverbComparison('malo', 'manje', 'мало', irregular: true),
  AdverbComparison('rano', 'ranije', 'рано'),
  AdverbComparison('kasno', 'kasnije', 'поздно'),
  AdverbComparison('često', 'češće', 'часто'),
  AdverbComparison('daleko', 'dalje', 'далеко'),
  AdverbComparison('blizu', 'bliže', 'близко'),
  AdverbComparison('lako', 'lakše', 'легко'),
  AdverbComparison('teško', 'teže', 'трудно'),
  AdverbComparison('glasno', 'glasnije', 'громко'),
  AdverbComparison('tiho', 'tiše', 'тихо'),
  AdverbComparison('jeftino', 'jeftinije', 'дёшево'),
  AdverbComparison('toplo', 'toplije', 'тепло'),
];

/// Предложение со сравнением.
///
/// В [sr] на месте `{cmp}` стоит сравнительная степень слова [word],
/// а на месте `{than}` - то, с чем сравнивают ([than]). Форма [than]
/// зависит от союза: после od - родительный падеж, после nego - тот же
/// падеж, что у подлежащего, то есть именительный.
class ComparisonSentence {
  const new(
    this.sr,
    this.ru,
    this.word, {
    this.gender = Gender.masculine,
    this.number = GramNumber.singular,
    this.than,
    this.thanNumber = GramNumber.singular,
  });

  final String sr;
  final String ru;

  /// Положительная степень прилагательного из [kComparisons] или наречия
  /// из [kAdverbComparisons].
  final String word;

  /// Род и число того, с чем согласуется прилагательное.
  final Gender gender;
  final GramNumber number;

  /// Существительное (словарная форма) или личное местоимение.
  final String? than;
  final GramNumber thanNumber;

  /// Сравнение через nego, а не через od.
  bool get usesNego => sr.contains('nego {than}');
}

const List<ComparisonSentence> kComparisonSentences = [
  // ── od + родительный падеж ──────────────────────────────────────────
  ComparisonSentence(
    'Ovaj grad je {cmp} od {than}.',
    'Этот город больше деревни.',
    'velik',
    than: 'selo',
  ),
  ComparisonSentence(
    'Moja sestra je {cmp} od {than}.',
    'Моя сестра старше меня.',
    'star',
    gender: Gender.feminine,
    than: 'ja',
  ),
  ComparisonSentence(
    'Moj brat je {cmp} od {than}.',
    'Мой брат младше её.',
    'mlad',
    than: 'ona',
  ),
  ComparisonSentence(
    'Avion je {cmp} od {than}.',
    'Самолёт быстрее поезда.',
    'brz',
    than: 'voz',
  ),
  ComparisonSentence(
    'Bicikl je {cmp} od {than}.',
    'Велосипед медленнее машины.',
    'spor',
    than: 'automobil',
  ),
  ComparisonSentence(
    'Ova planina je {cmp} od {than}.',
    'Эта гора выше холма.',
    'visok',
    gender: Gender.feminine,
    than: 'brdo',
  ),
  ComparisonSentence(
    'More je {cmp} od {than}.',
    'Море глубже озера.',
    'dubok',
    gender: Gender.neuter,
    than: 'jezero',
  ),
  ComparisonSentence(
    'Kafa je {cmp} od {than}.',
    'Кофе дороже чая.',
    'skup',
    gender: Gender.feminine,
    than: 'čaj',
  ),
  ComparisonSentence(
    'Ovo pivo je {cmp} od {than}.',
    'Это пиво дешевле вина.',
    'jeftin',
    gender: Gender.neuter,
    than: 'vino',
  ),
  ComparisonSentence(
    'Leto je {cmp} od {than}.',
    'Лето теплее зимы.',
    'topao',
    gender: Gender.neuter,
    than: 'zima',
  ),
  ComparisonSentence(
    'Zima je {cmp} od {than}.',
    'Зима холоднее лета.',
    'hladan',
    gender: Gender.feminine,
    than: 'leto',
  ),
  ComparisonSentence(
    'Ovaj film je {cmp} od {than}.',
    'Этот фильм интереснее книги.',
    'zanimljiv',
    than: 'knjiga',
  ),
  ComparisonSentence(
    'Lav je {cmp} od {than}.',
    'Лев сильнее волка.',
    'jak',
    than: 'vuk',
  ),
  ComparisonSentence(
    'Mačke su {cmp} od {than}.',
    'Кошки меньше собак.',
    'mali',
    gender: Gender.feminine,
    number: GramNumber.plural,
    than: 'pas',
    thanNumber: GramNumber.plural,
  ),
  ComparisonSentence(
    'Ova sela su {cmp} od {than}.',
    'Эти деревни меньше городов.',
    'mali',
    gender: Gender.neuter,
    number: GramNumber.plural,
    than: 'grad',
    thanNumber: GramNumber.plural,
  ),
  ComparisonSentence(
    'Moji roditelji su {cmp} od {than}.',
    'Мои родители старше вас.',
    'star',
    number: GramNumber.plural,
    than: 'vi',
  ),
  ComparisonSentence(
    'Mi smo {cmp} od {than}.',
    'Мы моложе тебя.',
    'mlad',
    number: GramNumber.plural,
    than: 'ti',
  ),
  ComparisonSentence(
    'Ti si {cmp} od {than}.',
    'Ты выше его.',
    'visok',
    than: 'on',
  ),
  ComparisonSentence(
    'On je {cmp} od {than}.',
    'Он умнее их.',
    'pametan',
    than: 'oni',
  ),
  ComparisonSentence(
    'Moj komšija je {cmp} od {than}.',
    'Мой сосед богаче нас.',
    'bogat',
    than: 'mi',
  ),
  ComparisonSentence(
    'Ovaj kofer je {cmp} od {than}.',
    'Этот чемодан тяжелее сумки.',
    'težak',
    than: 'torba',
  ),
  ComparisonSentence(
    'Moja torba je {cmp} od {than}.',
    'Моя сумка легче чемодана.',
    'lak',
    gender: Gender.feminine,
    than: 'kofer',
  ),
  ComparisonSentence(
    'Leti je dan {cmp} od {than}.',
    'Летом день длиннее ночи.',
    'dug',
    than: 'noć',
  ),
  ComparisonSentence(
    'Zimi je dan {cmp} od {than}.',
    'Зимой день короче ночи.',
    'kratak',
    than: 'noć',
  ),
  ComparisonSentence(
    'Ova soba je {cmp} od {than}.',
    'Эта комната чище кухни.',
    'čist',
    gender: Gender.feminine,
    than: 'kuhinja',
  ),
  ComparisonSentence(
    'Moj otac je {cmp} od {than}.',
    'Мой отец выше мамы.',
    'visok',
    than: 'majka',
  ),
  ComparisonSentence(
    'Ovaj restoran je {cmp} od {than}.',
    'Этот ресторан лучше кафаны.',
    'dobar',
    than: 'kafana',
  ),
  ComparisonSentence(
    'Ova torta je {cmp} od {than}.',
    'Этот торт слаще пирожного.',
    'sladak',
    gender: Gender.feminine,
    than: 'kolač',
  ),
  ComparisonSentence(
    'Ova ulica je {cmp} od {than}.',
    'Эта улица шире дороги.',
    'širok',
    gender: Gender.feminine,
    than: 'put',
  ),
  ComparisonSentence(
    'Moja baka je {cmp} od {than}.',
    'Моя бабушка здоровее дедушки.',
    'zdrav',
    gender: Gender.feminine,
    than: 'deda',
  ),
  ComparisonSentence(
    'Zdravlje je {cmp} od {than}.',
    'Здоровье важнее денег.',
    'važan',
    gender: Gender.neuter,
    than: 'novac',
  ),
  ComparisonSentence(
    'Moja mačka je {cmp} od {than}.',
    'Моя кошка толще собаки.',
    'debeo',
    gender: Gender.feminine,
    than: 'pas',
  ),
  ComparisonSentence(
    'Ovo selo je {cmp} od {than}.',
    'Эта деревня тише города.',
    'tih',
    gender: Gender.neuter,
    than: 'grad',
  ),
  ComparisonSentence(
    'Ovaj kaput je {cmp} od {than}.',
    'Это пальто теплее рубашки.',
    'topao',
    than: 'košulja',
  ),
  ComparisonSentence(
    'Moj stan je {cmp} od {than}.',
    'Моя квартира меньше дома.',
    'mali',
    than: 'kuća',
  ),
  // ── nego + именительный падеж ───────────────────────────────────────
  ComparisonSentence(
    'On je {cmp} nego {than}.',
    'Он сильнее, чем я.',
    'jak',
    than: 'ja',
  ),
  ComparisonSentence(
    'Ona je {cmp} nego {than}.',
    'Она умнее, чем он.',
    'pametan',
    gender: Gender.feminine,
    than: 'on',
  ),
  ComparisonSentence(
    'Ova jezera su {cmp} nego {than}.',
    'Эти озёра холоднее, чем моря.',
    'hladan',
    gender: Gender.neuter,
    number: GramNumber.plural,
    than: 'more',
    thanNumber: GramNumber.plural,
  ),
  ComparisonSentence(
    'Moj brat je {cmp} nego {than}.',
    'Мой брат богаче, чем мы.',
    'bogat',
    than: 'mi',
  ),
  ComparisonSentence(
    'Voz je {cmp} nego {than}.',
    'Поезд медленнее, чем автобус.',
    'spor',
    than: 'autobus',
  ),
  // ── Без второго предмета ────────────────────────────────────────────
  ComparisonSentence(
    'Ove cipele su {cmp} od tvojih.',
    'Эти туфли красивее твоих.',
    'lep',
    gender: Gender.feminine,
    number: GramNumber.plural,
  ),
  ComparisonSentence(
    'Ova ulica je {cmp} nego što sam mislio.',
    'Эта улица длиннее, чем я думал.',
    'dug',
    gender: Gender.feminine,
  ),
  ComparisonSentence(
    'Vreme je danas {cmp} nego juče.',
    'Погода сегодня хуже, чем вчера.',
    'loš',
    gender: Gender.neuter,
  ),
  ComparisonSentence(
    'Ona je sada {cmp} nego pre.',
    'Сейчас она счастливее, чем раньше.',
    'srećan',
    gender: Gender.feminine,
  ),
  ComparisonSentence(
    'Ovaj hleb je {cmp} od jučerašnjeg.',
    'Этот хлеб мягче вчерашнего.',
    'mek',
  ),
  // ── Наречия ─────────────────────────────────────────────────────────
  ComparisonSentence(
    'Govori {cmp}, molim te.',
    'Говори медленнее, пожалуйста.',
    'sporo',
  ),
  ComparisonSentence(
    'On trči {cmp} od {than}.',
    'Он бегает быстрее меня.',
    'brzo',
    than: 'ja',
  ),
  ComparisonSentence(
    'Ona peva {cmp} od {than}.',
    'Она поёт лучше сестры.',
    'dobro',
    than: 'sestra',
  ),
  ComparisonSentence(
    'Danas se osećam {cmp} nego juče.',
    'Сегодня я чувствую себя хуже, чем вчера.',
    'loše',
  ),
  ComparisonSentence(
    'Treba da radiš {cmp}.',
    'Тебе нужно больше работать.',
    'mnogo',
  ),
  ComparisonSentence('Jedi {cmp} šećera.', 'Ешь меньше сахара.', 'malo'),
  ComparisonSentence(
    'Sutra ustajem {cmp} nego obično.',
    'Завтра я встаю раньше, чем обычно.',
    'rano',
  ),
  ComparisonSentence(
    'Voz je stigao {cmp} nego {than}.',
    'Поезд пришёл позже, чем автобус.',
    'kasno',
    than: 'autobus',
  ),
  ComparisonSentence(
    'Sada idem u bioskop {cmp} nego pre.',
    'Теперь я хожу в кино чаще, чем раньше.',
    'često',
  ),
  ComparisonSentence(
    'Ovde je {cmp} nego u gradu.',
    'Здесь тише, чем в городе.',
    'tiho',
  ),
  ComparisonSentence(
    'Danas je {cmp} nego juče.',
    'Сегодня теплее, чем вчера.',
    'toplo',
  ),
  ComparisonSentence(
    'Pričaj {cmp}, ništa ne čujem.',
    'Говори громче, я ничего не слышу.',
    'glasno',
  ),
  ComparisonSentence(
    'Na pijaci se kupuje {cmp} nego u prodavnici.',
    'На рынке покупать дешевле, чем в магазине.',
    'jeftino',
  ),
  ComparisonSentence(
    'Pošta je {cmp} od {than}.',
    'Почта ближе банка.',
    'blizu',
    than: 'banka',
  ),
  ComparisonSentence(
    'Aerodrom je {cmp} od {than}.',
    'Аэропорт дальше рынка.',
    'daleko',
    than: 'pijaca',
  ),
  ComparisonSentence(
    'Sa ovim rečnikom učim {cmp}.',
    'С этим словарём я учусь легче.',
    'lako',
  ),
];

final Map<String, ComparisonEntry> kComparisonsByPositive = {
  for (final c in kComparisons) c.positive: c,
};

final Map<String, AdverbComparison> kAdverbComparisonsByPositive = {
  for (final a in kAdverbComparisons) a.positive: a,
};
