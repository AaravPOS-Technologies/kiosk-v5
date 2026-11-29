import '../entities/booking.dart';
import '../entities/booking_entities.dart';

abstract interface class BookingRepository {
  BookingCatalog loadCatalog();
  Booking? getCurrentBooking();
  void saveBooking(Booking booking);
  BookingTotals calculateTotals(Booking booking);
}
