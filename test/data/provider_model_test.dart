import 'package:flutter_test/flutter_test.dart';
import 'package:medifinder/app/data/models/provider_model.dart';
import 'package:medifinder/app/data/models/provider_type.dart';
import 'package:medifinder/app/data/models/specialty.dart';

void main() {
  group('ProviderModel.fromJson', () {
    test('tam veri doğru parse edilir', () {
      final p = ProviderModel.fromJson({
        'id': '1',
        'name': 'Dr. Test',
        'specialty': 'cardiology',
        'city': 'Chicago',
        'rating': 4.5,
        'reviewCount': 10,
      });
      expect(p.id, '1');
      expect(p.name, 'Dr. Test');
      expect(p.specialty, Specialty.cardiology);
      expect(p.rating, 4.5);
      expect(p.reviewCount, 10);
    });

    test('eksik alanlar null kalır, çökmez', () {
      final p = ProviderModel.fromJson({'id': '2'});
      expect(p.id, '2');
      expect(p.name, isNull);
      expect(p.specialty, isNull);
      expect(p.city, isNull);
      expect(p.rating, isNull);
    });

    test('rating int gelirse double e çevrilir', () {
      final p = ProviderModel.fromJson({'id': '3', 'rating': 5});
      expect(p.rating, 5.0);
    });

    test('bilinmeyen branş null a düşer', () {
      final p = ProviderModel.fromJson({'id': '4', 'specialty': 'astrology'});
      expect(p.specialty, isNull);
    });

    test('tür eksikse doctor a düşer', () {
      final p = ProviderModel.fromJson({'id': '6'});
      expect(p.type, ProviderType.doctor);
    });

    test('geçerli tür parse edilir', () {
      final p = ProviderModel.fromJson({'id': '7', 'type': 'hospital'});
      expect(p.type, ProviderType.hospital);
    });

    test('bilinmeyen tür doctor a düşer', () {
      final p = ProviderModel.fromJson({'id': '8', 'type': 'spaceship'});
      expect(p.type, ProviderType.doctor);
    });

    test('toJson -> fromJson tur atışı tutarlı', () {
      const original = ProviderModel(
        id: '5',
        type: ProviderType.clinic,
        name: 'Dr. Round',
        specialty: Specialty.neurology,
        rating: 4.2,
      );
      final copy = ProviderModel.fromJson(original.toJson());
      expect(copy.id, original.id);
      expect(copy.type, original.type);
      expect(copy.name, original.name);
      expect(copy.specialty, original.specialty);
      expect(copy.rating, original.rating);
    });
  });
}
