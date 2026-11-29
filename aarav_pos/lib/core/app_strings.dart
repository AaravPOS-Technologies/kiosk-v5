/// Shared user-facing copy for the Aarav POS application.
///
/// Keep screen labels here so wording can be updated consistently.
abstract final class AppStrings {
  static const appName = 'Aarav POS';
  static const brandName = 'Aarav';
  static const brandSuffix = 'POS';

  // Authentication
  static const login = 'Login';
  static const emailAddress = 'Email Address';
  static const password = 'Password';
  static const enterEmail = 'Enter email';
  static const enterPassword = 'Enter password';
  static const rememberMe = 'Remember me';
  static const logIn = 'Log In';
  static const pleaseWait = 'Please wait...';
  static const invalidEmail = 'Enter a valid email';
  static const phoneHint = '122-250-333 666';
  static const phoneDialCode = '+01';
  static const selectCountryCode = 'Select country code';
  static const emailHint = 'E.g. abc@gmail.com';
  static const firstNameHint = 'First name';
  static const lastNameHint = 'Last name';

  // Home
  static const refresh = 'Refresh';
  static const logOut = 'Log out';
  static const welcome = 'Welcome';
  static const homePrompt = 'What would you like to do today?';
  static const walkIn = 'Walk In';
  static const getServiceToday = 'Get service today';
  static const bookAppointment = 'Book Appointment';
  static const scheduleNewService = 'Schedule a new service session';

  // Booking flow
  static const chooseProfessional = 'Choose a professional';
  static const chooseService = 'Choose a service First';
  static const bookWithAnyProfessional = 'Book with\nAny professional';
  static const available = 'Available';
  static const chooseServices = 'Choose a services';
  static const superCategory = 'SUPER CATEGORY';
  static const standaloneCategory = 'STANDALONE CATEGORY';
  static const categoryMen = 'Men';
  static const categoryWomen = 'Women';
  static const categoryHair = 'Hair';
  static const categoryNail = 'Nail';
  static const categoryFacial = 'Facial';
  static const categoryWax = 'Wax';
  static String subcategoryCount(int count) => '$count Sub Categories';
  static String serviceCountDescription(int count) =>
      '$count ${count == 1 ? 'Service' : 'Services'}';
  static const addGuestAndServices = 'Add any guest & services?';
  static const addGuest = 'Add Guest';
  static const fullNameRequired = 'Full Name *';
  static const addGuestCta = 'Add a guest';
  static const guestServicesDescription =
      'Their professionals, services, and times';
  static const add = 'Add';
  static const primaryGuest = 'PRIMARY GUEST';
  static const guest = 'Guest';
  static const you = 'You';
  static const addServiceForYou = 'Add another service for you';
  static const addService = 'Add another service';
  static const bookingUpdateFailed =
      'Could not update your booking. Please try again.';
  static const selectDateAndTime = 'Select date and time';
  static const showAll = 'Show All';
  static const continueLabel = 'Continue';
  static const search = 'Search';
  static const clearSearch = 'Clear search';
  static const back = 'Back';
  static const noSearchResults = 'No results found';
  static const minutesUnit = 'min';
  static const haircutPriceRange = '\$40 - \$50';
  static const hairWashPrice = '\$40';
  static const requiredMarker = ' *';
  static const atTime = ' at ';
  static const serviceLineSeparator = ' · ';
  static const dateTimeWeekdayInitials = ['S', 'M', 'T', 'W', 'T', 'F', 'S'];

