# the_thrift_and_vint

A Flutter thrift and vintage marketplace prototype built with Sprint 2 features.

## Project Status

Sprint 2 adds the marketplace dashboard experience, reusable catalog data,
navigation, search, category filters, favorites, and a profile area.

## Sprint 2

- Dashboard with Home, Browse, Favorites, and Profile bottom navigation.
- Dummy catalog data, category filters, search, and favorites.
- Catalog cards show condition, size, price, image, and fallback icon.
- Catalog includes jackets, dresses, shirts, sweaters, jeans, accessories,
  and shoes with Nepali rupee pricing.
- Local Poppins and DM Serif Display fonts.
- Redesigned splash, onboarding, login, signup, and dashboard pages.
- Dashboard widget test for bottom navigation.

## Getting Started

This project is a starting point for a Flutter application.

Run the app:

```sh
flutter pub get
flutter run
```

Run the dashboard widget test:

```sh
flutter test lib/widgets/widget_test.dart
```

A few resources to get you started if this is your first Flutter project:

- [Learn Flutter](https://docs.flutter.dev/get-started/learn-flutter)
- [Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Flutter learning resources](https://docs.flutter.dev/reference/learning-resources)

## Development Notes

- Dashboard catalog and UI data live in
  `lib/pages/dashboard_page.dart`.
- Local fonts are registered in `pubspec.yaml` and loaded from `assets/fonts`.
- Catalog images are stored in `assets/images`.

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
