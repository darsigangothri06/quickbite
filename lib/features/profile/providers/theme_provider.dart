import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:quickbite/core/constants/hive_boxes.dart';
import 'package:quickbite/providers/app_providers.dart';

final themeProvider =
    NotifierProvider<ThemeNotifier, ThemeMode>(ThemeNotifier.new);

class ThemeNotifier extends Notifier<ThemeMode> {
  static const String _themeModeKey = 'theme_mode';

  @override
  ThemeMode build() {
    final box = ref.read(hiveStorageProvider).getBox(HiveBoxes.settings);
    final raw = box.get(_themeModeKey);
    if (raw is int && raw >= 0 && raw < ThemeMode.values.length) {
      return ThemeMode.values[raw];
    }
    return ThemeMode.system;
  }

  Future<void> setTheme(ThemeMode mode) async {
    state = mode;
    final box = ref.read(hiveStorageProvider).getBox(HiveBoxes.settings);
    await box.put(_themeModeKey, mode.index);
  }
}
