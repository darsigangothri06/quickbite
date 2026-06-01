import 'package:quickbite/data/models/promo_code.dart';
import 'package:quickbite/network/in_memory_api_client.dart';

class PromoRepository {
  PromoRepository(this._apiClient);

  final InMemoryApiClient _apiClient;

  Future<PromoCode?> validate(String code, double cartTotal) =>
      _apiClient.validatePromo(code, cartTotal);
}
