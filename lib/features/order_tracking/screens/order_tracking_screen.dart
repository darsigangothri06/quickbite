import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:quickbite/core/extensions/date_extensions.dart';
import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/core/utils/currency_formatter.dart';
import 'package:quickbite/core/widgets/error_retry_widget.dart';
import 'package:quickbite/core/widgets/page_wrapper.dart';
import 'package:quickbite/data/models/order_status.dart';
import 'package:quickbite/features/order_tracking/providers/order_tracking_provider.dart';
import 'package:quickbite/features/order_tracking/widgets/delivery_map_placeholder.dart';
import 'package:quickbite/features/order_tracking/widgets/order_status_stepper.dart';

class OrderTrackingScreen extends ConsumerStatefulWidget {
  const OrderTrackingScreen({super.key, required this.orderId});

  final String orderId;

  @override
  ConsumerState<OrderTrackingScreen> createState() =>
      _OrderTrackingScreenState();
}

class _OrderTrackingScreenState extends ConsumerState<OrderTrackingScreen> {
  final Map<OrderStatus, DateTime> _stepTimes = {};

  @override
  Widget build(BuildContext context) {
    final tracking = ref.watch(orderTrackingProvider(widget.orderId));

    ref.listen(orderTrackingProvider(widget.orderId), (previous, next) {
      next.whenData((state) {
        final st = state.currentStatus;
        if (!_stepTimes.containsKey(st)) {
          setState(() {
            _stepTimes[st] = DateTime.now();
          });
        }
      });
    });

    final isDark = Theme.of(context).brightness == Brightness.dark;
    final surface = isDark ? AppColors.surfaceDark : AppColors.surfaceLight;

    return Scaffold(
      backgroundColor: surface,
      appBar: AppBar(
        title: const Text('Track order'),
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => context.pop(),
        ),
      ),
      body: PageWrapper(
        pageId: 'order_tracking',
        child: tracking.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, __) => ErrorRetryWidget(
            message: e is StateError
                ? 'Order could not be found.'
                : 'Something went wrong. Try again.',
            onRetry: () =>
                ref.invalidate(orderTrackingProvider(widget.orderId)),
          ),
          data: (state) {
            final order = state.order;
            final est = state.estimatedDelivery ?? order.estimatedDeliveryAt;

            final placedTime = order.placedAt;
            final times = Map<OrderStatus, DateTime>.from(_stepTimes);
            times.putIfAbsent(OrderStatus.placed, () => placedTime);

            return CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              slivers: [
                SliverToBoxAdapter(child: SizedBox(height: 8.h)),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: const DeliveryMapPlaceholder(),
                  ),
                ),
                SliverToBoxAdapter(child: SizedBox(height: 20.h)),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Text(
                      'Estimated arrival',
                      style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            color: Theme.of(context).colorScheme.outline,
                          ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.fromLTRB(16.w, 4.h, 16.w, 4.h),
                    child: Text(
                      est == null ? 'Arriving soon' : est.formatDateTime,
                      style: Theme.of(context).textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.bold,
                          ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: SizedBox(height: 12.h)),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: OrderStatusStepper(
                      currentStatus: state.currentStatus,
                      placedAt: order.placedAt,
                      stepTimestamps: times,
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: SizedBox(height: 24.h)),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: _RestaurantHeader(
                      name: order.restaurantName,
                      imageUrl: order.restaurantImageUrl,
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: SizedBox(height: 12.h)),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: _SummaryCard(
                      orderTotal: order.total,
                      itemCount: order.items.fold<int>(
                        0,
                        (s, i) => s + i.quantity,
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(child: SizedBox(height: 48.h)),
              ],
            );
          },
        ),
      ),
    );
  }
}

class _RestaurantHeader extends StatelessWidget {
  const _RestaurantHeader({required this.name, required this.imageUrl});

  final String name;
  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Material(
      color: isDark
          ? AppColors.surfaceVariantDark
          : AppColors.surfaceVariantLight,
      borderRadius: BorderRadius.circular(14.r),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Row(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10.r),
              child: SizedBox(
                width: 56.w,
                height: 56.w,
                child: _RestaurantImage(imageUrl: imageUrl),
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    name,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                  ),
                  SizedBox(height: 2.h),
                  Text(
                    'Order details',
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: Theme.of(context).colorScheme.outline,
                        ),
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

class _RestaurantImage extends StatelessWidget {
  const _RestaurantImage({required this.imageUrl});

  final String imageUrl;

  bool get _isNetwork =>
      imageUrl.startsWith('http://') || imageUrl.startsWith('https://');

  @override
  Widget build(BuildContext context) {
    if (!_isNetwork) {
      return ColoredBox(
        color: AppColors.surfaceVariantDark,
        child: Icon(Icons.storefront, size: 28.sp),
      );
    }
    return Image.network(
      imageUrl,
      fit: BoxFit.cover,
      loadingBuilder: (ctx, child, prog) =>
          prog == null ? child : Container(color: AppColors.surfaceVariantLight),
      errorBuilder: (_, __, ___) => ColoredBox(
        color: AppColors.surfaceVariantDark,
        child: Icon(Icons.fastfood, size: 28.sp),
      ),
    );
  }
}

class _SummaryCard extends StatelessWidget {
  const _SummaryCard({
    required this.orderTotal,
    required this.itemCount,
  });

  final double orderTotal;
  final int itemCount;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Material(
      color: isDark
          ? AppColors.surfaceVariantDark
          : AppColors.surfaceVariantLight,
      borderRadius: BorderRadius.circular(14.r),
      child: Padding(
        padding: EdgeInsets.all(16.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              '$itemCount items',
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            Text(
              CurrencyFormatter.format(orderTotal),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: AppColors.primary,
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
