import 'package:freezed_annotation/freezed_annotation.dart';

part 'restaurant.freezed.dart';

@freezed
class Restaurant with _$Restaurant {
  const factory Restaurant({
    required String id,
    required String name,
    required String imageUrl,
    required double rating,
    required int deliveryTimeMinutes,
    required double deliveryFee,
    required List<String> cuisineTypes,
    required bool isOpen,
    // TODO: Compute from GPS in future
    required double distance,
  }) = _Restaurant;
}
