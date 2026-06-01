import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quickbite/core/constants/hive_boxes.dart';
import 'package:quickbite/core/router/app_router.dart';
import 'package:quickbite/data/models/address.dart';
import 'package:quickbite/data/models/cart_item.dart';
import 'package:quickbite/data/models/order.dart';
import 'package:quickbite/data/models/order_status.dart';
import 'package:quickbite/data/models/payment_method.dart';
import 'package:quickbite/data/models/payment_method_type.dart';
import 'package:quickbite/data/models/sync_mutation.dart';
import 'package:quickbite/data/models/sync_mutation_status.dart';
import 'package:quickbite/data/models/user_profile.dart';
import 'package:quickbite/features/cart/providers/cart_provider.dart';
import 'package:quickbite/providers/app_providers.dart';
import 'package:uuid/uuid.dart';

final checkoutProvider =
    AsyncNotifierProvider.autoDispose<CheckoutNotifier, CheckoutState>(
  CheckoutNotifier.new,
);

class CheckoutState {
  final Address? selectedAddress;
  final PaymentMethod? selectedPaymentMethod;
  final List<Address> addresses;
  final List<PaymentMethod> paymentMethods;
  final String? deliveryInstructions;
  final bool isPlacing;

  const CheckoutState({
    required this.selectedAddress,
    required this.selectedPaymentMethod,
    required this.addresses,
    required this.paymentMethods,
    this.deliveryInstructions,
    this.isPlacing = false,
  });

  CheckoutState copyWith({
    Address? selectedAddress,
    PaymentMethod? selectedPaymentMethod,
    List<Address>? addresses,
    List<PaymentMethod>? paymentMethods,
    String? deliveryInstructions,
    bool? isPlacing,
  }) {
    return CheckoutState(
      selectedAddress: selectedAddress ?? this.selectedAddress,
      selectedPaymentMethod:
          selectedPaymentMethod ?? this.selectedPaymentMethod,
      addresses: addresses ?? this.addresses,
      paymentMethods: paymentMethods ?? this.paymentMethods,
      deliveryInstructions: deliveryInstructions ?? this.deliveryInstructions,
      isPlacing: isPlacing ?? this.isPlacing,
    );
  }
}

class CheckoutNotifier extends AutoDisposeAsyncNotifier<CheckoutState> {
  static const _uuid = Uuid();

  @override
  Future<CheckoutState> build() async {
    final userRepo = ref.read(userRepositoryProvider);
    final addresses = await userRepo.getAddresses();
    final paymentMethods = _loadPaymentMethods();
    final profile = userRepo.getProfile();
    final selectedAddress = _pickDefaultAddress(addresses, profile);

    PaymentMethod? selectedPayment;
    if (paymentMethods.isNotEmpty) {
      selectedPayment = paymentMethods.firstWhere(
        (p) => p.type == PaymentMethodType.card,
        orElse: () => paymentMethods.first,
      );
    }

    return CheckoutState(
      selectedAddress: selectedAddress,
      selectedPaymentMethod: selectedPayment,
      addresses: addresses,
      paymentMethods: paymentMethods,
    );
  }

  List<PaymentMethod> _loadPaymentMethods() {
    final box = ref.read(hiveStorageProvider).getBox(HiveBoxes.paymentMethods);
    final fromHive =
        box.values.whereType<PaymentMethod>().toList(growable: false);
    if (fromHive.isNotEmpty) return fromHive;

    return const [
      PaymentMethod(
        id: 'pm_visa_demo',
        type: PaymentMethodType.card,
        last4: '4242',
        label: 'Visa ••4242',
      ),
      PaymentMethod(
        id: 'pm_wallet_demo',
        type: PaymentMethodType.wallet,
        label: 'QuickBite Wallet',
      ),
      PaymentMethod(
        id: 'pm_cod_demo',
        type: PaymentMethodType.cashOnDelivery,
        label: 'Cash on delivery',
      ),
    ];
  }

