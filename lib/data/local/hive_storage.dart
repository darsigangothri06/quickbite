import 'package:hive_flutter/hive_flutter.dart';
import 'package:quickbite/core/constants/hive_boxes.dart';
import 'package:quickbite/data/models/model_hive_adapters.dart';

class HiveStorage {
  bool _initialized = false;

  Future<void> init() async {
    if (_initialized) return;
    registerQuickbiteHiveAdapters();
    await Future.wait([
      Hive.openBox<dynamic>(HiveBoxes.restaurants),
      Hive.openBox<dynamic>(HiveBoxes.menuCategories),
      Hive.openBox<dynamic>(HiveBoxes.menuItems),
      Hive.openBox<dynamic>(HiveBoxes.cart),
      Hive.openBox<dynamic>(HiveBoxes.orders),
      Hive.openBox<dynamic>(HiveBoxes.userProfile),
      Hive.openBox<dynamic>(HiveBoxes.addresses),
      Hive.openBox<dynamic>(HiveBoxes.paymentMethods),
      Hive.openBox<dynamic>(HiveBoxes.favorites),
      Hive.openBox<dynamic>(HiveBoxes.notifications),
      Hive.openBox<dynamic>(HiveBoxes.reviews),
      Hive.openBox<dynamic>(HiveBoxes.syncQueue),
      Hive.openBox<dynamic>(HiveBoxes.settings),
      Hive.openBox<dynamic>(HiveBoxes.telemetry),
    ]);
    _initialized = true;
  }

  Box<dynamic> getBox(String name) => Hive.box<dynamic>(name);

  Future<void> clearAll() async {
    for (final boxName in [
      HiveBoxes.restaurants,
      HiveBoxes.menuCategories,
      HiveBoxes.menuItems,
      HiveBoxes.cart,
      HiveBoxes.orders,
      HiveBoxes.userProfile,
      HiveBoxes.addresses,
      HiveBoxes.paymentMethods,
      HiveBoxes.favorites,
      HiveBoxes.notifications,
      HiveBoxes.reviews,
      HiveBoxes.syncQueue,
      HiveBoxes.settings,
      HiveBoxes.telemetry,
    ]) {
      await Hive.box<dynamic>(boxName).clear();
    }
  }
}
