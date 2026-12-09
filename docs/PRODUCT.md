# Product

<!-- impeccable:product-schema 1 -->

## Platform

android

## Users

People building a daily journaling habit. They use Journi both ways, with no dominant moment: a quick note captured during the day, often one-handed, and a longer reflection at the end of the day.

## Product Purpose

Journi helps people write a diary every day and keep doing it. Success is a user who writes today, comes back tomorrow, and keeps the streak alive.

## Positioning

A daily habit loop for journaling, in the spirit of Duolingo's streak loop, applied to a diary instead of learning. Writing and the habit are the heart together: the app should make showing up today feel rewarding and make writing itself effortless. Unlike Duolingo there is no mascot and no gamified curriculum; it stays simple.

## Operating Context

- One entry per day. Today is always writable; past days open only if they have an entry; future days are not writable.
- Home shows the current streak with the last seven days, freezes, and a calendar of past months.
- Entries autosave while typing.
- Reminder notifications nudge the user to write (24-hour and evening reminders).

## Capabilities and Constraints

- Flutter app, Material 3, Riverpod, local SQLite storage; no account or sync.
- Streak freezes: 2 maximum; one is used automatically when a day is missed; writing 3 days in a row restores one; with no freezes left a missed day resets the streak.
- Random writing prompts appear as the empty-entry hint.
- Localized in English, Ukrainian, Spanish, and French; settings offer language and theme (system, light, dark).
- Portrait-only phone layout.
- Analytics and crash reporting through Firebase.

## Brand Commitments

- Name: Journi.
- App icon / logo: `assets/icon/icon.png` and the launcher icons stay as they are.
- Brand color: indigo `#5C6BC0` stays the brand color.
- Streak (flame) and freeze (snowflake) metaphors are open to change.
- Reference: Duolingo sets the bar for the habit loop and craft, not the visual world.

## Evidence on Hand

- App icon: `assets/icon/icon.png`.
- Store artwork drafts: `assets/play market/`.
- 30 localized writing prompts and notification copy in `lib/l10n/` and `lib/constants/notification_strings.dart`.
- No user counts, reviews, or testimonials; none may be invented.

## Product Principles

1. Today first: the next action, writing today's entry, is always one obvious tap away.
2. Showing up is rewarded: the streak makes progress felt without guilt or noise.
3. Writing is effortless: the editor gets out of the way, saves itself, and never loses text.
4. Simple over gamified: no mascots, points, or leagues; motivation comes from the streak and your own history.

## Accessibility & Inclusion

Screen-reader labels on days and controls, 48dp touch targets, WCAG AA text contrast in light and dark themes, and layouts that hold at 2x font scale were established in this codebase and must be kept.
