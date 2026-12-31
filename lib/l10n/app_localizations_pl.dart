// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Polish (`pl`).
class AppLocalizationsPl extends AppLocalizations {
  AppLocalizationsPl([String locale = 'pl']) : super(locale);

  @override
  String get linkLabel => 'Link do przepisu';

  @override
  String get makeList => 'Zrób listę zakupów';

  @override
  String get errorBadUrl => 'To nie wygląda na link.';

  @override
  String get errorNetwork => 'Nie udało się wczytać strony. Sprawdź link i połączenie.';

  @override
  String get errorNoRecipe => 'Nie znaleziono przepisu na tej stronie.';

  @override
  String get people => 'Liczba osób';

  @override
  String get multiplier => 'Mnożnik przepisu';

  @override
  String perPerson(String unit) {
    return '$unit na osobę';
  }

  @override
  String recipeMakes(String amount) {
    return 'Z przepisu wychodzi: $amount';
  }

  @override
  String get greengrocer => 'Warzywniak';

  @override
  String get butcher => 'Mięsny i rybny';

  @override
  String get bakery => 'Piekarnia';

  @override
  String get supermarket => 'Supermarket';

  @override
  String get pantry => 'Sprawdź w domu';
}