  // Checkout
  static const shopName = 'Cartel Hair Studio';
  static const shopAddress = '87 Crosby Steet, LOWR New York, NY 10012';
  static const yourOrder = 'Your Order';
  static const stylistTitle = 'Sr. Hair Stylist';
  static const none = 'None';
  static const confirmBooking = 'Confirm Booking';
  static const bookingConfirmed = 'Booking confirmed';
  static const done = 'Done';
  static const paymentMethod = 'Payment method';
  static const yourInformation = 'YOUR INFORMATION';
  static const mobileNumber = 'Mobile Number';
  static const email = 'Email';
  static const firstName = 'First Name';
  static const lastName = 'Last Name';
  static const paymentInPerson = 'Pay in person';
  static const cardPayment = 'Card or bank account';
  static const smsConsent =
      'By providing your mobile number and checking this box, you agree to receive SMS messages from AaravPOS regarding appointment reminders and service updates.';
  static const bookingTermsLead =
      'By booking an appointment you agree to the\n';
  static const termsOfService = 'Terms of Service';
  static const privacyPolicy = 'Privacy Policy';
  static const termsJoiner = ' and the ';
  static const cardChargeToday = 'Your card will be charged today';
  static const customTip = 'Custom';
  static const customTipTitle = 'Custom tip';
  static const cancel = 'Cancel';
  static const apply = 'Apply';
  static const percent = '%';
  static const nameSeparator = ', ';
  static const selectTime = 'Select time';
  static const professionalWith = 'with ';
  static const listSeparator = ' • ';
  static const cancellationPolicy = 'Cancellation Policy';
  static const cancellationDeadline =
      'Free Cancellation until 5:15 AM on Jun 28';
  static const priceBreakdown = 'Price Breakdown';
  static const services = 'Services';
  static const subtotal = 'Subtotal';
  static const tip = 'Tip';
  static const tax = 'Tax';
  static const total = 'Total';
  static const customer = 'Customer';
  static const addTip = 'Add a Tip';
  static const serviceCountUnit = 'services';
  static const guestNumberPrefix = 'GUEST';
  static const am = 'AM';
  static const pm = 'PM';
  static const serviceUnit = 'service(s)';
  static const disabledTimeSlot = '10:30 AM';
  static const proJerryWilson = 'Jerry Wilson';
  static const proMoodyVager = 'Moody Vager';
  static const proTomCurtie = 'Tom Curtie';
  static const proMiracleGeorge = 'Miracle George';
  static const proRogerGouse = 'Roger Gouse';
  static const proMikeWood = 'Mike Wood';
  static const today = 'Today';
  static const tomorrow = 'Tomorrow';
  static const sundayAugust16 = 'Sunday, Aug 16';
  static const sundayAugust21 = 'Sunday, Aug 21';
  static const categoryHairCut = 'Hair Cut';
  static const categoryMassage = 'Massage';
  static const categoryEyebrows = 'Eyebrows';
  static const categoryNails = 'Nails';
  static const basicFacial = 'Basic Facial';
  static const deepCleansingFacial = 'Deep Cleansing Facial';
  static const skinTreatment = 'Skin Treatment';
  static const eyebrowWax = 'Eyebrow Wax';
  static const faceWax = 'Face Wax';
  static const halfArmWax = 'Half Arm Wax';
  static const fullLegWax = 'Full Leg Wax';
  static const haircut = 'Haircut';
  static const haircutAndBeard = 'Haircut & Beard Cut';
  static const beardTrim = 'Beard Trim';
  static const hairTrim = 'Hair Trim';
  static const hairColor = 'Hair Color';
  static const hairWash = 'Hair Wash';
  static const swedishMassage = 'Swedish';
  static const deepTissueMassage = 'Deep Tissue';
  static const headMassage = 'Head Massage';
  static const threading = 'Threading';
  static const waxing = 'Waxing';
  static const tinting = 'Tinting';
  static const manicure = 'Manicure';
  static const pedicure = 'Pedicure';
  static const gelPolish = 'Gel Polish';
  static const duration15Minutes = '15 min';
  static const duration20Minutes = '20 min';
  static const duration30Minutes = '30 min';
  static const duration45Minutes = '45 min';
  static const duration45To60Minutes = '45 - 60 min';
  static const duration60Minutes = '60 min';
  static const months = [
    'January',
    'February',
    'March',
    'April',
    'May',
    'June',
    'July',
    'August',
    'September',
    'October',
    'November',
    'December',
  ];
  static const weekdays = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];

  static String totalAmount(String amount) => '$total $amount';
  static String availableOn(String availability) => '$available\n$availability';
  static String serviceCount(int count) => '$count Services';
  static String guestServiceCount(int count) => '$count $serviceCountUnit';
  static String numberedGuest(int index) => '$guestNumberPrefix $index';
  static String servicesForGuest(int count) => '$count $serviceUnit';
  static String guestCardSummary(
    int services,
    int minutes,
    int professionals,
  ) =>
      '$services ${services == 1 ? 'service' : 'services'} • '
      '$minutes $minutesUnit • '
      '$professionals ${professionals == 1 ? 'professional' : 'professionals'}';
  static String bookingSummary(int services, int minutes) =>
      '$services ${services == 1 ? 'Service' : 'Services'}  •  '
      '$minutes $minutesUnit';
  static String professionalDuration(String name, String duration) =>
      '$professionalWith$name$serviceLineSeparator$duration';
  static String requiredLabel(String label) => '$label$requiredMarker';
  static String ordinalSuffix(int day) => switch (day % 10) {
    1 when day != 11 => 'st',
    2 when day != 12 => 'nd',
    3 when day != 13 => 'rd',
    _ => 'th',
  };
}
