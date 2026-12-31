import 'package:flutter/material.dart';

import 'data/recipe_fetcher.dart';
import 'l10n/app_localizations.dart';
import 'ui/home_screen.dart';
import 'ui/theme.dart';

class QuickToEatApp extends StatelessWidget {
  const QuickToEatApp({super.key, required this.fetcher});

  final RecipeFetcher fetcher;

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'quick-to-eat',
    theme: buildTheme(),
    localizationsDelegates: AppLocalizations.localizationsDelegates,
    supportedLocales: AppLocalizations.supportedLocales,
    home: HomeScreen(fetcher: fetcher),
  );
}
