import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:quickbite/core/extensions/context_extensions.dart';
import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/core/widgets/error_retry_widget.dart';
import 'package:quickbite/core/widgets/page_wrapper.dart';
import 'package:quickbite/core/widgets/shimmer_placeholder.dart';
import 'package:quickbite/data/models/restaurant.dart';
import 'package:quickbite/features/home/providers/restaurants_provider.dart';
import 'package:quickbite/features/home/widgets/category_chips.dart';
import 'package:quickbite/features/home/widgets/promo_banner.dart';
import 'package:quickbite/features/home/widgets/restaurant_card.dart';
import 'package:quickbite/features/notifications/providers/notifications_provider.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final asyncRestaurants = ref.watch(restaurantsProvider);

    final mutedOnSurface =
        context.colors.onSurface.withValues(alpha: 0.65);

    return Scaffold(
      appBar: AppBar(
        toolbarHeight: 58.h,
        titleSpacing: 16.w,
        title: Align(
          alignment: Alignment.centerLeft,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Hungry?',
                style: context.textTheme.labelSmall?.copyWith(
                  fontSize: 12.sp,
                  color: mutedOnSurface,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 0.2,
                ),
              ),
              SizedBox(height: 2.h),
              Text(
                'Discover nearby eats',
                style: context.textTheme.titleMedium?.copyWith(
                  fontSize: 20.sp,
                  fontWeight: FontWeight.w900,
                  color: context.colors.onSurface,
                  letterSpacing: -0.2,
                ),
              ),
            ],
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Search',
            onPressed: () => context.push('/home/search'),
            icon: const Icon(Icons.search_rounded),
          ),
          _NotificationBellIcon(ref: ref),
          SizedBox(width: 8.w),
        ],
      ),
      body: PageWrapper(
        pageId: 'home',
        child: asyncRestaurants.when(
          loading: () => const _HomeLoadingShimmer(),
          error: (error, _) => ErrorRetryWidget(
            message:
                'We couldn’t load restaurants. Please check your connection and try again.',
            onRetry: () => ref.invalidate(restaurantsProvider),
          ),
          data: (state) => _HomeContent(
            state: state,
            onRefresh:
                () => ref.read(restaurantsProvider.notifier).refresh(),
            onCategorySelected:
                ref.read(restaurantsProvider.notifier).filterByCategory,
            onSortChanged:
                ref.read(restaurantsProvider.notifier).sortBy,
          ),
        ),
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  final RestaurantsState state;
  final Future<void> Function() onRefresh;
  final Future<void> Function(String? cuisineType) onCategorySelected;
  final Future<void> Function(RestaurantSortOption) onSortChanged;

  const _HomeContent({
    required this.state,
    required this.onRefresh,
    required this.onCategorySelected,
    required this.onSortChanged,
  });

  @override
  Widget build(BuildContext context) {
    final restaurants =
        List<Restaurant>.unmodifiable(state.restaurants);

    final bottomInset = MediaQuery.paddingOf(context).bottom;

    return Stack(
      children: [
        Positioned.fill(
          child: RefreshIndicator(
            color: AppColors.primary,
            onRefresh: onRefresh,
            child: CustomScrollView(
              physics: const AlwaysScrollableScrollPhysics(
                parent: BouncingScrollPhysics(),
              ),
              slivers: [
                SliverPadding(
                  padding: EdgeInsets.only(top: 8.h),
                  sliver: SliverToBoxAdapter(child: PromoBanner()),
                ),
                SliverPadding(
                  padding: EdgeInsets.only(top: 18.h, bottom: 12.h),
                  sliver: SliverToBoxAdapter(
                    child: CategoryChips(
                      selectedCategory: state.selectedCategory,
                      onSelected: (cuisine) =>
                          onCategorySelected(cuisine),
                    ),
                  ),
                ),
                SliverPadding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  sliver: SliverToBoxAdapter(
                    child: Row(
                      children: [
                        Expanded(
                          child: Text(
                            'Nearby restaurants',
                            style:
                                context.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                              fontSize: 18.sp,
                            ),
                          ),
                        ),
                        _SortDropdown(
                          selected: state.selectedSort,
                          onChanged: onSortChanged,
                        ),
                      ],
                    ),
                  ),
                ),
                const SliverToBoxAdapter(child: SizedBox(height: 6)),
                if (restaurants.isEmpty)
                  SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.all(28.w),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(
                              Icons.storefront_outlined,
                              size: 44.sp,
                              color: AppColors.primary.withValues(
                                alpha: 0.62,
                              ),
                            ),
                            SizedBox(height: 16.h),
                            Text(
                              'No restaurants match this craving yet',
                              textAlign: TextAlign.center,
                              style: context.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            SizedBox(height: 8.h),
                            Text(
                              'Try switching categories — new spots land here often.',
                              textAlign: TextAlign.center,
                              style: context.textTheme.bodyMedium?.copyWith(
                                color:
                                    Theme.of(context).colorScheme.outline,
                                height: 1.35,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  )
                else
                  SliverPadding(
                    padding: EdgeInsets.only(
                      left: 16.w,
                      right: 16.w,
                      bottom: 96.h + bottomInset,
                    ),
                    sliver: SliverList(
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final restaurant = restaurants[index];
                          return Padding(
                            padding:
                                EdgeInsets.only(bottom: 16.h),
                            child: RestaurantCard(restaurant: restaurant),
                          );
                        },
                        childCount: restaurants.length,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        if (state.isRefreshing)
          Positioned(
            left: 0,
            right: 0,
            top: 0,
            child: LinearProgressIndicator(
              minHeight: 2.h,
              color: AppColors.primary,
              backgroundColor:
                  Colors.transparent,
            ),
          ),
      ],
    );
  }
}

class _HomeLoadingShimmer extends StatelessWidget {
  const _HomeLoadingShimmer();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const AlwaysScrollableScrollPhysics(
        parent: BouncingScrollPhysics(),
      ),
      child: Padding(
        padding: EdgeInsets.only(bottom: 40.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 10.h),
              child: ShimmerPlaceholder(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20.r),
                  child: Container(
                    height: 152.h,
                    width: double.infinity,
                    color: Colors.white,
                  ),
                ),
              ),
            ),
            SizedBox(height: 18.h),
            SizedBox(
              height: 44.h,
              child: ListView.separated(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                scrollDirection: Axis.horizontal,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: 6,
                separatorBuilder: (_, __) => SizedBox(width: 10.w),
                itemBuilder: (_, __) {
                  return ShimmerPlaceholder(
                    child: Container(
                      width: 86.w,
                      height: 38.h,
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(999.r),
                      ),
                    ),
                  );
                },
              ),
            ),
            SizedBox(height: 22.h),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: ShimmerPlaceholder(
                child: Container(
                  height: 22.h,
                  width: 200.w,
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(8.r),
                  ),
                ),
              ),
            ),
            SizedBox(height: 14.h),
            ...List.generate(
              6,
              (_) => Padding(
                padding:
                    EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                child: ShimmerPlaceholder.list(itemCount: 1),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _SortDropdown extends StatelessWidget {
  final RestaurantSortOption selected;
  final Future<void> Function(RestaurantSortOption) onChanged;

  const _SortDropdown({
    required this.selected,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton<RestaurantSortOption>(
      initialValue: selected,
      onSelected: onChanged,
      position: PopupMenuPosition.under,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
      offset: Offset(0, 4.h),
      itemBuilder: (_) => RestaurantSortOption.values
          .map(
            (option) => PopupMenuItem(
              value: option,
              child: Row(
                children: [
                  Icon(
                    option == selected
                        ? Icons.radio_button_checked
                        : Icons.radio_button_unchecked,
                    size: 18.sp,
                    color: option == selected
                        ? AppColors.primary
                        : context.colors.outline,
                  ),
                  SizedBox(width: 10.w),
                  Text(
                    option.label,
                    style: context.textTheme.bodyMedium?.copyWith(
                      fontWeight:
                          option == selected ? FontWeight.w700 : FontWeight.w500,
                      color: option == selected
                          ? AppColors.primary
                          : context.colors.onSurface,
                    ),
                  ),
                ],
              ),
            ),
          )
          .toList(),
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 6.h),
        decoration: BoxDecoration(
          color: AppColors.primary.withValues(alpha: 0.08),
          borderRadius: BorderRadius.circular(20.r),
          border: Border.all(
            color: AppColors.primary.withValues(alpha: 0.25),
          ),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.sort_rounded, size: 16.sp, color: AppColors.primary),
            SizedBox(width: 5.w),
            Text(
              selected.label,
              style: context.textTheme.labelMedium?.copyWith(
                color: AppColors.primary,
                fontWeight: FontWeight.w700,
                fontSize: 12.sp,
              ),
            ),
            SizedBox(width: 2.w),
            Icon(
              Icons.keyboard_arrow_down_rounded,
              size: 16.sp,
              color: AppColors.primary,
            ),
          ],
        ),
      ),
    );
  }
}

class _NotificationBellIcon extends StatelessWidget {
  final WidgetRef ref;
  const _NotificationBellIcon({required this.ref});

  @override
  Widget build(BuildContext context) {
    final unread = ref.watch(notificationsProvider).whenOrNull(
          data: (list) => list.where((n) => n.readAt == null).length,
        ) ??
        0;

    return IconButton(
      tooltip: 'Notifications',
      onPressed: () => context.push('/notifications'),
      icon: unread > 0
          ? Badge(
              backgroundColor: AppColors.primary,
              textColor: AppColors.onPrimary,
              label: Text('$unread', style: TextStyle(fontSize: 10.sp)),
              child: const Icon(Icons.notifications_outlined),
            )
          : const Icon(Icons.notifications_outlined),
    );
  }
}
