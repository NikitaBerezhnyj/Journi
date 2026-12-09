---
name: Journi
description: A daily diary habit where every written day earns a check on this week's chart.
colors:
  ink-indigo: "#4352A5"
  ink-indigo-dark: "#BAC3FF"
  on-ink-indigo: "#FFFFFF"
  on-ink-indigo-dark: "#15267B"
  ice-fill: "#C9DDF2"
  ice-deep: "#234A72"
  ice-ink: "#3F6E9F"
  ice-ink-dark: "#9CC3EA"
  chart-ground: "#F5F2FA"
  chart-ground-dark: "#121318"
  chart-card: "#FFFFFF"
  chart-card-dark: "#29292F"
  run-band: "#D0D5FD"
  run-band-dark: "#3F4566"
  ink: "#1B1B21"
  ink-dark: "#E3E1E9"
  ink-muted: "#454651"
  ink-muted-dark: "#C6C5D3"
  slot-outline: "#C6C5D3"
  slot-outline-dark: "#454651"
  warning-red: "#BA1A1A"
  warning-red-dark: "#FFB4AB"
typography:
  display:
    fontFamily: "Roboto, sans-serif"
    fontSize: "88sp"
    fontWeight: 800
    lineHeight: 1
    letterSpacing: "-2sp"
    fontFeature: "tnum"
  headline:
    fontFamily: "Roboto, sans-serif"
    fontSize: "24sp"
    fontWeight: 700
    lineHeight: 1.33
  keypad:
    fontFamily: "Roboto, sans-serif"
    fontSize: "28sp"
    fontWeight: 400
    lineHeight: 1.29
  title:
    fontFamily: "Roboto, sans-serif"
    fontSize: "16sp"
    fontWeight: 600
    lineHeight: 1.5
  title-small:
    fontFamily: "Roboto, sans-serif"
    fontSize: "14sp"
    fontWeight: 700
    lineHeight: 1.43
  body:
    fontFamily: "Roboto, sans-serif"
    fontSize: "16sp"
    fontWeight: 400
    lineHeight: 1.6
  body-small:
    fontFamily: "Roboto, sans-serif"
    fontSize: "14sp"
    fontWeight: 400
    lineHeight: 1.43
  label:
    fontFamily: "Roboto, sans-serif"
    fontSize: "12sp"
    fontWeight: 500
    lineHeight: 1.33
  label-large:
    fontFamily: "Roboto, sans-serif"
    fontSize: "14sp"
    fontWeight: 700
    lineHeight: 1.43
rounded:
  mark: "8dp"
  tile: "16dp"
  card: "24dp"
  pill: "9999dp"
spacing:
  xs: "4dp"
  sm: "8dp"
  md: "12dp"
  lg: "16dp"
  xl: "20dp"
  2xl: "24dp"
  3xl: "32dp"
  4xl: "40dp"
