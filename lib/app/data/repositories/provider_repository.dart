import '../models/paginated_result.dart';
import '../models/provider_model.dart';

/// Sağlayıcı verisinin soyut sözleşmesi. Controller bu arayüze bağımlı;
/// böylece testte sahte (fake) bir repository enjekte edebiliyorum.
abstract class ProviderRepository {
  /// Sağlayıcıları sayfa sayfa getirir. [page] 0 tabanlıdır.
  Future<PaginatedResult<ProviderModel>> getProviders({
    int page = 0,
    int pageSize = 10,
  });

  Future<ProviderModel?> getProviderById(String id);
}
