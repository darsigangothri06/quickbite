import 'package:quickbite/core/constants/hive_boxes.dart';
import 'package:quickbite/data/local/hive_storage.dart';
import 'package:quickbite/data/models/order.dart';
import 'package:quickbite/data/models/order_status.dart';
import 'package:quickbite/network/in_memory_api_client.dart';

class OrderRepository {
  OrderRepository(this._apiClient, this._storage);

  final InMemoryApiClient _apiClient;
  final HiveStorage _storage;

  Future<Order> place(Order order) async {
    final box = _storage.getBox(HiveBoxes.orders);
    await box.put(order.id, order);
    final placed = await _apiClient.placeOrder(order);
    await box.put(placed.id, placed);
    return placed;
  }

  Future<List<Order>> getAll() async {
    final box = _storage.getBox(HiveBoxes.orders);
    final list = box.values.whereType<Order>().toList()
      ..sort((a, b) => b.placedAt.compareTo(a.placedAt));
    return list;
  }

  Future<Order?> getById(String id) async {
    final box = _storage.getBox(HiveBoxes.orders);
    final v = box.get(id);
    return v is Order ? v : null;
  }

  Stream<OrderStatus> getStatusStream(String orderId) =>
      _apiClient.getOrderStatusStream(orderId);
}
