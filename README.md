# quick-to-eat

Paste a link to a recipe, get a shopping list sorted by where you buy things,
scaled to the number of people you're cooking for.

## Run

```sh
flutter pub get
flutter emulators --launch <id>   # or: open -a Simulator
flutter run
```

Checks: `dart analyze` and `flutter test`.

## How it works

Everything runs on the phone: no backend, no account, no API keys.

| Path | Contents |
| --- | --- |
| `lib/data` | Downloads a page and reads its schema.org Recipe (JSON-LD or microdata) |
| `lib/domain` | Ingredient parsing, scaling, store sections. Plain Dart |
| `lib/ui` | Screens and theme |
| `lib/l10n` | English and Polish strings |

## Known limits

- Ingredient parsing and store sections are rules written for Polish recipes.
- Pages without structured recipe data aren't supported.
- Lists aren't saved between launches yet.
