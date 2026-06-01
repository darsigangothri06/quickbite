import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:quickbite/core/constants/hive_boxes.dart';
import 'package:quickbite/data/models/restaurant.dart';
import 'package:quickbite/providers/app_providers.dart';

enum RestaurantSortOption {
  deliveryTime,
  featured,
  ratingLowToHigh,
  ratingHighToLow;

  String get label => switch (this) {
        deliveryTime => 'Delivery Time',
        featured => 'Featured',
        ratingLowToHigh => 'Rating: Low → High',
        ratingHighToLow => 'Rating: High → Low',
      };
}

class RestaurantsState {
  final List<Restaurant> restaurants;
  final String? selectedCategory;
  final RestaurantSortOption selectedSort;
  final bool isRefreshing;

  const RestaurantsState({
    required this.restaurants,
    this.selectedCategory,
    this.selectedSort = RestaurantSortOption.deliveryTime,
    this.isRefreshing = false,
  });

  static const Object _sentinel = Object();

  RestaurantsState copyWith({
    List<Restaurant>? restaurants,
    Object? selectedCategory = _sentinel,
    RestaurantSortOption? selectedSort,
    bool? isRefreshing,
  }) {
    return RestaurantsState(
      restaurants: restaurants ?? this.restaurants,
      selectedCategory: identical(selectedCategory, _sentinel)
          ? this.selectedCategory
          : selectedCategory as String?,
      selectedSort: selectedSort ?? this.selectedSort,
      isRefreshing: isRefreshing ?? this.isRefreshing,
    );
  }
}

class RestaurantsNotifier extends AutoDisposeAsyncNotifier<RestaurantsState> {
  static const String _sortKey = 'restaurant_sort';

  RestaurantSortOption _readPersistedSort() {
    final box = ref.read(hiveStorageProvider).getBox(HiveBoxes.settings);
    final raw = box.get(_sortKey);
    if (raw is int && raw >= 0 && raw < RestaurantSortOption.values.length) {
      return RestaurantSortOption.values[raw];
    }
    return RestaurantSortOption.deliveryTime;
  }

  @override
  Future<RestaurantsState> build() async {
    final repo = ref.read(restaurantRepositoryProvider);
    final sort = _readPersistedSort();
    final restaurants = await repo.getAll();
    return RestaurantsState(
      restaurants: _applySortToList(restaurants, sort),
      selectedSort: sort,
    );
  }

  Future<void> sortBy(RestaurantSortOption option) async {
    final current = state.valueOrNull;
    if (current == null) return;

    final box = ref.read(hiveStorageProvider).getBox(HiveBoxes.settings);
    await box.put(_sortKey, option.index);

    ref.read(telemetryServiceProvider).track('SORT_CHANGED', {
      'sort': option.name,
      'category': current.selectedCategory ?? 'all',
    });

    state = AsyncValue.data(current.copyWith(
      restaurants: _applySortToList(current.restaurants, option),
      selectedSort: option,
    ));
  }

  Future<void> filterByCategory(String? cuisineType) async {
    state = await AsyncValue.guard(() async {
      final repo = ref.read(restaurantRepositoryProvider);
      final sort = state.valueOrNull?.selectedSort ?? _readPersistedSort();
      final restaurants = cuisineType != null
          ? await repo.getByCategory(cuisineType)
          : await repo.getAll();
      return RestaurantsState(
        restaurants: _applySortToList(restaurants, sort),
        selectedCategory: cuisineType,
        selectedSort: sort,
      );
    });
  }

  Future<void> refresh() async {
    final previous = state.valueOrNull;
    final category = previous?.selectedCategory;
    final sort = previous?.selectedSort ?? RestaurantSortOption.deliveryTime;

    if (previous != null) {
      state = AsyncValue.data(previous.copyWith(isRefreshing: true));
    }

    state = await AsyncValue.guard(() async {
      final repo = ref.read(restaurantRepositoryProvider);
      final restaurants = category != null
          ? await repo.getByCategory(category)
          : await repo.getAll();
      return RestaurantsState(
        restaurants: _applySortToList(restaurants, sort),
        selectedCategory: category,
        selectedSort: sort,
        isRefreshing: false,
      );
    });
  }

  List<Restaurant> _applySortToList(
    List<Restaurant> list,
    RestaurantSortOption option,
  ) {
    final sorted = List<Restaurant>.of(list);
    sorted.sort((a, b) => switch (option) {
          RestaurantSortOption.deliveryTime => _compareDeliveryTime(a, b),
          RestaurantSortOption.featured => _compareFeatured(a, b),
          RestaurantSortOption.ratingLowToHigh => _compareRatingAsc(a, b),
          RestaurantSortOption.ratingHighToLow => _compareRatingDesc(a, b),
        });
    return sorted;
  }

  int _compareDeliveryTime(Restaurant a, Restaurant b) {
    final cmp = a.deliveryTimeMinutes.compareTo(b.deliveryTimeMinutes);
    if (cmp != 0) return cmp;
    return b.rating.compareTo(a.rating);
  }

  int _compareFeatured(Restaurant a, Restaurant b) {
    final openCmp = (b.isOpen ? 1 : 0).compareTo(a.isOpen ? 1 : 0);
    if (openCmp != 0) return openCmp;
    final ratingCmp = b.rating.compareTo(a.rating);
    if (ratingCmp != 0) return ratingCmp;
    return a.deliveryTimeMinutes.compareTo(b.deliveryTimeMinutes);
  }

  int _compareRatingAsc(Restaurant a, Restaurant b) {
    final cmp = a.rating.compareTo(b.rating);
    if (cmp != 0) return cmp;
    return a.deliveryTimeMinutes.compareTo(b.deliveryTimeMinutes);
  }

  int _compareRatingDesc(Restaurant a, Restaurant b) {
    final cmp = b.rating.compareTo(a.rating);
    if (cmp != 0) return cmp;
    return a.deliveryTimeMinutes.compareTo(b.deliveryTimeMinutes);
  }
}

final restaurantsProvider =
    AsyncNotifierProvider.autoDispose<RestaurantsNotifier, RestaurantsState>(
  RestaurantsNotifier.new,
);
