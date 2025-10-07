# Wedding Organizer

This Flutter project demonstrates app structuring and multiple Flutter widget techniques.

## Project Structure

```
lib/
  main.dart
  models/
    wedding_service.dart
  services/
    sample_service.dart
  widgets/
    app_button.dart
  views/
    home/
      home_page.dart
      widgets/
        home_services_page.dart
    contact/
      contact_page.dart
    vendors/
      vendors_page.dart
    examples/
      hello_stateless.dart
      hello_stateful.dart
      adaptive_screen.dart
      staggered_gallery.dart
```

## Rationale

- models: App data structures.
- services: Business logic or APIs.
- widgets: Reusable UI components.
- views: Feature/screens grouped by domain.

## Hello World (Stateless and Stateful)
- `HelloStateless`: simple text UI.
- `HelloStateful`: adds a counter with a button.

## Reusable Button
`AppButton` is used across screens for consistent styling.

## Adaptive UI
`AdaptiveScreen` shows Material on Android/Windows/Linux and Cupertino on iOS/macOS.

## Navigation
`HomePage` uses Drawer and BottomNavigationBar to switch between pages.

## Third-Party Package
`flutter_staggered_grid_view` is used in `StaggeredGallery` to render a masonry grid.

## Widget Tree (Simplified)

```
MaterialApp
  └── HomePage (StatefulWidget)
        ├── AppBar
        ├── Drawer
        │     ├── DrawerHeader
        │     └── ListTile (Home/Vendors/Contact)
        ├── BottomNavigationBar
        └── Body (Indexed by state)
              ├── HomeServicesPage (Column -> Cards, Staggered Gallery)
              ├── VendorsPage (List of cards)
              └── ContactPage (Cards + CTA)
```

## How to Run
1. `flutter pub get`
2. `flutter run`

## Notes
- Assets are declared in `pubspec.yaml`.
- Code is organized into small, testable widgets.
