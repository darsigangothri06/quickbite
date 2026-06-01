import 'package:hive/hive.dart';

import 'address.dart';
import 'app_notification.dart';
import 'cart.dart';
import 'cart_item.dart';
import 'customization_choice.dart';
import 'customization_option.dart';
import 'customization_type.dart';
import 'menu_category.dart';
import 'menu_item.dart';
import 'order.dart';
import 'order_status.dart';
import 'payment_method.dart';
import 'payment_method_type.dart';
import 'promo_code.dart';
import 'restaurant.dart';
import 'review.dart';
import 'sync_mutation.dart';
import 'sync_mutation_status.dart';
import 'user_profile.dart';

// TypeIds: Restaurant=0, MenuCategory=1, MenuItem=2, CustomizationOption=3,
// CustomizationChoice=4, CartItem=5, Cart=6, Order=7, OrderStatus=8,
// UserProfile=9, Address=10, PaymentMethod=11, PromoCode=12,
// AppNotification=13, Review=14, SyncMutation=15

void registerQuickbiteHiveAdapters() {
  Hive
    ..registerAdapter(RestaurantAdapter())
    ..registerAdapter(MenuCategoryAdapter())
    ..registerAdapter(MenuItemAdapter())
    ..registerAdapter(CustomizationOptionAdapter())
    ..registerAdapter(CustomizationChoiceAdapter())
    ..registerAdapter(CartItemAdapter())
    ..registerAdapter(CartAdapter())
    ..registerAdapter(OrderAdapter())
    ..registerAdapter(OrderStatusAdapter())
    ..registerAdapter(UserProfileAdapter())
    ..registerAdapter(AddressAdapter())
    ..registerAdapter(PaymentMethodAdapter())
    ..registerAdapter(PromoCodeAdapter())
    ..registerAdapter(AppNotificationAdapter())
    ..registerAdapter(ReviewAdapter())
    ..registerAdapter(SyncMutationAdapter())
    ..registerAdapter(CustomizationTypeAdapter())
    ..registerAdapter(PaymentMethodTypeAdapter())
    ..registerAdapter(SyncMutationStatusAdapter());
}

// -- Helpers --

bool _readBool(BinaryReader r) => r.readByte() != 0;
void _writeBool(BinaryWriter w, bool v) => w.writeByte(v ? 1 : 0);

String? _readNullableString(BinaryReader r) =>
    _readBool(r) ? r.readString() : null;
void _writeNullableString(BinaryWriter w, String? v) {
  _writeBool(w, v != null);
  if (v != null) w.writeString(v);
}

DateTime _readDateTime(BinaryReader r) =>
    DateTime.fromMillisecondsSinceEpoch(r.readInt());
void _writeDateTime(BinaryWriter w, DateTime v) =>
    w.writeInt(v.millisecondsSinceEpoch);

DateTime? _readNullableDateTime(BinaryReader r) =>
    _readBool(r) ? _readDateTime(r) : null;
void _writeNullableDateTime(BinaryWriter w, DateTime? v) {
  _writeBool(w, v != null);
  if (v != null) _writeDateTime(w, v);
}

List<String> _readStringList(BinaryReader r) =>
    List.generate(r.readInt(), (_) => r.readString());
void _writeStringList(BinaryWriter w, List<String> v) {
  w.writeInt(v.length);
  for (final s in v) {
    w.writeString(s);
  }
}

// -- TypeId 0: Restaurant --

class RestaurantAdapter extends TypeAdapter<Restaurant> {
  @override
  final int typeId = 0;

  @override
  Restaurant read(BinaryReader r) => Restaurant(
        id: r.readString(),
        name: r.readString(),
        imageUrl: r.readString(),
        rating: r.readDouble(),
        deliveryTimeMinutes: r.readInt(),
        deliveryFee: r.readDouble(),
        cuisineTypes: _readStringList(r),
        isOpen: _readBool(r),
        distance: r.readDouble(),
      );

  @override
  void write(BinaryWriter w, Restaurant o) {
    w
      ..writeString(o.id)
      ..writeString(o.name)
      ..writeString(o.imageUrl)
      ..writeDouble(o.rating)
      ..writeInt(o.deliveryTimeMinutes)
      ..writeDouble(o.deliveryFee);
    _writeStringList(w, o.cuisineTypes);
    _writeBool(w, o.isOpen);
    w.writeDouble(o.distance);
  }
}

// -- TypeId 1: MenuCategory --

class MenuCategoryAdapter extends TypeAdapter<MenuCategory> {
  @override
  final int typeId = 1;

  @override
  MenuCategory read(BinaryReader r) => MenuCategory(
        id: r.readString(),
        restaurantId: r.readString(),
        name: r.readString(),
        sortOrder: r.readInt(),
      );

