import 'unit.dart';

class Ingredient {
  const Ingredient({required this.name, this.amount, this.unit, required this.raw});

  final String name;

  /// Null when the recipe gives no quantity ("sól do smaku").
  final double? amount;
  final Unit? unit;

  /// The line exactly as the recipe wrote it.
  final String raw;

  Ingredient scaled(double factor) => Ingredient(
    name: name,
    amount: amount == null ? null : amount! * factor,
    unit: unit,
    raw: raw,
  );
}
