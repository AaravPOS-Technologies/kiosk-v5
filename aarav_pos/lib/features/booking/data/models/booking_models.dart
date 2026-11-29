import '../../domain/entities/booking_entities.dart';

class ProModel {
  final String name;
  final String availability;
  final ProfessionalAccent accent;
  final String imagePath;

  const ProModel({
    required this.name,
    required this.availability,
    required this.accent,
    required this.imagePath,
  });

  Pro toEntity() => Pro(name, availability, accent, imagePath);
}

class ServiceModel {
  final String name;
  final String duration;
  final int price;

  const ServiceModel({
    required this.name,
    required this.duration,
    required this.price,
  });

  Service toEntity() => Service(name, duration, price);
}

class BookingCatalogModel {
  final List<ProModel> professionals;
  final Map<String, List<ServiceModel>> servicesByCategory;

  const BookingCatalogModel({
    required this.professionals,
    required this.servicesByCategory,
  });

  BookingCatalog toEntity() => BookingCatalog(
    professionals: professionals.map((pro) => pro.toEntity()).toList(),
    servicesByCategory: servicesByCategory.map(
      (category, services) => MapEntry(
        category,
        services.map((service) => service.toEntity()).toList(),
      ),
    ),
  );
}