  @override
  void write(BinaryWriter w, MenuCategory o) {
    w
      ..writeString(o.id)
      ..writeString(o.restaurantId)
      ..writeString(o.name)
      ..writeInt(o.sortOrder);
  }
}

// -- TypeId 2: MenuItem --

class MenuItemAdapter extends TypeAdapter<MenuItem> {
  @override
  final int typeId = 2;
  static final _optAdapter = CustomizationOptionAdapter();

  @override
  MenuItem read(BinaryReader r) {
    final optLen = r.readInt();
    return MenuItem(
      id: r.readString(),
      categoryId: r.readString(),
      name: r.readString(),
      description: r.readString(),
      price: r.readDouble(),
      imageUrl: r.readString(),
      isAvailable: _readBool(r),
      customizationOptions: List.generate(optLen, (_) => _optAdapter.read(r)),
    );
  }

  @override
  void write(BinaryWriter w, MenuItem o) {
    w.writeInt(o.customizationOptions.length);
    w
      ..writeString(o.id)
      ..writeString(o.categoryId)
      ..writeString(o.name)
      ..writeString(o.description)
      ..writeDouble(o.price)
      ..writeString(o.imageUrl);
    _writeBool(w, o.isAvailable);
    for (final opt in o.customizationOptions) {
      _optAdapter.write(w, opt);
    }
  }
}

// -- TypeId 3: CustomizationOption --

class CustomizationOptionAdapter extends TypeAdapter<CustomizationOption> {
  @override
  final int typeId = 3;
  static final _choiceAdapter = CustomizationChoiceAdapter();

  @override
  CustomizationOption read(BinaryReader r) {
    final choiceLen = r.readInt();
    return CustomizationOption(
      id: r.readString(),
      name: r.readString(),
      type: CustomizationType.values[r.readByte()],
      choices: List.generate(choiceLen, (_) => _choiceAdapter.read(r)),
    );
  }

  @override
  void write(BinaryWriter w, CustomizationOption o) {
    w.writeInt(o.choices.length);
    w
      ..writeString(o.id)
      ..writeString(o.name)
      ..writeByte(o.type.index);
    for (final c in o.choices) {
      _choiceAdapter.write(w, c);
    }
  }
}

// -- TypeId 4: CustomizationChoice --

class CustomizationChoiceAdapter extends TypeAdapter<CustomizationChoice> {
  @override
  final int typeId = 4;

  @override
  CustomizationChoice read(BinaryReader r) => CustomizationChoice(
        id: r.readString(),
        name: r.readString(),
        priceAdjustment: r.readDouble(),
        isDefault: _readBool(r),
      );

  @override
  void write(BinaryWriter w, CustomizationChoice o) {
    w
      ..writeString(o.id)
      ..writeString(o.name)
      ..writeDouble(o.priceAdjustment);
    _writeBool(w, o.isDefault);
  }
}

// -- TypeId 5: CartItem --

class CartItemAdapter extends TypeAdapter<CartItem> {
  @override
  final int typeId = 5;
  static final _menuAdapter = MenuItemAdapter();
  static final _choiceAdapter = CustomizationChoiceAdapter();

  @override
  CartItem read(BinaryReader r) {
    final customLen = r.readInt();
    return CartItem(
      id: r.readString(),
      menuItem: _menuAdapter.read(r),
      quantity: r.readInt(),
      selectedCustomizations:
          List.generate(customLen, (_) => _choiceAdapter.read(r)),
      specialInstructions: _readNullableString(r),
      restaurantId: r.readString(),
    );
  }

  @override
  void write(BinaryWriter w, CartItem o) {
    w.writeInt(o.selectedCustomizations.length);
    w.writeString(o.id);
    _menuAdapter.write(w, o.menuItem);
    w.writeInt(o.quantity);
    for (final c in o.selectedCustomizations) {
      _choiceAdapter.write(w, c);
    }
    _writeNullableString(w, o.specialInstructions);
    w.writeString(o.restaurantId);
  }
}

// -- TypeId 6: Cart --

class CartAdapter extends TypeAdapter<Cart> {
  @override
  final int typeId = 6;
  static final _itemAdapter = CartItemAdapter();

  @override
  Cart read(BinaryReader r) {
    final itemLen = r.readInt();
    return Cart(
      items: List.generate(itemLen, (_) => _itemAdapter.read(r)),
      restaurantId: _readNullableString(r),
      subtotal: r.readDouble(),
      deliveryFee: r.readDouble(),
      tax: r.readDouble(),
      promoDiscount: r.readDouble(),
      total: r.readDouble(),
      appliedPromoCode: _readNullableString(r),
      errorMessage: _readNullableString(r),
    );
  }

