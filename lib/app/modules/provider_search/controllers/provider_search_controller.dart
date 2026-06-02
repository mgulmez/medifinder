import 'package:get/get.dart';

import '../../../data/models/location.dart';
import '../../../data/models/provider_filter.dart';
import '../../../data/models/provider_model.dart';
import '../../../data/models/provider_type.dart';
import '../../../data/models/specialty.dart';
import '../../../data/repositories/provider_repository.dart';

/// Ekranların içinde bulunduğu durum. Loading/empty/error/loaded'ı tek enum'da
/// tutmak, view tarafında temiz bir `switch` yazmamı sağlıyor.
enum ViewState { loading, loaded, empty, error }

/// Liste + Filtre ekranlarının ortak controller'ı.
///
/// İki ekranın tek instance'ı paylaşmasını istiyorum çünkü Filtre ekranındaki
/// "N Doktoru Göster" sayacı, Liste'nin yüklediği aynı veri setine bakıyor.
/// Filtreyi doğrudan değil de bir "taslak" (draft) üzerinden düzenliyorum;
/// kullanıcı "Göster"e basınca taslağı uyguluyorum. Böylece tek doğruluk
/// kaynağı korunuyor ve route'lar arası veri taşımak zorunda kalmıyorum.
class ProviderSearchController extends GetxController {
  ProviderSearchController(this._repository);

  final ProviderRepository _repository;

  /// Bir sayfada kaç kayıt çekileceği. "Daha Fazla Göster" her basışta bu
  /// kadar yeni kayıt getiriyor.
  static const int pageSize = 10;

  final Rx<ViewState> state = ViewState.loading.obs;
  final RxString errorMessage = ''.obs;

  final RxList<ProviderModel> _all = <ProviderModel>[].obs;
  final RxString query = ''.obs;

  /// Şu ana kadar çekilmiş son sayfa (0 tabanlı).
  int _page = 0;

  /// Kaynakta çekilecek başka kayıt var mı? "Daha Fazla Göster" butonunun
  /// görünürlüğünü bu belirliyor.
  final RxBool hasMore = false.obs;

  /// Sonraki sayfa çekilirken butona spinner koymak için.
  final RxBool isLoadingMore = false.obs;

  /// Uygulanmış (commit edilmiş) filtre.
  final Rx<ProviderFilter> filter = ProviderFilter.cleared().obs;

  /// Filtre ekranı açıkken düzenlenen geçici kopya.
  final Rx<ProviderFilter> draftFilter = ProviderFilter.cleared().obs;

  @override
  void onInit() {
    super.onInit();
    fetch();
  }

  /// İlk sayfayı çeker ve sayfalama durumunu sıfırlar.
  Future<void> fetch() async {
    state.value = ViewState.loading;
    try {
      final result = await _repository.getProviders(page: 0, pageSize: pageSize);
      _page = 0;
      _all.assignAll(result.items);
      hasMore.value = result.hasMore;
      _recomputeState();
    } catch (e) {
      errorMessage.value = e.toString();
      state.value = ViewState.error;
    }
  }

  /// "Daha Fazla Göster" — sonraki sayfayı çekip mevcut listeye ekler.
  /// Zaten yükleniyorsa veya çekilecek kayıt kalmadıysa hiçbir şey yapmaz.
  Future<void> loadMore() async {
    if (isLoadingMore.value || !hasMore.value) return;
    isLoadingMore.value = true;
    try {
      final next = _page + 1;
      final result =
          await _repository.getProviders(page: next, pageSize: pageSize);
      _all.addAll(result.items);
      _page = next;
      hasMore.value = result.hasMore;
    } catch (_) {
      // Sayfa çekme hatasında hasMore'u koruyorum; kullanıcı butona tekrar
      // basarak yeniden deneyebilir (ilk yükleme hatasından farklı olarak
      // tüm ekranı error state'e düşürmüyorum).
    } finally {
      isLoadingMore.value = false;
    }
  }

  /// ErrorState'in "Tekrar Dene" butonu buraya bağlı.
  Future<void> retry() => fetch();

