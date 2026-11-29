import 'package:equatable/equatable.dart';

import 'booking_entities.dart';

class Booking extends Equatable {
  final Pro? pro;
  final List<Guest> guests;
  final DateTime date;
  final Map<int, String> times;
  final Map<int, int> tips;
  final String payment;

  const Booking({
    this.pro,
    required this.guests,
    required this.date,
    this.times = const {},
    this.tips = const {},
    this.payment = 'person',
  });

  BookingTotals get totals {
    final subtotal = guests.fold(0, (sum, guest) => sum + guest.total);
    final tip = [
      for (var index = 0; index < guests.length; index++)
        guests[index].total * (tips[index] ?? 0) / 100,
    ].fold(0.0, (sum, value) => sum + value);
    return BookingTotals(
      subtotal: subtotal,
      count: guests.fold(0, (sum, guest) => sum + guest.lines.length),
      durationMinutes: guests.fold(
        0,
        (sum, guest) => sum + guest.durationMinutes,
      ),
      tip: tip,
      tax: subtotal * .05,
      timesDone: [
        for (var index = 0; index < guests.length; index++)
          guests[index].lines.isEmpty || times.containsKey(index),
      ].every((complete) => complete),
    );
  }

  int get subtotal => totals.subtotal;
  int get count => totals.count;
  int get durationMinutes => totals.durationMinutes;
  double get tip => totals.tip;
  double get tax => totals.tax;
  double get total => totals.total;
  bool get timesDone => totals.timesDone;

  Booking withProfessional(Pro professional) => _copyWith(pro: professional);

  Booking withService({
    required Service service,
    required int guestIndex,
    required Pro assignedProfessional,
    String? category,
    Map<String, List<Service>> servicesByCategory = const {},
  }) {
    final categoryServices = category == null
        ? null
        : servicesByCategory[category];
    final currentGuest = guests[guestIndex];
    final existingLines = categoryServices == null
        ? currentGuest.lines
        : currentGuest.lines
              .where((line) => !categoryServices.contains(line.service))
              .toList();
    final updatedGuests = [...guests];
    updatedGuests[guestIndex] = Guest(
      currentGuest.name,
      primary: currentGuest.primary,
      lines: [...existingLines, Line(service, pro ?? assignedProfessional)],
    );
    return _copyWith(guests: updatedGuests);
  }

  Booking withoutService(int guestIndex, int lineIndex) {
    final updatedGuests = [...guests];
    final guest = updatedGuests[guestIndex];
    final updatedLines = [...guest.lines]..removeAt(lineIndex);
    updatedGuests[guestIndex] = Guest(
      guest.name,
      primary: guest.primary,
      lines: updatedLines,
    );
    return _copyWith(guests: updatedGuests);
  }

  Booking withGuest(String name) => _copyWith(guests: [...guests, Guest(name)]);

  Booking withoutGuest(int guestIndex) => _copyWith(
    guests: [...guests]..removeAt(guestIndex),
    times: const {},
    tips: const {},
  );

  Booking withDate(DateTime value) => _copyWith(date: value, times: const {});

  Booking withTime(int guestIndex, String value) =>
      _copyWith(times: {...times, guestIndex: value});

  Booking withTip(int guestIndex, int percent) =>
      _copyWith(tips: {...tips, guestIndex: percent});

  Booking withPayment(String value) => _copyWith(payment: value);

  Booking _copyWith({
    Pro? pro,
    List<Guest>? guests,
    DateTime? date,
    Map<int, String>? times,
    Map<int, int>? tips,
    String? payment,
  }) => Booking(
    pro: pro ?? this.pro,
    guests: guests ?? this.guests,
    date: date ?? this.date,
    times: times ?? this.times,
    tips: tips ?? this.tips,
    payment: payment ?? this.payment,
  );

  @override
  List<Object?> get props => [pro, guests, date, times, tips, payment];
}

class BookingTotals extends Equatable {
  final int subtotal;
  final int count;
  final int durationMinutes;
  final double tip;
  final double tax;
  final bool timesDone;

  const BookingTotals({
    required this.subtotal,
    required this.count,
    required this.durationMinutes,
    required this.tip,
    required this.tax,
    required this.timesDone,
  });

  double get total => subtotal + tip + tax;

  @override
  List<Object?> get props => [
    subtotal,
    count,
    durationMinutes,
    tip,
    tax,
    timesDone,
  ];
}

class BookingInformation extends Equatable {
  final Booking booking;
  final BookingCatalog catalog;
  final BookingTotals totals;

  const BookingInformation({
    required this.booking,
    required this.catalog,
    required this.totals,
  });

  BookingInformation copyWith({
    Booking? booking,
    BookingCatalog? catalog,
    BookingTotals? totals,
  }) => BookingInformation(
    booking: booking ?? this.booking,
    catalog: catalog ?? this.catalog,
    totals: totals ?? this.totals,
  );

  @override
  List<Object?> get props => [booking, catalog, totals];
}
