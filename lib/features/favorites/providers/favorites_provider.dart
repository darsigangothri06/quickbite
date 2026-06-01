import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:quickbite/data/models/restaurant.dart';
import 'package:quickbite/providers/app_providers.dart';

class FavoritesNotifier extends AutoDisposeAsyncNotifier<List<Restaurant>> {
  Future<List<Restaurant>> _fetch() async {
    final fav = ref.read(favoritesRepositoryProvider);
    final repo = ref.read(restaurantRepositoryProvider);
    final ids = fav.getAll();
    final restaurants = <Restaurant>[];
    for (final id in ids) {
      try {
        restaurants.add(await repo.getById(id));
      } catch (_) {
        continue;
      }
    }
    return restaurants;
  }

  @override
  Future<List<Restaurant>> build() => _fetch();

  Future<void> toggle(String restaurantId) async {
    await ref.read(favoritesRepositoryProvider).toggle(restaurantId);
    state = await AsyncValue.guard(() => _fetch());
  }

  Future<void> refreshList() async {
    state = const AsyncValue.loading();
    state = await AsyncValue.guard(() => _fetch());
  }
}

final favoritesProvider =
    AsyncNotifierProvider.autoDispose<FavoritesNotifier, List<Restaurant>>(
  FavoritesNotifier.new,
);
