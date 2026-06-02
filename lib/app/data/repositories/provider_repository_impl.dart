import '../models/paginated_result.dart';
import '../models/provider_model.dart';
import '../providers/provider_remote_provider.dart';
import 'provider_repository.dart';

/// [ProviderRepository] varsayılan implementasyonu.
///
/// Görevi net: uzak kaynaktan gelen ham JSON'u domain modeline çevirmek.
/// Hata sarmalamayı da burada yapıyorum ki üst katman tek tip hata görsün.
class ProviderRepositoryImpl implements ProviderRepository {
  ProviderRepositoryImpl(this._remote);

  final ProviderRemoteProvider _remote;

  @override
  Future<PaginatedResult<ProviderModel>> getProviders({
    int page = 0,
    int pageSize = 10,
  }) async {
    final raw = await _remote.fetchProviders(page: page, pageSize: pageSize);
    return PaginatedResult(
      items: raw.items.map(ProviderModel.fromJson).toList(),
      hasMore: raw.hasMore,
    );
  }

  @override
  Future<ProviderModel?> getProviderById(String id) async {
    final json = await _remote.fetchProviderById(id);
    if (json == null) return null;
    return ProviderModel.fromJson(json);
  }
}
