# Courier Booking & Tracking — Flutter

A small demo app showcasing:
- Clean, responsive UI with Material 3
- Form validation (all fields required, phone validation)
- Price estimation (price = weight × 10)
- MVVM-ish structure with `provider`
- Local persistence using Hive (Recent Bookings)
- Mocked tracking via local JSON asset
- Light/Dark theming with toggle
- Simple, modular code

## Flutter Version
- Flutter 3.16.9

## Packages Used
- provider
- hive, hive_flutter
- intl

## How to Run
1. Ensure Flutter SDK is installed. Run `flutter --version` to verify.
2. Get packages:
   ```bash
   flutter pub get
   ```
3. (First run only) No codegen or Hive adapters needed.
4. Run on device/emulator:
   ```bash
   flutter run
   ```

## Project Structure
```
lib/
  main.dart
  app_theme.dart
  models/booking.dart
  services/
    storage_service.dart
    tracking_service.dart
  viewmodels/
    booking_view_model.dart
    tracking_view_model.dart
    theme_view_model.dart
  views/
    home_screen.dart
    booking_screen.dart
    tracking_screen.dart
  widgets/
    booking_card.dart
assets/
  tracking_status.json
```

## Screenshots
Run the app and take screenshots of:
- Home/Dashboard
- Booking form + confirmation
- Tracking screen showing status
- Recent Bookings list

## Notes
- Phone validation uses a simple regex that accepts 10–15 digits (customize as needed).
- Tracking statuses are mocked in `assets/tracking_status.json`.
