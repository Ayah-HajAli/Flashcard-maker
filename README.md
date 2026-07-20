# Flip Deck

A retro-styled flashcard app — thick black outlines, hard drop shadows, pill
buttons, a squiggle doodle, Baloo 2 headers — same visual language as the
web version, now as a real Flutter app with a full app shell.

## Flow

1. **Splash screen** — animated logo, "Flip Deck" wordmark
2. **Onboarding** — 3-page swipeable intro explaining decks, flipping, and
   the study streak, with Skip / Next / Get started
3. **Home** — a stat row (decks, cards mastered, day streak), your deck
   list with per-deck progress bars, tap a deck to study it
4. **Deck editor** — add a question/answer, pick a topic icon, remove cards
5. **Study mode** — tap a card for a real 3D flip, "Got it" marks it
   mastered, "Review again" sends it to the back of the queue, a progress
   bar tracks mastered/total, finishing shows a completion card and updates
   your streak back on Home

Ships with two starter decks (Flutter Basics, World Capitals) so it's not
empty on first run.

## Setup

You'll need the Flutter SDK installed: https://docs.flutter.dev/get-started/install

```bash
cd flashcard_deck_maker
flutter pub get
flutter run
```

`flutter run` will let you pick a connected device, simulator/emulator, or
Chrome (this app also runs fine as a web build via `flutter run -d chrome`
if you don't have a simulator set up).

## Notes

- All data (decks, streak) is in-memory only — closing the app resets it.
  Ask if you'd like real persistence added (`shared_preferences` or
  `sqflite`) so it survives restarts.
- The day streak uses real calendar-day logic (studying again the same day
  doesn't double-count; a missed day resets it) but only within a single
  app session since there's no persistence yet.
- Fonts (Baloo 2, Poppins) load via `google_fonts`, which fetches them on
  first run — an internet connection is needed the first time you launch.

