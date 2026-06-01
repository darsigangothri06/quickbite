import 'package:quickbite/core/constants/hive_boxes.dart';
import 'package:quickbite/data/local/hive_storage.dart';
import 'package:quickbite/data/models/restaurant.dart';
import 'package:quickbite/network/in_memory_api_client.dart';

class RestaurantRepository {
  RestaurantRepository(this._apiClient, this._storage);

  final InMemoryApiClient _apiClient;
  final HiveStorage _storage;

  Future<List<Restaurant>> getAll() async {
    try {
      final data = await _apiClient.fetchRestaurants();
      final box = _storage.getBox(HiveBoxes.restaurants);
      await box.clear();
      for (final r in data) {
        await box.put(r.id, r);
      }
      return data;
    } catch (_) {
      final box = _storage.getBox(HiveBoxes.restaurants);
      return box.values.whereType<Restaurant>().toList();
    }
  }

  Future<Restaurant> getById(String id) async {
    try {
      final r = await _apiClient.fetchRestaurant(id);
      final box = _storage.getBox(HiveBoxes.restaurants);
      await box.put(r.id, r);
      return r;
    } catch (_) {
      final box = _storage.getBox(HiveBoxes.restaurants);
      final cached = box.get(id);
      if (cached is Restaurant) return cached;
      rethrow;
    }
  }

  Future<List<Restaurant>> getByCategory(String cuisineType) async {
    final all = await getAll();
    final q = cuisineType.toLowerCase();
    return all
        .where(
          (r) => r.cuisineTypes.any((c) => c.toLowerCase().contains(q)),
        )
        .toList();
  }

  Future<List<Restaurant>> search(String query) async {
    try {
      return await _apiClient.searchRestaurants(query);
    } catch (_) {
      final box = _storage.getBox(HiveBoxes.restaurants);
      final all = box.values.whereType<Restaurant>().toList();
      final q = query.toLowerCase();
      if (q.isEmpty) return all;
      return all
          .where(
            (r) =>
                r.name.toLowerCase().contains(q) ||
                r.cuisineTypes.any((c) => c.toLowerCase().contains(q)),
          )
          .toList();
    }
  }
}
