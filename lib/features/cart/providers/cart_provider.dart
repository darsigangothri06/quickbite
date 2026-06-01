import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quickbite/core/constants/app_constants.dart';
import 'package:quickbite/data/models/cart.dart';
import 'package:quickbite/data/models/cart_item.dart';
import 'package:quickbite/data/models/customization_choice.dart';
import 'package:quickbite/data/models/menu_item.dart';
import 'package:quickbite/data/models/promo_code.dart';
import 'package:quickbite/data/repositories/cart_repository.dart';
import 'package:quickbite/data/repositories/promo_repository.dart';
import 'package:quickbite/data/repositories/restaurant_repository.dart';
import 'package:quickbite/providers/app_providers.dart';
import 'package:uuid/uuid.dart';

final cartProvider = NotifierProvider<CartNotifier, Cart>(CartNotifier.new);

/// Resolves the current cart's restaurant name for display (e.g. cart header).
final cartRestaurantNameProvider = FutureProvider<String?>((ref) async {
  final restaurantId = ref.watch(cartProvider).restaurantId;
  if (restaurantId == null) return null;
  try {
    final restaurant =
        await ref.read(restaurantRepositoryProvider).getById(restaurantId);
    return restaurant.name;
  } catch (_) {
    return 'Restaurant';
  }
});

class CartNotifier extends Notifier<Cart> {
  static const _uuid = Uuid();

  CartRepository get _cartRepo => ref.read(cartRepositoryProvider);
  RestaurantRepository get _restaurantRepo =>
      ref.read(restaurantRepositoryProvider);
  PromoRepository get _promoRepo => ref.read(promoRepositoryProvider);

  @override
  Cart build() {
    final raw = _cartRepo.get() ?? _emptyCart();
    Future.microtask(() async {
      final synced = await _finalizeTotals(state);
      if (synced != state) {
        state = synced;
        await _cartRepo.save(synced);
      }
    });
    return raw;
  }

  Cart _emptyCart() => const Cart(
        items: <CartItem>[],
        restaurantId: null,
        subtotal: 0,
        deliveryFee: 0,
        tax: 0,
        promoDiscount: 0,
        total: 0,
        appliedPromoCode: null,
        errorMessage: null,
      );

  /// Clears a non-persisted banner error (e.g. cross-restaurant conflict).
  void clearError() {
    if (state.errorMessage == null) return;
    state = state.copyWith(errorMessage: null);
  }

  Future<void> _commit(Cart draft) async {
    final next = await _finalizeTotals(draft);
    state = next;
    await _cartRepo.save(next);
  }

  Future<Cart> _finalizeTotals(Cart draft) async {
    final items = List<CartItem>.from(draft.items);
    if (items.isEmpty) {
      return _emptyCart().copyWith(errorMessage: draft.errorMessage);
    }

    final subtotal =
        items.fold<double>(0, (sum, item) => sum + item.lineTotal);
    final tax = subtotal * AppConstants.taxRate;
    final deliveryFee = draft.deliveryFee;
    final restaurantId = draft.restaurantId;

    String? appliedCode = draft.appliedPromoCode;
    double promoDiscount = 0;

    if (appliedCode != null && appliedCode.isNotEmpty) {
      final promo = await _promoRepo.validate(appliedCode, subtotal);
      if (promo == null) {
        appliedCode = null;
        promoDiscount = 0;
      } else {
        promoDiscount = _discountForPromo(promo, subtotal, deliveryFee, tax);
      }
    }

    final total = (subtotal + deliveryFee + tax - promoDiscount)
        .clamp(0.0, double.infinity);

    return draft.copyWith(
      items: items,
      restaurantId: restaurantId,
      deliveryFee: deliveryFee,
      subtotal: subtotal,
      tax: tax,
      appliedPromoCode: appliedCode,
      promoDiscount: promoDiscount,
      total: total,
    );
  }

  double _discountForPromo(
    PromoCode promo,
    double subtotal,
    double deliveryFee,
    double tax,
  ) {
    final payable = subtotal + deliveryFee + tax;
    switch (promo.discountType) {
      case 'percentage':
        return (subtotal * promo.discountValue / 100)
            .clamp(0, payable);
      case 'flat':
        return promo.discountValue.clamp(0, payable);
      default:
        return 0;
    }
  }

  /// Returns `false` if [restaurantId] conflicts with items already in the cart.
  Future<bool> addItem(
    MenuItem menuItem,
    List<CustomizationChoice> selectedChoices,
    String? specialInstructions,
    String restaurantId, {
    int quantity = 1,
  }) async {
    if (state.items.isNotEmpty &&
        state.restaurantId != null &&
        state.restaurantId != restaurantId) {
      state = state.copyWith(
        errorMessage:
            'Your cart has items from a different restaurant. Clear the cart or finish that order first.',
      );
      return false;
    }

    try {
      final restaurant = await _restaurantRepo.getById(restaurantId);
      final deliveryFee =
          state.items.isEmpty ? restaurant.deliveryFee : state.deliveryFee;

      final qty = quantity < 1 ? 1 : quantity;
      final item = CartItem(
        id: _uuid.v4(),
        menuItem: menuItem,
        quantity: qty,
        selectedCustomizations: List<CustomizationChoice>.from(
          selectedChoices,
        ),
        specialInstructions: specialInstructions,
        restaurantId: restaurantId,
      );

      await _commit(
        state.copyWith(
          items: [...state.items, item],
          restaurantId: restaurantId,
          deliveryFee: deliveryFee,
          errorMessage: null,
        ),
      );
      return true;
    } catch (_) {
      state = state.copyWith(
        errorMessage: 'Could not load restaurant. Try again.',
      );
      return false;
    }
  }

  Future<void> removeItem(String cartItemId) async {
    final items =
        state.items.where((e) => e.id != cartItemId).toList(growable: false);
    await _commit(state.copyWith(items: items));
  }

  Future<void> updateQuantity(String cartItemId, int quantity) async {
    if (quantity <= 0) {
      await removeItem(cartItemId);
      return;
    }

    final items = state.items
        .map(
          (e) => e.id == cartItemId ? e.copyWith(quantity: quantity) : e,
        )
        .toList(growable: false);

    await _commit(state.copyWith(items: items));
  }

  /// Returns `true` if the promo was applied.
  Future<bool> applyPromoCode(String code) async {
    final trimmed = code.trim();
    if (trimmed.isEmpty) return false;

    if (state.items.isEmpty) return false;

    final subtotal =
        state.items.fold<double>(0, (sum, item) => sum + item.lineTotal);
    final promo = await _promoRepo.validate(trimmed, subtotal);
    if (promo == null) return false;

    await _commit(
      state.copyWith(
        appliedPromoCode: promo.code,
        errorMessage: null,
      ),
    );
    return true;
  }

  Future<void> removePromoCode() async {
    if (state.appliedPromoCode == null) return;
    await _commit(state.copyWith(appliedPromoCode: null));
  }

  Future<void> clear() async {
    state = _emptyCart();
    await _cartRepo.clear();
  }
}
