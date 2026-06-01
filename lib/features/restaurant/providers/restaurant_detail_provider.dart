import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quickbite/data/models/menu_category.dart';
import 'package:quickbite/data/models/menu_item.dart';
import 'package:quickbite/data/models/restaurant.dart';
import 'package:quickbite/providers/app_providers.dart';

class RestaurantDetailState {
  final Restaurant restaurant;
  final List<MenuCategory> categories;
  final Map<String, List<MenuItem>> itemsByCategory;

  const RestaurantDetailState({
    required this.restaurant,
    required this.categories,
    required this.itemsByCategory,
  });
}

class RestaurantDetailNotifier
    extends AutoDisposeFamilyAsyncNotifier<RestaurantDetailState, String> {
  @override
  Future<RestaurantDetailState> build(String arg) async {
    final restaurantRepo = ref.read(restaurantRepositoryProvider);
    final menuRepo = ref.read(menuRepositoryProvider);

    final restaurant = await restaurantRepo.getById(arg);
    final categories = await menuRepo.getCategories(arg);

    final itemsByCategory = <String, List<MenuItem>>{};
    for (final cat in categories) {
      itemsByCategory[cat.id] = await menuRepo.getItems(cat.id);
    }

    ref.read(telemetryServiceProvider).track('RESTAURANT_VIEWED', {
      'restaurantId': arg,
    });

    return RestaurantDetailState(
      restaurant: restaurant,
      categories: categories,
      itemsByCategory: itemsByCategory,
    );
  }
}

final restaurantDetailProvider =
    AsyncNotifierProvider.autoDispose.family<
        RestaurantDetailNotifier,
        RestaurantDetailState,
        String>(
  RestaurantDetailNotifier.new,
);
