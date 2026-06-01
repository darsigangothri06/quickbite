import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:quickbite/core/constants/hive_boxes.dart';
import 'package:quickbite/providers/app_providers.dart';

class NotificationSettings {
  const NotificationSettings({
    required this.orderUpdates,
    required this.promotions,
    required this.ratingReminders,
  });

  final bool orderUpdates;
  final bool promotions;
  final bool ratingReminders;

  NotificationSettings copyWith({
    bool? orderUpdates,
    bool? promotions,
    bool? ratingReminders,
  }) {
    return NotificationSettings(
      orderUpdates: orderUpdates ?? this.orderUpdates,
      promotions: promotions ?? this.promotions,
      ratingReminders: ratingReminders ?? this.ratingReminders,
    );
  }
}

final notificationSettingsProvider =
    NotifierProvider<NotificationSettingsNotifier, NotificationSettings>(
      NotificationSettingsNotifier.new,
    );

class NotificationSettingsNotifier extends Notifier<NotificationSettings> {
  static const String _orderKey = 'notify_order_updates';
  static const String _promoKey = 'notify_promotions';
  static const String _ratingKey = 'notify_rating_reminders';

  @override
  NotificationSettings build() {
    final box = ref.read(hiveStorageProvider).getBox(HiveBoxes.settings);
    bool readBool(String key) {
      final v = box.get(key);
      return v is bool ? v : true;
    }

    return NotificationSettings(
      orderUpdates: readBool(_orderKey),
      promotions: readBool(_promoKey),
      ratingReminders: readBool(_ratingKey),
    );
  }

  Future<void> setOrderUpdates(bool value) async {
    state = state.copyWith(orderUpdates: value);
    final box = ref.read(hiveStorageProvider).getBox(HiveBoxes.settings);
    await box.put(_orderKey, value);
  }

  Future<void> setPromotions(bool value) async {
    state = state.copyWith(promotions: value);
    final box = ref.read(hiveStorageProvider).getBox(HiveBoxes.settings);
    await box.put(_promoKey, value);
  }

  Future<void> setRatingReminders(bool value) async {
    state = state.copyWith(ratingReminders: value);
    final box = ref.read(hiveStorageProvider).getBox(HiveBoxes.settings);
    await box.put(_ratingKey, value);
  }
}
