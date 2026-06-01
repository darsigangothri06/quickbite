import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:quickbite/data/models/app_notification.dart';
import 'package:quickbite/data/models/order_status.dart';
import 'package:quickbite/data/repositories/notification_repository.dart';
import 'package:uuid/uuid.dart';

class NotificationService {
  final FlutterLocalNotificationsPlugin _plugin;
  final NotificationRepository _notificationRepo;
  final _uuid = const Uuid();

  NotificationService(this._plugin, this._notificationRepo);

  Future<void> init() async {
    const androidSettings =
        AndroidInitializationSettings('@mipmap/ic_launcher');
    const iosSettings = DarwinInitializationSettings();
    const settings = InitializationSettings(
      android: androidSettings,
      iOS: iosSettings,
    );
    await _plugin.initialize(settings);
  }

  Future<void> showOrderUpdate(String orderId, OrderStatus status) async {
    final title = _orderStatusTitle(status);
    final body = _orderStatusBody(orderId, status);

    await _showNotification(
      title: title,
      body: body,
      type: 'order_${status.name}',
      orderId: orderId,
    );
  }

  Future<void> showPromo(String title, String body) async {
    await _showNotification(
      title: title,
      body: body,
      type: 'promoAvailable',
    );
  }

  Future<void> scheduleRatingReminder(String orderId, Duration delay) async {
    final scheduledDate = DateTime.now().add(delay);
    final id = scheduledDate.millisecondsSinceEpoch ~/ 1000;

    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        'rating_reminders',
        'Rating Reminders',
        channelDescription: 'Reminders to rate your order',
        importance: Importance.defaultImportance,
      ),
      iOS: DarwinNotificationDetails(),
    );

    await _plugin.show(
      id,
      'How was your meal?',
      'Rate your recent order and help others discover great food!',
      details,
    );

    await _notificationRepo.add(AppNotification(
      id: _uuid.v4(),
      title: 'How was your meal?',
      body: 'Rate your recent order and help others discover great food!',
      type: 'ratingReminder',
      orderId: orderId,
      createdAt: scheduledDate,
    ));
  }

  Future<void> _showNotification({
    required String title,
    required String body,
    required String type,
    String? orderId,
  }) async {
    final id = DateTime.now().millisecondsSinceEpoch ~/ 1000;

    const details = NotificationDetails(
      android: AndroidNotificationDetails(
        'order_updates',
        'Order Updates',
        channelDescription: 'Updates about your food orders',
        importance: Importance.high,
        priority: Priority.high,
      ),
      iOS: DarwinNotificationDetails(),
    );

    await _plugin.show(id, title, body, details);

    await _notificationRepo.add(AppNotification(
      id: _uuid.v4(),
      title: title,
      body: body,
      type: type,
      orderId: orderId,
      createdAt: DateTime.now(),
    ));
  }

  String _orderStatusTitle(OrderStatus status) => switch (status) {
        OrderStatus.confirmed => 'Order Confirmed!',
        OrderStatus.preparing => 'Preparing Your Food',
        OrderStatus.pickedUp => 'Order Picked Up!',
        OrderStatus.onTheWay => 'On the Way!',
        OrderStatus.delivered => 'Order Delivered!',
        OrderStatus.cancelled => 'Order Cancelled',
        OrderStatus.placed => 'Order Placed',
      };

  String _orderStatusBody(String orderId, OrderStatus status) =>
      switch (status) {
        OrderStatus.confirmed =>
          'The restaurant has accepted your order.',
        OrderStatus.preparing =>
          'Your food is being prepared with care.',
        OrderStatus.pickedUp =>
          'A rider has picked up your order.',
        OrderStatus.onTheWay =>
          'Your food is on its way to you!',
        OrderStatus.delivered =>
          'Enjoy your meal! Don\'t forget to rate your experience.',
        OrderStatus.cancelled =>
          'Your order has been cancelled.',
        OrderStatus.placed =>
          'Your order has been placed successfully.',
      };
}
