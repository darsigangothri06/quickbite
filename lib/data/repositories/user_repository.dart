import 'package:quickbite/core/constants/hive_boxes.dart';
import 'package:quickbite/data/local/hive_storage.dart';
import 'package:quickbite/data/models/address.dart';
import 'package:quickbite/data/models/user_profile.dart';

class UserRepository {
  UserRepository(this._storage);

  final HiveStorage _storage;

  static const String _profileKey = 'profile';

  UserProfile? getProfile() {
    final box = _storage.getBox(HiveBoxes.userProfile);
    final v = box.get(_profileKey);
    return v is UserProfile ? v : null;
  }

  Future<void> saveProfile(UserProfile profile) async {
    final box = _storage.getBox(HiveBoxes.userProfile);
    await box.put(_profileKey, profile);
  }

  Future<List<Address>> getAddresses() async {
    final box = _storage.getBox(HiveBoxes.addresses);
    return box.values.whereType<Address>().toList();
  }

  Future<void> saveAddress(Address address) async {
    final box = _storage.getBox(HiveBoxes.addresses);
    await box.put(address.id, address);
  }

  Future<void> deleteAddress(String id) async {
    final box = _storage.getBox(HiveBoxes.addresses);
    await box.delete(id);
  }
}
