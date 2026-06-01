import 'dart:async';

import 'package:quickbite/data/models/menu_category.dart';
import 'package:quickbite/data/models/menu_item.dart';
import 'package:quickbite/data/models/order.dart';
import 'package:quickbite/data/models/order_status.dart';
import 'package:quickbite/data/models/promo_code.dart';
import 'package:quickbite/data/models/restaurant.dart';
import 'package:quickbite/data/seed/seed_data.dart';

class InMemoryDataStore {
  InMemoryDataStore() {
    final seed = SeedData.generate();
    _restaurants = seed.restaurants;
    _menuCategories = seed.menuCategories;
    _menuItems = seed.menuItems;
    _promoCodes = seed.promoCodes;
  }

  late final List<Restaurant> _restaurants;
  late final Map<String, List<MenuCategory>> _menuCategories;
  late final Map<String, List<MenuItem>> _menuItems;
  late final List<PromoCode> _promoCodes;
  final Map<String, Order> _orders = {};
  final Map<String, StreamController<OrderStatus>> _orderStatusControllers = {};

  // Queries
  List<Restaurant> getRestaurants() => List.unmodifiable(_restaurants);

  Restaurant? getRestaurant(String id) {
    for (final r in _restaurants) {
      if (r.id == id) return r;
    }
    return null;
  }

  List<MenuCategory> getMenuCategories(String restaurantId) =>
      _menuCategories[restaurantId] ?? [];

  List<MenuItem> getMenuItems(String categoryId) =>
      _menuItems[categoryId] ?? [];

  MenuItem? getMenuItem(String id) {
    for (final items in _menuItems.values) {
      for (final i in items) {
        if (i.id == id) return i;
      }
    }
    return null;
  }

  List<Restaurant> searchRestaurants(String query) {
    final q = query.toLowerCase();
    return _restaurants
        .where(
          (r) =>
              r.name.toLowerCase().contains(q) ||
              r.cuisineTypes.any((c) => c.toLowerCase().contains(q)),
        )
        .toList();
  }

  List<MenuItem> searchMenuItems(String query) {
    final q = query.toLowerCase();
    final results = <MenuItem>[];
    for (final items in _menuItems.values) {
      results.addAll(
        items.where(
          (i) =>
              i.name.toLowerCase().contains(q) ||
              i.description.toLowerCase().contains(q),
        ),
      );
    }
    return results;
  }

  // Promo validation
  PromoCode? validatePromo(String code, double total) {
    PromoCode? promo;
    for (final p in _promoCodes) {
      if (p.code == code) {
        promo = p;
        break;
      }
    }
    if (promo == null) return null;
    if (DateTime.now().isAfter(promo.expiresAt)) return null;
    if (total < promo.minOrderAmount) return null;
    return promo;
  }

  // Order management
  Order placeOrder(Order order) {
    _orders[order.id] = order;
    _simulateOrderProgress(order.id);
    return order;
  }

  List<Order> getOrders() => _orders.values.toList()
    ..sort((a, b) => b.placedAt.compareTo(a.placedAt));

  Order? getOrder(String id) => _orders[id];

  Stream<OrderStatus> getOrderStatusStream(String orderId) {
    _orderStatusControllers[orderId] ??=
        StreamController<OrderStatus>.broadcast();
    return _orderStatusControllers[orderId]!.stream;
  }

  // Simulate order progressing through statuses over time
  void _simulateOrderProgress(String orderId) {
    const statusSequence = [
      OrderStatus.confirmed,
      OrderStatus.preparing,
      OrderStatus.pickedUp,
      OrderStatus.onTheWay,
      OrderStatus.delivered,
    ];

    var delay = const Duration(seconds: 15);
    for (final status in statusSequence) {
      Future<void>.delayed(delay, () {
        final order = _orders[orderId];
        if (order != null && order.status != OrderStatus.cancelled) {
          _orders[orderId] = order.copyWith(status: status);
          _orderStatusControllers[orderId]?.add(status);
        }
      });
      delay +=
          Duration(seconds: 15 + (DateTime.now().millisecond % 15));
    }
  }

  void dispose() {
    for (final controller in _orderStatusControllers.values) {
      controller.close();
    }
  }
}