components:
  button-primary:
    backgroundColor: "{colors.ink-indigo}"
    textColor: "{colors.on-ink-indigo}"
    typography: "{typography.title}"
    rounded: "{rounded.pill}"
    height: "56dp"
  button-primary-dark:
    backgroundColor: "{colors.ink-indigo-dark}"
    textColor: "{colors.on-ink-indigo-dark}"
  button-tonal:
    backgroundColor: "{colors.run-band}"
    rounded: "{rounded.pill}"
  button-tonal-dark:
    backgroundColor: "{colors.run-band-dark}"
  button-text:
    textColor: "{colors.ink-indigo}"
    rounded: "{rounded.pill}"
  chart-card:
    backgroundColor: "{colors.chart-card}"
    rounded: "{rounded.card}"
    padding: "16dp 8dp 4dp 8dp"
  chart-card-dark:
    backgroundColor: "{colors.chart-card-dark}"
  done-mark:
    backgroundColor: "{colors.ink-indigo}"
    textColor: "{colors.on-ink-indigo}"
    rounded: "{rounded.pill}"
    size: "36dp"
  done-mark-dark:
    backgroundColor: "{colors.ink-indigo-dark}"
    textColor: "{colors.on-ink-indigo-dark}"
  frost-mark:
    backgroundColor: "{colors.ice-fill}"
    textColor: "{colors.ice-deep}"
    rounded: "{rounded.pill}"
    size: "36dp"
  week-run-band:
    backgroundColor: "{colors.run-band}"
    height: "32dp"
  week-run-band-dark:
    backgroundColor: "{colors.run-band-dark}"
  calendar-day-written:
    backgroundColor: "{colors.ink-indigo}"
    textColor: "{colors.on-ink-indigo}"
    rounded: "{rounded.pill}"
    size: "44dp"
  calendar-day-written-dark:
    backgroundColor: "{colors.ink-indigo-dark}"
    textColor: "{colors.on-ink-indigo-dark}"
  calendar-day-frozen:
    backgroundColor: "{colors.ice-fill}"
    textColor: "{colors.ice-deep}"
    rounded: "{rounded.pill}"
    size: "44dp"
  calendar-day-today:
    textColor: "{colors.ink-indigo}"
    rounded: "{rounded.pill}"
    size: "44dp"
  theme-option:
    rounded: "{rounded.tile}"
    textColor: "{colors.ink}"
  theme-option-selected:
    textColor: "{colors.ink-indigo}"
  settings-section-label:
    textColor: "{colors.ink-indigo}"
    typography: "{typography.title-small}"
  settings-row:
    backgroundColor: "{colors.chart-card}"
    textColor: "{colors.ink}"
    rounded: "{rounded.card}"
    padding: "0 20dp"
  settings-time-value:
    textColor: "{colors.ink-indigo}"
    typography: "{typography.title}"
  pin-dot:
    backgroundColor: "{colors.ink-indigo}"
    rounded: "{rounded.pill}"
    size: "16dp"
  pin-key:
    textColor: "{colors.ink}"
    typography: "{typography.keypad}"
    rounded: "{rounded.pill}"
    size: "76dp"
  pin-key-fingerprint:
    textColor: "{colors.ink-indigo}"
    rounded: "{rounded.pill}"
    size: "76dp"
  writing-surface:
    backgroundColor: "{colors.chart-card}"
    textColor: "{colors.ink}"
    typography: "{typography.body}"
    rounded: "{rounded.card}"
    padding: "20dp 20dp 0 20dp"
  search-hit:
    backgroundColor: "{colors.chart-card}"
    textColor: "{colors.ink-muted}"
    typography: "{typography.body-small}"
    rounded: "{rounded.card}"
    padding: "14dp 20dp 16dp 20dp"
  search-hit-date:
    textColor: "{colors.ink-indigo}"
    typography: "{typography.label-large}"
  search-match:
    backgroundColor: "{colors.run-band}"
  search-match-dark:
    backgroundColor: "{colors.run-band-dark}"
  offer-card:
    backgroundColor: "{colors.chart-card}"
    textColor: "{colors.ink-muted}"
    typography: "{typography.body-small}"
    rounded: "{rounded.card}"
    padding: "18dp 20dp 12dp 20dp"
  offer-card-title:
    textColor: "{colors.ink}"
    typography: "{typography.title}"
  offer-card-icon:
    textColor: "{colors.ink-indigo}"
    size: "22dp"
---

# Design System: Journi

## Overview

**Creative North Star: "The Check-and-Frost Chart"**

Journi is a habit chart for a diary. Every day you write earns a solid indigo check on this week's chart, every day a freeze covered is a frosted disc, and the reward is watching today's check pop onto the chart. The ground is a cool, indigo-tinted paper; cards sit on it flat and white; deep indigo carries the numbers, the written days and the one primary action. The whole world is cool: indigo and ice, nothing warm.

