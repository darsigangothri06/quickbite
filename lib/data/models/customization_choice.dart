import 'package:freezed_annotation/freezed_annotation.dart';

part 'customization_choice.freezed.dart';

@freezed
class CustomizationChoice with _$CustomizationChoice {
  const factory CustomizationChoice({
    required String id,
    required String name,
    required double priceAdjustment,
    required bool isDefault,
  }) = _CustomizationChoice;
}