  /// Filtre + arama uygulanmış son liste. View bunu `Obx` içinde okuyor.
  List<ProviderModel> get filteredProviders {
    var result = filter.value.apply(_all);
    final q = query.value.trim().toLowerCase();
    if (q.isNotEmpty) {
      result = result.where((p) {
        final name = p.name?.toLowerCase() ?? '';
        final spec = p.specialty?.labelKey.tr.toLowerCase() ?? '';
        final type = p.type.labelKey.tr.toLowerCase();
        return name.contains(q) || spec.contains(q) || type.contains(q);
      }).toList();
    }
    return result;
  }

  /// Yatay branş çiplerinin kaynağı (All Specialties + tüm branşlar).
  List<Specialty> get allSpecialties => Specialty.values;

  /// Filtre ekranındaki sağlayıcı türü grid'inin kaynağı.
  List<ProviderType> get allProviderTypes => ProviderType.values;

  /// Liste boş mu, yüklendi mi state'ini sonuca göre belirler.
  void _recomputeState() {
    if (_all.isEmpty) {
      state.value = ViewState.empty;
    } else {
      state.value = ViewState.loaded;
    }
  }

  // --- Arama -------------------------------------------------------------

  void onSearchChanged(String value) => query.value = value;

  void clearSearch() => query.value = '';

  // --- Hızlı branş çipi (liste ekranı) -----------------------------------

  /// Liste üstündeki yatay çiplerden branş seçimi. Aynı çipe basınca temizler.
  void selectQuickSpecialty(Specialty? specialty) {
    filter.value = filter.value.copyWith(
      specialty: specialty,
      clearSpecialty: specialty == null,
    );
    filter.refresh();
  }

  bool isQuickSpecialtySelected(Specialty? specialty) =>
      filter.value.specialty == specialty;

  // --- Filtre taslağı (filtre ekranı) ------------------------------------

  /// Filtre ekranı açılmadan önce mevcut filtreyi taslağa kopyalıyorum.
  void openFilterDraft() {
    draftFilter.value = filter.value.copyWith();
  }

  void setDraftCountry(Country? country) {
    // Ülke değişince o ülkede olmayan şehir seçimlerini düşürüyorum.
    final validCities = country == null
        ? draftFilter.value.cities
        : draftFilter.value.cities
            .where((c) => country.cities.contains(c))
            .toSet();
    draftFilter.value = draftFilter.value.copyWith(
      country: country,
      clearCountry: country == null,
      cities: validCities,
    );
  }

  void toggleDraftCity(String city) {
    final cities = Set<String>.from(draftFilter.value.cities);
    if (!cities.add(city)) cities.remove(city);
    draftFilter.value = draftFilter.value.copyWith(cities: cities);
  }

  void setDraftSpecialty(Specialty? specialty) {
    final isSame = draftFilter.value.specialty == specialty;
    draftFilter.value = draftFilter.value.copyWith(
      specialty: isSame ? null : specialty,
      clearSpecialty: isSame || specialty == null,
    );
  }

  /// Tür grid'inden seçim. Aynı türe tekrar basınca seçim kalkar.
  void setDraftType(ProviderType? type) {
    final isSame = draftFilter.value.type == type;
    draftFilter.value = draftFilter.value.copyWith(
      type: isSame ? null : type,
      clearType: isSame || type == null,
    );
  }

  bool isDraftCitySelected(String city) => draftFilter.value.cities.contains(city);
  bool isDraftSpecialtySelected(Specialty s) => draftFilter.value.specialty == s;
  bool isDraftTypeSelected(ProviderType t) => draftFilter.value.type == t;

  /// Filtre butonundaki canlı sayaç (sadece filtreleri yansıtır, aramayı değil).
  int get draftCount => draftFilter.value.count(_all);

  /// Taslağı uygulayıp filtre ekranını kapatır.
  void applyDraft() {
    filter.value = draftFilter.value.copyWith();
    filter.refresh();
    Get.back();
  }

  /// "Sıfırla" — taslağı temizler.
  void resetDraft() => draftFilter.value = ProviderFilter.cleared();
}
