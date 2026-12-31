import 'ingredient.dart';
import 'store_section.dart';

/// Scales, merges repeated ingredients and groups them by where to buy them.
Map<StoreSection, List<Ingredient>> buildShoppingList(List<Ingredient> ingredients, double factor) {
  final merged = <(String, Object?, bool), Ingredient>{};
  for (final ingredient in ingredients.where((i) => !isTapWater(i))) {
    final item = ingredient.scaled(factor);
    final key = (item.name.toLowerCase(), item.unit, item.amount == null);
    final existing = merged[key];
    merged[key] = existing == null || item.amount == null
        ? item
        : Ingredient(
            name: existing.name,
            amount: existing.amount! + item.amount!,
            unit: item.unit,
            raw: '${existing.raw}; ${item.raw}',
          );
  }

  return {
    for (final section in StoreSection.values)
      if (merged.values.any((i) => sectionFor(i) == section))
        section: merged.values.where((i) => sectionFor(i) == section).toList(),
  };
}
