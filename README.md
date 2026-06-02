# MediFinder

Provider (doktor / klinik / hastane) arama akışının küçük bir versiyonu:
**Provider List → Filter → Provider Detail**. Tasarımlar Google Stitch'ten
alınıp Flutter'a uyarlandı.

## Ekranlar

1. **Provider List** — arama alanı, yatay branş çipleri ve sağlayıcı kartları
   (ad, branş, şehir, puan, müsaitlik). Kart → detay.
2. **Filter** — Ülke, Şehir (çoklu) ve Branş filtreleri; alttaki buton canlı
   sonuç sayısını gösterir ("N Doktoru Göster"). Reset filtreleri temizler.
3. **Provider Detail** — temel profil, istatistik bento'su (puan / tecrübe /
   hasta), biyografi ve iletişim/konum bilgileri.

## Çalıştırma

```bash
flutter pub get
flutter run
flutter test        # 27 test
flutter analyze
```

> Not: İlk açılışta veri kaynağı **bilerek** bir kez hata fırlatır; böylece
> error → "Tekrar Dene" → loaded akışı kod değiştirmeden görülebiliyor.

## Mimari

Proje GetX tabanlı, modüler bir yapı kullanıyor:

```
lib/app/
  core/         # tema, renkler, format yardımcıları
  data/         # models, providers (mock kaynak), repositories
  localization/ # GetX Translations (TR / EN)
  modules/
    provider_search/
      bindings/      # DI (GetX Bindings)
      controllers/   # iş mantığı
      views/         # 3 ekran
      widgets/       # ekrana özel + yeniden kullanılabilir widget'lar
  states/            # loading / empty / error (uygulama geneli)
  routes/            # GetX route tablosu
```

**Katmanlar:** `RemoteProvider (mock JSON)` → `Repository (json→model, hata
sarmalama)` → `Controller (Rx state)` → `View (Obx)`. Controller somut sınıfa
değil `ProviderRepository` arayüzüne bağımlı; bu sayede testte sahte repository
enjekte edilebiliyor.

## State yönetimi

- **GetX reactive (`Rx`/`Obx`)** kullanılıyor.
- **Tek paylaşılan `ProviderSearchController`** Liste + Filtre ekranlarının
  ortağı. Filtre ekranındaki canlı sayaç, Liste'nin yüklediği aynı veri setine
  baktığı için tek doğruluk kaynağı tutmak istedim.
- **Draft (taslak) filtre deseni:** Filtre ekranı, commit edilmiş filtrenin bir
  kopyasını düzenler; kullanıcı "Göster"e basınca taslak uygulanır. Böylece
  route'lar arası veri taşımaya gerek kalmıyor.
- **`ViewState { loading, loaded, empty, error }`** enum'u ile view tarafında
  tek bir `switch`; loading/empty/error/retry durumları net ayrışıyor.
- Detay ekranı ayrı, hafif bir `ProviderDetailController` ile çalışır ve modeli
  `Get.arguments` üzerinden alır.

## Önemli teknik kararlar

- **Eksik veri yönetimi:** `id` dışındaki tüm model alanları nullable. Görüntü
  formatlaması/yedekleri tek noktada (`core/utils/format_utils.dart`): puan yoksa
  "—", isim yoksa "Bilinmeyen Sağlayıcı", şehir/biyografi/iletişim alanları
  yoksa ilgili satır/kart gizleniyor. Dummy data'da bazı kayıtlar bilerek eksik
  bırakıldı ki bu davranış gerçekten test edilebilsin.
- **Loading / Empty / Error:** Uygulama geneli yeniden kullanılabilir widget'lar
  (`LoadingSkeleton` shimmer iskeleti, `EmptyState`, `ErrorState` + Retry).
- **Offline / Retry:** Mock kaynak ilk istekte `NetworkException` fırlatır,
  retry'da başarıyla döner. `ErrorState` "Tekrar Dene" butonu controller'ın
  `retry()`'ını çağırır.
- **Yeniden kullanılabilirlik:** `RatingStars`, `SearchField`, `InfoCard`,
  `ProviderAvatar` ve state widget'ları birden çok yerde kullanılıyor. Branş
  etiket + ikonları tek bir `Specialty` enum'undan besleniyor (liste çipi,
  filtre grid'i ve detay aynı kaynağı paylaşıyor).
- **Lokalizasyon:** Tüm metinler GetX `Translations` ile TR/EN. UI string'leri
  `TranslationKeys` sabitleri üzerinden.
- **Tema:** `google_fonts` ile Plus Jakarta Sans (başlık) + Inter (gövde);
  renkler `AppColors` + `AppTheme`.

## Testler (bonus)

```
test/
  data/        provider_filter / provider_model / provider_repository
  controllers/ provider_search_controller (loading→loaded, arama, error→retry)
  widgets/     provider_card (render + eksik veri + tap), error_state (retry)
```

Filtreleme saf fonksiyon olarak (`ProviderFilter.apply`) doğrudan test ediliyor;
controller sahte repository ile ağdan izole ediliyor.
