import 'package:equatable/equatable.dart';

import '../../domain/entities/booking_entities.dart';

sealed class BookingEvent extends Equatable {
  const BookingEvent();

  @override
  List<Object?> get props => [];
}

class BookingStarted extends BookingEvent {
  const BookingStarted();
}

class BookingDataRefreshed extends BookingEvent {
  const BookingDataRefreshed();
}

class ServiceAdded extends BookingEvent {
  final Service service;
  final int guestIndex;

  const ServiceAdded({required this.service, required this.guestIndex});

  @override
  List<Object?> get props => [service, guestIndex];
}

class ServiceSelectedInCategory extends BookingEvent {
  final Service service;
  final String category;
  final int guestIndex;

  const ServiceSelectedInCategory({
    required this.service,
    required this.category,
    required this.guestIndex,
  });

  @override
  List<Object?> get props => [service, category, guestIndex];
}

class ServiceRemoved extends BookingEvent {
  final int guestIndex;
  final int lineIndex;

  const ServiceRemoved({required this.guestIndex, required this.lineIndex});

  @override
  List<Object?> get props => [guestIndex, lineIndex];
}

class GuestAdded extends BookingEvent {
  final String name;

  const GuestAdded(this.name);

  @override
  List<Object?> get props => [name];
}

class GuestRemoved extends BookingEvent {
  final int guestIndex;

  const GuestRemoved(this.guestIndex);

  @override
  List<Object?> get props => [guestIndex];
}

class ProfessionalSelected extends BookingEvent {
  final Pro? professional;

  const ProfessionalSelected(this.professional);

  @override
  List<Object?> get props => [professional];
}

class BookingDateSelected extends BookingEvent {
  final DateTime date;

  const BookingDateSelected(this.date);

  @override
  List<Object?> get props => [date];
}

class BookingTimeSelected extends BookingEvent {
  final int guestIndex;
  final String time;

  const BookingTimeSelected({required this.guestIndex, required this.time});

  @override
  List<Object?> get props => [guestIndex, time];
}

class GuestTipUpdated extends BookingEvent {
  final int guestIndex;
  final int percent;

  const GuestTipUpdated({required this.guestIndex, required this.percent});

  @override
  List<Object?> get props => [guestIndex, percent];
}

class PaymentMethodSelected extends BookingEvent {
  final String payment;

  const PaymentMethodSelected(this.payment);

  @override
  List<Object?> get props => [payment];
}

class BookingTotalsRequested extends BookingEvent {
  const BookingTotalsRequested();
}
