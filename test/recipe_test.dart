import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:quick_to_eat/data/recipe_extractor.dart';
import 'package:quick_to_eat/domain/format_amount.dart';
import 'package:quick_to_eat/domain/ingredient_parser.dart';
import 'package:quick_to_eat/domain/shopping_list.dart';
import 'package:quick_to_eat/domain/store_section.dart';
import 'package:quick_to_eat/domain/unit.dart';

void main() {
  group('parseIngredient', () {
    final cases = <String, (String, double?, Unit?)>{
      'mąka pszenna typ 500 około 640 g / 4 szklanki': ('mąka pszenna typ 500', 640, Unit.gram),
      'gorąca woda około 375 ml / 1,5 szklanki': ('gorąca woda', 375, Unit.millilitre),
      'liście laurowe 3 małe sztuki': ('liście laurowe', 3, Unit.piece),
      'pieprz 1 płaska łyżeczka': ('pieprz', 1, Unit.teaspoon),
      '2 łyżki masła': ('masła', 2, Unit.tablespoon),
      '1 1/2 szklanki mleka': ('mleka', 1.5, Unit.glass),
      '½ łyżeczki soli': ('soli', 0.5, Unit.teaspoon),
      '2-3 ząbki czosnku': ('czosnku', 3, Unit.clove),
      '2 jajka': ('jajka', 2, null),
      'sól do smaku': ('sól do smaku', null, null),
    };
    cases.forEach((line, expected) {
      test(line, () {
        final result = parseIngredient(line);
        expect((result.name, result.amount, result.unit), expected);
      });
    });
  });

  test('formats scaled amounts with Polish plurals', () {
    expect(formatAmount(1, Unit.tablespoon), '1 łyżka');
    expect(formatAmount(2, Unit.tablespoon), '2 łyżki');
    expect(formatAmount(5, Unit.tablespoon), '5 łyżek');
    expect(formatAmount(1.5, Unit.glass), '1,5 szklanki');
    expect(formatAmount(152.4, Unit.gram), '150 g');
    expect(formatAmount(0.01, Unit.teaspoon), '0,25 łyżeczki');
  });

  test('reads microdata, scales, merges and groups', () {
    final recipe = extractRecipe(File('test/fixtures/microdata_recipe.html').readAsStringSync())!;
    expect(recipe.title, 'Testowe pierogi');
    expect(
      (recipe.yield_!.amount, recipe.yield_!.label, recipe.yield_!.isPeople),
      (84, 'pierogi', false),
    );

    final list = buildShoppingList(recipe.ingredients, 0.5);
    expect(list.keys, [StoreSection.greengrocer, StoreSection.supermarket, StoreSection.pantry]);
    expect(list[StoreSection.greengrocer]!.single.amount, 400);
    expect(list[StoreSection.supermarket]!.map((i) => i.name), [
      'mąka pszenna typ 500',
      'suszone grzyby',
    ]);
    expect(list[StoreSection.pantry]!.single.amount, 1);
  });

  test('reads JSON-LD nested in @graph', () {
    final recipe = extractRecipe('''
      <script type="application/ld+json">
      {"@graph": [{"@type": ["Recipe"], "name": "Zupa", "recipeYield": ["4", "4 porcje"],
        "recipeIngredient": ["2 marchewki", "1 l bulionu"]}]}
      </script>''')!;
    expect(recipe.title, 'Zupa');
    expect(recipe.yield_!.isPeople, isTrue);
    expect(recipe.ingredients.last.unit, Unit.litre);
  });

  test('returns null for a page without a recipe', () {
    expect(extractRecipe('<h1>Hello</h1>'), isNull);
  });
}
