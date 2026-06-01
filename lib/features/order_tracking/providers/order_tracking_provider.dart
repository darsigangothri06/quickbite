import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quickbite/data/models/order.dart';
import 'package:quickbite/data/models/order_status.dart';
import 'package:quickbite/providers/app_providers.dart';

final orderTrackingProvider = StreamNotifierProvider.autoDispose
    .family<OrderTrackingNotifier, OrderTrackingState, String>(
        OrderTrackingNotifier.new);

class OrderTrackingState {
  final Order order;
  final OrderStatus currentStatus;
  final DateTime? estimatedDelivery;

  const OrderTrackingState({
    required this.order,
    required this.currentStatus,
    required this.estimatedDelivery,
  });
}

class OrderTrackingNotifier
    extends AutoDisposeFamilyStreamNotifier<OrderTrackingState, String> {
  @override
  Stream<OrderTrackingState> build(String orderId) async* {
    final orderRepo = ref.read(orderRepositoryProvider);
    final notificationService = ref.read(notificationServiceProvider);

    final stored = await orderRepo.getById(orderId);
    if (stored == null) {
      throw StateError('Order not found');
    }

    OrderStatus? lastNotified;

    yield OrderTrackingState(
      order: stored,
      currentStatus: stored.status,
      estimatedDelivery: stored.estimatedDeliveryAt,
    );

    await for (final status in orderRepo.getStatusStream(orderId)) {
      if (lastNotified != status) {
        await notificationService.showOrderUpdate(orderId, status);
        lastNotified = status;
      }

      final merged = stored.copyWith(
        status: status,
      );

      yield OrderTrackingState(
        order: merged,
        currentStatus: status,
        estimatedDelivery: merged.estimatedDeliveryAt ?? stored.estimatedDeliveryAt,
      );
    }
  }
}
