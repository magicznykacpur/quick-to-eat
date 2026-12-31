import 'ingredient.dart';

/// What the recipe makes: "4 porcje", "84 pierogi".
class RecipeYield {
  const RecipeYield(this.amount, this.label);

  final int amount;
  final String label;

  bool get isPeople =>
      label.isEmpty ||
      RegExp(r'porcj|porcy|osob|osób|serving|people', caseSensitive: false).hasMatch(label);

  static RecipeYield? tryParse(String? text) {
    final match = RegExp(r'(\d+)(?:\s*[-–]\s*\d+)?\s*(.*)').firstMatch(text ?? '');
    final amount = int.tryParse(match?.group(1) ?? '');
    if (amount == null || amount == 0) return null;
    return RecipeYield(amount, match!.group(2)!.trim());
  }
}

class Recipe {
  const Recipe({required this.title, required this.ingredients, this.yield_});

  final String title;
  final List<Ingredient> ingredients;
  final RecipeYield? yield_;
}
