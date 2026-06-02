import 'package:flutter_test/flutter_test.dart';
import 'package:medifinder/app/data/models/location.dart';
import 'package:medifinder/app/data/models/provider_filter.dart';
import 'package:medifinder/app/data/models/provider_model.dart';
import 'package:medifinder/app/data/models/provider_type.dart';
import 'package:medifinder/app/data/models/specialty.dart';

void main() {
  // Filtreleme mantığının kalbi burası; saf fonksiyon olduğu için doğrudan test ediyorum.
  final providers = [
    const ProviderModel(
        id: '1', specialty: Specialty.cardiology, city: 'Chicago', countryCode: 'US'),
    const ProviderModel(
        id: '2', specialty: Specialty.pediatrics, city: 'Houston', countryCode: 'US'),
    const ProviderModel(
        id: '3', specialty: Specialty.dermatology, city: 'İstanbul', countryCode: 'TR'),
    const ProviderModel(id: '4', specialty: Specialty.cardiology, countryCode: 'TR'),
  ];

  final turkey = countryFromCode('TR')!;

  group('ProviderFilter.apply', () {
    test('boş filtre hepsini döndürür', () {
      expect(ProviderFilter.cleared().apply(providers).length, 4);
      expect(ProviderFilter.cleared().isEmpty, isTrue);
    });

    test('ülkeye göre süzer', () {
      final filter = ProviderFilter(country: turkey);
      final result = filter.apply(providers);
      expect(result.map((p) => p.id), containsAll(['3', '4']));
      expect(result.length, 2);
    });

    test('şehre göre süzer', () {
      const filter = ProviderFilter(cities: {'Chicago'});
      expect(filter.apply(providers).single.id, '1');
    });

    test('branşa göre süzer', () {
      const filter = ProviderFilter(specialty: Specialty.cardiology);
      expect(filter.apply(providers).map((p) => p.id), containsAll(['1', '4']));
    });

    test('ülke + branş birlikte', () {
      final filter = ProviderFilter(country: turkey, specialty: Specialty.cardiology);
      expect(filter.apply(providers).single.id, '4');
    });

    test('türe göre süzer', () {
      final typed = [
        const ProviderModel(id: 'a', type: ProviderType.hospital),
        const ProviderModel(id: 'b', type: ProviderType.clinic),
        const ProviderModel(id: 'c'), // tür verilmedi -> doctor
      ];
      const hospital = ProviderFilter(type: ProviderType.hospital);
      expect(hospital.apply(typed).single.id, 'a');
      const doctor = ProviderFilter(type: ProviderType.doctor);
      expect(doctor.apply(typed).single.id, 'c');
    });

    test('şehri null olan kayıt şehir filtresinde elenir', () {
      const filter = ProviderFilter(cities: {'İstanbul'});
      // id '4' şehri null olduğu için gelmemeli.
      expect(filter.apply(providers).map((p) => p.id), ['3']);
    });

    test('count, apply uzunluğuyla aynı', () {
      final filter = ProviderFilter(country: turkey);
      expect(filter.count(providers), filter.apply(providers).length);
    });
  });
}
