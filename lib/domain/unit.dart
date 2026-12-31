/// Units found in Polish recipes, with the forms needed to print them back.
enum Unit {
  gram('g', 'g', 'g', 'g'),
  decagram('dag', 'dag', 'dag', 'dag'),
  kilogram('kg', 'kg', 'kg', 'kg'),
  millilitre('ml', 'ml', 'ml', 'ml'),
  litre('l', 'l', 'l', 'l'),
  tablespoon('łyżka', 'łyżki', 'łyżek', 'łyżki'),
  teaspoon('łyżeczka', 'łyżeczki', 'łyżeczek', 'łyżeczki'),
  glass('szklanka', 'szklanki', 'szklanek', 'szklanki'),
  piece('sztuka', 'sztuki', 'sztuk', 'sztuki'),
  grain('ziarno', 'ziarna', 'ziaren', 'ziarna'),
  pinch('szczypta', 'szczypty', 'szczypt', 'szczypty'),
  clove('ząbek', 'ząbki', 'ząbków', 'ząbka'),
  pack('opakowanie', 'opakowania', 'opakowań', 'opakowania'),
  can('puszka', 'puszki', 'puszek', 'puszki'),
  bunch('pęczek', 'pęczki', 'pęczków', 'pęczka'),
  slice('plaster', 'plastry', 'plastrów', 'plastra');

  const Unit(this.one, this.few, this.many, this.fraction);

  final String one;
  final String few;
  final String many;
  final String fraction;

  bool get isMetric => index <= Unit.litre.index;

  /// Polish plural rules: 1 łyżka, 2 łyżki, 5 łyżek, 1,5 łyżki.
  String form(double amount) {
    if (amount != amount.roundToDouble()) return fraction;
    final n = amount.round();
    if (n == 1) return one;
    final last = n % 10, lastTwo = n % 100;
    if (last >= 2 && last <= 4 && (lastTwo < 12 || lastTwo > 14)) return few;
    return many;
  }

  static Unit? tryParse(String word) {
    final w = word.toLowerCase().replaceAll('.', '');
    for (final unit in values) {
      if ([unit.one, unit.few, unit.many, unit.fraction].contains(w)) {
        return unit;
      }
    }
    return const {
      'szt': Unit.piece,
      'opak': Unit.pack,
      'plasterki': Unit.slice,
      'plasterków': Unit.slice,
      'plasterek': Unit.slice,
    }[w];
  }
}
