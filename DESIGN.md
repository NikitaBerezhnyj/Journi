# Design System: Journi

Journi follows the [Kolo design system](https://github.com/NikitaBerezhnyj/kolo-core/blob/main/DESIGN.md). Theme, header, bottom action, states and settings come from `kolo_app`; read that document before adding or changing UI. Only the differences are listed here.

## Accent

Seed `#5C6BC0` (`JourniApp.seed`).

## Domain colors

- **Freeze:** `IceColors` (`lib/features/streak/widgets/ice_colors.dart`). A frozen day is the same pale disc in both themes; ice drawn on the surface has its own light and dark ink.

## Own components

- Streak: the count, the week row of day marks and the freezes left.
- Calendar: a filled day has an entry, an ice day was frozen, an outlined day is today.
- PIN pad: the lock screen and PIN setup.
- Offer card: one optional suggestion on home, never a dialog.
- Writing surfaces (entry and search): text fields without the themed fill and border.
