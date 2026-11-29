import '../../domain/entities/booking.dart';
import '../../domain/entities/booking_entities.dart';
import '../../domain/repositories/booking_repository.dart';
import '../datasources/local_booking_data_source.dart';

class BookingRepositoryImpl implements BookingRepository {
  final LocalBookingDataSource localDataSource;

  const BookingRepositoryImpl(this.localDataSource);

  @override
  BookingCatalog loadCatalog() => localDataSource.loadCatalog().toEntity();

  @override
  Booking? getCurrentBooking() => localDataSource.getCurrentBooking();

  @override
  void saveBooking(Booking booking) => localDataSource.saveBooking(booking);

  @override
  BookingTotals calculateTotals(Booking booking) => booking.totals;
}
