// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get linkLabel => 'Recipe link';

  @override
  String get makeList => 'Make shopping list';

  @override
  String get errorBadUrl => 'That doesn\'t look like a web link.';

  @override
  String get errorNetwork => 'Couldn\'t load the page. Check the link and your connection.';

  @override
  String get errorNoRecipe => 'No recipe found on that page.';

  @override
  String get people => 'People';

  @override
  String get multiplier => 'Recipe multiplier';

  @override
  String perPerson(String unit) {
    return '$unit per person';
  }

  @override
  String recipeMakes(String amount) {
    return 'The recipe makes $amount';
  }

  @override
  String get greengrocer => 'Greengrocer';

  @override
  String get butcher => 'Butcher and fish';

  @override
  String get bakery => 'Bakery';

  @override
  String get supermarket => 'Supermarket';

  @override
  String get pantry => 'Check at home';
}
