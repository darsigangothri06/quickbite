import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quickbite/core/extensions/context_extensions.dart';
import 'package:quickbite/core/extensions/date_extensions.dart';
import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/data/models/app_notification.dart';

class NotificationTile extends StatelessWidget {
  final AppNotification notification;
  final VoidCallback onTap;

  const NotificationTile({
    super.key,
    required this.notification,
    required this.onTap,
  });

  IconData _iconForType(String type) {
    if (type.startsWith('order_')) {
      return Icons.receipt_long_rounded;
    }
    switch (type) {
      case 'promoAvailable':
        return Icons.local_offer_rounded;
      case 'ratingReminder':
        return Icons.star_rounded;
      default:
        return Icons.notifications_none_rounded;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final isUnread = notification.readAt == null;
    final surface = isDark ? AppColors.surfaceDark : AppColors.surfaceLight;

    final tileBg = isUnread
        ? AppColors.primary.withValues(alpha: isDark ? 0.14 : 0.08)
        : surface;

    final borderColor =
        isDark ? AppColors.outlineDark.withValues(alpha: 0.35) : AppColors.outlineLight;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(14.r),
        child: Ink(
          decoration: BoxDecoration(
            color: tileBg,
            borderRadius: BorderRadius.circular(14.r),
            border: Border.all(color: borderColor.withValues(alpha: 0.6)),
          ),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 14.h),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.all(10.w),
                  decoration: BoxDecoration(
                    color: AppColors.primary.withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                  child: Icon(
                    _iconForType(notification.type),
                    color: AppColors.primary,
                    size: 22.sp,
                  ),
                ),
                SizedBox(width: 12.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        notification.title,
                        style: context.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: isDark
                              ? AppColors.onSurfaceDark
                              : AppColors.onSurfaceLight,
                        ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        notification.body,
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: isDark
                              ? AppColors.onSurfaceDark.withValues(alpha: 0.75)
                              : AppColors.onSurfaceLight.withValues(alpha: 0.75),
                          height: 1.35,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Text(
                        notification.createdAt.timeAgo,
                        style: context.textTheme.labelMedium?.copyWith(
                          color: isDark ? AppColors.outlineDark : AppColors.outlineLight,
                          fontWeight: FontWeight.w600,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
