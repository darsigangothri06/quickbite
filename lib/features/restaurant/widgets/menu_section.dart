import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:quickbite/core/extensions/context_extensions.dart';
import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/data/models/menu_category.dart';
import 'package:quickbite/data/models/menu_item.dart';
import 'package:quickbite/features/restaurant/widgets/menu_item_card.dart';

class MenuSection extends StatelessWidget {
  final MenuCategory category;
  final List<MenuItem> items;
  final void Function(MenuItem item) onItemTap;

  const MenuSection({
    super.key,
    required this.category,
    required this.items,
    required this.onItemTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final onSurface =
        isDark ? AppColors.onSurfaceDark : AppColors.onSurfaceLight;

    if (items.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: EdgeInsets.only(bottom: 20.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: Text(
              category.name,
              style: context.textTheme.titleLarge?.copyWith(
                fontSize: 20.sp,
                fontWeight: FontWeight.w800,
                color: onSurface,
                letterSpacing: -0.2,
              ),
            ),
          ),
          SizedBox(height: 12.h),
          ...items.map(
            (item) => Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
              child: MenuItemCard(
                item: item,
                onTap: item.isAvailable ? () => onItemTap(item) : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
