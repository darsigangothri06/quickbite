import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:quickbite/core/extensions/context_extensions.dart';
import 'package:quickbite/core/theme/app_colors.dart';

class PromoBanner extends StatefulWidget {
  const PromoBanner({super.key});

  @override
  State<PromoBanner> createState() => _PromoBannerState();
}

class _PromoBannerState extends State<PromoBanner> {
  static const Duration _slideInterval = Duration(seconds: 4);
  static final List<_PromoSlideData> _slides = const [
    _PromoSlideData(
      title: 'Free delivery tonight',
      subtitle: 'Orders over \$25 at select spots nearby',
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      gradient: [
        AppColors.primary,
        AppColors.primaryDark,
      ],
    ),
    _PromoSlideData(
      title: 'Fresh picks for you',
      subtitle: 'Top-rated eats ready in minutes',
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      gradient: [
        AppColors.secondary,
        AppColors.primary,
      ],
    ),
    _PromoSlideData(
      title: 'Weekend crave mode',
      subtitle: 'Bowls, sushi, tacos — curated for you',
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      gradient: [
        AppColors.primaryDark,
        AppColors.secondary,
      ],
    ),
    _PromoSlideData(
      title: 'Healthy & hearty',
      subtitle: 'Nutritious plates that stay delicious',
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      gradient: [
        AppColors.secondaryDark,
        AppColors.secondary,
      ],
    ),
  ];

  late final PageController _pageController;
  late final Timer _timer;
  int _pageIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController(viewportFraction: 0.92);
    _timer = Timer.periodic(_slideInterval, (_) => _advance());
  }

  void _advance() {
    if (!mounted || !_pageController.hasClients) return;
    final next = (_pageIndex + 1) % _slides.length;
    _pageController.animateToPage(
      next,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  void dispose() {
    _timer.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final textColor = AppColors.onPrimary;
    final isDark = Theme.of(context).brightness == Brightness.dark;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        SizedBox(
          height: 152.h,
          child: PageView.builder(
            controller: _pageController,
            padEnds: false,
            physics: const BouncingScrollPhysics(),
            itemCount: _slides.length,
            onPageChanged: (index) => setState(() => _pageIndex = index),
            itemBuilder: (context, index) {
              final slide = _slides[index];
              final leftPad = index == 0 ? 16.w : 10.w;
              final rightPad = index == _slides.length - 1 ? 16.w : 6.w;
              final promoIsDark = Theme.of(context).brightness == Brightness.dark;

              return Padding(
                padding: EdgeInsets.only(left: leftPad, right: rightPad),
                child: Material(
                  color: Colors.transparent,
                  elevation: promoIsDark ? 6 : 10,
                  shadowColor: Colors.black.withValues(alpha: 0.12),
                  borderRadius: BorderRadius.circular(20.r),
                  clipBehavior: Clip.antiAlias,
                  child: _PromoSlideContent(
                    data: slide,
                    textColor: textColor,
                  ),
                ),
              );
            },
          ),
        ),
        SizedBox(height: 12.h),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            _slides.length,
            (i) => AnimatedContainer(
              duration: const Duration(milliseconds: 250),
              margin: EdgeInsets.symmetric(horizontal: 4.w),
              height: 6.r,
              width: i == _pageIndex ? 20.w : 6.w,
              decoration: BoxDecoration(
                color: i == _pageIndex
                    ? AppColors.primary
                    : (isDark ? AppColors.outlineDark : AppColors.outlineLight),
                borderRadius: BorderRadius.circular(99.r),
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _PromoSlideData {
  final String title;
  final String subtitle;
  final Alignment begin;
  final Alignment end;
  final List<Color> gradient;

  const _PromoSlideData({
    required this.title,
    required this.subtitle,
    required this.begin,
    required this.end,
    required this.gradient,
  });
}

class _PromoSlideContent extends StatelessWidget {
  final _PromoSlideData data;
  final Color textColor;

  const _PromoSlideContent({
    required this.data,
    required this.textColor,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: data.begin,
          end: data.end,
          colors: data.gradient,
        ),
      ),
      child: Stack(
        children: [
          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    Colors.black.withValues(alpha: 0.08),
                    Colors.transparent,
                  ],
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 22.w, vertical: 20.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding:
                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                  decoration: BoxDecoration(
                    color: Colors.white.withValues(alpha: 0.2),
                    borderRadius: BorderRadius.circular(999.r),
                  ),
                  child: Text(
                    'QuickBite Exclusive',
                    style: context.textTheme.labelSmall?.copyWith(
                      color: textColor,
                      fontWeight: FontWeight.w600,
                      letterSpacing: 0.2,
                    ),
                  ),
                ),
                SizedBox(height: 14.h),
                Text(
                  data.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.titleLarge?.copyWith(
                    color: textColor,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: 8.h),
                Text(
                  data.subtitle,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: context.textTheme.bodyMedium?.copyWith(
                    color: textColor.withValues(alpha: 0.94),
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
