import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:quickbite/core/constants/hive_boxes.dart';

final onboardingProvider = NotifierProvider<OnboardingNotifier, int>(
  OnboardingNotifier.new,
);

class OnboardingNotifier extends Notifier<int> {
  @override
  int build() => 0;

  void setPage(int index) {
    if (index >= 0 && index < 3) {
      state = index;
    }
  }

  Future<void> completeOnboarding() async {
    final settingsBox = Hive.box<dynamic>(HiveBoxes.settings);
    await settingsBox.put('onboardingComplete', true);
  }
}
