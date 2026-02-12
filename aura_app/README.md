# Aura Wellness & Beauty (Flutter)

A Flutter UI prototype inspired by the provided Aura Wellness & Beauty mobile screens. The app includes:

- Home dashboard with offers and category highlights
- Service menu with signature and advanced treatments
- Booking flow step (date, time, and specialist)
- Profile overview with appointments and gallery

## Getting started

1. Ensure Flutter is installed and configured.
2. Install dependencies:
	- `flutter pub get`
3. Run the app:
	- `flutter run`

## Project structure

- `lib/main.dart` — app shell with bottom navigation
- `lib/screens/` — UI screens for Home, Services, Booking, and Profile
- `lib/theme/app_theme.dart` — shared colors and typography

## Notes

The UI uses network images to match the provided mockups. When running widget tests, a fake HTTP client supplies a transparent image to avoid network calls.