The system is native Material 3 with very little invented: a fidelity scheme from the brand seed, flat tonal cards, Roboto, stock Material check and snowflake icons. The world's character comes from what is layered on top: the monumental indigo streak count with its adaptive status line, the custom day marks (checks for written days, frost discs for frozen ones) joined by a run band, and the check landing when today's first entry is saved. Density is calm: one hero number, one chart card, at most one offer card under it, a month calendar below, one pinned pill button. There is no onboarding flow: a new user opens straight onto home at zero. Features that live in Settings (reminders, the PIN lock, a copy of the diary) are offered later, one card under the chart at a time, each when it starts to matter.

The flame-and-week-dots streak card is the rejected default this world replaces.

**Key Characteristics:**
- Cool indigo-tinted ground, flat white chart cards, no shadows.
- One monumental tabular number per screen: the streak count.
- All cool: indigo and ice carry the world; `error` red is the only warm hue, and only as a state signal.
- Filled indigo checks mark written days; snowflakes, on a frost disc or bare in ice ink, mark freezes; a pale indigo band joins a run of covered days.
- One signature motion: today's check pops onto the chart.

## Colors

A cool world of indigo and ice, with no warm material at all.

### Primary
- **Ink Indigo** (light {colors.ink-indigo}, dark {colors.ink-indigo-dark}): Material `primary` from the fidelity scheme. The streak count, the pinned primary pill, the `DoneMark` disc and every written calendar disc, today's calendar ring and dashed chart slot, today's weekday label, settings section labels, the selected theme frame and label, the selected language and its check, the "saved" status, search result dates, offer card icons, text-button labels. On Ink Indigo checks and numbers reach 7.03:1 light, 7.73:1 dark.


