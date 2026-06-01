import 'package:quickbite/network/in_memory_data_store.dart';

/// Maps each menu category id to the owning restaurant name (in-memory seed data).
Map<String, String> categoryIdToRestaurantName(InMemoryDataStore store) {
  final map = <String, String>{};
  for (final r in store.getRestaurants()) {
    for (final c in store.getMenuCategories(r.id)) {
      map[c.id] = r.name;
    }
  }
  return map;
}

/// Owning restaurant id for a menu category, if present in the in-memory store.
String? restaurantIdForCategory(InMemoryDataStore store, String categoryId) {
  for (final r in store.getRestaurants()) {
    for (final c in store.getMenuCategories(r.id)) {
      if (c.id == categoryId) return r.id;
    }
  }
  return null;
}
