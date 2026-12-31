import 'ingredient.dart';
import 'unit.dart';

const _fractions = {'½': 0.5, '¼': 0.25, '¾': 0.75, '⅓': 1 / 3, '⅔': 2 / 3};

// "1 1/2", "1/2", "1,5", "2", "½", optionally a range such as "2-3".
const _number = r'(?:\d+\s+\d+/\d+|\d+/\d+|\d+(?:[.,]\d+)?\s*[½¼¾⅓⅔]?|[½¼¾⅓⅔])';
final _quantity = RegExp('($_number)(?:\\s*[-–]\\s*($_number))?');
final _word = RegExp(r'[^\s/(),]+');

double _toNumber(String text) {
  var total = 0.0;
  for (final part in text.trim().split(RegExp(r'\s+|(?=[½¼¾⅓⅔])'))) {
    if (_fractions[part] case final value?) {
      total += value;
    } else if (part.contains('/')) {
      final [a, b] = part.split('/');
      total += int.parse(a) / int.parse(b);
    } else if (part.isNotEmpty) {
      total += double.parse(part.replaceAll(',', '.'));
    }
  }
  return total;
}

String _cleanName(String text) => text
    .replaceAll(RegExp(r'(^|\s)(około|ok\.)(?=\s|$)', caseSensitive: false), ' ')
    .replaceAll(RegExp(r'\s+'), ' ')
    .replaceAll(RegExp(r'^[\s\-–:,]+|[\s\-–:,/]+$'), '')
    .trim();

/// Splits one recipe line into name, amount and unit.
///
/// Handles both "mąka około 640 g / 4 szklanki" and "2 łyżki masła". A number
/// only counts as a quantity when a known unit follows it, so "mąka typ 500"
/// stays part of the name. When a line offers two measures, the first wins.
Ingredient parseIngredient(String line) {
  final raw = line.replaceAll(RegExp(r'\s+'), ' ').trim();

  for (final match in _quantity.allMatches(raw)) {
    // Allow adjectives between number and unit: "3 małe sztuki".
    final following = _word.allMatches(raw.substring(match.end)).take(3);
    var skipped = '';
    for (final word in following) {
      // Another number in between means the unit belongs to that one.
      if (_quantity.hasMatch(word.group(0)!)) break;
      final unit = Unit.tryParse(word.group(0)!);
      if (unit == null) {
        skipped = '$skipped ${word.group(0)}';
        continue;
      }
      var name = _cleanName(raw.substring(0, match.start));
      if (name.isEmpty) {
        name = _cleanName('$skipped ${raw.substring(match.end + word.end)}');
      }
      return Ingredient(
        name: name,
        // For a range, buy the upper bound.
        amount: _toNumber(match.group(2) ?? match.group(1)!),
        unit: unit,
        raw: raw,
      );
    }
  }

  // A bare count with no unit: "2 jajka" or "jajka 2".
  final bare = RegExp('^($_number)\\s+(.+)\$').firstMatch(raw);
  if (bare != null) {
    return Ingredient(
      name: _cleanName(bare.group(2)!),
      amount: _toNumber(bare.group(1)!),
      raw: raw,
    );
  }
  final trailing = RegExp('^(\\D+?)\\s+($_number)\$').firstMatch(raw);
  if (trailing != null) {
    return Ingredient(
      name: _cleanName(trailing.group(1)!),
      amount: _toNumber(trailing.group(2)!),
      raw: raw,
    );
  }

  return Ingredient(name: _cleanName(raw), raw: raw);
}
