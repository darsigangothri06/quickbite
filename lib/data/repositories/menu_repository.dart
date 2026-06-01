import 'package:quickbite/core/constants/hive_boxes.dart';
import 'package:quickbite/data/local/hive_storage.dart';
import 'package:quickbite/data/models/menu_category.dart';
import 'package:quickbite/data/models/menu_item.dart';
import 'package:quickbite/network/in_memory_api_client.dart';

class MenuRepository {
  MenuRepository(this._apiClient, this._storage);

  final InMemoryApiClient _apiClient;
  final HiveStorage _storage;

  Future<List<MenuCategory>> getCategories(String restaurantId) async {
    try {
      final data = await _apiClient.fetchMenuCategories(restaurantId);
      final box = _storage.getBox(HiveBoxes.menuCategories);
      final keysToRemove = <dynamic>[];
      for (final key in box.keys) {
        final c = box.get(key);
        if (c is MenuCategory && c.restaurantId == restaurantId) {
          keysToRemove.add(key);
        }
      }
      for (final k in keysToRemove) {
        await box.delete(k);
      }
      for (final c in data) {
        await box.put(c.id, c);
      }
      return _sortCategories(data);
    } catch (_) {
      final box = _storage.getBox(HiveBoxes.menuCategories);
      final list = box.values
          .whereType<MenuCategory>()
          .where((c) => c.restaurantId == restaurantId)
          .toList();
      return _sortCategories(list);
    }
  }

  Future<List<MenuItem>> getItems(String categoryId) async {
    try {
      final data = await _apiClient.fetchMenuItems(categoryId);
      final box = _storage.getBox(HiveBoxes.menuItems);
      final keysToRemove = <dynamic>[];
      for (final key in box.keys) {
        final i = box.get(key);
        if (i is MenuItem && i.categoryId == categoryId) {
          keysToRemove.add(key);
        }
      }
      for (final k in keysToRemove) {
        await box.delete(k);
      }
      for (final item in data) {
        await box.put(item.id, item);
      }
      return data;
    } catch (_) {
      final box = _storage.getBox(HiveBoxes.menuItems);
      return box.values
          .whereType<MenuItem>()
          .where((i) => i.categoryId == categoryId)
          .toList();
    }
  }

  MenuItem? getItem(String id) {
    final box = _storage.getBox(HiveBoxes.menuItems);
    final v = box.get(id);
    return v is MenuItem ? v : null;
  }

  List<MenuCategory> _sortCategories(List<MenuCategory> list) =>
      [...list]..sort((a, b) => a.sortOrder.compareTo(b.sortOrder));
}
