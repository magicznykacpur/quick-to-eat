import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:quick_to_eat/app.dart';
import 'package:quick_to_eat/data/recipe_fetcher.dart';

void main() {
  testWidgets('pasting a link shows a shopping list', (tester) async {
    final page = File('test/fixtures/microdata_recipe.html').readAsStringSync();
    final client = MockClient((_) async => http.Response.bytes(utf8.encode(page), 200));

    await tester.pumpWidget(QuickToEatApp(fetcher: RecipeFetcher(client)));
    await tester.enterText(find.byType(TextField), 'https://example.com/pierogi');
    await tester.tap(find.text('Make shopping list'));
    await tester.pumpAndSettle();

    expect(find.text('Testowe pierogi'), findsOneWidget);
    expect(find.text('Greengrocer'), findsOneWidget);
    expect(find.text('pierogi per person'), findsOneWidget);
  });

  testWidgets('rejects text that is not a link', (tester) async {
    await tester.pumpWidget(QuickToEatApp(fetcher: RecipeFetcher()));
    await tester.enterText(find.byType(TextField), 'pierogi');
    await tester.tap(find.text('Make shopping list'));
    await tester.pumpAndSettle();

    expect(find.text("That doesn't look like a web link."), findsOneWidget);
  });
}
