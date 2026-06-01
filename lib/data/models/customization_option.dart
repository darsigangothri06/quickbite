import 'package:freezed_annotation/freezed_annotation.dart';
import 'customization_choice.dart';
import 'customization_type.dart';

part 'customization_option.freezed.dart';

@freezed
class CustomizationOption with _$CustomizationOption {
  const factory CustomizationOption({
    required String id,
    required String name,
    required CustomizationType type,
    required List<CustomizationChoice> choices,
  }) = _CustomizationOption;
}
