# Stocka

A clean, responsive **Flutter Android** inventory and stock management application built with **Clean Architecture**, **Dart**, reusable widgets, and **Material 3** design.

## Features

- **Responsive Material 3 UI**: Adaptive layout using `NavigationBar` on compact phones (`< 600dp`), compact `NavigationRail` on medium screens (`600–839dp`), and extended `NavigationRail` on expanded screens (`>= 840dp`).
- **Light & Dark Theme**: System-aware Material 3 theme powered by a cohesive teal-emerald palette (`AppTheme.light` / `AppTheme.dark`).
- **Dashboard Overview**: KPI summary cards (Total SKUs, Total Units, Stock Value, Restock Alerts), quick actions, and low-stock alert tiles with one-tap `+10` restock.
- **Inventory Management**: Search by name/SKU/supplier, category filter chips, stock health status badges (`In Stock`, `Low Stock`, `Out of Stock`), quick `+/-` quantity steppers, item detail view, and full add/edit/delete forms with validation.
- **Settings**: Switch theme mode, currency symbol (`₹`, `$`, `€`, `£`), and default low-stock threshold.

## Clean Architecture Structure

```text
lib/
├── main.dart
├── app.dart
├── core/
│   ├── constants/        # Design tokens, breakpoints, centralized strings
│   ├── di/               # Composition root / dependency wiring
│   ├── error/            # Typed exceptions and domain failures
│   ├── routing/          # Adaptive shell and navigation routes
│   ├── theme/            # Material 3 colors, typography, light/dark themes
│   ├── usecases/         # Base UseCase<T, Params> contract
│   ├── utils/            # Result<T>, Responsive helpers, CurrencyFormatter
│   └── widgets/          # Reusable Material 3 UI components
└── features/
    ├── dashboard/
    │   └── presentation/ # Overview banner, alert tiles, dashboard page
    ├── inventory/
    │   ├── data/         # Models, local data source, repository implementation
    │   ├── domain/       # Pure Dart entities, repository contract, use cases
    │   └── presentation/ # Controller, item cards, filter bar, CRUD screens
    └── settings/
        └── presentation/ # Settings controller and preferences screen
```

## Getting Started

### Prerequisites

- Flutter SDK `3.50+` (Dart `3.14+`)
- Android Studio / Android SDK for running on an emulator or device

### Run Locally

```bash
flutter pub get
flutter run
```

### Verify Quality

```bash
flutter analyze
flutter test
```

## Notes

- Inventory persistence currently uses an in-memory `InMemoryStockLocalDataSource` pre-seeded with sample SKUs behind the `StockLocalDataSource` interface so it can be swapped cleanly with SQLite/Drift/REST APIs without modifying domain or presentation layers.
