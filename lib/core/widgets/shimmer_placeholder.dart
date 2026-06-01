import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

class ShimmerPlaceholder extends StatelessWidget {
  final Widget child;

  const ShimmerPlaceholder({super.key, required this.child});

  static Widget list({int itemCount = 5}) {
    return Column(
      children: List.generate(
        itemCount,
        (_) => Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
          child: ShimmerPlaceholder(child: const _ListItemSkeleton()),
        ),
      ),
    );
  }

  static Widget card() {
    return Padding(
      padding: EdgeInsets.all(16.w),
      child: ShimmerPlaceholder(child: const _CardSkeleton()),
    );
  }

  static Widget detail() {
    return Padding(
      padding: EdgeInsets.all(16.w),
      child: ShimmerPlaceholder(child: const _DetailSkeleton()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Shimmer.fromColors(
      baseColor:
          isDark ? const Color(0xFF333333) : const Color(0xFFEEEEEE),
      highlightColor:
          isDark ? const Color(0xFF444444) : const Color(0xFFF5F5F5),
      child: child,
    );
  }
}

class _ListItemSkeleton extends StatelessWidget {
  const _ListItemSkeleton();

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 80.w,
          height: 80.h,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(8.r),
          ),
        ),
        SizedBox(width: 12.w),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(height: 16.h, width: double.infinity, color: Colors.white),
              SizedBox(height: 8.h),
              Container(height: 12.h, width: 150.w, color: Colors.white),
              SizedBox(height: 8.h),
              Container(height: 12.h, width: 100.w, color: Colors.white),
            ],
          ),
        ),
      ],
    );
  }
}

class _CardSkeleton extends StatelessWidget {
  const _CardSkeleton();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 180.h,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
        SizedBox(height: 12.h),
        Container(height: 18.h, width: 200.w, color: Colors.white),
        SizedBox(height: 8.h),
        Container(height: 14.h, width: 150.w, color: Colors.white),
      ],
    );
  }
}

class _DetailSkeleton extends StatelessWidget {
  const _DetailSkeleton();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          height: 200.h,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12.r),
          ),
        ),
        SizedBox(height: 16.h),
        Container(height: 24.h, width: 250.w, color: Colors.white),
        SizedBox(height: 12.h),
        Container(height: 14.h, width: double.infinity, color: Colors.white),
        SizedBox(height: 8.h),
        Container(height: 14.h, width: double.infinity, color: Colors.white),
        SizedBox(height: 8.h),
        Container(height: 14.h, width: 200.w, color: Colors.white),
      ],
    );
  }
}
