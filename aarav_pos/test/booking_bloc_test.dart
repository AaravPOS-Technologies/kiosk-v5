import 'package:aarav_pos/core/app_strings.dart';
import 'package:aarav_pos/features/booking/data/datasources/local_booking_data_source.dart';
import 'package:aarav_pos/features/booking/data/repositories/booking_repository_impl.dart';
import 'package:aarav_pos/features/booking/domain/usecases/booking_use_cases.dart';
import 'package:aarav_pos/features/booking/presentation/bloc/booking_bloc.dart';
import 'package:aarav_pos/features/booking/presentation/bloc/booking_event.dart';
import 'package:aarav_pos/features/booking/presentation/bloc/booking_state.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late BookingBloc bloc;
  late BookingRepositoryImpl repository;

  setUp(() {
    repository = BookingRepositoryImpl(LocalBookingDataSourceImpl());
    bloc = BookingBloc(
      repository: repository,
      clock: () => DateTime(2026, 8, 1),
    );
  });

  tearDown(() async => bloc.close());

  Future<void> dispatch(BookingEvent event) async {
    final success = bloc.stream.firstWhere((state) => state is BookingSuccess);
    bloc.add(event);
    await success;
  }

  group('BookingBloc', () {
    test('refresh reloads repository booking information', () async {
      await dispatch(const BookingDataRefreshed());

      expect(bloc.state, isA<BookingSuccess>());
      expect(bloc.state.catalog.professionals, isNotEmpty);
    });

    test('starting publishes loading and success states', () async {
      final transition = expectLater(
        bloc.stream,
        emitsInOrder([isA<BookingLoading>(), isA<BookingSuccess>()]),
      );
      bloc.add(const BookingStarted());
      await transition;
    });

    test(
      'invalid operation reports an error and keeps the last snapshot',
      () async {
        final errorState = bloc.stream.firstWhere(
          (state) => state is BookingError,
        );
        final previousInformation = bloc.state.information;
        bloc.add(const ServiceRemoved(guestIndex: 0, lineIndex: 0));

        final error = await errorState as BookingError;
        expect(error.information, previousInformation);
        expect(error.message, AppStrings.bookingUpdateFailed);
      },
    );

    test('selecting a Hair Cut service replaces the previous one', () async {
      final catalog = bloc.state.catalog.servicesByCategory;
      final haircutServices = catalog[AppStrings.categoryHairCut]!;
      final otherService = catalog[AppStrings.categoryMassage]!.first;

      await dispatch(ServiceAdded(service: otherService, guestIndex: 0));
      await dispatch(
        ServiceSelectedInCategory(
          service: haircutServices[0],
          category: AppStrings.categoryHairCut,
          guestIndex: 0,
        ),
      );
      await dispatch(
        ServiceSelectedInCategory(
          service: haircutServices[1],
          category: AppStrings.categoryHairCut,
          guestIndex: 0,
        ),
      );

      final lines = bloc.state.guests.first.lines;
      expect(lines, hasLength(2));
      expect(
        lines
            .where((line) => haircutServices.contains(line.service))
            .single
            .service,
        same(haircutServices[1]),
      );
      expect(lines.any((line) => line.service == otherService), isTrue);
    });

    test('services stay attached to the guest who selected them', () async {
      await dispatch(const GuestAdded('Sam Guest'));
      final catalog = bloc.state.catalog.servicesByCategory;
      final haircut = catalog[AppStrings.categoryHairCut]!.first;
      final massage = catalog[AppStrings.categoryMassage]!.first;

      await dispatch(ServiceAdded(service: haircut, guestIndex: 0));
      await dispatch(ServiceAdded(service: massage, guestIndex: 1));

      expect(bloc.state.guests[0].lines.single.service, same(haircut));
      expect(bloc.state.guests[1].lines.single.service, same(massage));
    });

    test(
      'subtotal, tip, tax, and total include the selected service',
      () async {
        final service = bloc
            .state
            .catalog
            .servicesByCategory[AppStrings.categoryHairCut]!
            .first;
        await dispatch(ServiceAdded(service: service, guestIndex: 0));
        await dispatch(const GuestTipUpdated(guestIndex: 0, percent: 20));

        expect(bloc.state.subtotal, service.price);
        expect(bloc.state.tip, service.price * .2);
        expect(bloc.state.tax, service.price * .05);
        expect(bloc.state.total, service.price * 1.25);
      },
    );

    test(
      'booking detail updates reset selected times when date changes',
      () async {
        final service = bloc
            .state
            .catalog
            .servicesByCategory[AppStrings.categoryHairCut]!
            .first;
        await dispatch(ServiceAdded(service: service, guestIndex: 0));
        await dispatch(BookingDateSelected(DateTime(2026, 8, 4)));
        await dispatch(
          const BookingTimeSelected(guestIndex: 0, time: '10:00 AM'),
        );
        await dispatch(const PaymentMethodSelected('card'));

        expect(bloc.state.times[0], '10:00 AM');
        expect(bloc.state.payment, 'card');

        await dispatch(BookingDateSelected(DateTime(2026, 8, 5)));
        expect(bloc.state.times, isEmpty);
      },
    );

    test('retrieval and totals use the injected repository', () async {
      final service = bloc
          .state
          .catalog
          .servicesByCategory[AppStrings.categoryHairCut]!
          .first;
      await dispatch(ServiceAdded(service: service, guestIndex: 0));
      await dispatch(const GuestTipUpdated(guestIndex: 0, percent: 20));

      final information = GetBookingInformationUseCase(repository).call();
      final totals = CalculateBookingTotalsUseCase(repository).call();

      expect(information.booking.guests.single.lines.single.service, service);
      expect(information.totals.total, totals.total);
      expect(totals.subtotal, service.price);
      expect(totals.tip, service.price * .2);
    });
  });
}
