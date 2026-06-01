import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:quickbite/core/extensions/context_extensions.dart';
import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/core/utils/currency_formatter.dart';
import 'package:quickbite/data/models/menu_item.dart';
import 'package:quickbite/data/models/restaurant.dart';

/// List row for either a restaurant hit or a menu item hit.
class SearchResultTile extends StatelessWidget {
  final Restaurant? restaurant;
  final MenuItem? menuItem;
  final String? menuItemRestaurantName;
  final String? menuItemRestaurantId;

  const SearchResultTile.restaurant({
    super.key,
    required Restaurant this.restaurant,
  })  : menuItem = null,
        menuItemRestaurantName = null,
        menuItemRestaurantId = null;

  const SearchResultTile.menuItem({
    super.key,
    required MenuItem this.menuItem,
    this.menuItemRestaurantName,
    this.menuItemRestaurantId,
  })  : restaurant = null;

  bool get _isRestaurant => restaurant != null;

  @override
  Widget build(BuildContext context) {
    if (_isRestaurant) {
      return _RestaurantRow(restaurant: restaurant!);
    }
    return _MenuItemRow(
      item: menuItem!,
      restaurantName: menuItemRestaurantName,
      restaurantId: menuItemRestaurantId,
    );
  }
}

class _RestaurantRow extends StatelessWidget {
  final Restaurant restaurant;

  const _RestaurantRow({required this.restaurant});

  bool get _usesAsset =>
      !(restaurant.imageUrl.startsWith('http://') ||
          restaurant.imageUrl.startsWith('https://'));

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final surface = isDark ? AppColors.surfaceDark : AppColors.surfaceLight;
    final onSurface =
        isDark ? AppColors.onSurfaceDark : AppColors.onSurfaceLight;
    final subtle = onSurface.withValues(alpha: 0.62);

    return Material(
      color: surface,
      elevation: isDark ? 1 : 2,
      shadowColor: Colors.black.withValues(alpha: 0.06),
      borderRadius: BorderRadius.circular(18.r),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () => context.push('/home/restaurant/${restaurant.id}'),
        child: Padding(
          padding: EdgeInsets.all(12.w),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(14.r),
                child: SizedBox(
                  width: 72.w,
                  height: 72.w,
                  child: _SquareImage(
                    imageUrl: restaurant.imageUrl,
                    useAsset: _usesAsset,
                  ),
                ),
              ),
              SizedBox(width: 14.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      restaurant.name,
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: context.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w800,
                        fontSize: 16.sp,
                        color: onSurface,
                      ),
                    ),
                    SizedBox(height: 8.h),
                    Wrap(
                      spacing: 6.w,
                      runSpacing: 6.h,
                      children: restaurant.cuisineTypes.take(4).map((c) {
                        return Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 8.w,
                            vertical: 4.h,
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
                              color:
                                  onSurface.withValues(alpha: 0.88),
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        );
                      }).toList(),
                    ),
                    SizedBox(height: 10.h),
                    Row(
                      children: [
                        Icon(
                          Icons.star_rounded,
                          size: 18.sp,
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
                        SizedBox(width: 8.w),
                        Text(
                          '•',
                          style: context.textTheme.bodySmall?.copyWith(
                            color: subtle,
                          ),
                        ),
                        SizedBox(width: 8.w),
                        Icon(Icons.timer_outlined, size: 15.sp, color: subtle),
                        SizedBox(width: 4.w),
                        Text(
                          '${restaurant.deliveryTimeMinutes} min',
                          style: context.textTheme.bodySmall?.copyWith(
                            color: subtle,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _MenuItemRow extends StatelessWidget {
  final MenuItem item;
  final String? restaurantName;
  final String? restaurantId;

  const _MenuItemRow({
    required this.item,
    this.restaurantName,
    this.restaurantId,
  });

  bool get _usesAsset =>
      !(item.imageUrl.startsWith('http://') ||
          item.imageUrl.startsWith('https://'));

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final surface = isDark ? AppColors.surfaceDark : AppColors.surfaceLight;
    final onSurface =
        isDark ? AppColors.onSurfaceDark : AppColors.onSurfaceLight;
    final subtle = onSurface.withValues(alpha: 0.58);

    return Material(
      color: surface,
      elevation: isDark ? 1 : 2,
      shadowColor: Colors.black.withValues(alpha: 0.06),
      borderRadius: BorderRadius.circular(18.r),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: restaurantId != null && restaurantId!.isNotEmpty
            ? () => context.push('/home/restaurant/$restaurantId')
            : null,
        child: Opacity(
          opacity: restaurantId != null ? 1 : 0.85,
          child: Padding(
            padding: EdgeInsets.all(12.w),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14.r),
                  child: SizedBox(
                    width: 72.w,
                    height: 72.w,
                    child: _SquareImage(
                      imageUrl: item.imageUrl,
                      useAsset: _usesAsset,
                    ),
                  ),
                ),
                SizedBox(width: 14.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        item.name,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          fontSize: 16.sp,
                          color: onSurface,
                        ),
                      ),
                      if ((restaurantName ?? '').trim().isNotEmpty) ...[
                        SizedBox(height: 6.h),
                        Row(
                          children: [
                            Icon(
                              Icons.storefront_outlined,
                              size: 14.sp,
                              color: subtle,
                            ),
                            SizedBox(width: 4.w),
                            Expanded(
                              child: Text(
                                restaurantName!.trim(),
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
                      ],
                      SizedBox(height: 10.h),
                      Text(
                        CurrencyFormatter.format(item.price),
                        style: context.textTheme.titleSmall?.copyWith(
                          fontWeight: FontWeight.w800,
                          color: AppColors.primary,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SquareImage extends StatelessWidget {
  final String imageUrl;
  final bool useAsset;

  const _SquareImage({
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
          Icons.restaurant_menu_rounded,
          size: 28.sp,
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
