import 'package:quickbite/core/constants/hive_boxes.dart';
import 'package:quickbite/data/local/hive_storage.dart';
import 'package:quickbite/data/models/app_notification.dart';

class NotificationRepository {
  NotificationRepository(this._storage);

  final HiveStorage _storage;

  List<AppNotification> getAll() {
    final box = _storage.getBox(HiveBoxes.notifications);
    final list = box.values.whereType<AppNotification>().toList()
      ..sort((a, b) => b.createdAt.compareTo(a.createdAt));
    return list;
  }

  Future<void> add(AppNotification notification) async {
    final box = _storage.getBox(HiveBoxes.notifications);
    await box.put(notification.id, notification);
  }

  Future<void> markRead(String id) async {
    final box = _storage.getBox(HiveBoxes.notifications);
    final v = box.get(id);
    if (v is AppNotification) {
      await box.put(id, v.copyWith(readAt: DateTime.now()));
    }
  }

  Future<void> markAllRead() async {
    final box = _storage.getBox(HiveBoxes.notifications);
    final keys = box.keys.toList();
    for (final key in keys) {
      final v = box.get(key);
      if (v is AppNotification && v.readAt == null) {
        await box.put(key, v.copyWith(readAt: DateTime.now()));
      }
    }
  }
}
