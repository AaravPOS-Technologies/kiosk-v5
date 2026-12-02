import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'features/auth/presentation/bloc/auth_bloc.dart';
import 'features/auth/data/repositories/demo_auth_repository.dart';
import 'features/auth/domain/repositories/auth_repository.dart';
import 'core/app_strings.dart';
import 'core/theme.dart';
import 'features/booking/data/datasources/local_booking_data_source.dart';
import 'features/booking/data/repositories/booking_repository_impl.dart';
import 'features/booking/domain/repositories/booking_repository.dart';
import 'features/booking/presentation/bloc/booking_bloc.dart';
import 'features/booking/presentation/bloc/booking_event.dart';
import 'features/booking/presentation/bloc/booking_state.dart';
import 'screens/login.dart';
import 'screens/splash.dart';
import 'screens/home.dart';
import 'screens/professionals_screen.dart';
import 'screens/service_categories_screen.dart';
import 'screens/services_screen.dart';
import 'screens/guests_screen.dart';
import 'screens/date_time_screen.dart';
import 'screens/order_overview_screen.dart';
import 'screens/confirm_booking_screen.dart';
import 'core/route_arguments.dart';

void main() {
  final bookingRepository = BookingRepositoryImpl(LocalBookingDataSourceImpl());
  runApp(
    App(
      authRepository: const DemoAuthRepository(),
      bookingRepository: bookingRepository,
    ),
  );
}

class App extends StatelessWidget {
  final AuthRepository authRepository;
  final BookingRepository bookingRepository;

  const App({
    super.key,
    required this.authRepository,
    required this.bookingRepository,
  });

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => AuthBloc(repository: authRepository)),
        BlocProvider(
          create: (_) =>
              BookingBloc(repository: bookingRepository)
                ..add(const BookingStarted()),
        ),
      ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: AppStrings.appName,
        theme: buildTheme(),
        initialRoute: '/',
        builder: (context, child) => BlocListener<BookingBloc, BookingState>(
          listenWhen: (previous, current) => current is BookingError,
          listener: (context, state) {
            if (state is BookingError) {
              ScaffoldMessenger.of(context)
                  .showSnackBar(SnackBar(content: Text(state.message)));
            }
          },
          child: child ?? const SizedBox.shrink(),
        ),
        onGenerateRoute: (s) {
          final Widget w = switch (s.name) {
            '/login' => const LoginScreen(),
            '/home' => const HomeScreen(),
            '/pros' => const ProsScreen(),
            '/service-categories' => const ServiceCategoriesScreen(),
            '/services' => ServicesScreen(
              guestIndex: s.arguments is ServiceRouteArgs
                  ? (s.arguments as ServiceRouteArgs).guestIndex
                  : s.arguments as int?,
              initialCategory: s.arguments is ServiceRouteArgs
                  ? (s.arguments as ServiceRouteArgs).initialCategory
                  : null,
            ),
            '/guests' => const GuestsScreen(),
            '/datetime' => const DateTimeScreen(),
            '/overview' => const OverviewScreen(),
            '/confirm' => const ConfirmScreen(),
            _ => const SplashScreen(),
          };
          return MaterialPageRoute(settings: s, builder: (_) => w);
        },
      ),
    );
  }
}
