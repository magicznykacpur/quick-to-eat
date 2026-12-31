import 'package:flutter/material.dart';

import 'app.dart';
import 'data/recipe_fetcher.dart';

void main() => runApp(QuickToEatApp(fetcher: RecipeFetcher()));
