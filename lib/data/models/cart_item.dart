import 'package:freezed_annotation/freezed_annotation.dart';
import 'customization_choice.dart';
import 'menu_item.dart';

part 'cart_item.freezed.dart';

@freezed
class CartItem with _$CartItem {
  const CartItem._();

  const factory CartItem({
    required String id,
    required MenuItem menuItem,
    required int quantity,
    required List<CustomizationChoice> selectedCustomizations,
    String? specialInstructions,
    required String restaurantId,
  }) = _CartItem;

  double get lineTotal {
    final customizationTotal = selectedCustomizations.fold<double>(
      0,
      (sum, choice) => sum + choice.priceAdjustment,
    );
    return (menuItem.price + customizationTotal) * quantity;
  }
}
