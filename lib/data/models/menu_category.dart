import 'package:freezed_annotation/freezed_annotation.dart';

part 'menu_category.freezed.dart';

@freezed
class MenuCategory with _$MenuCategory {
  const factory MenuCategory({
    required String id,
    required String restaurantId,
    required String name,
    required int sortOrder,
  }) = _MenuCategory;
}
