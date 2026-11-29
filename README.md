# Aarav POS Kiosk

A Flutter appointment-booking prototype for Aarav POS. The booking flow is built for phone and tablet layouts.

## Before you start

Install Flutter and an Android emulator or connect an Android device. From the project folder, check that Flutter is ready:

```sh
flutter doctor
```

## Run the app

1. Open a terminal in the project folder.
2. Download the project packages:

   ```sh
   flutter pub get
   ```

3. Start an emulator or connect a device.
4. Run the app:

   ```sh
   flutter run
   ```

## Screens

The app includes these ten screens:

1. Splash
2. Sign in
3. Booking home
4. Professional selection
5. Service categories
6. Services
7. Guests and services
8. Date and time
9. Order overview
10. Confirm booking

The booking flow starts on the home screen, then lets a customer choose a professional, services, guests, and appointment times before reviewing and confirming the booking.

## Project structure

- `lib/screens/` contains the screens.
- `lib/widgets/` contains shared screen components.
- `lib/core/` contains app strings, assets, colors, typography, theme, routes, and responsive helpers.
- `lib/bloc/` contains the authentication BLoC.
- `lib/features/booking/presentation/` contains booking events, states, and `BookingBloc`.
- `lib/features/booking/domain/` contains booking entities, the repository interface, and use cases.
- `lib/features/booking/data/` contains booking models, the local data source, and repository implementation.
- `assets/images/` contains the logo and professional portraits.
- `assets/fonts/` contains the Poppins font files used by the app.

## Run checks

Run these commands from the project folder:

```sh
flutter analyze
flutter test
```

The tests cover booking state updates, search, and screen layouts at phone, tablet, and landscape sizes.

## Build and install the APK

Build a release APK:

```sh
flutter build apk --release
```

The APK is created at:

```text
build/app/outputs/flutter-apk/app-release.apk
```

To install it on a connected Android device with ADB:

```sh
adb install -r build/app/outputs/flutter-apk/app-release.apk
```

This assessment build uses the local debug signing key so it can be installed for testing. Use a private release key before distributing the app outside the assessment.

## Prototype notes

Sign in is local and accepts an email address containing `@` and a non-empty password. Payment selection and booking confirmation are UI flows; they do not contact an authentication or booking service and do not charge a card.
