import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:quickbite/core/extensions/date_extensions.dart';
import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/core/widgets/error_retry_widget.dart';
import 'package:quickbite/core/widgets/page_wrapper.dart';
import 'package:quickbite/data/models/order.dart';
import 'package:quickbite/providers/app_providers.dart';

final _orderConfirmationDetailProvider =
    FutureProvider.autoDispose.family<Order?, String>((ref, id) {
  return ref.read(orderRepositoryProvider).getById(id);
});

class OrderConfirmationScreen extends ConsumerWidget {
  const OrderConfirmationScreen({super.key, required this.orderId});

  final String orderId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final surface = isDark ? AppColors.surfaceDark : AppColors.surfaceLight;

    final orderAsync = ref.watch(_orderConfirmationDetailProvider(orderId));

    return Scaffold(
      backgroundColor: surface,
      appBar: AppBar(
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        automaticallyImplyLeading: false,
      ),
      body: PageWrapper(
        pageId: 'order_confirmation',
        child: orderAsync.when(
          loading: () =>
              Center(child: CircularProgressIndicator(color: scheme.primary)),
          error: (_, __) => ErrorRetryWidget(
            message: 'Could not load order details.',
            onRetry: () =>
                ref.invalidate(_orderConfirmationDetailProvider(orderId)),
          ),
          data: (order) {
            if (order == null) {
              return ErrorRetryWidget(
                message: 'Order not found.',
                onRetry: () =>
                    ref.invalidate(_orderConfirmationDetailProvider(orderId)),
              );
            }
            final est = order.estimatedDeliveryAt;
            return Padding(
              padding: EdgeInsets.symmetric(horizontal: 24.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  SizedBox(height: 24.h),
                  Center(
                    child: Container(
                      width: 92.w,
                      height: 92.w,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: AppColors.success.withValues(alpha: 0.14),
                      ),
                      child: Icon(
                        Icons.check_circle_rounded,
                        size: 56.sp,
                        color: AppColors.success,
                      ),
                    ),
                  ),
                  SizedBox(height: 24.h),
                  Text(
                    'Order placed!',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: isDark
                              ? AppColors.onBackgroundDark
                              : AppColors.onBackgroundLight,
                        ),
                  ),
                  SizedBox(height: 8.h),
                  Text(
                    'We\'ll keep you posted as your food is prepared.',
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: scheme.outline,
                        ),
                  ),
                  SizedBox(height: 32.h),
                  _KvRow(label: 'Order ID', value: order.id),
                  SizedBox(height: 16.h),
                  _KvRow(
                    label: 'Estimated delivery',
                    value: est == null
                        ? 'Soon'
                        : '${est.formatDateTime} (${DateFormat.Hm().format(est)})',
                  ),
                  const Spacer(),
                  FilledButton(
                    onPressed: () =>
                        context.pushReplacement('/orders/track/${order.id}'),
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.onPrimary,
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14.r),
                      ),
                    ),
                    child: const Text(
                      'Track order',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                  ),
                  SizedBox(height: 12.h),
                  OutlinedButton(
                    onPressed: () => context.go('/home'),
                    style: OutlinedButton.styleFrom(
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14.r),
                      ),
                    ),
                    child: const Text('Back to home'),
                  ),
                  SizedBox(height: 28.h),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class _KvRow extends StatelessWidget {
  const _KvRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return DecoratedBox(
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.surfaceVariantDark
            : AppColors.surfaceVariantLight,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              label,
              style: Theme.of(context).textTheme.labelMedium?.copyWith(
                    color: Theme.of(context).colorScheme.outline,
                  ),
            ),
            SizedBox(height: 4.h),
            SelectableText(
              value,
              style: Theme.of(context).textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
