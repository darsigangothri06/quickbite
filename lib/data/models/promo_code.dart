import 'package:freezed_annotation/freezed_annotation.dart';

part 'promo_code.freezed.dart';

@freezed
class PromoCode with _$PromoCode {
  const factory PromoCode({
    required String code,
    required String discountType,
    required double discountValue,
    required double minOrderAmount,
    required DateTime expiresAt,
  }) = _PromoCode;
}