### Secondary
- **Run Band** (light {colors.run-band}, dark {colors.run-band-dark}): Material `secondaryContainer`, the one pale indigo container. Three uses: the 32dp band behind consecutive covered days in the week row, decorative (1.44:1 on the light card) with the marks on it carrying the state; the search match highlight behind `onSecondaryContainer` w700 text; and the fill of tonal buttons (an offer card's action).
- **Ice** (fill {colors.ice-fill}, deep {colors.ice-deep}): the frost disc and its snowflake, for freeze-covered days; in the calendar, a frozen day's disc and its bold number (6.59:1). Fixed across themes. The fill sits at only 1.26:1 on the light ground, so a frozen day is read by its Ice Deep number or snowflake, never by its fill.
- **Ice Ink** (light {colors.ice-ink}, dark {colors.ice-ink-dark}): `iceInk(context)`, for snowflakes standing without a disc: available freezes in the freeze row and the freeze sheet header.

### Neutral
- **Chart Ground** (light {colors.chart-ground} = `surfaceContainerLow`, dark {colors.chart-ground-dark} = `surface`): scaffold and app bar background; the app bar does not tint on scroll.
- **Chart Card** (light {colors.chart-card} = `surfaceContainerLowest`, dark {colors.chart-card-dark} = `surfaceContainerHigh`): the chart card, the language card and the writing surface.
- **Ink** (`onSurface`): headings, entry text, unselected settings labels, offer card titles, the search field; future calendar days and future weekday labels at 38%.
- **Muted Ink** (`onSurfaceVariant`): status line, past weekday labels, freeze label, hints, past empty calendar days (9.34:1 light, 8.49:1 dark on a card); offer card bodies, search snippets and search messages.
- **Slot Outline** (`outlineVariant`): the plain ring of an empty chart day, a spent freeze snowflake, the unselected theme frame, card dividers.
- **Warning Red** (`error`): only the "a missed day with no freezes resets the streak" warning, the "not saved" status, and the PinPad's wrong-PIN and mismatch messages.

### Named Rules
**The Cool World Rule.** The world is indigo and ice. `error` red is the only warm hue, and it appears only as a state signal, never as decoration or reward.

**The Seed Stays Rule.** All role colors come from `ColorScheme.fromSeed(#5C6BC0, DynamicSchemeVariant.fidelity)` in `buildAppTheme`. Never hard-code a role color; read it from the scheme so light and dark stay in step. Containers come from the scheme too: `secondaryContainer` for the run band, the search highlight and tonal buttons. The fixed ice colors live in `day_marks.dart` and nowhere else.

## Typography

**Display Font:** Roboto (Material default, no bundled font)
**Body Font:** Roboto

**Character:** one heavy, tight, tabular numeral as the monument; everything else is plain Material Roboto at its default scale, weighted up to 500-700 where it must lead.

### Hierarchy
- **Display** (800, 88sp, line-height 1, -2 tracking, tabular figures, Ink Indigo): the streak count only. Clamped to 1.3x text scale so the chart stays above the fold at 2x font scale.
- **Headline** (700, 24sp, `headlineSmall`): the PinPad title ("Enter your PIN").
- **Keypad** (400, 28sp, `headlineMedium`, Ink): PinPad digits only.
- **Title** (600, 16sp, `titleMedium`): "day streak", month names, the CTA label, the search field text; the reminder time in Settings (tabular, Ink Indigo while reminders are on). At 700 for offer card titles. `titleLarge` at 700 for the freeze sheet title.
- **Title Small** (700, 14sp, `titleSmall`, Ink Indigo): settings section labels ("Reminders", "Privacy", "Appearance", "Language", "Your diary").
- **Body** (400, 16sp, `bodyLarge`): the writing surface at line-height 1.6; calendar day numbers (tabular, 700 when written, frozen or today); language names; search messages in Muted Ink.
- **Body Small** (400, 14sp, `bodyMedium`): the status line, the freeze label and sheet copy, offer card bodies and search snippets, all in Muted Ink.
- **Label** (500, 12sp, `labelMedium`): chart weekday labels; 700 and Ink Indigo for today.
- **Label Large** (14sp, `labelLarge`, 700 and Ink Indigo where it marks): search result dates; theme option labels, 500 Ink at rest and 700 Ink Indigo when selected.

### Named Rules
**The One Monument Rule.** `displayLarge` is reserved for the streak count. No other number or heading on any screen approaches it.

**The Tabular Count Rule.** Counts, day numbers and the reminder time (in Settings and in the reminder card's time chip) use tabular figures so columns and values never shift.

Fixed-geometry controls clamp text scale instead of reflowing: the streak count at 1.3x, the PinPad keypad at 1.5x.

## Layout

Portrait phone, single column. Screens pad 16dp horizontally. On large screens (Android 16 ignores the portrait lock from 600dp) content stays in a centred column at most 600dp wide (`maxContentWidth`, `lib/theme/layout.dart`), which also holds entry lines near 70 characters; the app bar stays full width. From 840dp (Material's expanded class) home splits into two panes: a 400dp left pane with the streak header, offer card and the write pill pinned at its foot, and the month calendar filling the rest, still capped at 600dp. The PinPad keypad is capped at 360dp wide. Home is one scrolling list: the streak header (count, "day streak", status line, 20dp gap, chart card), then at most one offer card (16dp sides, 8dp below), followed by months newest first, each month drawn in full.

Search lists its results with 16dp sides, 8dp top, 24dp bottom, and 8dp between cards; empty and no-match states center a 40dp icon, 12dp, and a line of text inside 32dp padding.

The status line under the count has three states: a start prompt at streak 0 (`statusStart`), a keep-going prompt while today is unwritten (`statusKeep`), and a done line once today is written (`statusDone`).

The chart card (16dp top, 8dp sides, 4dp bottom padding) holds, top to bottom: the week row as seven equal columns of 44dp mark cells over weekday labels; a divider (24dp extent, 12dp indents); the freeze row. Month grids are seven columns with 52dp row extent and 44dp day cells.

Settings is a 16dp-padded list (8dp top, 24dp bottom) of five sections in this order: Reminders, Privacy, Appearance, Language, Your diary. Each is a section label (4dp sides, 8dp top, 12dp bottom) over one card, or over three equal theme tiles with 12dp gaps for Appearance; sections are 24dp apart.

The lock screen and PIN setup center one column in a scroll view with 24dp padding. Lock: the 64dp app icon, 32dp, then the PinPad. The PinPad stacks the title, 8dp, a message line at least 40dp tall (so the layout never jumps when a message appears), 16dp, the four PIN dots (20dp apart), 40dp, then the 3x4 keypad with keys spaced evenly across the row and 4dp above and below each.

The primary action is pinned in `bottomNavigationBar`, full width, inside a SafeArea with 16dp sides and bottom and 8dp top. Spacing steps observed: 4, 8, 12, 16, 20, 24, 32, 40dp. Touch targets are at least 48dp (`kMinInteractiveDimension`); labels that can overflow at 2x scale shrink with `FittedBox` or wrap.

## Elevation & Depth

Flat. Cards have elevation 0, the app bar has `scrolledUnderElevation: 0`, and there are no shadows. Depth comes from tonal layering only: a white card on a cool ground in light, a lighter `surfaceContainerHigh` card on `surface` in dark. Material's own modal surfaces (bottom sheet) keep their default treatment.

### Named Rules
**The Flat Chart Rule.** Separation is tonal, never shadowed. A new container is a Card on the ground, not a raised panel; inside a card, groups part with a hairline `Divider`.

## Shapes

Generous, soft corners: cards and the bottom sheet's top edge at 24dp, theme tiles at 16dp (their thumbnails clipped at 12dp inside a 3dp gap), the primary action as a full pill. The app mark is clipped at 8dp at 32dp in the app bar and at 16dp at 64dp on the lock screen (a quarter of its size). PIN dots and keypad keys are circles too. The day vocabulary is all circles, plus one straight band: the check disc, the frost disc, the calendar discs, today's 2dp calendar ring, and the empty slot (dashed 2.5dp in Ink Indigo for today, plain 1.5dp in Slot Outline for any other empty day). The run band is square-ended; it runs from one covered day's center to the next, so its ends always tuck under a disc.

## Components

### Buttons
Confident and singular: one filled pill per screen.
- **Shape:** full pill (Material 3 FilledButton default stadium).
- **Primary:** Ink Indigo fill, white label (dark: pale indigo fill, deep indigo label), 56dp tall, full width, leading edit icon, `titleMedium` label ("Write today", "Continue today's entry" once written). Label contrast 7.03:1 light, 7.73:1 dark.
- **Tonal:** stock `FilledButton.tonal`, a Run Band pill with an `onSecondaryContainer` label. The primary action inside a card, so the screen keeps one filled pill.
- **Text:** stock `TextButton`, Ink Indigo label, for the quiet alternative: "Not now" in offer cards.
- **States:** Material state layers; the home pill is disabled until the streak and calendar are loaded.

### Chips
- **Time chip:** a stock `ActionChip` with an 18dp `schedule_rounded` avatar and the reminder time in tabular figures; opens the stock time picker. Only in the reminder offer card.

### Cards / Containers
- **Corner Style:** 24dp.
- **Background:** Chart Card (white in light, `surfaceContainerHigh` in dark).
- **Shadow Strategy:** none (see Elevation & Depth).
- **Border:** none; inner groups separated by `Divider` in Slot Outline.
- **Internal Padding:** 16dp top, 8dp sides on the chart card; 20dp on the writing surface; 20dp sides on search results and offer cards; 20dp-sided `ListTile`s and `SwitchListTile`s on every settings card, parted by dividers inset 16dp.

### Inputs / Fields
- **Writing surface:** a borderless multiline TextField filling a Card, `bodyLarge` at line-height 1.6, a random writing prompt as the Muted Ink hint. Save status (spinner, "saved" in Ink Indigo, "not saved" in Warning Red) sits in the app bar action slot and fades in 300ms.
- **Search field:** a borderless, autofocused TextField as the search app bar's title (`titleMedium`, title spacing 0), the hint in Muted Ink; a `close_rounded` clear button appears in the actions once there is a query.

### Navigation
- **App bar:** Chart Ground background, no scroll tint. Home shows the 32dp `assets/icon/icon.png` mark (8dp clip) beside "Journi", then a search icon button (`search_rounded`) before the settings icon button; inner screens (Settings, PIN setup) show a back button and title. Search shows the back button and its field.
- **Lock overlay:** the lock screen is not a route. `MaterialApp.builder` stacks it over the app while locked, with the app `Offstage` underneath so it is neither painted nor read by screen readers. It has no app bar.

### Day Marks (signature)
`day_marks.dart` holds the whole day vocabulary:
- **`DoneMark`**: an Ink Indigo disc with an `Icons.check_rounded` in On Ink Indigo at 62% of its size. 36dp in the chart.
- **`FrostMark`**: an Ice fill disc with an `Icons.ac_unit_rounded` snowflake in Ice Deep at 56% of its size. 36dp in the chart.
- **`DaySlot`**: an empty ring, dashed (12 dashes, 2.5dp) or plain (1.5dp).
- **`iceInk(context)`**: the color for a snowflake without a disc.

### Week Plan
`planWeek` (`lib/utils/week_plan.dart`, tested in `test/week_plan_test.dart`) returns the seven `StreakDay`s the row shows:
- **Young streak** (fewer than 6 covered days before today): the row starts at the run's first covered day, so a fresh start (or an empty history) puts today first and the empty slots ahead are the run still to fill.
- **Established streak**: the row is the locale's calendar week containing today (`firstDayOfWeekIndex`).

### Chart Day (signature)
The week row is `_WeekRow` (`streak_view.dart`) over the seven days `planWeek` chose. Behind the marks, a 32dp Run Band (6dp from the cell top, centered on the 36dp marks) joins every pair of adjacent covered (written or frozen) days into one run; a lone covered day gets no band. Each day is a 44dp cell over a weekday label: a 36dp `DoneMark` if written, a 36dp `FrostMark` if frozen, a 36dp dashed Ink Indigo slot for unwritten today, a 26dp plain Slot Outline ring for any other empty day. Weekday labels are Muted Ink for past days, 700 Ink Indigo for today, and 38% Ink for days still to come. A pressed day shows a circular ink state layer over its mark (a transparent Material above the mark, so the run band and discs don't hide it); calendar days do the same.

### Calendar Day
No badges. Each 44dp cell holds a filled inner disc that carries the state with the number:
- **Written:** Ink Indigo disc, On Ink Indigo bold number.
- **Frozen:** Ice fill disc, Ice Deep bold number.
- **Today:** a 2dp Ink Indigo ring around the cell; if written, the disc is inset 4dp inside the ring; if unwritten, no disc and an Ink Indigo bold number.
- **Future:** no disc, 38% Ink. **Past empty:** no disc, Muted Ink.

### Freeze Row
Inside the chart card under the divider: two 22dp `ac_unit` snowflakes (Ice Ink per available freeze, Slot Outline per spent one), the count label and a chevron, as one 48dp button that opens the freeze bottom sheet. The sheet's title carries a 28dp Ice Ink snowflake.

### Theme Picker
Three equal `_ThemeOption` tiles (System, Light, Dark). Each is a `_MiniScreen` thumbnail of home at aspect 0.8, built from the real theme (ground, a primary count bar, a card of primary dots, a primary pill); System splits light and dark halves. The frame is 16dp radius with a 3dp gap: 1dp Slot Outline at rest, 2.5dp Ink Indigo when selected, animating over 150ms. Below it an 8dp gap and a one-line `FittedBox` `labelLarge` label.

### Language List
A Chart Card of `ListTile`s, one per language in its own name, parted by dividers inset 16dp. The selected tile takes Ink Indigo text and a trailing Ink Indigo `check_rounded`.

### Offer Cards (feature discovery)
`lib/widgets/diary/offer_card.dart`, on home under the chart, one at a time. `nextOffer` (`lib/providers/offer_provider.dart`) picks the card: reminders after the first written day (only while notifications are not allowed), the PIN lock after the second (only while the lock is off), a copy of the diary after the seventh. Each is asked once, and a new one appears at most once a day, so the series spreads over the first week instead of stacking up.
- **Layout:** a Chart Card (18dp top, 20dp sides, 12dp bottom); a 22dp Ink Indigo icon (`notifications_none_rounded`, `lock_outline_rounded`, `fingerprint_rounded`, `share_rounded`), 10dp, a `titleMedium` w700 Ink title; 6dp; a `bodyMedium` Muted Ink body; 12dp; the reminder card's time chip and 12dp; actions. Height changes animate with `AnimatedSize` (220ms, easeOutCubic).
- **Actions:** an `OverflowBar` aligned to the end with 8dp spacing: "Not now" as a text button, the action as a tonal button. When the row overflows, the actions stack end-aligned with the primary on top.
- **Answers:** "Remind me" asks the notification permission and confirms the time (or says notifications are blocked) in a SnackBar. "Set a PIN" opens PIN setup; on devices with biometrics the card then turns into the fingerprint offer, otherwise a SnackBar confirms. "Save a copy" opens the share sheet with the export. "Not now" answers with a SnackBar saying the feature is always in Settings, which teaches where it lives; declining reminders also switches them off so Settings tells the truth. Backing out of PIN setup or the share failing leaves the card in place.
- **Swap:** home swaps cards with an `AnimatedSwitcher` (280ms). All motion is instant when animations are disabled.

### Search Results
`lib/screens/search_screen.dart`, opened from home's search icon.
- **Result:** a flat Chart Card with an ink ripple, 14dp top, 20dp sides, 16dp bottom: the full date in `labelLarge` w700 Ink Indigo, 6dp, then up to three lines of `bodyMedium` Muted Ink snippet ending in an ellipsis. The match sits on a Run Band highlight in `onSecondaryContainer` w700. Tapping opens that day's entry.
- **Messages:** no entries yet, no query yet, and no matches each center a 40dp `search_rounded` in the scheme's `outline` color over a `bodyLarge` Muted Ink line.

### Settings Cards
Every settings section other than Appearance is one Chart Card of stock Material rows: 20dp horizontal content padding, dividers inset 16dp, the scheme's own switch colors.
- **Reminders:** a `SwitchListTile` (title and Muted Ink subtitle; turning it on asks the notification permission), then a Time `ListTile` whose trailing time is `titleMedium`, tabular, Ink Indigo; when reminders are off the row is disabled and the time loses its Ink Indigo. Tapping opens the stock time picker.
- **Privacy:** an App lock `SwitchListTile` with subtitle. While the lock is on, a Change PIN row with a trailing `chevron_right_rounded`, and, only on devices that support it, an "Unlock with fingerprint" `SwitchListTile` with a leading `fingerprint_rounded`.
- **Your diary:** one `ListTile` with a leading `share_rounded`, title and subtitle; it shares the export. Failures and empty states answer in a SnackBar.

### PinPad (signature)
`lib/widgets/lock/pin_pad.dart`, shared by the lock screen and PIN setup:
- **Title:** `headlineSmall` w700, centered.
- **Message line:** `bodyMedium`, at least 40dp tall; Muted Ink for guidance, Warning Red for errors.
- **PIN dots:** four 16dp circles with a 2dp Ink Indigo ring, filled Ink Indigo once entered; each fills over 120ms. After the fourth digit the pad holds 150ms so the last dot shows filled, then clears and reports the PIN.
- **Keypad:** 3x4 grid of 76dp circular `InkWell` keys with no fill or border, only the ink ripple. Digits in `headlineMedium` Ink. The bottom row is a 32dp Ink Indigo `fingerprint_rounded` key (or an empty 76dp slot when biometrics are off), 0, and a `backspace_outlined` key. Text scale is clamped at 1.5x. A selection-click haptic on each digit; a heavy haptic on a wrong PIN.
- **Lock screen:** the 64dp app icon (16dp clip) above the PinPad on the Chart Ground; "Enter your PIN", Warning Red "wrong PIN" message, fingerprint key when enabled (and a biometric prompt on open).
- **PIN setup:** the PinPad asks twice ("Create" then "Repeat"). The first step's message is the Muted Ink warning that a forgotten PIN can't be reset; a mismatch restarts and shows in Warning Red.

### Check Landing (signature motion)
When today's first entry is saved, today's `DoneMark` pops onto the chart: 520ms; scale 1.7 to 0.9 (easeInCubic, first 55%) then 0.9 to 1.0 (easeOutBack); fade in over the first 30%; no rotation; a light haptic at 55%, the moment of contact. The streak count and status line keep their old values until contact; then the count rolls up to the new number (260ms, easeOutCubic, the old number rising out and the new one rising in, clipped to the number's box) and the status crossfades over 200ms. When the system disables animations the check, count and status appear in their final state with no haptic.

## Do's and Don'ts

### Do:
- **Do** derive every role color from the `#5C6BC0` fidelity scheme and read it through `ColorScheme`.
- **Do** join adjacent covered days in the week row with the 32dp Run Band, and let the band only connect marks, never stand alone.
- **Do** let `planWeek` choose the row; never hand-pick the seven days.
- **Do** mark every written day with a `DoneMark` in the chart and an Ink Indigo disc in the calendar, and every freeze-covered day with a `FrostMark` in the chart and an Ice disc with an Ice Deep number in the calendar.
- **Do** draw freezes as snowflakes: a `FrostMark` for a covered day or a hero, a bare `ac_unit` in `iceInk` for counts and headers.
- **Do** keep `displayLarge` (88sp, w800, tabular, Ink Indigo) for the streak count alone, clamped at 1.3x text scale.
- **Do** put new content on a flat 24dp Card over the Chart Ground, and part groups inside a card with a `Divider`.
- **Do** keep one full-width 56dp pill as the primary action, pinned at the bottom on home; actions inside a card are a tonal primary and a text "Not now", so the filled pill stays singular.
- **Do** open a new user straight onto home at zero, with one way forward, writing today; offer Settings features later, one card under the chart at a time, each when it matters and once, and ask for a permission only where its feature is turned on.
- **Do** show selection with Ink Indigo: a 2.5dp frame on a tile, Ink Indigo text and a trailing check on a list row.
- **Do** make every motion instant when `MediaQuery.disableAnimations` is set.
- **Do** build each settings section as a section label over one Chart Card of stock Material list rows with 20dp content padding and 16dp-inset dividers.
- **Do** use the shared `PinPad` for any PIN entry, and keep its message line reserved at 40dp so the dots and keypad never move.

### Don't:
- **Don't** introduce a warm color; `error` red is the only warm hue and stays a state signal.
- **Don't** rely on the Ice fill alone to show a frozen day; it is near-invisible on the light ground.
- **Don't** put badges on calendar days; the disc and number carry the state.
- **Don't** bring back the flame card with week dots.
- **Don't** add a welcome screen, slides, tours or full-screen explainers, and don't ask for setup or permissions before the first entry. Freezes are explained where they live, in the freeze sheet.
- **Don't** add shadows or elevation to cards or the app bar.
