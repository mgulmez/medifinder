import 'location.dart';
import 'provider_model.dart';
import 'provider_type.dart';
import 'specialty.dart';

/// Filtre ekranında seçilen kriterleri taşır ve listeye uygular.
///
/// `apply()` saf (pure) bir fonksiyon; hem controller'da kullanıyorum hem de
/// doğrudan unit test edebiliyorum. Arama metnini bilerek buraya koymadım —
/// "N Doktoru Göster" sayacının sadece filtreleri yansıtmasını istiyorum.
class ProviderFilter {
  const ProviderFilter({
    this.country,
    this.cities = const {},
    this.specialty,
    this.type,
  });

  final Country? country;
  final Set<String> cities;
  final Specialty? specialty;
  final ProviderType? type;

  /// Hiçbir kriter seçili değil mi?
  bool get isEmpty =>
      country == null && cities.isEmpty && specialty == null && type == null;

  /// Verilen listeyi seçili kriterlere göre süzer.
  List<ProviderModel> apply(List<ProviderModel> all) {
    return all.where((p) {
      if (country != null && p.countryCode != country!.code) return false;
      if (cities.isNotEmpty && (p.city == null || !cities.contains(p.city))) {
        return false;
      }
      if (specialty != null && p.specialty != specialty) return false;
      if (type != null && p.type != type) return false;
      return true;
    }).toList();
  }

  /// Süzülmüş kayıt sayısı — filtre butonundaki canlı sayaç için.
  int count(List<ProviderModel> all) => apply(all).length;

  ProviderFilter copyWith({
    Country? country,
    Set<String>? cities,
    Specialty? specialty,
    ProviderType? type,
    bool clearCountry = false,
    bool clearSpecialty = false,
    bool clearType = false,
  }) {
    return ProviderFilter(
      country: clearCountry ? null : (country ?? this.country),
      cities: cities ?? this.cities,
      specialty: clearSpecialty ? null : (specialty ?? this.specialty),
      type: clearType ? null : (type ?? this.type),
    );
  }

  /// Reset için boş filtre.
  factory ProviderFilter.cleared() => const ProviderFilter();

  @override
  bool operator ==(Object other) =>
      other is ProviderFilter &&
      other.country == country &&
      other.specialty == specialty &&
      other.type == type &&
      other.cities.length == cities.length &&
      other.cities.containsAll(cities);

  @override
  int get hashCode =>
      Object.hash(country, specialty, type, Object.hashAllUnordered(cities));
}
