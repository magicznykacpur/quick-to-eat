import 'dart:convert';

import 'package:html/dom.dart';
import 'package:html/parser.dart' as html;

import '../domain/ingredient_parser.dart';
import '../domain/recipe.dart';

/// Reads schema.org Recipe data from a page, in either of the two common
/// formats: JSON-LD or HTML microdata. Returns null if neither is present.
Recipe? extractRecipe(String source) {
  final document = html.parse(source);
  return _fromJsonLd(document) ?? _fromMicrodata(document);
}

Recipe? _recipe(String? title, Iterable<String> lines, String? yieldText) {
  final ingredients = [
    for (final line in lines)
      if (line.trim().isNotEmpty) parseIngredient(line),
  ];
  if (ingredients.isEmpty) return null;
  return Recipe(
    title: title?.trim() ?? '',
    ingredients: ingredients,
    yield_: RecipeYield.tryParse(yieldText),
  );
}

Recipe? _fromJsonLd(Document document) {
  for (final script in document.querySelectorAll('script[type="application/ld+json"]')) {
    final Object? json;
    try {
      json = jsonDecode(script.text);
    } on FormatException {
      continue;
    }
    final node = _findRecipeNode(json);
    if (node == null) continue;

    final yieldValue = node['recipeYield'];
    // Sites often give ["4", "4 porcje"]; the longest entry says the most.
    final yieldText = yieldValue is List
        ? yieldValue.map((e) => '$e').fold('', (a, b) => b.length > a.length ? b : a)
        : yieldValue?.toString();
    final lines = node['recipeIngredient'] ?? node['ingredients'];
    final recipe = _recipe(
      node['name']?.toString(),
      lines is List ? lines.map((e) => html.parseFragment('$e').text ?? '') : const [],
      yieldText,
    );
    if (recipe != null) return recipe;
  }
  return null;
}

Map<String, dynamic>? _findRecipeNode(Object? json) {
  if (json is Map<String, dynamic>) {
    final type = json['@type'];
    if (type == 'Recipe' || (type is List && type.contains('Recipe'))) return json;
  }
  final children = switch (json) {
    Map() => json.values,
    List() => json,
    _ => const [],
  };
  for (final child in children) {
    final found = _findRecipeNode(child);
    if (found != null) return found;
  }
  return null;
}

/// Text of an element with a space between child elements, so that
/// `<span>masło</span><span>2 łyżki</span>` does not fuse into one word.
String _spacedText(Node node) => node is Text ? node.text : node.nodes.map(_spacedText).join(' ');

String? _prop(Element scope, String name) {
  final element = scope.querySelector('[itemprop="$name"]');
  return element == null ? null : element.attributes['content'] ?? element.text;
}

Recipe? _fromMicrodata(Document document) {
  final scope =
      document.querySelector('[itemtype\$="schema.org/Recipe"]') ?? document.documentElement!;
  return _recipe(
    document.querySelector('h1')?.text ?? _prop(scope, 'name'),
    scope.querySelectorAll('[itemprop="recipeIngredient"]').map(_spacedText),
    _prop(scope, 'recipeYield'),
  );
}