  @override
  void write(BinaryWriter w, Cart o) {
    w.writeInt(o.items.length);
    for (final item in o.items) {
      _itemAdapter.write(w, item);
    }
    _writeNullableString(w, o.restaurantId);
    w
      ..writeDouble(o.subtotal)
      ..writeDouble(o.deliveryFee)
      ..writeDouble(o.tax)
      ..writeDouble(o.promoDiscount)
      ..writeDouble(o.total);
    _writeNullableString(w, o.appliedPromoCode);
    _writeNullableString(w, o.errorMessage);
  }
}

// -- TypeId 7: Order --

class OrderAdapter extends TypeAdapter<Order> {
  @override
  final int typeId = 7;
  static final _itemAdapter = CartItemAdapter();
  static final _addressAdapter = AddressAdapter();
  static final _paymentAdapter = PaymentMethodAdapter();

  @override
  Order read(BinaryReader r) {
    final itemLen = r.readInt();
    return Order(
      id: r.readString(),
      restaurantId: r.readString(),
      restaurantName: r.readString(),
      restaurantImageUrl: r.readString(),
      items: List.generate(itemLen, (_) => _itemAdapter.read(r)),
      status: OrderStatus.values[r.readByte()],
      placedAt: _readDateTime(r),
      estimatedDeliveryAt: _readNullableDateTime(r),
      deliveryAddress: _addressAdapter.read(r),
      paymentMethod: _paymentAdapter.read(r),
      subtotal: r.readDouble(),
      deliveryFee: r.readDouble(),
      tax: r.readDouble(),
      promoDiscount: r.readDouble(),
      total: r.readDouble(),
    );
  }

  @override
  void write(BinaryWriter w, Order o) {
    w.writeInt(o.items.length);
    w
      ..writeString(o.id)
      ..writeString(o.restaurantId)
      ..writeString(o.restaurantName)
      ..writeString(o.restaurantImageUrl);
    for (final item in o.items) {
      _itemAdapter.write(w, item);
    }
    w.writeByte(o.status.index);
    _writeDateTime(w, o.placedAt);
    _writeNullableDateTime(w, o.estimatedDeliveryAt);
    _addressAdapter.write(w, o.deliveryAddress);
    _paymentAdapter.write(w, o.paymentMethod);
    w
      ..writeDouble(o.subtotal)
      ..writeDouble(o.deliveryFee)
      ..writeDouble(o.tax)
      ..writeDouble(o.promoDiscount)
      ..writeDouble(o.total);
  }
}

// -- TypeId 8: OrderStatus --

class OrderStatusAdapter extends TypeAdapter<OrderStatus> {
  @override
  final int typeId = 8;

  @override
  OrderStatus read(BinaryReader r) => OrderStatus.values[r.readByte()];

  @override
  void write(BinaryWriter w, OrderStatus o) => w.writeByte(o.index);
}

// -- TypeId 9: UserProfile --

class UserProfileAdapter extends TypeAdapter<UserProfile> {
  @override
  final int typeId = 9;

  @override
  UserProfile read(BinaryReader r) => UserProfile(
        id: r.readString(),
        name: r.readString(),
        email: r.readString(),
        phone: r.readString(),
        avatarUrl: _readNullableString(r),
        defaultAddressId: _readNullableString(r),
      );

  @override
  void write(BinaryWriter w, UserProfile o) {
    w
      ..writeString(o.id)
      ..writeString(o.name)
      ..writeString(o.email)
      ..writeString(o.phone);
    _writeNullableString(w, o.avatarUrl);
    _writeNullableString(w, o.defaultAddressId);
  }
}

// -- TypeId 10: Address --

class AddressAdapter extends TypeAdapter<Address> {
  @override
  final int typeId = 10;

  @override
  Address read(BinaryReader r) => Address(
        id: r.readString(),
        label: r.readString(),
        street: r.readString(),
        city: r.readString(),
        zipCode: r.readString(),
        latitude: r.readDouble(),
        longitude: r.readDouble(),
        isDefault: _readBool(r),
      );

  @override
  void write(BinaryWriter w, Address o) {
    w
      ..writeString(o.id)
      ..writeString(o.label)
      ..writeString(o.street)
      ..writeString(o.city)
      ..writeString(o.zipCode)
      ..writeDouble(o.latitude)
      ..writeDouble(o.longitude);
    _writeBool(w, o.isDefault);
  }
}

// -- TypeId 11: PaymentMethod --

class PaymentMethodAdapter extends TypeAdapter<PaymentMethod> {
  @override
  final int typeId = 11;

