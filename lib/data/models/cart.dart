import 'package:freezed_annotation/freezed_annotation.dart';
import 'cart_item.dart';

part 'cart.freezed.dart';

@freezed
class Cart with _$Cart {
  const factory Cart({
    required List<CartItem> items,
    String? restaurantId,
    required double subtotal,
    required double deliveryFee,
    required double tax,
    required double promoDiscount,
    required double total,
    String? appliedPromoCode,
    String? errorMessage,
  }) = _Cart;
}
