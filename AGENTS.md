# quick-to-eat

Mobile app (Flutter, iOS and Android). Paste a link to a recipe, get a shopping list sorted by
where each thing is bought, scaled to the number of people.

**Start by reading `docs/HANDOFF.md`** for current status, open questions and next steps.
Update it before you finish a session.

## Commands

```sh
flutter pub get
dart analyze --fatal-infos
flutter test
dart format lib test            # line width 100, set in analysis_options.yaml
open -a Simulator && flutter run
flutter build apk --debug
```

CI (`.github/workflows/ci.yml`) runs analyze and test. It pins Flutter 3.47.7.

## Architecture

Flow: URL → `RecipeFetcher` → `extractRecipe` → `Recipe` → `buildShoppingList` → `RecipeScreen`.

| Path | Contents |
| --- | --- |
| `lib/data` | HTTP fetch, schema.org Recipe extraction (JSON-LD, then microdata) |
| `lib/domain` | Ingredient parser, units, scaling, store sections. Plain Dart, no Flutter imports |
| `lib/ui` | Screens and theme |
| `lib/l10n` | `app_en.arb` (template) and `app_pl.arb`; generated files are committed |
| `test/fixtures` | Hand-written pages. Don't commit copies of real recipe pages |

## Decisions

| Decision | Why | Revisit when |
| --- | --- | --- |
| No backend, parsing on the device | No hosting cost, accounts or API keys | Sites without structured data matter, or rules get too brittle (an LLM service would then be the option, with its key kept server-side) |
| Own extractor, not the `recipe_scraper` package | aniagotuje.pl, the first target site, publishes microdata and no JSON-LD Recipe | The package covers microdata |
| `setState` only, no state or routing packages | Two screens | Saved lists or shared state arrive |
| Store sections are keyword rules | Predictable and testable | Users need to correct or reorder sections |
| A yield that isn't people ("84 pierogi") uses a visible "per person" stepper, default 8 | The app can't know a portion size, so it must not guess silently | Per-recipe or remembered portion sizes |
| Recipe content stays Polish; UI is English and Polish | Recipes are Polish | |

## Conventions

- Commit messages look like `feat: ...`, with no co-author or AI attribution lines. Commit and push
  only when the owner asks.
- The GitHub repo is public: keep personal data and copied recipe pages out of it.
- Parser and section changes need a test case with the real ingredient line that motivated them.
- UI strings go in both `.arb` files.
- Colours live in `lib/ui/theme.dart`: beige background, vivid green, tomato accent.
- Bundle ids: Android `com.quicktoeat.quick_to_eat`, iOS `com.quicktoeat.quickToEat` (placeholders until
  the first store or device release).

## Gotchas

- Decode pages from bytes as UTF-8; `http` falls back to Latin-1 and mangles Polish characters.
- Android needs the `INTERNET` permission in the main manifest, not only the debug one.
- Unit words are inflected (`łyżka`, `łyżki`, `łyżek`); add all four forms in `lib/domain/unit.dart`.
