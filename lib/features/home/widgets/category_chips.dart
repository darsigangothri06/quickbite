import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:quickbite/core/extensions/context_extensions.dart';
import 'package:quickbite/core/extensions/string_extensions.dart';
import 'package:quickbite/core/theme/app_colors.dart';

class CategoryChips extends StatelessWidget {
  static const List<String> categories = [
    'All',
    'Indian',
    'Italian',
    'Chinese',
    'Mexican',
    'American',
    'Japanese',
    'Thai',
    'Mediterranean',
  ];

  final String? selectedCategory;
  final void Function(String? cuisineType)? onSelected;

  const CategoryChips({
    super.key,
    required this.selectedCategory,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final borderColor =
        isDark ? AppColors.outlineDark.withValues(alpha: 0.5) : AppColors.outlineLight;
    final unselectedBg = isDark
        ? AppColors.surfaceVariantDark
        : AppColors.surfaceVariantLight;
    final unselectedForeground =
        isDark ? AppColors.onSurfaceDark : AppColors.onSurfaceLight;

    return SizedBox(
      height: 44.h,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        itemCount: categories.length,
        separatorBuilder: (_, __) => SizedBox(width: 10.w),
        itemBuilder: (context, index) {
          final label = categories[index];
          final isAll = label == 'All';
          final value = isAll ? null : label;
          final isSelected =
              isAll ? selectedCategory == null : selectedCategory == label;

          return FilterChip(
            label: Text(
              label.capitalize,
              style: context.textTheme.labelLarge?.copyWith(
                fontSize: 13.sp,
                color: isSelected
                    ? AppColors.onPrimary
                    : unselectedForeground,
                fontWeight: isSelected ? FontWeight.w700 : FontWeight.w500,
              ),
            ),
            selected: isSelected,
            showCheckmark: false,
            pressElevation: 0,
            backgroundColor: unselectedBg,
            selectedColor: AppColors.primary,
            side: BorderSide(
              color: isSelected ? AppColors.primary : borderColor,
            ),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(999.r),
            ),
            padding: EdgeInsets.symmetric(horizontal: 6.w),
            onSelected: (_) => onSelected?.call(value),
          );
        },
      ),
    );
  }
}
