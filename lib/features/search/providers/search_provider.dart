import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:quickbite/core/constants/app_constants.dart';
import 'package:quickbite/core/constants/hive_boxes.dart';
import 'package:quickbite/core/utils/debouncer.dart';
import 'package:quickbite/data/local/hive_storage.dart';
import 'package:quickbite/data/models/menu_item.dart';
import 'package:quickbite/data/models/restaurant.dart';
import 'package:quickbite/network/in_memory_api_client.dart';
import 'package:quickbite/providers/app_providers.dart';

/// Search UI state — restaurant and menu lookups run debounced via [SearchNotifier].
class SearchState {
  final String query;
  final List<Restaurant> restaurantResults;
  final List<MenuItem> menuItemResults;
  final bool isSearching;
  final List<String> recentSearches;

  const SearchState({
    required this.query,
    required this.restaurantResults,
    required this.menuItemResults,
    required this.isSearching,
    required this.recentSearches,
  });

  static const Object _sentinel = Object();

  SearchState copyWith({
    String? query,
    List<Restaurant>? restaurantResults,
    List<MenuItem>? menuItemResults,
    bool? isSearching,
    Object? recentSearches = _sentinel,
  }) {
    return SearchState(
      query: query ?? this.query,
      restaurantResults: restaurantResults ?? this.restaurantResults,
      menuItemResults: menuItemResults ?? this.menuItemResults,
      isSearching: isSearching ?? this.isSearching,
      recentSearches: identical(recentSearches, _sentinel)
          ? this.recentSearches
          : recentSearches as List<String>,
    );
  }
}

class SearchNotifier extends AutoDisposeNotifier<SearchState> {
  static const String _hiveRecentKey = 'recent_searches';

  late final Debouncer _debouncer =
      Debouncer(duration: AppConstants.debounceDuration);
  int _searchGeneration = 0;

  List<String> _readRecent(HiveStorage hive) {
    final raw = hive.getBox(HiveBoxes.settings).get(_hiveRecentKey);
    if (raw is List) {
      return raw.take(10).map((e) => e.toString()).toList();
    }
    return [];
  }

  Future<void> _writeRecent(List<String> value) async {
    await ref.read(hiveStorageProvider).getBox(HiveBoxes.settings).put(
          _hiveRecentKey,
          value,
        );
  }

  List<MenuItem> _offlineMenuSearch(String queryLower) {
    final box = ref.read(hiveStorageProvider).getBox(HiveBoxes.menuItems);
    return box.values
        .whereType<MenuItem>()
        .where(
          (i) =>
              i.name.toLowerCase().contains(queryLower) ||
              i.description.toLowerCase().contains(queryLower),
        )
        .toList();
  }

  @override
  SearchState build() {
    ref.onDispose(_debouncer.dispose);
    return SearchState(
      query: '',
      restaurantResults: const [],
      menuItemResults: const [],
      isSearching: false,
      recentSearches: _readRecent(ref.read(hiveStorageProvider)),
    );
  }

  Future<void> _runSearch(InMemoryApiClient api, String trimmed, int gen) async {
    if (gen != _searchGeneration) return;

    state = state.copyWith(isSearching: true);

    final restaurantRepo = ref.read(restaurantRepositoryProvider);
    final restaurants = await restaurantRepo.search(trimmed);

    if (gen != _searchGeneration) return;

    List<MenuItem> menuItems;
    try {
      menuItems = await api.searchMenuItems(trimmed);
    } catch (_) {
      menuItems = _offlineMenuSearch(trimmed.toLowerCase());
    }

    if (gen != _searchGeneration) return;

    state = state.copyWith(
      restaurantResults: restaurants,
      menuItemResults: menuItems,
      isSearching: false,
    );

    await addRecentSearch(trimmed);
  }

  /// Updates [query], then debounces network search for restaurants + menu items.
  void search(String rawQuery) {
    state = state.copyWith(query: rawQuery);

    final trimmed = rawQuery.trim();
    final gen = ++_searchGeneration;

    if (trimmed.isEmpty) {
      state = state.copyWith(
        restaurantResults: const [],
        menuItemResults: const [],
        isSearching: false,
      );
      return;
    }

    final api = ref.read(apiClientProvider);
    _debouncer(() => unawaited(_runSearch(api, trimmed, gen)));
  }

  /// Clears pending results and the typed query without clearing history.
  void clearSearch() {
    _searchGeneration++;
    state = state.copyWith(
      query: '',
      restaurantResults: const [],
      menuItemResults: const [],
      isSearching: false,
    );
  }

  Future<void> addRecentSearch(String query) async {
    final trimmed = query.trim();
    if (trimmed.isEmpty) return;

    final next = List<String>.from(state.recentSearches)
      ..removeWhere((e) => e.toLowerCase() == trimmed.toLowerCase());
    next.insert(0, trimmed);
    final capped = next.take(10).toList(growable: false);

    await _writeRecent(capped);
    state = state.copyWith(recentSearches: capped);
  }
}

final searchProvider =
    NotifierProvider.autoDispose<SearchNotifier, SearchState>(
  SearchNotifier.new,
);
