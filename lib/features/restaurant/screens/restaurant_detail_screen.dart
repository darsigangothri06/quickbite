import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:quickbite/core/extensions/context_extensions.dart';
import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/core/widgets/error_retry_widget.dart';
import 'package:quickbite/core/widgets/page_wrapper.dart';
import 'package:quickbite/core/widgets/shimmer_placeholder.dart';
import 'package:quickbite/data/models/menu_item.dart';
import 'package:quickbite/data/models/restaurant.dart';
import 'package:quickbite/features/restaurant/providers/restaurant_detail_provider.dart';
import 'package:quickbite/features/restaurant/widgets/menu_item_detail_sheet.dart';
import 'package:quickbite/features/restaurant/widgets/menu_section.dart';
import 'package:quickbite/features/restaurant/widgets/restaurant_header.dart';
import 'package:quickbite/features/favorites/providers/favorites_provider.dart';
import 'package:quickbite/providers/app_providers.dart';

class RestaurantDetailScreen extends ConsumerStatefulWidget {
  final String restaurantId;

  const RestaurantDetailScreen({
    super.key,
    required this.restaurantId,
  });

  @override
  ConsumerState<RestaurantDetailScreen> createState() =>
      _RestaurantDetailScreenState();
}

class _RestaurantDetailScreenState extends ConsumerState<RestaurantDetailScreen> {
  Future<void> _toggleFavorite() async {
    final wasFavorite =
        ref.read(favoritesRepositoryProvider).isFavorite(widget.restaurantId);
    await ref.read(favoritesProvider.notifier).toggle(widget.restaurantId);
    if (!mounted) return;
    setState(() {});
    context.showAppSnackBar(
      wasFavorite ? 'Removed from favorites' : 'Added to favorites',
    );
  }

  bool get _favorite =>
      ref.read(favoritesRepositoryProvider).isFavorite(widget.restaurantId);

  void _popOrHome(BuildContext context) {
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    final detail = ref.watch(restaurantDetailProvider(widget.restaurantId));

    return Scaffold(
      backgroundColor:
          context.isDarkMode ? AppColors.backgroundDark : AppColors.backgroundLight,
      body: PageWrapper(
        pageId: 'restaurant_detail',
        child: detail.when(
          loading: () => _RestaurantDetailLoading(onBack: () => _popOrHome(context)),
          error: (_, __) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              SafeArea(
                bottom: false,
                child: Padding(
                  padding: EdgeInsets.only(left: 8.w, top: 8.h),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: _GlassCircleIconButton(
                      icon: Icons.arrow_back_rounded,
                      tooltip: 'Back',
                      onPressed: () => _popOrHome(context),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: ErrorRetryWidget(
                  message:
                      'We couldn’t load this restaurant. Pull to retry or check your connection.',
                  onRetry: () => ref.invalidate(
                    restaurantDetailProvider(widget.restaurantId),
                  ),
                ),
              ),
            ],
          ),
          data: (state) => _RestaurantDetailContent(
            state: state,
            isFavorite: _favorite,
            onBack: () => _popOrHome(context),
            onFavorite: _toggleFavorite,
            onMenuItemTap: (item) =>
                MenuItemDetailSheet.show(context, item, widget.restaurantId),
          ),
        ),
      ),
    );
  }
}

class _RestaurantDetailLoading extends StatelessWidget {
  final VoidCallback onBack;

  const _RestaurantDetailLoading({required this.onBack});

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverAppBar(
          pinned: true,
          backgroundColor:
              Theme.of(context).brightness == Brightness.dark
                  ? AppColors.surfaceDark
                  : AppColors.surfaceLight,
          surfaceTintColor: Colors.transparent,
          leading: Padding(
            padding: EdgeInsets.only(left: 6.w),
            child: Align(
              alignment: Alignment.center,
              child: _GlassCircleIconButton(
                icon: Icons.arrow_back_rounded,
                tooltip: 'Back',
                onPressed: onBack,
              ),
            ),
          ),
          expandedHeight: 260.h,
          stretch: true,
          flexibleSpace: FlexibleSpaceBar(
            stretchModes: const [StretchMode.zoomBackground],
            background: ShimmerPlaceholder(
              child: Container(width: double.infinity, height: double.infinity, color: Colors.white),
            ),
          ),
        ),
        SliverToBoxAdapter(
          child: Padding(
            padding: EdgeInsets.all(20.w),
            child: ShimmerPlaceholder.detail(),
          ),
        ),
        SliverPadding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          sliver: SliverList(
            delegate: SliverChildBuilderDelegate(
              (_, i) => Padding(
                padding: EdgeInsets.symmetric(vertical: 8.h),
                child: ShimmerPlaceholder(child: const _MenuRowShimmer()),
              ),
              childCount: 6,
            ),
          ),
        ),
      ],
    );
  }
}

