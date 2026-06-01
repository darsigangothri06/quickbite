import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:quickbite/core/constants/hive_boxes.dart';
import 'package:quickbite/data/models/payment_method.dart';
import 'package:quickbite/data/models/payment_method_type.dart';
import 'package:quickbite/providers/app_providers.dart';

final paymentMethodsProvider =
    AsyncNotifierProvider<PaymentMethodsNotifier, List<PaymentMethod>>(
      PaymentMethodsNotifier.new,
    );

class PaymentMethodsNotifier extends AsyncNotifier<List<PaymentMethod>> {
  static final List<PaymentMethod> _seed = [
    const PaymentMethod(
      id: 'pm_visa',
      type: PaymentMethodType.card,
      last4: '4242',
      label: 'Visa *4242',
    ),
    const PaymentMethod(
      id: 'pm_wallet',
      type: PaymentMethodType.wallet,
      label: 'Digital Wallet',
    ),
    const PaymentMethod(
      id: 'pm_cod',
      type: PaymentMethodType.cashOnDelivery,
      label: 'Cash on Delivery',
    ),
  ];

  Future<void> _writeAll(List<PaymentMethod> methods) async {
    final box = ref.read(hiveStorageProvider).getBox(HiveBoxes.paymentMethods);
    await box.clear();
    for (final m in methods) {
      await box.put(m.id, m);
    }
  }

  @override
  Future<List<PaymentMethod>> build() async {
    final box = ref.read(hiveStorageProvider).getBox(HiveBoxes.paymentMethods);
    var list = box.values.whereType<PaymentMethod>().toList();
    if (list.isEmpty) {
      await _writeAll(_seed);
      list = [..._seed];
    }
    list.sort((a, b) => a.label.compareTo(b.label));
    return list;
  }

  Future<void> add(PaymentMethod method) async {
    final current = state.value ?? await future;
    final next = [...current, method];
    await _writeAll(next);
    state = AsyncData(_sorted(next));
  }

  Future<void> remove(String id) async {
    final current = state.value ?? await future;
    final next = current.where((m) => m.id != id).toList();
    await _writeAll(next);
    state = AsyncData(_sorted(next));
  }

  List<PaymentMethod> _sorted(List<PaymentMethod> list) {
    final copy = [...list]..sort((a, b) => a.label.compareTo(b.label));
    return copy;
  }
}
