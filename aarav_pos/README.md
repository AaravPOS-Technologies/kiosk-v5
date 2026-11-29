# Aarav POS Kiosk

A Flutter appointment-booking prototype for Aarav POS. The implementation covers the customer booking flow and adapts its layouts for phone and tablet widths.

## Implemented screens

1. Splash
2. Sign in
3. Booking home
4. Professional selection
5. Service category selection
6. Service selection
7. Guest and service assignment
8. Date and time selection
9. Order overview and tips
10. Payment and booking confirmation

The sign-in experience is a local prototype. It accepts a non-empty password and an email address containing `@`; it does not connect to an authentication service. Payment selection and booking confirmation are also UI flows and do not charge a card or contact a booking API.

## Project structure

- `lib/bloc/` contains the authentication BLoC.
- `lib/features/booking/domain/` contains booking entities, the repository contract, and booking use cases.
- `lib/features/booking/data/` contains the local catalog data source, data models, and repository implementation.
- `lib/features/booking/presentation/` contains booking events, the booking BLoC, and its states.
- `lib/screens/` contains the booking screens.
- `lib/widgets/` contains shared booking and checkout widgets.
- `lib/core/` contains app text, asset, color, and typography constants, theme, route arguments, and responsive layout helpers.
- `assets/images/` contains the logo and professional portraits.

## Run locally

```sh
flutter pub get
flutter run
```

## Verify and build

```sh
flutter analyze
flutter test
flutter build apk --release
```

The APK is written to `build/app/outputs/flutter-apk/app-release.apk`. The current Android release build uses the local debug signing key for assessment installation; create and configure a private release key before distributing this app beyond the assignment.

## Tests

`test/booking_bloc_test.dart` covers service replacement within the Hair Cut category, service ownership by guest, booking detail updates, and repository-backed total calculations.