class _MenuRowShimmer extends StatelessWidget {
  const _MenuRowShimmer();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 88.w,
          height: 88.w,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(14.r),
          ),
        ),
        SizedBox(width: 14.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                height: 16.h,
                width: double.infinity,
                color: Colors.white,
              ),
              SizedBox(height: 8.h),
              Container(height: 12.h, width: 120.w, color: Colors.white),
              SizedBox(height: 14.h),
              Row(
                children: [
                  Container(height: 14.h, width: 48.w, color: Colors.white),
                  const Spacer(),
                  Container(
                    height: 32.h,
                    width: 64.w,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12.r),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _RestaurantDetailContent extends StatelessWidget {
  final RestaurantDetailState state;
  final bool isFavorite;
  final VoidCallback onBack;
  final VoidCallback onFavorite;
  final void Function(MenuItem item) onMenuItemTap;

  const _RestaurantDetailContent({
    required this.state,
    required this.isFavorite,
    required this.onBack,
    required this.onFavorite,
    required this.onMenuItemTap,
  });

  @override
  Widget build(BuildContext context) {
    final restaurant = state.restaurant;
    final theme = Theme.of(context);
    final collapsedSurface = theme.brightness == Brightness.dark
        ? AppColors.surfaceDark
        : AppColors.surfaceLight;

    return CustomScrollView(
      physics: const BouncingScrollPhysics(),
      slivers: [
        SliverAppBar(
          pinned: true,
          stretch: true,
          expandedHeight: 280.h,
          backgroundColor: collapsedSurface,
          surfaceTintColor: Colors.transparent,
          elevation: 0,
          scrolledUnderElevation: 2,
          leading: Padding(
            padding: EdgeInsets.only(left: 6.w),
            child: Align(
              alignment: Alignment.center,
              child: _GlassCircleIconButton(
                icon: Icons.arrow_back_rounded,
                tooltip: 'Back',
                onPressed: onBack,
              ),
            ),
          ),
          actions: [
            Padding(
              padding: EdgeInsets.only(right: 10.w),
              child: Align(
                alignment: Alignment.center,
                child: _GlassCircleIconButton(
                  icon: isFavorite
                      ? Icons.favorite_rounded
                      : Icons.favorite_border_rounded,
                  tooltip:
                      isFavorite ? 'Remove favorite' : 'Add favorite',
                  onPressed: onFavorite,
                  foregroundColor:
                      isFavorite ? AppColors.ratingStar : Colors.white,
                ),
              ),
            ),
          ],
          flexibleSpace: FlexibleSpaceBar(
            stretchModes: const [
              StretchMode.zoomBackground,
              StretchMode.blurBackground,
            ],
            background: Stack(
              fit: StackFit.expand,
              children: [
                Hero(
                  tag: 'restaurant_image_${restaurant.id}',
                  child: Material(
                    type: MaterialType.transparency,
                    child: _RestaurantHeroImage(restaurant: restaurant),
                  ),
                ),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.black.withValues(alpha: 0.08),
                        Colors.black.withValues(alpha: 0.48),
                      ],
                    ),
                  ),
                ),
                if (!restaurant.isOpen)
                  Positioned(
                    left: 16.w,
                    top: MediaQuery.paddingOf(context).top + 52.h,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 12.w,
                        vertical: 8.h,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surfaceLight.withValues(alpha: 0.95),
                        borderRadius: BorderRadius.circular(999.r),
                        border: Border.all(
                          color: AppColors.error.withValues(alpha: 0.35),
                        ),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(Icons.schedule_rounded,
                              size: 16.sp, color: AppColors.error),
                          SizedBox(width: 6.w),
                          Text(
                            'Currently closed',
                            style: context.textTheme.labelLarge?.copyWith(
                              color: AppColors.error,
                              fontWeight: FontWeight.w800,
                              fontSize: 12.sp,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
              ],
            ),
          ),
        ),
        SliverToBoxAdapter(child: RestaurantHeader(restaurant: restaurant)),
        ...state.categories.expand((category) {
          final items = state.itemsByCategory[category.id] ?? [];
          return [
            SliverToBoxAdapter(
              child: MenuSection(
                category: category,
                items: items,
                onItemTap: (item) => onMenuItemTap(item),
              ),
            ),
          ];
        }),
        SliverToBoxAdapter(child: SizedBox(height: 32.h)),
      ],
    );
  }
}

class _GlassCircleIconButton extends StatelessWidget {
  final IconData icon;
  final String? tooltip;
  final VoidCallback onPressed;
  final Color foregroundColor;

  const _GlassCircleIconButton({
    required this.icon,
    required this.onPressed,
    this.tooltip,
    this.foregroundColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton.filled(
      tooltip: tooltip,
      style: IconButton.styleFrom(
        backgroundColor: Colors.black.withValues(alpha: 0.42),
        foregroundColor: foregroundColor,
        padding: EdgeInsets.all(10.r),
        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
        minimumSize: Size(40.r, 40.r),
      ),
      onPressed: onPressed,
      icon: Icon(icon, size: 22.sp),
    );
  }
}

class _RestaurantHeroImage extends StatelessWidget {
  final Restaurant restaurant;

  const _RestaurantHeroImage({required this.restaurant});

  bool get _usesAsset =>
      !(restaurant.imageUrl.startsWith('http://') ||
          restaurant.imageUrl.startsWith('https://'));

  Widget _fallback() {
    final gradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        AppColors.primary.withValues(alpha: 0.88),
        AppColors.secondary.withValues(alpha: 0.88),
      ],
    );
    return DecoratedBox(
      decoration: BoxDecoration(gradient: gradient),
      child: Center(
        child: Icon(
          Icons.restaurant_rounded,
          size: 56.sp,
          color: AppColors.onPrimary.withValues(alpha: 0.96),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (_usesAsset) {
      return Image.asset(
        restaurant.imageUrl,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: (_, __, ___) => _fallback(),
      );
    }

    return Image.network(
      restaurant.imageUrl,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (_, __, ___) => _fallback(),
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return _fallback();
      },
    );
  }
}
