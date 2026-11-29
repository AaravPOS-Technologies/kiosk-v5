import 'package:equatable/equatable.dart';

import '../../domain/entities/booking.dart';
import '../../domain/entities/booking_entities.dart';

sealed class BookingState extends Equatable {
  final BookingInformation information;

  const BookingState(this.information);

  Booking get booking => information.booking;
  BookingCatalog get catalog => information.catalog;
  BookingTotals get totals => information.totals;

  Pro? get pro => booking.pro;
  List<Guest> get guests => booking.guests;
  DateTime get date => booking.date;
  Map<int, String> get times => booking.times;
  Map<int, int> get tips => booking.tips;
  String get payment => booking.payment;

  int get subtotal => totals.subtotal;
  int get count => totals.count;
  int get durationMinutes => totals.durationMinutes;
  double get tip => totals.tip;
  double get tax => totals.tax;
  double get total => totals.total;
  bool get timesDone => totals.timesDone;

  @override
  List<Object?> get props => [information];
}

class BookingInitial extends BookingState {
  const BookingInitial(super.information);
}

class BookingLoading extends BookingState {
  const BookingLoading(super.information);
}

class BookingSuccess extends BookingState {
  const BookingSuccess(super.information);
}

class BookingError extends BookingState {
  final String message;

  const BookingError(super.information, this.message);

  @override
  List<Object?> get props => [information, message];
}
