import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quickbite/data/models/app_notification.dart';
import 'package:quickbite/providers/app_providers.dart';

final notificationsProvider =
    AsyncNotifierProvider<NotificationsNotifier, List<AppNotification>>(
  NotificationsNotifier.new,
);

class NotificationsNotifier extends AsyncNotifier<List<AppNotification>> {
  @override
  Future<List<AppNotification>> build() async {
    return ref.read(notificationRepositoryProvider).getAll();
  }

  int get unreadCount {
    final list = state.valueOrNull;
    if (list == null) return 0;
    return list.where((n) => n.readAt == null).length;
  }

  Future<void> markRead(String id) async {
    await ref.read(notificationRepositoryProvider).markRead(id);
    state = AsyncValue.data(ref.read(notificationRepositoryProvider).getAll());
  }

  Future<void> markAllRead() async {
    await ref.read(notificationRepositoryProvider).markAllRead();
    state = AsyncValue.data(ref.read(notificationRepositoryProvider).getAll());
  }
}
