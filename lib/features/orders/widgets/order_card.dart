import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/core/utils/currency_formatter.dart';
import 'package:quickbite/data/models/order.dart';
import 'package:quickbite/data/models/order_status.dart';
import 'package:quickbite/features/cart/providers/cart_provider.dart';

class OrderCard extends ConsumerWidget {
  const OrderCard({super.key, required this.order});

  final Order order;

  static Color _badgeColor(OrderStatus s) => switch (s) {
        OrderStatus.placed => Colors.blue.shade700,
        OrderStatus.confirmed => Colors.orange.shade700,
        OrderStatus.preparing => Colors.amber.shade800,
        OrderStatus.pickedUp => Colors.teal.shade700,
        OrderStatus.onTheWay => Colors.indigo.shade700,
        OrderStatus.delivered => AppColors.success,
        OrderStatus.cancelled => Colors.red.shade700,
      };

  static String _badgeLabel(OrderStatus s) => switch (s) {
        OrderStatus.placed => 'Placed',
        OrderStatus.confirmed => 'Confirmed',
        OrderStatus.preparing => 'Preparing',
        OrderStatus.pickedUp => 'Picked up',
        OrderStatus.onTheWay => 'On the way',
        OrderStatus.delivered => 'Delivered',
        OrderStatus.cancelled => 'Cancelled',
      };

  bool get _showTrack =>
      order.status != OrderStatus.delivered &&
      order.status != OrderStatus.cancelled;

  bool get _showReorder =>
      order.status == OrderStatus.delivered ||
      order.status == OrderStatus.cancelled;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final itemCount =
        order.items.fold<int>(0, (sum, line) => sum + line.quantity);
    final dateLabel =
        DateFormat('MMM d, yyyy • h:mm a').format(order.placedAt);
    final scheme = Theme.of(context).colorScheme;

    Future<void> onReorder() async {
      final notifier = ref.read(cartProvider.notifier);
      final messenger = ScaffoldMessenger.of(context);

      await notifier.clear();

      try {
        for (final line in order.items) {
          final ok = await notifier.addItem(
            line.menuItem,
            line.selectedCustomizations,
            line.specialInstructions,
            line.restaurantId,
          );
          if (!ok) {
            messenger.showSnackBar(
              SnackBar(
                content: Text(
                  ref.read(cartProvider).errorMessage ??
                      'Cannot add items to cart.',
                ),
              ),
            );
            return;
          }

          final cartAfter = ref.read(cartProvider);
          if (cartAfter.items.isEmpty) continue;
          final added = cartAfter.items.last;
          if (added.quantity != line.quantity) {
            await notifier.updateQuantity(added.id, line.quantity);
          }
        }

        messenger.showSnackBar(
          SnackBar(
            content: Text(
              'Added ${order.items.length} line(s) to your cart.',
            ),
          ),
        );
        if (context.mounted) context.go('/cart');
      } catch (_) {
        messenger.showSnackBar(
          const SnackBar(content: Text('Reorder failed. Try again.')),
        );
      }
    }

    return Material(
      color: isDark
          ? AppColors.surfaceVariantDark
          : AppColors.surfaceVariantLight,
      elevation: 0,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14.r)),
      child: Padding(
        padding: EdgeInsets.all(12.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(10.r),
                  child: SizedBox(
                    width: 56.w,
                    height: 56.w,
                    child: _RestaurantThumb(url: order.restaurantImageUrl),
                  ),
                ),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        order.restaurantName,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        dateLabel,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: scheme.outline,
                            ),
                      ),
                    ],
                  ),
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: _badgeColor(order.status).withValues(alpha: 0.12),
                    borderRadius: BorderRadius.circular(999),
                  ),
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
                    child: Text(
                      _badgeLabel(order.status),
                      style: TextStyle(
                        color: _badgeColor(order.status),
                        fontWeight: FontWeight.w600,
                        fontSize: 11.sp,
                      ),
                    ),
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            Row(
              children: [
                Text(
                  '$itemCount ${itemCount == 1 ? 'item' : 'items'} • '
                  '${CurrencyFormatter.format(order.total)}',
                  style: Theme.of(context).textTheme.bodyMedium,
                ),
                const Spacer(),
                if (_showTrack)
                  TextButton.icon(
                    onPressed: () => context.push('/orders/track/${order.id}'),
                    icon: const Icon(Icons.map_outlined, size: 18),
                    label: const Text('Track'),
                  ),
                if (_showReorder)
                  FilledButton.tonalIcon(
                    onPressed: order.items.isEmpty ? null : onReorder,
                    icon: const Icon(Icons.replay, size: 18),
                    label: const Text('Reorder'),
                  ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _RestaurantThumb extends StatelessWidget {
  const _RestaurantThumb({required this.url});

  final String url;

  bool get _remote =>
      url.startsWith('http://') || url.startsWith('https://');

  @override
  Widget build(BuildContext context) {
    if (!_remote) {
      return ColoredBox(
        color: AppColors.surfaceVariantDark,
        child: Icon(Icons.storefront, size: 28.sp),
      );
    }
    return Image.network(
      url,
      fit: BoxFit.cover,
      loadingBuilder: (ctx, w, prog) =>
          prog == null ? w : Container(color: AppColors.surfaceVariantLight),
      errorBuilder: (_, __, ___) => ColoredBox(
        color: AppColors.surfaceVariantDark,
        child: Icon(Icons.fastfood, size: 28.sp),
      ),
    );
  }
}
