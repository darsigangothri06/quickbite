import 'package:freezed_annotation/freezed_annotation.dart';

import 'address.dart';
import 'cart_item.dart';
import 'order_status.dart';
import 'payment_method.dart';

part 'order.freezed.dart';

@freezed
class Order with _$Order {
  const factory Order({
    required String id,
    required String restaurantId,
    required String restaurantName,
    required String restaurantImageUrl,
    required List<CartItem> items,
    required OrderStatus status,
    required DateTime placedAt,
    DateTime? estimatedDeliveryAt,
    required Address deliveryAddress,
    required PaymentMethod paymentMethod,
    required double subtotal,
    required double deliveryFee,
    required double tax,
    required double promoDiscount,
    required double total,
  }) = _Order;
}
