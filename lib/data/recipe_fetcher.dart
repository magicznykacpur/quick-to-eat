import 'dart:convert';

import 'package:http/http.dart' as http;

import '../domain/recipe.dart';
import 'recipe_extractor.dart';

enum FetchError { badUrl, network, noRecipe }

class RecipeFetchException implements Exception {
  const RecipeFetchException(this.error);
  final FetchError error;
}

class RecipeFetcher {
  RecipeFetcher([http.Client? client]) : _client = client ?? http.Client();

  final http.Client _client;

  Future<Recipe> fetch(String input) async {
    final uri = Uri.tryParse(input.trim());
    if (uri == null || !(uri.isScheme('http') || uri.isScheme('https')) || uri.host.isEmpty) {
      throw const RecipeFetchException(FetchError.badUrl);
    }
    final http.Response response;
    try {
      response = await _client.get(uri).timeout(const Duration(seconds: 15));
    } on Exception {
      throw const RecipeFetchException(FetchError.network);
    }
    if (response.statusCode != 200) {
      throw const RecipeFetchException(FetchError.network);
    }
    // Decode as UTF-8 ourselves: without a charset header, http assumes Latin-1
    // and mangles Polish characters.
    final recipe = extractRecipe(utf8.decode(response.bodyBytes, allowMalformed: true));
    if (recipe == null) throw const RecipeFetchException(FetchError.noRecipe);
    return recipe;
  }
}
