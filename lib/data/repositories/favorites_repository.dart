import 'package:quickbite/core/constants/hive_boxes.dart';
import 'package:quickbite/data/local/hive_storage.dart';

class FavoritesRepository {
  FavoritesRepository(this._storage);

  final HiveStorage _storage;

  List<String> getAll() {
    final box = _storage.getBox(HiveBoxes.favorites);
    final ids = box.keys.map((k) => k.toString()).toList()..sort();
    return ids;
  }

  bool isFavorite(String restaurantId) {
    final box = _storage.getBox(HiveBoxes.favorites);
    return box.containsKey(restaurantId);
  }

  Future<void> toggle(String restaurantId) async {
    final box = _storage.getBox(HiveBoxes.favorites);
    if (box.containsKey(restaurantId)) {
      await box.delete(restaurantId);
    } else {
      await box.put(restaurantId, true);
    }
  }
}
