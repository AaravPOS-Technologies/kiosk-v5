import '../entities/booking.dart';
import '../entities/booking_entities.dart';
import '../repositories/booking_repository.dart';

/// Starts the in-memory booking once, preserving an existing session.
class CreateInitialBookingUseCase {
  final BookingRepository repository;

  const CreateInitialBookingUseCase(this.repository);

  void call({required DateTime currentDate, required String primaryGuestName}) {
    if (repository.getCurrentBooking() != null) return;
    repository.saveBooking(
      Booking(
        guests: [Guest(primaryGuestName, primary: true)],
        date: nextBookableDate(currentDate),
      ),
    );
  }

  static DateTime nextBookableDate(DateTime date) {
    var next = DateTime(date.year, date.month, date.day);
    while (next.weekday == DateTime.thursday ||
        next.weekday == DateTime.saturday ||
        next.weekday == DateTime.sunday) {
      next = next.add(const Duration(days: 1));
    }
    return next;
  }
}

/// Selects/adds services and removes selected service lines.
class SelectServicesUseCase {
  final BookingRepository repository;

  const SelectServicesUseCase(this.repository);

  void addService(Service service, int guestIndex) {
    final booking = _requireBooking(repository);
    final catalog = repository.loadCatalog();
    repository.saveBooking(
      booking.withService(
        service: service,
        guestIndex: guestIndex,
        assignedProfessional: booking.pro ?? catalog.professionals.first,
      ),
    );
  }

  void selectInCategory(Service service, String category, int guestIndex) {
    final booking = _requireBooking(repository);
    final catalog = repository.loadCatalog();
    final validCategory = catalog.servicesByCategory.containsKey(category)
        ? category
        : null;
    repository.saveBooking(
      booking.withService(
        service: service,
        guestIndex: guestIndex,
        assignedProfessional: booking.pro ?? catalog.professionals.first,
        category: validCategory,
        servicesByCategory: catalog.servicesByCategory,
      ),
    );
  }

  void removeService(int guestIndex, int lineIndex) {
    final booking = _requireBooking(repository);
    repository.saveBooking(booking.withoutService(guestIndex, lineIndex));
  }
}

/// Adds and removes guests while keeping booking state consistent.
class ManageGuestsUseCase {
  final BookingRepository repository;

  const ManageGuestsUseCase(this.repository);

  void addGuest(String name) {
    final booking = _requireBooking(repository);
    repository.saveBooking(booking.withGuest(name));
  }

  void removeGuest(int guestIndex) {
    final booking = _requireBooking(repository);
    repository.saveBooking(booking.withoutGuest(guestIndex));
  }
}

/// Applies professional, date, time, tip, and payment changes to a booking.
class UpdateBookingDetailsUseCase {
  final BookingRepository repository;

  const UpdateBookingDetailsUseCase(this.repository);

  void selectProfessional(Pro? professional) {
    final booking = _requireBooking(repository);
    final selected =
        professional ?? repository.loadCatalog().professionals.first;
    repository.saveBooking(booking.withProfessional(selected));
  }

  void selectDate(DateTime date) {
    final booking = _requireBooking(repository);
    repository.saveBooking(booking.withDate(date));
  }

  void selectTime(int guestIndex, String time) {
    final booking = _requireBooking(repository);
    repository.saveBooking(booking.withTime(guestIndex, time));
  }

  void setTip(int guestIndex, int percent) {
    final booking = _requireBooking(repository);
    repository.saveBooking(booking.withTip(guestIndex, percent));
  }

  void selectPayment(String payment) {
    final booking = _requireBooking(repository);
    repository.saveBooking(booking.withPayment(payment));
  }
}

/// Calculates totals through the repository's domain-backed calculation.
class CalculateBookingTotalsUseCase {
  final BookingRepository repository;

  const CalculateBookingTotalsUseCase(this.repository);

  BookingTotals call() =>
      repository.calculateTotals(_requireBooking(repository));
}

/// Retrieves the current booking, catalog, and calculated summary for screens.
class GetBookingInformationUseCase {
  final BookingRepository repository;

  const GetBookingInformationUseCase(this.repository);

  BookingInformation call({BookingTotals? calculatedTotals}) {
    final booking = _requireBooking(repository);
    return BookingInformation(
      booking: booking,
      catalog: repository.loadCatalog(),
      totals: calculatedTotals ?? repository.calculateTotals(booking),
    );
  }
}

Booking _requireBooking(BookingRepository repository) {
  final booking = repository.getCurrentBooking();
  if (booking == null) {
    throw StateError('A booking must be initialized before it can be updated.');
  }
  return booking;
}
