import 'dart:math';

import 'package:quickbite/core/constants/app_constants.dart';
import 'package:quickbite/core/error/app_error.dart';
import 'package:quickbite/data/models/menu_category.dart';
import 'package:quickbite/data/models/menu_item.dart';
import 'package:quickbite/data/models/order.dart';
import 'package:quickbite/data/models/order_status.dart';
import 'package:quickbite/data/models/promo_code.dart';
import 'package:quickbite/data/models/restaurant.dart';

import 'connectivity_monitor.dart';
import 'in_memory_data_store.dart';

class InMemoryApiClient {
  InMemoryApiClient(this._store, this._connectivity);

  final InMemoryDataStore _store;
  final ConnectivityMonitor _connectivity;
  final _random = Random();

  Future<T> _simulateNetwork<T>(T Function() operation) async {
    if (!_connectivity.isOnline) {
      throw AppError('NETWORK', 'ERR_OFFLINE', 'No internet connection');
    }

    final latency = AppConstants.minSimulatedLatencyMs +
        _random.nextInt(
          AppConstants.maxSimulatedLatencyMs -
              AppConstants.minSimulatedLatencyMs,
        );
    await Future<void>.delayed(Duration(milliseconds: latency));

    if (_random.nextDouble() < AppConstants.simulatedErrorRate) {
      throw AppError('NETWORK', 'ERR_SERVER', 'Simulated server error');
    }

    return operation();
  }

  Future<List<Restaurant>> fetchRestaurants() =>
      _simulateNetwork(_store.getRestaurants);

  Future<Restaurant> fetchRestaurant(String id) => _simulateNetwork(() {
        final r = _store.getRestaurant(id);
        if (r == null) {
          throw AppError('NETWORK', 'ERR_NOT_FOUND', 'Restaurant not found');
        }
        return r;
      });

  Future<List<MenuCategory>> fetchMenuCategories(String restaurantId) =>
      _simulateNetwork(() => _store.getMenuCategories(restaurantId));

  Future<List<MenuItem>> fetchMenuItems(String categoryId) =>
      _simulateNetwork(() => _store.getMenuItems(categoryId));

  Future<MenuItem> fetchMenuItem(String id) => _simulateNetwork(() {
        final item = _store.getMenuItem(id);
        if (item == null) {
          throw AppError('NETWORK', 'ERR_NOT_FOUND', 'Menu item not found');
        }
        return item;
      });

  Future<List<Restaurant>> searchRestaurants(String query) =>
      _simulateNetwork(() => _store.searchRestaurants(query));

  Future<List<MenuItem>> searchMenuItems(String query) =>
      _simulateNetwork(() => _store.searchMenuItems(query));

  Future<PromoCode?> validatePromo(String code, double total) =>
      _simulateNetwork(() => _store.validatePromo(code, total));

  Future<Order> placeOrder(Order order) =>
      _simulateNetwork(() => _store.placeOrder(order));

  Future<List<Order>> fetchOrders() => _simulateNetwork(_store.getOrders);

  Future<Order?> fetchOrder(String id) =>
      _simulateNetwork(() => _store.getOrder(id));

  Stream<OrderStatus> getOrderStatusStream(String orderId) =>
      _store.getOrderStatusStream(orderId);
}
