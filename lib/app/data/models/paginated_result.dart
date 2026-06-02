/// Sayfalı (paged) veri taşımak için basit, jenerik bir taşıyıcı.
///
/// Hem uzak kaynak ham JSON sayfasını (`PaginatedResult<Map>`) hem de
/// repository'nin domain modeli sayfasını (`PaginatedResult<ProviderModel>`)
/// aynı tipte temsil edebilmem için jenerik tuttum. `hasMore`, "Daha Fazla
/// Göster" butonunun gösterilip gösterilmeyeceğine doğrudan karar veriyor.
class PaginatedResult<T> {
  const PaginatedResult({required this.items, required this.hasMore});

  final List<T> items;

  /// Bu sayfadan sonra çekilebilecek başka kayıt var mı?
  final bool hasMore;
}
