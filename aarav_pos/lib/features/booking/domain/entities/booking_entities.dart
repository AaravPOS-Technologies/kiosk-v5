import 'package:equatable/equatable.dart';

enum ProfessionalAccent { green, blue, orange, purple, yellow, teal }

class Pro extends Equatable {
  final String name;
  final String availability;
  final ProfessionalAccent accent;
  final String imagePath;

  const Pro(this.name, this.availability, this.accent, this.imagePath);

  String get initials => name.split(' ').map((part) => part[0]).take(2).join();

  @override
  List<Object?> get props => [name, availability, accent, imagePath];
}

class Service extends Equatable {
  final String name;
  final String duration;
  final int price;

  const Service(this.name, this.duration, this.price);

  int get durationMinutes {
    final value = RegExp(r'\d+').firstMatch(duration)?.group(0);
    return int.tryParse(value ?? '') ?? 0;
  }

  @override
  List<Object?> get props => [name, duration, price];
}

class Line extends Equatable {
  final Service service;
  final Pro pro;

  const Line(this.service, this.pro);

  @override
  List<Object?> get props => [service, pro];
}

class Guest extends Equatable {
  final String name;
  final bool primary;
  final List<Line> lines;

  const Guest(this.name, {this.primary = false, this.lines = const []});

  int get total => lines.fold(0, (sum, line) => sum + line.service.price);

  int get durationMinutes =>
      lines.fold(0, (sum, line) => sum + line.service.durationMinutes);

  int get professionalCount => lines.map((line) => line.pro).toSet().length;

  @override
  List<Object?> get props => [name, primary, lines];
}

class BookingCatalog extends Equatable {
  final List<Pro> professionals;
  final Map<String, List<Service>> servicesByCategory;

  const BookingCatalog({
    required this.professionals,
    required this.servicesByCategory,
  });

  @override
  List<Object?> get props => [professionals, servicesByCategory];
}
