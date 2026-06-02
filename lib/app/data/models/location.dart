/// Ülke + şehir sabitleri. Case study için ağır bir coğrafya kaynağı yerine
/// elle tanımlanmış küçük bir liste yetiyor.
class Country {
  const Country({required this.code, required this.name, required this.flag});

  final String code; // ISO benzeri kısa kod (US, TR, GB)
  final String name;
  final String flag; // emoji bayrak

  /// Bu ülkeye ait şehirler.
  List<String> get cities => kCitiesByCountry[code] ?? const [];

  @override
  bool operator ==(Object other) => other is Country && other.code == code;

  @override
  int get hashCode => code.hashCode;
}

/// Filtre ekranında seçilebilecek ülkeler.
const List<Country> kCountries = [
  Country(code: 'US', name: 'United States', flag: '🇺🇸'),
  Country(code: 'TR', name: 'Türkiye', flag: '🇹🇷'),
  Country(code: 'GB', name: 'United Kingdom', flag: '🇬🇧'),
];

/// Ülke koduna göre şehirler. Dummy data ile birebir uyumlu tutuyorum.
const Map<String, List<String>> kCitiesByCountry = {
  'US': ['New York', 'Los Angeles', 'Chicago', 'Houston', 'Phoenix'],
  'TR': ['İstanbul', 'Ankara', 'İzmir', 'Bursa'],
  'GB': ['London', 'Manchester', 'Birmingham'],
};

/// Koddan ülke bulur (eşleşme yoksa null).
Country? countryFromCode(String? code) {
  if (code == null) return null;
  for (final c in kCountries) {
    if (c.code == code) return c;
  }
  return null;
}
