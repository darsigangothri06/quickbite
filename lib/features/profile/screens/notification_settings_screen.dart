import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/core/widgets/page_wrapper.dart';
import 'package:quickbite/features/profile/providers/notification_settings_provider.dart';

class NotificationSettingsScreen extends ConsumerWidget {
  const NotificationSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final settings = ref.watch(notificationSettingsProvider);
    final notifier = ref.read(notificationSettingsProvider.notifier);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: PageWrapper(
        pageId: 'profile_notification_settings',
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          children: [
            Card(
              elevation: 0,
              color: Theme.of(context).brightness == Brightness.dark
                  ? AppColors.surfaceVariantDark
                  : AppColors.surfaceVariantLight,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
                side: BorderSide(
                  color: Theme.of(context).brightness == Brightness.dark
                      ? AppColors.outlineDark
                      : AppColors.outlineLight,
                ),
              ),
              child: Column(
                children: [
                  SwitchListTile.adaptive(
                    activeTrackColor:
                        AppColors.primary.withValues(alpha: 0.45),
                    activeThumbColor: AppColors.primary,
                    title: const Text('Order updates'),
                    subtitle: Text(
                      'Status changes, delivery ETA, receipts',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    value: settings.orderUpdates,
                    onChanged: (v) => notifier.setOrderUpdates(v),
                  ),
                  Divider(
                    height: 1,
                    color: Theme.of(context).brightness == Brightness.dark
                        ? AppColors.outlineDark
                        : AppColors.outlineLight,
                  ),
                  SwitchListTile.adaptive(
                    activeTrackColor:
                        AppColors.primary.withValues(alpha: 0.45),
                    activeThumbColor: AppColors.primary,
                    title: const Text('Promotions'),
                    subtitle: Text(
                      'Offers, discounts, and featured restaurants',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    value: settings.promotions,
                    onChanged: (v) => notifier.setPromotions(v),
                  ),
                  Divider(
                    height: 1,
                    color: Theme.of(context).brightness == Brightness.dark
                        ? AppColors.outlineDark
                        : AppColors.outlineLight,
                  ),
                  SwitchListTile.adaptive(
                    activeTrackColor:
                        AppColors.primary.withValues(alpha: 0.45),
                    activeThumbColor: AppColors.primary,
                    title: const Text('Rating reminders'),
                    subtitle: Text(
                      'Prompts to rate after completed orders',
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    value: settings.ratingReminders,
                    onChanged: (v) => notifier.setRatingReminders(v),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
