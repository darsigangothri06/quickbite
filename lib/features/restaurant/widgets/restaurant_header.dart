import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:quickbite/core/extensions/context_extensions.dart';
import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/core/utils/currency_formatter.dart';
import 'package:quickbite/data/models/restaurant.dart';

class RestaurantHeader extends StatelessWidget {
  final Restaurant restaurant;

  const RestaurantHeader({super.key, required this.restaurant});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final onSurface =
        isDark ? AppColors.onSurfaceDark : AppColors.onSurfaceLight;
    final subtle = onSurface.withValues(alpha: 0.62);
    final surfaceMuted =
        isDark ? AppColors.surfaceVariantDark : AppColors.surfaceVariantLight;

    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            restaurant.name,
            style: context.textTheme.headlineSmall?.copyWith(
              fontSize: 24.sp,
              fontWeight: FontWeight.w800,
              height: 1.15,
              color: onSurface,
            ),
          ),
          SizedBox(height: 12.h),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              _StarRow(rating: restaurant.rating),
              SizedBox(width: 8.w),
              Text(
                restaurant.rating.toStringAsFixed(1),
                style: context.textTheme.titleSmall?.copyWith(
                  fontWeight: FontWeight.w800,
                  color: onSurface,
                ),
              ),
            ],
          ),
          SizedBox(height: 14.h),
          Wrap(
            spacing: 10.w,
            runSpacing: 10.h,
            children: [
              _InfoChip(
                icon: Icons.timer_outlined,
                label: '${restaurant.deliveryTimeMinutes} min',
                background: surfaceMuted,
                foreground: onSurface,
              ),
              _InfoChip(
                icon: Icons.delivery_dining_rounded,
                label: restaurant.deliveryFee <= 0
                    ? 'Free delivery'
                    : CurrencyFormatter.format(restaurant.deliveryFee),
                background: surfaceMuted,
                foreground: restaurant.deliveryFee <= 0
                    ? AppColors.success
                    : onSurface,
              ),
              _InfoChip(
                icon: Icons.near_me_outlined,
                label: '${restaurant.distance.toStringAsFixed(1)} mi',
                background: surfaceMuted,
                foreground: subtle,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _StarRow extends StatelessWidget {
  final double rating;

  const _StarRow({required this.rating});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (i) {
        final v = rating - i;
        IconData icon;
        if (v >= 0.75) {
          icon = Icons.star_rounded;
        } else if (v >= 0.25) {
          icon = Icons.star_half_rounded;
        } else {
          icon = Icons.star_outline_rounded;
        }
        return Icon(
          icon,
          size: 20.sp,
          color: AppColors.ratingStar,
        );
      }),
    );
  }
}

class _InfoChip extends StatelessWidget {
  final IconData icon;
  final String label;
  final Color background;
  final Color foreground;

  const _InfoChip({
    required this.icon,
    required this.label,
    required this.background,
    required this.foreground,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: Theme.of(context).brightness == Brightness.dark
              ? AppColors.outlineDark.withValues(alpha: 0.5)
              : AppColors.outlineLight,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, size: 18.sp, color: foreground),
          SizedBox(width: 6.w),
          Text(
            label,
            style: context.textTheme.labelLarge?.copyWith(
              fontSize: 13.sp,
              fontWeight: FontWeight.w700,
              color: foreground,
            ),
          ),
        ],
      ),
    );
  }
}
