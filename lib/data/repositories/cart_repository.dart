import 'package:quickbite/core/constants/hive_boxes.dart';
import 'package:quickbite/data/local/hive_storage.dart';
import 'package:quickbite/data/models/cart.dart';

class CartRepository {
  CartRepository(this._storage);

  final HiveStorage _storage;

  static const String _cartKey = 'current';

  Cart? get() {
    final box = _storage.getBox(HiveBoxes.cart);
    final v = box.get(_cartKey);
    return v is Cart ? v : null;
  }

  Future<void> save(Cart cart) async {
    final box = _storage.getBox(HiveBoxes.cart);
    await box.put(_cartKey, cart);
  }

  Future<void> clear() async {
    final box = _storage.getBox(HiveBoxes.cart);
    await box.clear();
  }
}
