import 'package:quickbite/data/models/promo_code.dart';

class SeedPromos {
  SeedPromos._();

  static List<PromoCode> generate() {
    return [
      PromoCode(
        code: 'WELCOME10',
        discountType: 'percentage',
        discountValue: 10.0,
        minOrderAmount: 0.0,
        expiresAt: DateTime.utc(2027, 12, 31),
      ),
      PromoCode(
        code: 'FIRST50',
        discountType: 'flat',
        discountValue: 5.0,
        minOrderAmount: 15.0,
        expiresAt: DateTime.utc(2027, 6, 30),
      ),
      PromoCode(
        code: 'FREEDEL',
        discountType: 'flat',
        discountValue: 4.99,
        minOrderAmount: 10.0,
        expiresAt: DateTime.utc(2027, 12, 31),
      ),
      PromoCode(
        code: 'QUICK20',
        discountType: 'percentage',
        discountValue: 20.0,
        minOrderAmount: 25.0,
        expiresAt: DateTime.utc(2027, 3, 31),
      ),
      PromoCode(
        code: 'LUNCH15',
        discountType: 'percentage',
        discountValue: 15.0,
        minOrderAmount: 12.0,
        expiresAt: DateTime.utc(2027, 9, 30),
      ),
    ];
  }
}
