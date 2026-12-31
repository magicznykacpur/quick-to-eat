import 'ingredient.dart';

/// Where an ingredient is bought. Declaration order is the order on screen.
enum StoreSection { greengrocer, butcher, bakery, supermarket, pantry }

// Each entry is a word prefix; a trailing "$" requires the whole word.
// Rules are checked in order, so the specific ones come first.
const _rules = <(StoreSection, List<String>)>[
  (
    StoreSection.supermarket,
    [
      'suszon',
      'bułka tarta',
      'bułki tartej',
      'koncentrat',
      'mrożon',
      'passata',
      'bulion',
      'ocet',
      'octu',
      'mleko',
      'mleka',
      'masło',
      'masła',
      'śmietan',
      'mąka',
      'mąki',
      'papryka słodka',
      'papryka ostra',
      'papryki słodkiej',
      'papryki ostrej',
    ],
  ),
  (
    StoreSection.pantry,
    [
      r'sól$',
      r'soli$',
      'pieprz',
      'cukier',
      'cukru',
      r'olej$',
      r'oleju$',
      'oliw',
      'liść laurow',
      'liście laurow',
      'liści laurow',
      'ziele angielsk',
      'ziela angielsk',
    ],
  ),
  (
    StoreSection.butcher,
    [
      'mięs',
      'kurczak',
      'pierś',
      'piersi',
      'schab',
      'boczek',
      'boczku',
      'kiełbas',
      'wołow',
      'wieprzow',
      'indyk',
      'szynk',
      'łosoś',
      'łososia',
      'dorsz',
      r'ryba$',
      r'ryby$',
    ],
  ),
  (StoreSection.bakery, ['chleb', 'bułk', 'bagiet']),
  (
    StoreSection.greengrocer,
    [
      'cebul',
      'czosn',
      'marchew',
      'marchw',
      'pietruszk',
      'seler',
      r'por$',
      r'pory$',
      'ziemniak',
      'kapust',
      'pomidor',
      'ogór',
      'papryk',
      'sałat',
      'szpinak',
      'brokuł',
      'kalafior',
      'cukini',
      'dyni',
      'burak',
      'pieczark',
      'grzyb',
      'jabł',
      'gruszk',
      'banan',
      'cytryn',
      'limonk',
      'pomarańcz',
      'truskaw',
      'malin',
      'śliw',
      'koper',
      'koperk',
      'szczypior',
      'imbir',
      'bazyli',
    ],
  ),
];

/// Water comes from the tap, so it never goes on the list.
bool isTapWater(Ingredient ingredient) =>
    RegExp(r'(^|\s)(woda|wody)$').hasMatch(ingredient.name.toLowerCase());

StoreSection sectionFor(Ingredient ingredient) {
  final name =
      ' ${ingredient.name.toLowerCase().replaceAll(RegExp(r'[^\p{L}]+', unicode: true), ' ')} ';
  for (final (section, stems) in _rules) {
    for (final stem in stems) {
      final whole = stem.endsWith(r'$');
      final needle = whole ? ' ${stem.substring(0, stem.length - 1)} ' : ' $stem';
      if (name.contains(needle)) return section;
    }
  }
  return StoreSection.supermarket;
}
