import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quickbite/data/models/order.dart';
import 'package:quickbite/providers/app_providers.dart';

final orderHistoryProvider =
    AsyncNotifierProvider<OrderHistoryNotifier, List<Order>>(
      OrderHistoryNotifier.new,
    );

class OrderHistoryNotifier extends AsyncNotifier<List<Order>> {
  @override
  Future<List<Order>> build() async {
    return ref.read(orderRepositoryProvider).getAll();
  }

  Future<void> refresh() async {
    state = const AsyncLoading();
    state = await AsyncValue.guard(() {
      return ref.read(orderRepositoryProvider).getAll();
    });
  }
}
