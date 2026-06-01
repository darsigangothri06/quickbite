import 'package:quickbite/data/models/menu_category.dart';
import 'package:quickbite/data/models/menu_item.dart';
import 'package:quickbite/data/models/promo_code.dart';
import 'package:quickbite/data/models/restaurant.dart';

import 'seed_menus.dart';
import 'seed_promos.dart';
import 'seed_restaurants.dart';

class SeedData {
  SeedData._({
    required this.restaurants,
    required this.menuCategories,
    required this.menuItems,
    required this.promoCodes,
  });

  final List<Restaurant> restaurants;
  final Map<String, List<MenuCategory>> menuCategories;
  final Map<String, List<MenuItem>> menuItems;
  final List<PromoCode> promoCodes;

  static SeedData generate() {
    final restaurants = SeedRestaurants.generate();
    final categories = SeedMenus.generateCategories(restaurants);
    final items = SeedMenus.generateItems(categories);
    final promos = SeedPromos.generate();
    return SeedData._(
      restaurants: restaurants,
      menuCategories: categories,
      menuItems: items,
      promoCodes: promos,
    );
  }
}
