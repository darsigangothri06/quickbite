import 'package:freezed_annotation/freezed_annotation.dart';
import 'customization_option.dart';

part 'menu_item.freezed.dart';

@freezed
class MenuItem with _$MenuItem {
  const factory MenuItem({
    required String id,
    required String categoryId,
    required String name,
    required String description,
    required double price,
    required String imageUrl,
    required bool isAvailable,
    required List<CustomizationOption> customizationOptions,
  }) = _MenuItem;
}
