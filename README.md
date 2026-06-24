# ConstructCart

ConstructCart is a Flutter shopping and quote app for construction materials. It includes a searchable product catalog, cart management, quantity controls, and a quote summary dialog.

## Current Progress

The project is in a working state and the Android release APK has already been built successfully.

Completed so far:

- Product catalog screen with search by material name or category
- Add-to-cart flow with cart badge updates
- Cart page with quantity increment, decrement, and item removal
- Quote summary dialog for cart items
- Light and dark theme toggle
- Android release build verified successfully

Build artifact:

- `build/app/outputs/flutter-apk/app-release.apk`

## Project Structure

- `lib/main.dart` - app entry point and theme setup
- `lib/product_list_screen.dart` - searchable product catalog and cart entry point
- `lib/product_card.dart` - product tile UI
- `lib/cart_page.dart` - cart and quote summary UI
- `lib/product_model.dart` - product data model

## How to Run

1. Install Flutter and Android toolchain.
2. From the project root, run:

```bash
flutter pub get
flutter run
```

## Build APK

To generate a release APK:

```bash
flutter build apk
```

## Notes

The Android Gradle configuration was updated to use the installed JDK on this machine so the APK build can complete successfully.
