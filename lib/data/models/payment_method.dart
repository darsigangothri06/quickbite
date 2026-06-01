import 'package:freezed_annotation/freezed_annotation.dart';
import 'payment_method_type.dart';

part 'payment_method.freezed.dart';

@freezed
class PaymentMethod with _$PaymentMethod {
  const factory PaymentMethod({
    required String id,
    required PaymentMethodType type,
    String? last4,
    required String label,
  }) = _PaymentMethod;
}
