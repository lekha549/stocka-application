# Stocka

A premium, responsive **Flutter Android** inventory and stock management application crafted with an **Espresso Brown & Warm Cream** theme, **Clean Architecture**, **Playfair Display + Plus Jakarta Sans** typography, rounded cards, smooth animations, professional icons, and cohesive studio imagery across every screen.

## Design & Features

- **Brown & Cream Material 3 Palette**: Warm cream backgrounds (`#F8F3EC`), soft ivory cards (`#FFFDF9`), deep espresso accents (`#5C3A21`), and burnished caramel highlights (`#B07B4B`), paired with a harmonious dark roast theme (`#18110C`).
- **Editorial Typography**: Bundled offline Google Fonts pairing **Playfair Display** (headings) with **Plus Jakarta Sans** (body and UI controls).
- **Local Studio Imagery on Every Screen**: Dedicated high-resolution brown & cream assets bundled under `assets/images/` for the Dashboard hero, Inventory catalog banner, Add/Edit SKU banner, Settings workspace banner, and product category cards (`cat_electronics.jpg`, `cat_packaging.jpg`, plus styled studio banners for `Hardware` and `Office`).
- **Smooth Animations**: Staggered `AnimatedEntrance` fade/slide transitions, `AnimatedSwitcher` tab transitions, tactile `AppCard` press scale, `Hero` image transitions into `ItemDetailPage`, animated numeric KPI/stepper roll transitions, and smooth `AnimatedTheme` switching.
- **Responsive Material 3 UI**: Adaptive shell using `NavigationBar` on compact phones (`< 600dp`), compact `NavigationRail` on medium tablets (`600–839dp`), and extended `NavigationRail` on expanded screens (`>= 840dp`).
- **Clean Architecture (Feature-First)**: Complete separation between `core/`, `domain/`, `data/`, and `presentation/`.

## Project Structure

```text
assets/
├── fonts/                # Bundled Playfair Display & Plus Jakarta Sans TTFs
└── images/               # Cohesive brown & cream screen banners & category photos
lib/
├── main.dart
├── app.dart
├── core/
│   ├── constants/        # Design tokens, asset registry, centralized strings
│   ├── di/               # Composition root / dependency wiring
│   ├── error/            # Typed exceptions and domain failures
│   ├── routing/          # Adaptive shell and animated tab transitions
│   ├── theme/            # Brown & cream colors, typography, light/dark themes
│   ├── usecases/         # Base UseCase<T, Params> contract
│   ├── utils/            # Result<T>, Responsive helpers, CurrencyFormatter
│   └── widgets/          # AnimatedEntrance, ScreenHeaderBanner, AppCard, etc.
└── features/
    ├── dashboard/
    ├── inventory/
    └── settings/
```

## Getting Started

```bash
flutter pub get
flutter run
```

## Verify Quality

```bash
flutter analyze
flutter test
```
