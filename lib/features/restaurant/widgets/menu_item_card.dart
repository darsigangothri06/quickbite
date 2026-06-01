import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:quickbite/core/extensions/context_extensions.dart';
import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/core/utils/currency_formatter.dart';
import 'package:quickbite/data/models/menu_item.dart';

class MenuItemCard extends StatelessWidget {
  final MenuItem item;
  final VoidCallback? onTap;

  const MenuItemCard({
    super.key,
    required this.item,
    required this.onTap,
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
    final available = item.isAvailable;

    return Material(
      color: surface,
      elevation: isDark ? 1 : 2,
      shadowColor: Colors.black.withValues(alpha: 0.06),
      borderRadius: BorderRadius.circular(18.r),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: available ? onTap : null,
        child: Opacity(
          opacity: available ? 1 : 0.55,
          child: Padding(
            padding: EdgeInsets.all(12.w),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14.r),
                  child: SizedBox(
                    width: 88.w,
                    height: 88.w,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        _MenuItemImage(
                          imageUrl: item.imageUrl,
                          useAsset: _usesAsset,
                        ),
                        if (!available)
                          Container(
                            alignment: Alignment.center,
                            color: Colors.black.withValues(alpha: 0.45),
                            child: Text(
                              'Unavailable',
                              style: context.textTheme.labelLarge?.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w800,
                                fontSize: 11.sp,
                              ),
                            ),
                          ),
                      ],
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
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w800,
                          height: 1.2,
                          color: onSurface,
                        ),
                      ),
                      SizedBox(height: 6.h),
                      Text(
                        item.description,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: context.textTheme.bodySmall?.copyWith(
                          fontSize: 13.sp,
                          height: 1.35,
                          color: subtle,
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Row(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            CurrencyFormatter.format(item.price),
                            style: context.textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                              color: AppColors.primary,
                            ),
                          ),
                          const Spacer(),
                          if (available)
                            FilledButton.tonal(
                              onPressed: onTap,
                              style: FilledButton.styleFrom(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 16.w,
                                  vertical: 8.h,
                                ),
                                minimumSize: Size.zero,
                                tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12.r),
                                ),
                              ),
                              child: Text(
                                'Add',
                                style: context.textTheme.labelLarge?.copyWith(
                                  fontWeight: FontWeight.w800,
                                ),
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
      ),
    );
  }
}

class _MenuItemImage extends StatelessWidget {
  final String imageUrl;
  final bool useAsset;

  const _MenuItemImage({
    required this.imageUrl,
    required this.useAsset,
  });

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
          Icons.fastfood_rounded,
          size: 36.sp,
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
        errorBuilder: (_, __, ___) => _fallback(),
      );
    }
    return Image.network(
      imageUrl,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => _fallback(),
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return _fallback();
      },
    );
  }
}
