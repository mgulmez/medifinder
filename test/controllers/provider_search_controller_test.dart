import 'package:flutter_test/flutter_test.dart';
import 'package:medifinder/app/data/models/paginated_result.dart';
import 'package:medifinder/app/data/models/provider_model.dart';
import 'package:medifinder/app/data/models/specialty.dart';
import 'package:medifinder/app/data/repositories/provider_repository.dart';
import 'package:medifinder/app/modules/provider_search/controllers/provider_search_controller.dart';

/// Controller'ı gerçek ağdan izole etmek için elle yazdığım sahte repository.
/// Verilen listeyi gerçek bir API gibi `page`/`pageSize` ile dilimliyor.
class _FakeRepository implements ProviderRepository {
  _FakeRepository({this.providers = const [], this.shouldThrow = false});

  List<ProviderModel> providers;
  bool shouldThrow;

  @override
  Future<PaginatedResult<ProviderModel>> getProviders({
    int page = 0,
    int pageSize = 10,
  }) async {
    if (shouldThrow) throw Exception('offline');
    final start = page * pageSize;
    if (start >= providers.length) {
      return const PaginatedResult(items: [], hasMore: false);
    }
    final end = (start + pageSize).clamp(0, providers.length);
    return PaginatedResult(
      items: providers.sublist(start, end),
      hasMore: end < providers.length,
    );
  }

  @override
  Future<ProviderModel?> getProviderById(String id) async => null;
}

void main() {
  final sample = [
    const ProviderModel(id: '1', name: 'Dr. James Sterling', specialty: Specialty.orthopedics),
    const ProviderModel(id: '2', name: 'Dr. Sarah Chen', specialty: Specialty.cardiology),
  ];

  test('başarılı yüklemede state loaded olur', () async {
    final controller = ProviderSearchController(_FakeRepository(providers: sample));
    await controller.fetch();
    expect(controller.state.value, ViewState.loaded);
    expect(controller.filteredProviders.length, 2);
  });

  test('boş listede state empty olur', () async {
    final controller = ProviderSearchController(_FakeRepository(providers: const []));
    await controller.fetch();
    expect(controller.state.value, ViewState.empty);
  });

  test('arama sonuçları isme göre daraltır', () async {
    final controller = ProviderSearchController(_FakeRepository(providers: sample));
    await controller.fetch();
    controller.onSearchChanged('sarah');
    expect(controller.filteredProviders.single.id, '2');
  });

  test('hata durumunda state error, retry sonrası loaded olur', () async {
    final repo = _FakeRepository(shouldThrow: true);
    final controller = ProviderSearchController(repo);
    await controller.fetch();
    expect(controller.state.value, ViewState.error);

    // "Tekrar Dene" senaryosu: kaynak artık veriyi döndürüyor.
    repo
      ..shouldThrow = false
      ..providers = sample;
    await controller.retry();
    expect(controller.state.value, ViewState.loaded);
    expect(controller.filteredProviders.length, 2);
  });

  test('hızlı branş seçimi filtreyi uygular', () async {
    final controller = ProviderSearchController(_FakeRepository(providers: sample));
    await controller.fetch();
    controller.selectQuickSpecialty(Specialty.cardiology);
    expect(controller.filteredProviders.single.id, '2');
    // Aynı çipe tekrar basınca temizlenir.
    controller.selectQuickSpecialty(null);
    expect(controller.filteredProviders.length, 2);
  });

  test('taslak filtre uygulanmadan commit edilmez', () async {
    final controller = ProviderSearchController(_FakeRepository(providers: sample));
    await controller.fetch();
    controller.openFilterDraft();
    controller.setDraftSpecialty(Specialty.cardiology);
    // Henüz applyDraft çağrılmadı; commit edilmiş filtre boş kalmalı.
    expect(controller.filteredProviders.length, 2);
    expect(controller.draftCount, 1);
  });

  // --- Sayfalama ---------------------------------------------------------

  /// 25 kayıtlık deterministik bir veri seti üretir.
  List<ProviderModel> manyProviders(int count) => List.generate(
        count,
        (i) => ProviderModel(id: '$i', name: 'Dr. $i', specialty: Specialty.cardiology),
      );

  test('ilk fetch sadece ilk sayfayı yükler ve hasMore true olur', () async {
    final controller =
        ProviderSearchController(_FakeRepository(providers: manyProviders(25)));
    await controller.fetch();
    expect(controller.filteredProviders.length, ProviderSearchController.pageSize);
    expect(controller.hasMore.value, isTrue);
  });

  test('loadMore sonraki sayfayı mevcut listeye ekler', () async {
    final controller =
        ProviderSearchController(_FakeRepository(providers: manyProviders(25)));
    await controller.fetch();
    await controller.loadMore();
    expect(controller.filteredProviders.length, 20);
    expect(controller.hasMore.value, isTrue);

    // Son (eksik) sayfa: 25 - 20 = 5 kayıt, sonrası kalmadığı için hasMore false.
    await controller.loadMore();
    expect(controller.filteredProviders.length, 25);
    expect(controller.hasMore.value, isFalse);
  });

  test('tüm kayıtlar tek sayfaya sığarsa hasMore false olur', () async {
    final controller =
        ProviderSearchController(_FakeRepository(providers: manyProviders(7)));
    await controller.fetch();
    expect(controller.hasMore.value, isFalse);
    expect(controller.filteredProviders.length, 7);
  });

  test('kayıt kalmadığında loadMore listeyi değiştirmez', () async {
    final controller =
        ProviderSearchController(_FakeRepository(providers: manyProviders(7)));
    await controller.fetch();
    await controller.loadMore();
    expect(controller.filteredProviders.length, 7);
  });
}
