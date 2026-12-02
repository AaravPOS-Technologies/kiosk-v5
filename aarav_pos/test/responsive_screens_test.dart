import 'package:aarav_pos/bloc/auth_bloc.dart';
import 'package:aarav_pos/core/app_strings.dart';
import 'package:aarav_pos/core/theme.dart';
import 'package:aarav_pos/features/auth/data/repositories/demo_auth_repository.dart';
import 'package:aarav_pos/features/booking/data/datasources/local_booking_data_source.dart';
import 'package:aarav_pos/features/booking/data/repositories/booking_repository_impl.dart';
import 'package:aarav_pos/features/booking/presentation/bloc/booking_bloc.dart';
import 'package:aarav_pos/features/booking/presentation/bloc/booking_event.dart';
import 'package:aarav_pos/features/booking/presentation/bloc/booking_state.dart';
import 'package:aarav_pos/screens/confirm_booking_screen.dart';
import 'package:aarav_pos/screens/date_time_screen.dart';
import 'package:aarav_pos/screens/guests_screen.dart';
import 'package:aarav_pos/screens/home.dart';
import 'package:aarav_pos/screens/login.dart';
import 'package:aarav_pos/screens/order_overview_screen.dart';
import 'package:aarav_pos/screens/professionals_screen.dart';
import 'package:aarav_pos/screens/service_categories_screen.dart';
import 'package:aarav_pos/screens/services_screen.dart';
import 'package:aarav_pos/screens/splash.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  testWidgets('all ten screens lay out at phone, tablet, and landscape sizes', (
    tester,
  ) async {
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);

    final authBloc = AuthBloc(repository: const DemoAuthRepository());
    final bookingBloc = BookingBloc(
      repository: BookingRepositoryImpl(LocalBookingDataSourceImpl()),
      clock: () => DateTime(2026, 8, 1),
    );
    addTearDown(authBloc.close);
    addTearDown(bookingBloc.close);

    final service = bookingBloc
        .state
        .catalog
        .servicesByCategory[AppStrings.categoryHairCut]!
        .first;
    await _dispatchAndWait(
      bookingBloc,
      ServiceAdded(service: service, guestIndex: 0),
    );
    await _dispatchAndWait(
      bookingBloc,
      const BookingTimeSelected(guestIndex: 0, time: '10:00 AM'),
    );
    await _dispatchAndWait(bookingBloc, const GuestAdded('Alexandra Guest'));
    await _dispatchAndWait(
      bookingBloc,
      ServiceAdded(service: service, guestIndex: 1),
    );
    await _dispatchAndWait(
      bookingBloc,
      const BookingTimeSelected(guestIndex: 1, time: '10:15 AM'),
    );
    await _dispatchAndWait(bookingBloc, const PaymentMethodSelected('card'));

    final screens = <(String, Widget Function())>[
      ('Splash', () => const SplashScreen()),
      ('Login', () => const LoginScreen()),
      ('Home', () => const HomeScreen()),
      ('Professionals', () => const ProsScreen()),
      ('Service categories', () => const ServiceCategoriesScreen()),
      ('Services', () => const ServicesScreen()),
      ('Guests', () => const GuestsScreen()),
      ('Date and time', () => const DateTimeScreen()),
      ('Order overview', () => const OverviewScreen()),
      ('Confirm booking', () => const ConfirmScreen()),
    ];
    const sizes = <Size>[
      Size(320, 568),
      Size(390, 844),
      Size(600, 960),
      Size(640, 360),
      Size(1024, 768),
    ];

    for (final size in sizes) {
      tester.view
        ..devicePixelRatio = 1
        ..physicalSize = size;

      for (final (name, buildScreen) in screens) {
        await tester.pumpWidget(
          MultiBlocProvider(
            providers: [
              BlocProvider<AuthBloc>.value(value: authBloc),
              BlocProvider<BookingBloc>.value(value: bookingBloc),
            ],
            child: MaterialApp(
              theme: buildTheme(),
              home: buildScreen(),
              onGenerateRoute: (_) => MaterialPageRoute<void>(
                builder: (_) => const SizedBox.shrink(),
              ),
            ),
          ),
        );
        await tester.pump();

        expect(
          tester.takeException(),
          isNull,
          reason: '$name should not overflow at ${size.width}x${size.height}',
        );

        for (var scroll = 0; scroll < 2; scroll++) {
          await tester.dragFrom(
            Offset(size.width * .5, size.height * .82),
            Offset(0, -size.height * .5),
          );
          await tester.pumpAndSettle();
          expect(
            tester.takeException(),
            isNull,
            reason:
                '$name should scroll without overflow at ${size.width}x${size.height}',
          );
        }

        if (name == 'Splash') {
          await tester.pump(const Duration(milliseconds: 1600));
          await tester.pumpAndSettle();
          expect(
            tester.takeException(),
            isNull,
            reason:
                'Splash should navigate safely at ${size.width}x${size.height}',
          );
        }
      }
    }
  });
}

Future<void> _dispatchAndWait(BookingBloc bloc, BookingEvent event) async {
  final nextSuccess = bloc.stream.firstWhere(
    (state) => state is BookingSuccess,
  );
  bloc.add(event);
  await nextSuccess;
}