  @override
  PaymentMethod read(BinaryReader r) => PaymentMethod(
        id: r.readString(),
        type: PaymentMethodType.values[r.readByte()],
        last4: _readNullableString(r),
        label: r.readString(),
      );

  @override
  void write(BinaryWriter w, PaymentMethod o) {
    w.writeString(o.id);
    w.writeByte(o.type.index);
    _writeNullableString(w, o.last4);
    w.writeString(o.label);
  }
}

// -- TypeId 12: PromoCode --

class PromoCodeAdapter extends TypeAdapter<PromoCode> {
  @override
  final int typeId = 12;

  @override
  PromoCode read(BinaryReader r) => PromoCode(
        code: r.readString(),
        discountType: r.readString(),
        discountValue: r.readDouble(),
        minOrderAmount: r.readDouble(),
        expiresAt: _readDateTime(r),
      );

  @override
  void write(BinaryWriter w, PromoCode o) {
    w
      ..writeString(o.code)
      ..writeString(o.discountType)
      ..writeDouble(o.discountValue)
      ..writeDouble(o.minOrderAmount);
    _writeDateTime(w, o.expiresAt);
  }
}

// -- TypeId 13: AppNotification --

class AppNotificationAdapter extends TypeAdapter<AppNotification> {
  @override
  final int typeId = 13;

  @override
  AppNotification read(BinaryReader r) => AppNotification(
        id: r.readString(),
        title: r.readString(),
        body: r.readString(),
        type: r.readString(),
        orderId: _readNullableString(r),
        readAt: _readNullableDateTime(r),
        createdAt: _readDateTime(r),
      );

  @override
  void write(BinaryWriter w, AppNotification o) {
    w
      ..writeString(o.id)
      ..writeString(o.title)
      ..writeString(o.body)
      ..writeString(o.type);
    _writeNullableString(w, o.orderId);
    _writeNullableDateTime(w, o.readAt);
    _writeDateTime(w, o.createdAt);
  }
}

// -- TypeId 14: Review --

class ReviewAdapter extends TypeAdapter<Review> {
  @override
  final int typeId = 14;

  @override
  Review read(BinaryReader r) => Review(
        id: r.readString(),
        orderId: r.readString(),
        restaurantId: r.readString(),
        rating: r.readDouble(),
        comment: r.readString(),
        createdAt: _readDateTime(r),
      );

  @override
  void write(BinaryWriter w, Review o) {
    w
      ..writeString(o.id)
      ..writeString(o.orderId)
      ..writeString(o.restaurantId)
      ..writeDouble(o.rating)
      ..writeString(o.comment);
    _writeDateTime(w, o.createdAt);
  }
}

// -- TypeId 15: SyncMutation --

class SyncMutationAdapter extends TypeAdapter<SyncMutation> {
  @override
  final int typeId = 15;

  @override
  SyncMutation read(BinaryReader r) {
    final mapLen = r.readInt();
    final payload = <String, dynamic>{};
    for (var i = 0; i < mapLen; i++) {
      payload[r.readString()] = r.readString();
    }
    return SyncMutation(
      id: r.readString(),
      type: r.readString(),
      payload: payload,
      createdAt: _readDateTime(r),
      retryCount: r.readInt(),
      status: SyncMutationStatus.values[r.readByte()],
    );
  }

  @override
  void write(BinaryWriter w, SyncMutation o) {
    w.writeInt(o.payload.length);
    o.payload.forEach((k, v) {
      w.writeString(k);
      w.writeString(v.toString());
    });
    w
      ..writeString(o.id)
      ..writeString(o.type);
    _writeDateTime(w, o.createdAt);
    w.writeInt(o.retryCount);
    w.writeByte(o.status.index);
  }
}

// -- Enum adapters (for standalone boxing) --

class CustomizationTypeAdapter extends TypeAdapter<CustomizationType> {
  @override
  final int typeId = 16;

  @override
  CustomizationType read(BinaryReader r) =>
      CustomizationType.values[r.readByte()];

  @override
  void write(BinaryWriter w, CustomizationType o) => w.writeByte(o.index);
}

class PaymentMethodTypeAdapter extends TypeAdapter<PaymentMethodType> {
  @override
  final int typeId = 17;

  @override
  PaymentMethodType read(BinaryReader r) =>
      PaymentMethodType.values[r.readByte()];

  @override
  void write(BinaryWriter w, PaymentMethodType o) => w.writeByte(o.index);
}

class SyncMutationStatusAdapter extends TypeAdapter<SyncMutationStatus> {
  @override
  final int typeId = 18;

  @override
  SyncMutationStatus read(BinaryReader r) =>
      SyncMutationStatus.values[r.readByte()];

  @override
  void write(BinaryWriter w, SyncMutationStatus o) => w.writeByte(o.index);
}
