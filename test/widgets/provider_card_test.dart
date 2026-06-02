import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:medifinder/app/data/models/provider_model.dart';
import 'package:medifinder/app/data/models/specialty.dart';
import 'package:medifinder/app/modules/provider_search/widgets/provider_card.dart';

import 'test_helpers.dart';

void main() {
  testWidgets('kartta isim, branş, şehir ve puan görünür', (tester) async {
    const provider = ProviderModel(
      id: '1',
      name: 'Dr. Sarah Chen',
      specialty: Specialty.cardiology,
      city: 'Chicago',
      countryCode: 'US',
      rating: 4.8,
      reviewCount: 89,
      isAvailable: true,
    );

    await tester.pumpWidget(wrapForTest(const ProviderCard(provider: provider)));

    expect(find.text('Dr. Sarah Chen'), findsOneWidget);
    expect(find.text('Cardiology'), findsOneWidget);
    expect(find.text('Chicago'), findsOneWidget);
    expect(find.text('4.8'), findsOneWidget);
  });

  testWidgets('eksik isim "Unknown Provider", eksik puan "—" gösterir',
      (tester) async {
    const provider = ProviderModel(id: '2'); // tüm alanlar null

    await tester.pumpWidget(wrapForTest(const ProviderCard(provider: provider)));

    expect(find.text('Unknown Provider'), findsOneWidget);
    expect(find.text('—'), findsOneWidget); // puan yer tutucusu
  });

  testWidgets('karta dokununca onTap tetiklenir', (tester) async {
    var tapped = false;
    const provider = ProviderModel(id: '3', name: 'Dr. Tap', isAvailable: true);

    await tester.pumpWidget(
      wrapForTest(ProviderCard(provider: provider, onTap: () => tapped = true)),
    );

    await tester.tap(find.byType(InkWell).first);
    expect(tapped, isTrue);
  });
}
