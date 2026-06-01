import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:quickbite/core/extensions/context_extensions.dart';
import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/core/utils/currency_formatter.dart';
import 'package:quickbite/data/models/restaurant.dart';

class FavoriteRestaurantCard extends StatelessWidget {
  final Restaurant restaurant;
  final VoidCallback onUnfavorite;

  const FavoriteRestaurantCard({
    super.key,
    required this.restaurant,
    required this.onUnfavorite,
  });

  bool get _usesAsset =>
      !(restaurant.imageUrl.startsWith('http://') ||
          restaurant.imageUrl.startsWith('https://'));

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final surface = isDark ? AppColors.surfaceDark : AppColors.surfaceLight;
    final onSurface =
        isDark ? AppColors.onSurfaceDark : AppColors.onSurfaceLight;
    final subtle = onSurface.withValues(alpha: 0.68);

    return Material(
      color: surface,
      elevation: isDark ? 2 : 3,
      shadowColor: Colors.black.withValues(alpha: 0.08),
      borderRadius: BorderRadius.circular(18.r),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          InkWell(
            onTap: () => context.push('/home/restaurant/${restaurant.id}'),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Hero(
                  tag: 'restaurant_image_${restaurant.id}',
                  child: AspectRatio(
                    aspectRatio: 4 / 3,
                    child: _CardImageTile(
                      imageUrl: restaurant.imageUrl,
                      useAsset: _usesAsset,
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.fromLTRB(12.w, 10.h, 12.w, 12.h),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        restaurant.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.titleSmall?.copyWith(
                          fontSize: 15.sp,
                          fontWeight: FontWeight.w800,
                          height: 1.2,
                          color: onSurface,
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Row(
                        children: [
                          Icon(
                            Icons.star_rounded,
                            size: 17.sp,
                            color: AppColors.ratingStar,
                          ),
                          SizedBox(width: 3.w),
                          Text(
                            restaurant.rating.toStringAsFixed(1),
                            style: context.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w700,
                              color: onSurface,
                              fontSize: 13.sp,
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 8.h),
                      Row(
                        children: [
                          Icon(
                            Icons.timer_outlined,
                            size: 15.sp,
                            color: subtle,
                          ),
                          SizedBox(width: 4.w),
                          Expanded(
                            child: Text(
                              '${restaurant.deliveryTimeMinutes} min',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: context.textTheme.bodySmall?.copyWith(
                                color: subtle,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ),
                        ],
                      ),
                      SizedBox(height: 4.h),
                      Text(
                        restaurant.deliveryFee <= 0
                            ? 'Free delivery'
                            : CurrencyFormatter.format(restaurant.deliveryFee),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.labelMedium?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: restaurant.deliveryFee <= 0
                              ? AppColors.success
                              : subtle,
                          fontSize: 12.sp,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(
            top: 10.h,
            right: 10.w,
            child: Material(
              color: Colors.black.withValues(alpha: 0.42),
              shape: const CircleBorder(),
              child: IconButton(
                tooltip: 'Remove from favorites',
                visualDensity: VisualDensity.compact,
                iconSize: 22.sp,
                padding: EdgeInsets.all(8.r),
                onPressed: onUnfavorite,
                style: IconButton.styleFrom(
                  foregroundColor: Colors.white,
                ),
                icon: const Icon(Icons.favorite_rounded),
              ),
            ),
          ),
          if (!restaurant.isOpen)
            Positioned(
              left: 10.w,
              top: 10.h,
              child: Container(
                padding: EdgeInsets.symmetric(
                  horizontal: 8.w,
                  vertical: 4.h,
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
                    Icon(Icons.schedule, size: 13.sp, color: AppColors.error),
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
        ],
      ),
    );
  }
}

class _CardImageTile extends StatelessWidget {
  final String imageUrl;
  final bool useAsset;

  const _CardImageTile({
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
          size: 40.sp,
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
