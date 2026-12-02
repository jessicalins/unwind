# Unwind

Unwind is a small app for switching off after work. You can do a quick breathing exercise, write down whatever is still in your head, and park tomorrow's to-dos so you don't have to think about them tonight.

This repo is the Flutter version of the Unwind Figma screens. The UI copy is in German.

## Running it

You need Flutter 3.50 or newer.

```bash
flutter pub get
flutter run -d chrome
```

It also runs on an iOS simulator or Android emulator. In a wide browser window the app is shown at phone width (430 px, the size of the Figma frames).

To try a release build in the browser:

```bash
flutter build web
python3 tool/serve_web.py 8766
```

Then open http://localhost:8766.

## What's in it

- **Home:** week tracker, what has helped you lately, and shortcuts into the flows.
- **Loslassen:** a two-minute breathing exercise, plus the 3-Minuten-Reset (check in, a suggestion, a short activation, then a mood check).
- **Gedanken abladen:** free writing. When you save, every line you wrote is parked as a to-do for tomorrow, and you can edit that list afterwards.
- **Du:** a simple profile overview.
- **Einstellungen:** has the Premium switch for testing.

## Free vs. premium

The 3-Minuten-Reset is premium only. Free users see a lock on that card and get the paywall when they tap it.

All of this lives in one place, `lib/state/subscription.dart`. Screens ask `canUseProvider(PaidFeature.x)` and the router sends locked routes to the paywall. When real in-app purchases come in, only `SubscriptionNotifier` should need to change.

There are no real payments. "Kostenlos testen" on the paywall just switches the app to premium and takes you back to Home. You can switch back in Einstellungen. Nothing is saved, so the app starts as free every time.

## Project layout

```
lib/
  theme/      design tokens from the Figma variables, plus the ThemeData
  state/      free / premium
  data/       mock content and the "für morgen" list
  routing/    go_router setup
  shared/     asset paths and shared widgets
  features/   one folder per screen or flow
assets/       images and icons exported from Figma
test/
```

Riverpod handles state, go_router handles navigation, and the fonts load through google_fonts.

## Tests

```bash
flutter test
```

They cover the premium gating and how journal text turns into the to-do list.
