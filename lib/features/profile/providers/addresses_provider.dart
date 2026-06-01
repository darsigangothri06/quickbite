import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:quickbite/data/models/address.dart';
import 'package:quickbite/providers/app_providers.dart';

final addressesProvider =
    AsyncNotifierProvider<AddressesNotifier, List<Address>>(
      AddressesNotifier.new,
    );

class AddressesNotifier extends AsyncNotifier<List<Address>> {
  static final List<Address> _seedAddresses = [
    const Address(
      id: 'addr_home',
      label: 'Home',
      street: '742 Evergreen Terrace',
      city: 'Springfield',
      zipCode: '62701',
      latitude: 39.7817,
      longitude: -89.6501,
      isDefault: true,
    ),
    const Address(
      id: 'addr_work',
      label: 'Work',
      street: '100 Commerce Plaza',
      city: 'Springfield',
      zipCode: '62702',
      latitude: 39.8001,
      longitude: -89.6442,
      isDefault: false,
    ),
  ];

  @override
  Future<List<Address>> build() async {
    final repo = ref.read(userRepositoryProvider);
    var list = await repo.getAddresses();
    if (list.isEmpty) {
      for (final a in _seedAddresses) {
        await repo.saveAddress(a);
      }
      list = await repo.getAddresses();
    }
    list.sort((a, b) {
      if (a.isDefault != b.isDefault) {
        return a.isDefault ? -1 : 1;
      }
      return a.label.compareTo(b.label);
    });
    return list;
  }

  Future<void> _persistList(List<Address> next) async {
    final repo = ref.read(userRepositoryProvider);
    final existing = await repo.getAddresses();
    final nextIds = next.map((e) => e.id).toSet();
    for (final old in existing) {
      if (!nextIds.contains(old.id)) {
        await repo.deleteAddress(old.id);
      }
    }
    for (final a in next) {
      await repo.saveAddress(a);
    }
    state = AsyncData(_sorted(next));
  }

  List<Address> _sorted(List<Address> list) {
    final copy = [...list];
    copy.sort((a, b) {
      if (a.isDefault != b.isDefault) {
        return a.isDefault ? -1 : 1;
      }
      return a.label.compareTo(b.label);
    });
    return copy;
  }

  Future<void> add(Address address) async {
    final current = state.value ?? await future;
    final List<Address> next;
    if (address.isDefault) {
      next = [
        ...current.map((a) => a.copyWith(isDefault: false)),
        address,
      ];
    } else {
      next = [...current, address];
    }
    await _persistList(next);
  }

  Future<void> updateAddress(Address address) async {
    final current = state.value ?? await future;
    final List<Address> next;
    if (address.isDefault) {
      next = current
          .map((a) {
            if (a.id == address.id) return address;
            return a.copyWith(isDefault: false);
          })
          .toList();
    } else {
      next = current.map((a) => a.id == address.id ? address : a).toList();
    }
    await _persistList(next);
  }

  Future<void> delete(String id) async {
    final current = state.value ?? await future;
    await ref.read(userRepositoryProvider).deleteAddress(id);
    var next = current.where((a) => a.id != id).toList();
    if (next.any((a) => a.isDefault)) {
      state = AsyncData(_sorted(next));
      return;
    }
    if (next.isNotEmpty) {
      next = next
          .map((a) => a.id == next.first.id ? a.copyWith(isDefault: true) : a)
          .toList();
    }
    await _persistList(next);
  }

  Future<void> setDefault(String id) async {
    final current = state.value ?? await future;
    final next = current
        .map((a) => a.copyWith(isDefault: a.id == id))
        .toList();
    await _persistList(next);
  }
}
