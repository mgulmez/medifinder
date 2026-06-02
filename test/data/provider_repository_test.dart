import 'package:flutter_test/flutter_test.dart';
import 'package:medifinder/app/data/providers/provider_remote_provider.dart';
import 'package:medifinder/app/data/repositories/provider_repository_impl.dart';

void main() {
  group('ProviderRepositoryImpl', () {
    test('başarılı durumda sayfalı model listesi döner', () async {
      final repo = ProviderRepositoryImpl(
        ProviderRemoteProvider(failFirstCall: false),
      );
      final result = await repo.getProviders(page: 0, pageSize: 10);
      expect(result.items, isNotEmpty);
      expect(result.items.length, lessThanOrEqualTo(10));
      expect(result.items.first.id, isNotEmpty);
      // Dummy veri 10'dan fazla kayıt içeriyor; ilk sayfada devamı olmalı.
      expect(result.hasMore, isTrue);
    });

    test('sonraki sayfa farklı kayıtlar döndürür', () async {
      final repo = ProviderRepositoryImpl(
        ProviderRemoteProvider(failFirstCall: false),
      );
      final first = await repo.getProviders(page: 0, pageSize: 10);
      final second = await repo.getProviders(page: 1, pageSize: 10);
      expect(second.items, isNotEmpty);
      expect(first.items.first.id, isNot(second.items.first.id));
    });

    test('ilk çağrı simüle hata fırlatır, retry başarılı olur', () async {
      final repo = ProviderRepositoryImpl(
        ProviderRemoteProvider(failFirstCall: true),
      );
      // İlk çağrı patlamalı (offline senaryosu).
      await expectLater(repo.getProviders(), throwsA(isA<NetworkException>()));
      // İkinci çağrı (retry) başarılı dönmeli.
      final result = await repo.getProviders();
      expect(result.items, isNotEmpty);
    });

    test('getProviderById geçersiz id için null döner', () async {
      final repo = ProviderRepositoryImpl(
        ProviderRemoteProvider(failFirstCall: false),
      );
      expect(await repo.getProviderById('does-not-exist'), isNull);
    });

    test('getProviderById geçerli id için modeli döner', () async {
      final repo = ProviderRepositoryImpl(
        ProviderRemoteProvider(failFirstCall: false),
      );
      final provider = await repo.getProviderById('1');
      expect(provider, isNotNull);
      expect(provider!.id, '1');
    });
  });
}
