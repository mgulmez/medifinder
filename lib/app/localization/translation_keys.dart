/// Çeviri anahtarları. String literal yerine bu sabitleri kullanın:
/// `Text(TranslationKeys.appName.tr)`
abstract class TranslationKeys {
  // Genel
  static const String appName = 'app_name';

  // Provider List ekranı
  static const String findYourSpecialist = 'find_your_specialist';
  static const String searchHint = 'search_hint';
  static const String allSpecialties = 'all_specialties';
  static const String reviews = 'reviews'; // @count paramlı
  static const String bookNow = 'book_now';
  static const String nextAvail = 'next_avail'; // @day paramlı
  static const String loadMoreProviders = 'load_more_providers';

  // Profil / Ayarlar ekranı
  static const String profile = 'profile';
  static const String appearance = 'appearance';
  static const String language = 'language';
  static const String themeSystem = 'theme_system';
  static const String themeLight = 'theme_light';
  static const String themeDark = 'theme_dark';

  // Alt navigasyon (görsel)
  static const String navFindDoctors = 'nav_find_doctors';
  static const String navAppointments = 'nav_appointments';
  static const String navRecords = 'nav_records';
  static const String navProfile = 'nav_profile';

  // Filter ekranı
  static const String filters = 'filters';
  static const String reset = 'reset';
  static const String country = 'country';
  static const String city = 'city';
  static const String specialty = 'specialty';
  static const String search = 'search';
  static const String viewAll = 'view_all';
  static const String showNDoctors = 'show_n_doctors'; // @count paramlı

  // Provider Detail ekranı
  static const String providerDetail = 'provider_detail';
  static const String aboutTheProvider = 'about_the_provider';
  static const String clinicLocationContact = 'clinic_location_contact';
  static const String reviewsShort = 'reviews_short'; // "@count+ Reviews"
  static const String yearsExp = 'years_exp';
  static const String patients = 'patients';
  static const String bookAppointment = 'book_appointment';
  static const String bookingComingSoon = 'booking_coming_soon';

  // Sağlayıcı türleri
  static const String providerType = 'provider_type';
  static const String providerTypeDoctor = 'provider_type_doctor';
  static const String providerTypeClinic = 'provider_type_clinic';
  static const String providerTypeHospital = 'provider_type_hospital';
  static const String providerTypePharmacy = 'provider_type_pharmacy';
  static const String providerTypeLaboratory = 'provider_type_laboratory';

  // Branşlar
  static const String specialtyCardiology = 'specialty_cardiology';
  static const String specialtyOrthopedics = 'specialty_orthopedics';
  static const String specialtyPediatrics = 'specialty_pediatrics';
  static const String specialtyDermatology = 'specialty_dermatology';
  static const String specialtyDental = 'specialty_dental';
  static const String specialtyNeurology = 'specialty_neurology';
  static const String specialtyOptometry = 'specialty_optometry';

  // Durum (state) mesajları
  static const String noProvidersFound = 'no_providers_found';
  static const String noProvidersHint = 'no_providers_hint';
  static const String somethingWentWrong = 'something_went_wrong';
  static const String offlineMessage = 'offline_message';
  static const String retry = 'retry';

  // Eksik veri yedekleri
  static const String unknownProvider = 'unknown_provider';
}
