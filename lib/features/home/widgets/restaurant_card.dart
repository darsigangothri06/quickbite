import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:quickbite/core/extensions/context_extensions.dart';
import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/core/utils/currency_formatter.dart';
import 'package:quickbite/data/models/restaurant.dart';
import 'package:quickbite/features/favorites/providers/favorites_provider.dart';
import 'package:quickbite/providers/app_providers.dart';

class RestaurantCard extends ConsumerWidget {
  final Restaurant restaurant;

  const RestaurantCard({
    super.key,
    required this.restaurant,
  });

  bool get _usesAsset =>
      !(restaurant.imageUrl.startsWith('http://') ||
          restaurant.imageUrl.startsWith('https://'));

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    ref.watch(favoritesProvider);
    final isFavorite =
        ref.read(favoritesRepositoryProvider).isFavorite(restaurant.id);

    final isDark = context.isDarkMode;
    final surface = isDark ? AppColors.surfaceDark : AppColors.surfaceLight;
    final onSurface =
        isDark ? AppColors.onSurfaceDark : AppColors.onSurfaceLight;
    final subtle = onSurface.withValues(alpha: 0.72);

    return Material(
      color: surface,
      elevation: isDark ? 2 : 3,
      shadowColor: Colors.black.withValues(alpha: 0.08),
      borderRadius: BorderRadius.circular(20.r),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push('/home/restaurant/${restaurant.id}'),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              children: [
                Hero(
                  tag: 'restaurant_image_${restaurant.id}',
                  child: AspectRatio(
                    aspectRatio: 16 / 9,
                    child: _RestaurantImageTile(
                      imageUrl: restaurant.imageUrl,
                      useAsset: _usesAsset,
                    ),
                  ),
                ),
                Positioned(
                  top: 12.h,
                  right: 12.w,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.42),
                      borderRadius: BorderRadius.circular(999.r),
                    ),
                    child: IconButton(
                      visualDensity: VisualDensity.compact,
                      onPressed: () async {
                        final wasFavorite = ref
                            .read(favoritesRepositoryProvider)
                            .isFavorite(restaurant.id);
                        await ref
                            .read(favoritesProvider.notifier)
                            .toggle(restaurant.id);
                        if (!context.mounted) return;
                        context.showAppSnackBar(
                          wasFavorite
                              ? 'Removed from favorites'
                              : 'Added to favorites',
                        );
                      },
                      tooltip: 'Favorite',
                      iconSize: 22.sp,
                      padding: EdgeInsets.all(8.r),
                      style: IconButton.styleFrom(
                        foregroundColor:
                            isFavorite ? AppColors.ratingStar : Colors.white,
                      ),
                      icon: Icon(
                        isFavorite ? Icons.favorite : Icons.favorite_border,
                      ),
                    ),
                  ),
                ),
                if (!restaurant.isOpen)
                  Positioned(
                    left: 12.w,
                    top: 12.h,
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: 10.w,
                        vertical: 6.h,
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
                          Icon(Icons.schedule, size: 14.sp, color: AppColors.error),
                          SizedBox(width: 4.w),
                          Text(
                            'Closed',
                            style: context.textTheme.labelLarge?.copyWith(
                              fontSize: 11.sp,
                              color: AppColors.error,
                              fontWeight: FontWeight.w700,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                Positioned(
                  left: 12.w,
                  bottom: 12.h,
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.w,
                      vertical: 6.h,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.black.withValues(alpha: 0.52),
                      borderRadius: BorderRadius.circular(999.r),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.near_me_outlined,
                          size: 14.sp,
                          color: Colors.white,
                        ),
                        SizedBox(width: 4.w),
                        Text(
                          '${restaurant.distance.toStringAsFixed(1)} mi',
                          style: context.textTheme.labelLarge?.copyWith(
                            fontSize: 11.sp,
                            color: Colors.white,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(16.w, 14.h, 16.w, 16.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    restaurant.name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: context.textTheme.titleMedium?.copyWith(
                      fontSize: 17.sp,
                      fontWeight: FontWeight.w800,
                      color: onSurface,
                    ),
                  ),
                  SizedBox(height: 8.h),
                  Row(
                    children: [
                      Icon(
                        Icons.star_rounded,
                        size: 20.sp,
                        color: AppColors.ratingStar,
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        restaurant.rating.toStringAsFixed(1),
                        style: context.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: onSurface,
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        '•',
                        style: context.textTheme.bodySmall?.copyWith(
                          color: subtle,
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Icon(Icons.timer_outlined, size: 16.sp, color: subtle),
                      SizedBox(width: 4.w),
                      Text(
                        '${restaurant.deliveryTimeMinutes} min',
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: subtle,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        '•',
                        style: context.textTheme.bodySmall?.copyWith(
                          color: subtle,
                        ),
                      ),
                      SizedBox(width: 4.w),
                      Text(
                        restaurant.deliveryFee <= 0
                            ? 'Free delivery'
                            : CurrencyFormatter.format(restaurant.deliveryFee),
                        style: context.textTheme.bodyMedium?.copyWith(
                          color: restaurant.deliveryFee <= 0
                              ? AppColors.success
                              : subtle,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  Wrap(
                    spacing: 8.w,
                    runSpacing: 8.h,
                    children: restaurant.cuisineTypes.take(3).map((c) {
                      return Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: 10.w,
                          vertical: 6.h,
                        ),
                        decoration: BoxDecoration(
                          color: isDark
                              ? AppColors.surfaceVariantDark
                              : AppColors.surfaceVariantLight,
                          borderRadius: BorderRadius.circular(999.r),
                          border: Border.all(
                            color: isDark
                                ? AppColors.outlineDark
                                    .withValues(alpha: 0.45)
                                : AppColors.outlineLight,
                          ),
                        ),
                        child: Text(
                          c,
                          style: context.textTheme.labelSmall?.copyWith(
                            color: onSurface.withValues(alpha: 0.85),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      );
                    }).toList(),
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

class _RestaurantImageTile extends StatelessWidget {
  final String imageUrl;
  final bool useAsset;

  const _RestaurantImageTile({
    required this.imageUrl,
    required this.useAsset,
  });

  Widget _fallback() {
    final gradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        AppColors.primary.withValues(alpha: 0.85),
        AppColors.secondary.withValues(alpha: 0.85),
      ],
    );
    return DecoratedBox(
      decoration: BoxDecoration(gradient: gradient),
      child: Center(
        child: Icon(
          Icons.restaurant_rounded,
          size: 48.sp,
          color: AppColors.onPrimary.withValues(alpha: 0.95),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (useAsset) {
      return Image.asset(
        imageUrl,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: (_, __, ___) => _fallback(),
      );
    }

    return Image.network(
      imageUrl,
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
