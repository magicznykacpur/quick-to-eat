# Handoff

Current state of the project, for picking the work up in a new session or on another machine.
Architecture and decisions are in `AGENTS.md`. Keep this file short and current.

Last updated: 2026-12-31.

## Goal

Paste a recipe link (first example:
`https://aniagotuje.pl/przepis/pierogi-z-kapusta-i-grzybami`) and get a shopping list sorted by
shop (supermarket, greengrocer and so on), recalculated for 1, 2 or more people. Installable on
Android and iOS. Simple design: green and beige, vibrant.

## Done

- Flutter scaffold for iOS and Android, theme, English and Polish UI, CI workflow.
- Working path: paste link → parse → scale → grouped checklist.
- Unit and widget tests.
- Android debug APK builds.
- Checked against the example page (12 ingredients, water left off) and on an iOS simulator.

## Not done

- Run on a physical phone (iOS needs an Apple ID for signing in Xcode).
- Run on an Android emulator or device.
- Sites other than aniagotuje.pl haven't been tried.

## Open questions for the owner

1. Which other recipe sites do you use?
2. Which shops do you want the list split into, and what goes where? Current: greengrocer, butcher
   and fish, bakery, supermarket, check at home.
3. Should one list combine several recipes (weekly shopping)?
4. UI in Polish, English, or follow the phone (current)?
5. Just for you and friends, or published to the stores?

## Roadmap (suggested order)

1. Save recipes and lists, including ticked items. Today, going back loses everything.
2. One list from several recipes, so there is a single trip per shop.
3. "Share to quick-to-eat" from the browser.
4. Move an item to another shop and remember it.

Hold accounts, sync and AI features until the app has been used for a few real shops.

## Tasks for a remote agent

These can be checked with `flutter test`, without a phone or simulator. Take them in order.

1. **Other recipe sites.** Try 5-10 popular Polish sites, fix what breaks, and add a test with a
   hand-written fixture for each fix. Needs internet access. Results may change the roadmap.
2. **Merge Polish word forms.** "masło" and "masła" are currently two separate items.
3. **Round to what you can buy**, e.g. 1 onion instead of "0,5 sztuki".
4. **Saving:** storage, a recipe history screen and tests.
5. **Combine recipes** (after 2 and 4).

Share-from-browser and visual work are better done on the owner's Mac, where the app can be seen.

## Smaller ideas

- Copy or send the list.
- App icon and splash screen.
- Bump `actions/checkout` in CI (v4 triggers a Node 20 deprecation warning).
