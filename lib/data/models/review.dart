import 'package:freezed_annotation/freezed_annotation.dart';

part 'review.freezed.dart';

@freezed
class Review with _$Review {
  const factory Review({
    required String id,
    required String orderId,
    required String restaurantId,
    required double rating,
    required String comment,
    required DateTime createdAt,
  }) = _Review;
}