  Address? _pickDefaultAddress(List<Address> addresses, UserProfile? profile) {
    if (addresses.isEmpty) return null;
    final preferredId = profile?.defaultAddressId;
    Address? preferred;
    for (final a in addresses) {
      if (preferredId != null && a.id == preferredId) preferred = a;
    }
    if (preferred != null) return preferred;
    for (final a in addresses) {
      if (a.isDefault) return a;
    }
    return addresses.first;
  }

  void selectAddress(Address value) {
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncValue.data(current.copyWith(selectedAddress: value));
  }

  void selectPaymentMethod(PaymentMethod value) {
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncValue.data(current.copyWith(selectedPaymentMethod: value));
  }

  void setDeliveryInstructions(String value) {
    final current = state.valueOrNull;
    if (current == null) return;
    state = AsyncValue.data(
      current.copyWith(deliveryInstructions: value),
    );
  }

  /// Returns `false` when validation fails ([message] describes why).
  Future<bool> placeOrder({void Function(String message)? onMessage}) async {
    final cart = ref.read(cartProvider);
    if (cart.items.isEmpty) {
      onMessage?.call('Your cart is empty.');
      return false;
    }

    final current = state.valueOrNull;
    if (current == null) {
      onMessage?.call('Checkout is still loading.');
      return false;
    }

    final address = current.selectedAddress;
    if (address == null) {
      onMessage?.call('Please select a delivery address.');
      return false;
    }

    final payment = current.selectedPaymentMethod;
    if (payment == null) {
      onMessage?.call('Please choose a payment method.');
      return false;
    }

    final restaurantId = cart.restaurantId;
    if (restaurantId == null) {
      onMessage?.call('Missing restaurant for this cart.');
      return false;
    }

    state = AsyncValue.data(current.copyWith(isPlacing: true));

    try {
      final restaurantRepo = ref.read(restaurantRepositoryProvider);
      final restaurant = await restaurantRepo.getById(restaurantId);

      final orderId = _uuid.v4();
      final estimated = DateTime.now().add(
        Duration(minutes: restaurant.deliveryTimeMinutes),
      );

      final order = Order(
        id: orderId,
        restaurantId: restaurant.id,
        restaurantName: restaurant.name,
        restaurantImageUrl: restaurant.imageUrl,
        items: List<CartItem>.from(cart.items),
        status: OrderStatus.placed,
        placedAt: DateTime.now(),
        estimatedDeliveryAt: estimated,
        deliveryAddress: address,
        paymentMethod: payment,
        subtotal: cart.subtotal,
        deliveryFee: cart.deliveryFee,
        tax: cart.tax,
        promoDiscount: cart.promoDiscount,
        total: cart.total,
      );

      await ref.read(orderRepositoryProvider).place(order);

      final syncMutation = SyncMutation(
        id: _uuid.v4(),
        type: 'place_order',
        payload: {
          'orderId': order.id,
          if (current.deliveryInstructions != null &&
              current.deliveryInstructions!.trim().isNotEmpty)
            'deliveryInstructions': current.deliveryInstructions!.trim(),
        },
        createdAt: DateTime.now(),
        status: SyncMutationStatus.pending,
      );
      await ref.read(syncRepositoryProvider).enqueue(syncMutation);

      await ref.read(cartProvider.notifier).clear();

      state = AsyncValue.data(
        current.copyWith(isPlacing: false),
      );

      ref.read(telemetryServiceProvider).track('ORDER_PLACED', {
        'orderId': order.id,
        'restaurantId': restaurant.id,
        'total': order.total,
      });

      appRouter.go('/cart/confirmation/$orderId');
      return true;
    } catch (e) {
      state = AsyncValue.data(
        current.copyWith(isPlacing: false),
      );
      onMessage?.call('Could not place order. Try again.');
      return false;
    }
  }
}
