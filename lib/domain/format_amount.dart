import 'unit.dart';

/// Rounds a scaled amount to something you can measure in a kitchen.
String formatAmount(double amount, Unit? unit) {
  final double step = switch (unit) {
    Unit.gram || Unit.millilitre => amount >= 100 ? 5 : 1,
    Unit.decagram || Unit.pinch => 0.5,
    Unit.kilogram || Unit.litre => 0.05,
    _ => 0.25,
  };
  // Never round a real ingredient down to nothing.
  var rounded = (amount / step).round() * step;
  if (rounded == 0 && amount > 0) rounded = step;

  final text = rounded.toStringAsFixed(2).replaceFirst(RegExp(r'\.?0+$'), '').replaceAll('.', ',');
  return unit == null ? text : '$text ${unit.form(rounded)}';
}
