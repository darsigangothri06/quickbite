import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:quickbite/core/extensions/context_extensions.dart';
import 'package:quickbite/core/extensions/date_extensions.dart';
import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/core/widgets/empty_state_widget.dart';
import 'package:quickbite/core/widgets/error_retry_widget.dart';
import 'package:quickbite/core/widgets/page_wrapper.dart';
import 'package:quickbite/data/models/app_notification.dart';
import 'package:quickbite/features/notifications/providers/notifications_provider.dart';
import 'package:quickbite/features/notifications/widgets/notification_tile.dart';

class NotificationsScreen extends ConsumerWidget {
  const NotificationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncNotifications = ref.watch(notificationsProvider);
    final unreadCount = asyncNotifications.maybeWhen(
      data: (list) => list.where((n) => n.readAt == null).length,
      orElse: () => 0,
    );
    final isDark = context.isDarkMode;
    final bg = isDark ? AppColors.surfaceDark : AppColors.surfaceLight;

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        backgroundColor: bg,
        surfaceTintColor: Colors.transparent,
        title: Text(
          'Notifications',
          style: TextStyle(
            fontSize: 20.sp,
            fontWeight: FontWeight.w800,
            color: isDark ? AppColors.onSurfaceDark : AppColors.onSurfaceLight,
          ),
        ),
        actions: [
          TextButton(
            onPressed: unreadCount == 0
                ? null
                : () => ref.read(notificationsProvider.notifier).markAllRead(),
            child: Text(
              'Mark all read',
              style: TextStyle(
                fontWeight: FontWeight.w700,
                fontSize: 14.sp,
                color: unreadCount == 0
                    ? (isDark ? AppColors.outlineDark : AppColors.outlineLight)
                    : AppColors.primary,
              ),
            ),
          ),
          SizedBox(width: 4.w),
        ],
      ),
      body: PageWrapper(
        pageId: 'notifications',
        child: asyncNotifications.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (error, _) => ErrorRetryWidget(
            message: 'Could not load notifications. Please try again.',
            onRetry: () => ref.invalidate(notificationsProvider),
          ),
          data: (notifications) {
            if (notifications.isEmpty) {
              return EmptyStateWidget(
                icon: Icons.notifications_none_rounded,
                title: 'No notifications yet',
                subtitle:
                    'Order updates, promos, and reminders will appear here.',
              );
            }

            final today = notifications.where((n) => n.createdAt.isToday).toList();
            final earlier =
                notifications.where((n) => !n.createdAt.isToday).toList();

            return RefreshIndicator.adaptive(
              color: AppColors.primary,
              onRefresh: () => ref.refresh(notificationsProvider.future),
              child: ListView(
                padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
                children: [
                  if (today.isNotEmpty) ...[
                    _SectionHeader(title: 'Today'),
                    SizedBox(height: 10.h),
                    ...today.map(
                      (n) => _NotificationTileWithSpacing(notification: n),
                    ),
                  ],
                  if (earlier.isNotEmpty) ...[
                    SizedBox(height: today.isNotEmpty ? 20.h : 0),
                    _SectionHeader(title: 'Earlier'),
                    SizedBox(height: 10.h),
                    ...earlier.map(
                      (n) => _NotificationTileWithSpacing(notification: n),
                    ),
                  ],
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _NotificationTileWithSpacing extends ConsumerWidget {
  final AppNotification notification;

  const _NotificationTileWithSpacing({required this.notification});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return Padding(
      padding: EdgeInsets.only(bottom: 10.h),
      child: NotificationTile(
        notification: notification,
        onTap: () async {
          await ref.read(notificationsProvider.notifier).markRead(notification.id);
          if (!context.mounted) return;
          final oid = notification.orderId;
          if (oid != null && oid.isNotEmpty) {
            context.push('/orders/track/$oid');
          }
        },
      ),
    );
  }
}

class _SectionHeader extends StatelessWidget {
  final String title;

  const _SectionHeader({required this.title});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    return Padding(
      padding: EdgeInsets.only(left: 4.w, bottom: 2.h),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 13.sp,
          fontWeight: FontWeight.w800,
          letterSpacing: 0.4,
          color: isDark ? AppColors.outlineDark : AppColors.outlineLight,
        ),
      ),
    );
  }
}
