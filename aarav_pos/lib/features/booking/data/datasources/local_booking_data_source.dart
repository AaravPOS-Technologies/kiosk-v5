import '../../../../core/app_assets.dart';
import '../../../../core/app_strings.dart';
import '../../domain/entities/booking.dart';
import '../../domain/entities/booking_entities.dart';
import '../models/booking_models.dart';

abstract interface class LocalBookingDataSource {
  BookingCatalogModel loadCatalog();
  Booking? getCurrentBooking();
  void saveBooking(Booking booking);
}

class LocalBookingDataSourceImpl implements LocalBookingDataSource {
  LocalBookingDataSourceImpl();

  Booking? _currentBooking;

  @override
  BookingCatalogModel loadCatalog() => BookingCatalogModel(
    professionals: const [
      ProModel(
        name: AppStrings.proJerryWilson,
        availability: AppStrings.today,
        accent: ProfessionalAccent.green,
        imagePath: AppAssets.jerryWilson,
      ),
      ProModel(
        name: AppStrings.proTomCurtie,
        availability: AppStrings.today,
        accent: ProfessionalAccent.blue,
        imagePath: AppAssets.tomCurtie,
      ),
      ProModel(
        name: AppStrings.proMoodyVager,
        availability: AppStrings.tomorrow,
        accent: ProfessionalAccent.orange,
        imagePath: AppAssets.moodyVager,
      ),
      ProModel(
        name: AppStrings.proMiracleGeorge,
        availability: AppStrings.sundayAugust16,
        accent: ProfessionalAccent.purple,
        imagePath: AppAssets.miracleGeorge1,
      ),
      ProModel(
        name: AppStrings.proRogerGouse,
        availability: AppStrings.sundayAugust21,
        accent: ProfessionalAccent.yellow,
        imagePath: AppAssets.rogerGouse1,
      ),
      ProModel(
        name: AppStrings.proMiracleGeorge,
        availability: AppStrings.today,
        accent: ProfessionalAccent.teal,
        imagePath: AppAssets.miracleGeorge2,
      ),
      ProModel(
        name: AppStrings.proRogerGouse,
        availability: AppStrings.sundayAugust21,
        accent: ProfessionalAccent.orange,
        imagePath: AppAssets.rogerGouse2,
      ),
    ],
    servicesByCategory: {
      AppStrings.categoryHairCut: const [
        ServiceModel(
          name: AppStrings.haircut,
          duration: AppStrings.duration45To60Minutes,
          price: 50,
        ),
        ServiceModel(
          name: AppStrings.haircutAndBeard,
          duration: AppStrings.duration45To60Minutes,
          price: 50,
        ),
        ServiceModel(
          name: AppStrings.beardTrim,
          duration: AppStrings.duration30Minutes,
          price: 25,
        ),
        ServiceModel(
          name: AppStrings.hairTrim,
          duration: AppStrings.duration45To60Minutes,
          price: 40,
        ),
        ServiceModel(
          name: AppStrings.hairColor,
          duration: AppStrings.duration45To60Minutes,
          price: 50,
        ),
        ServiceModel(
          name: AppStrings.hairWash,
          duration: AppStrings.duration60Minutes,
          price: 40,
        ),
      ],
      AppStrings.categoryMassage: const [
        ServiceModel(
          name: AppStrings.swedishMassage,
          duration: AppStrings.duration60Minutes,
          price: 60,
        ),
        ServiceModel(
          name: AppStrings.deepTissueMassage,
          duration: AppStrings.duration60Minutes,
          price: 70,
        ),
        ServiceModel(
          name: AppStrings.headMassage,
          duration: AppStrings.duration30Minutes,
          price: 30,
        ),
      ],
      AppStrings.categoryEyebrows: const [
        ServiceModel(
          name: AppStrings.threading,
          duration: AppStrings.duration15Minutes,
          price: 15,
        ),
        ServiceModel(
          name: AppStrings.waxing,
          duration: AppStrings.duration15Minutes,
          price: 20,
        ),
        ServiceModel(
          name: AppStrings.tinting,
          duration: AppStrings.duration20Minutes,
          price: 25,
        ),
      ],
      AppStrings.categoryFacial: const [
        ServiceModel(
          name: AppStrings.basicFacial,
          duration: AppStrings.duration30Minutes,
          price: 35,
        ),
        ServiceModel(
          name: AppStrings.deepCleansingFacial,
          duration: AppStrings.duration45Minutes,
          price: 50,
        ),
        ServiceModel(
          name: AppStrings.skinTreatment,
          duration: AppStrings.duration60Minutes,
          price: 65,
        ),
      ],
      AppStrings.categoryWax: const [
        ServiceModel(
          name: AppStrings.eyebrowWax,
          duration: AppStrings.duration15Minutes,
          price: 15,
        ),
        ServiceModel(
          name: AppStrings.faceWax,
          duration: AppStrings.duration30Minutes,
          price: 25,
        ),
        ServiceModel(
          name: AppStrings.halfArmWax,
          duration: AppStrings.duration30Minutes,
          price: 30,
        ),
        ServiceModel(
          name: AppStrings.fullLegWax,
          duration: AppStrings.duration45Minutes,
          price: 45,
        ),
      ],
      AppStrings.categoryNails: const [
        ServiceModel(
          name: AppStrings.manicure,
          duration: AppStrings.duration30Minutes,
          price: 30,
        ),
        ServiceModel(
          name: AppStrings.pedicure,
          duration: AppStrings.duration45Minutes,
          price: 40,
        ),
        ServiceModel(
          name: AppStrings.gelPolish,
          duration: AppStrings.duration45Minutes,
          price: 45,
        ),
      ],
    },
  );

  @override
  Booking? getCurrentBooking() => _currentBooking;

  @override
  void saveBooking(Booking booking) {
    _currentBooking = booking;
  }
}
