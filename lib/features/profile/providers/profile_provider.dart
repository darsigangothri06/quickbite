import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:quickbite/data/models/user_profile.dart';
import 'package:quickbite/providers/app_providers.dart';

final profileProvider =
    AsyncNotifierProvider<ProfileNotifier, UserProfile>(ProfileNotifier.new);

class ProfileNotifier extends AsyncNotifier<UserProfile> {
  static final UserProfile _defaultProfile = UserProfile(
    id: 'user_1',
    name: 'Alex Johnson',
    email: 'alex@quickbite.com',
    phone: '+1 555-0123',
  );

  @override
  Future<UserProfile> build() async {
    final repo = ref.read(userRepositoryProvider);
    var profile = repo.getProfile();
    if (profile == null) {
      profile = _defaultProfile;
      await repo.saveProfile(profile);
    }
    return profile;
  }

  Future<void> updateName(String name) async {
    final current = state.value ?? await future;
    final updated = current.copyWith(name: name.trim());
    await ref.read(userRepositoryProvider).saveProfile(updated);
    state = AsyncData(updated);
  }

  Future<void> updatePhone(String phone) async {
    final current = state.value ?? await future;
    final updated = current.copyWith(phone: phone.trim());
    await ref.read(userRepositoryProvider).saveProfile(updated);
    state = AsyncData(updated);
  }

  Future<void> updateEmail(String email) async {
    final current = state.value ?? await future;
    final updated = current.copyWith(email: email.trim());
    await ref.read(userRepositoryProvider).saveProfile(updated);
    state = AsyncData(updated);
  }
}
