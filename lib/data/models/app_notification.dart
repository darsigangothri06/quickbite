import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_notification.freezed.dart';

@freezed
class AppNotification with _$AppNotification {
  const factory AppNotification({
    required String id,
    required String title,
    required String body,
    required String type,
    String? orderId,
    DateTime? readAt,
    required DateTime createdAt,
  }) = _AppNotification;
}
