import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:quickbite/core/extensions/context_extensions.dart';
import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/core/widgets/empty_state_widget.dart';
import 'package:quickbite/core/widgets/error_retry_widget.dart';
import 'package:quickbite/core/widgets/page_wrapper.dart';
import 'package:quickbite/core/widgets/shimmer_placeholder.dart';
import 'package:quickbite/features/favorites/providers/favorites_provider.dart';
import 'package:quickbite/features/favorites/widgets/favorite_restaurant_card.dart';

class FavoritesScreen extends ConsumerWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final favorites = ref.watch(favoritesProvider);
    final onBg =
        context.isDarkMode ? AppColors.backgroundDark : AppColors.backgroundLight;

    return Scaffold(
      backgroundColor: onBg,
      appBar: AppBar(
        backgroundColor: onBg,
        elevation: 0,
        scrolledUnderElevation: 0,
        title: Text(
          'Favorites',
          style: context.textTheme.titleMedium?.copyWith(
            fontWeight: FontWeight.w900,
            fontSize: 20.sp,
          ),
        ),
        centerTitle: false,
      ),
      body: PageWrapper(
        pageId: 'favorites',
        child: favorites.when(
          loading: () => SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(
              parent: BouncingScrollPhysics(),
            ),
            child: Padding(
              padding: EdgeInsets.only(bottom: 32.h),
              child: Column(
                children: List.generate(
                  6,
                  (i) => Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                    child: ShimmerPlaceholder.card(),
                  ),
                ),
              ),
            ),
          ),
          error: (_, __) => ErrorRetryWidget(
            message:
                'We couldn’t load your saved restaurants. Pull to retry or check connectivity.',
            onRetry: () => ref.invalidate(favoritesProvider),
          ),
          data: (restaurants) {
            if (restaurants.isEmpty) {
              return RefreshIndicator(
                color: AppColors.primary,
                onRefresh: () =>
                    ref.read(favoritesProvider.notifier).refreshList(),
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(
                    parent: BouncingScrollPhysics(),
                  ),
                  slivers: [
                    SliverFillRemaining(
                      hasScrollBody: false,
                      child: EmptyStateWidget(
                        icon: Icons.favorite_outline_rounded,
                        title: 'No favorites yet',
                        subtitle:
                            'Heart restaurants while you browse to keep them handy for reordering.',
                        actionLabel: 'Discover restaurants',
                        onAction: () => context.go('/home'),
                      ),
                    ),
                  ],
                ),
              );
            }

            return RefreshIndicator(
              color: AppColors.primary,
              onRefresh: () =>
                  ref.read(favoritesProvider.notifier).refreshList(),
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(
                  parent: BouncingScrollPhysics(),
                ),
                slivers: [
                  SliverPadding(
                    padding: EdgeInsets.fromLTRB(
                      16.w,
                      10.h,
                      16.w,
                      112.h + MediaQuery.paddingOf(context).bottom,
                    ),
                    sliver: SliverGrid(
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: 2,
                        mainAxisExtent: context.screenSize.shortestSide < 360
                            ? 262.h
                            : 274.h,
                        crossAxisSpacing: 12.w,
                        mainAxisSpacing: 14.h,
                      ),
                      delegate: SliverChildBuilderDelegate(
                        (context, index) {
                          final restaurant = restaurants[index];
                          return FavoriteRestaurantCard(
                            restaurant: restaurant,
                            onUnfavorite: () => ref
                                .read(favoritesProvider.notifier)
                                .toggle(restaurant.id),
                          );
                        },
                        childCount: restaurants.length,
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
