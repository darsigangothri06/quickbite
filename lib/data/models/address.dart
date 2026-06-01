import 'package:freezed_annotation/freezed_annotation.dart';

part 'address.freezed.dart';

@freezed
class Address with _$Address {
  const factory Address({
    required String id,
    required String label,
    required String street,
    required String city,
    required String zipCode,
    required double latitude,
    required double longitude,
    @Default(false) bool isDefault,
  }) = _Address;
}
