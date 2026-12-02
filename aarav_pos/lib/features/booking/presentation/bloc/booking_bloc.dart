import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/app_strings.dart';
import '../../domain/repositories/booking_repository.dart';
import '../../domain/usecases/booking_use_cases.dart';
import 'booking_event.dart';
import 'booking_state.dart';

class BookingBloc extends Bloc<BookingEvent, BookingState> {
  final BookingRepository _repository;
  final SelectServicesUseCase _selectServices;
  final ManageGuestsUseCase _manageGuests;
  final UpdateBookingDetailsUseCase _updateBookingDetails;
  final CalculateBookingTotalsUseCase _calculateBookingTotals;
  final GetBookingInformationUseCase _getBookingInformation;

  BookingBloc({
    required BookingRepository repository,
    DateTime Function()? clock,
  }) : _repository = repository,
       _selectServices = SelectServicesUseCase(repository),
       _manageGuests = ManageGuestsUseCase(repository),
       _updateBookingDetails = UpdateBookingDetailsUseCase(repository),
       _calculateBookingTotals = CalculateBookingTotalsUseCase(repository),
       _getBookingInformation = GetBookingInformationUseCase(repository),
       super(_initialState(repository, clock ?? DateTime.now)) {
    on<BookingStarted>((event, emit) => _publishSuccess(emit));
    on<BookingDataRefreshed>((event, emit) => _publishSuccess(emit));
    on<ServiceAdded>(
      (event, emit) => _mutate(
        emit,
        () => _selectServices.addService(event.service, event.guestIndex),
      ),
    );
    on<ServiceSelectedInCategory>(
      (event, emit) => _mutate(
        emit,
        () => _selectServices.selectInCategory(
          event.service,
          event.category,
          event.guestIndex,
        ),
      ),
    );
    on<ServiceRemoved>(
      (event, emit) => _mutate(
        emit,
        () => _selectServices.removeService(event.guestIndex, event.lineIndex),
      ),
    );
    on<GuestAdded>(
      (event, emit) => _mutate(emit, () => _manageGuests.addGuest(event.name)),
    );
    on<GuestRemoved>(
      (event, emit) =>
          _mutate(emit, () => _manageGuests.removeGuest(event.guestIndex)),
    );
    on<ProfessionalSelected>(
      (event, emit) => _mutate(
        emit,
        () => _updateBookingDetails.selectProfessional(event.professional),
      ),
    );
    on<BookingDateSelected>(
      (event, emit) =>
          _mutate(emit, () => _updateBookingDetails.selectDate(event.date)),
    );
    on<BookingTimeSelected>(
      (event, emit) => _mutate(
        emit,
        () => _updateBookingDetails.selectTime(event.guestIndex, event.time),
      ),
    );
    on<GuestTipUpdated>(
      (event, emit) => _mutate(
        emit,
        () => _updateBookingDetails.setTip(event.guestIndex, event.percent),
      ),
    );
    on<PaymentMethodSelected>(
      (event, emit) => _mutate(
        emit,
        () => _updateBookingDetails.selectPayment(event.payment),
      ),
    );
    on<BookingTotalsRequested>((event, emit) => _publishSuccess(emit));
  }

  static BookingState _initialState(
    BookingRepository repository,
    DateTime Function() clock,
  ) {
    CreateInitialBookingUseCase(repository)
        .call(currentDate: clock(), primaryGuestName: AppStrings.you);
    return BookingInitial(GetBookingInformationUseCase(repository).call());
  }

  void _mutate(Emitter<BookingState> emit, void Function() update) {
    // Keep the last committed snapshot available while applying the change.
    // The repository is synchronous today; keeping the transition in one
    // handler also makes it safe to replace with async persistence later.
    final previousInformation = state.information;
    emit(BookingLoading(previousInformation));
    try {
      update();
      final totals = _calculateBookingTotals();
      final information = _getBookingInformation(calculatedTotals: totals);
      emit(BookingSuccess(information));
    } catch (_) {
      _repository.saveBooking(previousInformation.booking);
      emit(
        BookingError(previousInformation, AppStrings.bookingUpdateFailed),
      );
    }
  }

  void _publishSuccess(Emitter<BookingState> emit) {
    final previousInformation = state.information;
    emit(BookingLoading(previousInformation));
    try {
      final totals = _calculateBookingTotals();
      final information = _getBookingInformation(calculatedTotals: totals);
      emit(BookingSuccess(information));
    } catch (_) {
      emit(
        BookingError(previousInformation, AppStrings.bookingUpdateFailed),
      );
    }
  }
}
