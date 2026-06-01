import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/core/widgets/empty_state_widget.dart';
import 'package:quickbite/core/widgets/page_wrapper.dart';
import 'package:quickbite/data/models/order.dart';
import 'package:quickbite/data/models/order_status.dart';
import 'package:quickbite/features/orders/providers/order_history_provider.dart';
import 'package:quickbite/features/orders/widgets/order_card.dart';

class OrderHistoryScreen extends ConsumerWidget {
  const OrderHistoryScreen({super.key});

  static bool _isActive(Order o) =>
      o.status != OrderStatus.delivered && o.status != OrderStatus.cancelled;

  static bool _isPast(Order o) =>
      o.status == OrderStatus.delivered || o.status == OrderStatus.cancelled;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final ordersAsync = ref.watch(orderHistoryProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.surfaceDark : AppColors.surfaceLight;

    Future<void> onRefresh() async {
      await ref.read(orderHistoryProvider.notifier).refresh();
    }

    return DefaultTabController(
      length: 2,
      child: Scaffold(
        backgroundColor: bg,
        appBar: AppBar(
          title: const Text('Orders'),
          backgroundColor: bg,
          surfaceTintColor: Colors.transparent,
          bottom: TabBar(
            dividerColor:
                Theme.of(context).dividerColor.withValues(alpha: 0.2),
            labelColor: AppColors.primary,
            unselectedLabelColor: Theme.of(context).colorScheme.outline,
            indicatorColor: AppColors.primary,
            tabs: const [
              Tab(text: 'Active'),
              Tab(text: 'Past'),
            ],
          ),
        ),
        body: PageWrapper(
          pageId: 'order_history',
          child: TabBarView(
            children: [
              _OrdersTabBody(
                providerResult: ordersAsync,
                filter: _isActive,
                emptySubtitle: 'You have no orders in progress.',
                onRefresh: onRefresh,
              ),
              _OrdersTabBody(
                providerResult: ordersAsync,
                filter: _isPast,
                emptySubtitle:
                    'Past deliveries and cancellations will appear here.',
                onRefresh: onRefresh,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _OrdersTabBody extends StatelessWidget {
  const _OrdersTabBody({
    required this.providerResult,
    required this.filter,
    required this.emptySubtitle,
    required this.onRefresh,
  });

  final AsyncValue<List<Order>> providerResult;
  final bool Function(Order) filter;
  final String emptySubtitle;
  final Future<void> Function() onRefresh;

  @override
  Widget build(BuildContext context) {
    return providerResult.when(
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(
        child: Padding(
          padding: EdgeInsets.all(24.w),
          child: Text(
            'Could not load orders.',
            style: Theme.of(context).textTheme.titleMedium,
            textAlign: TextAlign.center,
          ),
        ),
      ),
      data: (orders) {
        final filtered = orders.where(filter).toList(growable: false);
        if (filtered.isEmpty) {
          return RefreshIndicator(
            color: AppColors.primary,
            onRefresh: onRefresh,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: EdgeInsets.only(top: 48.h),
              children: [
                EmptyStateWidget(
                  icon: Icons.receipt_long_outlined,
                  title: 'No orders yet',
                  subtitle: emptySubtitle,
                ),
              ],
            ),
          );
        }
        return RefreshIndicator(
          color: AppColors.primary,
          onRefresh: onRefresh,
          child: ListView.separated(
            physics: const AlwaysScrollableScrollPhysics(),
            padding: EdgeInsets.fromLTRB(16.w, 12.h, 16.w, 24.h),
            itemCount: filtered.length,
            separatorBuilder: (_, __) => SizedBox(height: 12.h),
            itemBuilder: (context, index) => OrderCard(
              order: filtered[index],
            ),
          ),
        );
      },
    );
  }
}
