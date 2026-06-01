import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:quickbite/core/extensions/context_extensions.dart';
import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/features/onboarding/providers/onboarding_provider.dart';

class OnboardingScreen extends ConsumerStatefulWidget {
  const OnboardingScreen({super.key});

  @override
  ConsumerState<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends ConsumerState<OnboardingScreen> {
  late final PageController _controller;
  final TextEditingController _addressController = TextEditingController();

  /// Demo cuisine chips for onboarding (not persisted to profile schema).
  static const _cuisineOptions = [
    'Italian',
    'Mexican',
    'Japanese',
    'Indian',
    'American',
    'Thai',
    'Mediterranean',
    'Korean',
    'Chinese',
    'Vegan',
  ];

  final Set<String> _selectedCuisines = {};

  @override
  void initState() {
    super.initState();
    final startIndex = ref.read(onboardingProvider);
    _controller = PageController(initialPage: startIndex);
  }

  @override
  void dispose() {
    _controller.dispose();
    _addressController.dispose();
    super.dispose();
  }

  Future<void> _finish(BuildContext context) async {
    await ref.read(onboardingProvider.notifier).completeOnboarding();
    if (!context.mounted) return;
    context.go('/home');
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final pageIndex = ref.watch(onboardingProvider);
    final gradientTop =
        isDark ? AppColors.backgroundDark : AppColors.backgroundLight;

    return Scaffold(
      backgroundColor: gradientTop,
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
              child: Row(
                children: [
                  if (pageIndex < 2)
                    TextButton(
                      onPressed: () => _finish(context),
                      child: Text(
                        'Skip',
                        style: TextStyle(
                          fontWeight: FontWeight.w700,
                          fontSize: 15.sp,
                          color: AppColors.primary,
                        ),
                      ),
                    )
                  else
                    SizedBox(width: 72.w),
                  const Spacer(),
                  Container(
                    padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    decoration: BoxDecoration(
                      color: isDark
                          ? AppColors.surfaceVariantDark
                          : AppColors.surfaceVariantLight,
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Text(
                      '${pageIndex + 1} / 3',
                      style: TextStyle(
                        fontWeight: FontWeight.w700,
                        fontSize: 12.sp,
                        color:
                            isDark ? AppColors.onSurfaceDark : AppColors.onSurfaceLight,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: PageView(
                controller: _controller,
                onPageChanged: ref.read(onboardingProvider.notifier).setPage,
                children: [
                  _WelcomePage(isDark: isDark),
                  _AddressPage(
                    isDark: isDark,
                    addressController: _addressController,
                    onUseLocation: () {
                      context.showAppSnackBar(
                        'Finding your location will be available in a future update.',
                      );
                    },
                  ),
                  _CuisinePage(
                    isDark: isDark,
                    options: _cuisineOptions,
                    selected: _selectedCuisines,
                    onToggle: (label) {
                      setState(() {
                        if (_selectedCuisines.contains(label)) {
                          _selectedCuisines.remove(label);
                        } else {
                          _selectedCuisines.add(label);
                        }
                      });
                    },
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 16.h),
              child: Column(
                children: [
                  _PageDots(activeIndex: pageIndex, isDark: isDark),
                  SizedBox(height: 16.h),
                  if (pageIndex < 2)
                    SizedBox(
                      width: double.infinity,
                      height: 52.h,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: AppColors.onPrimary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14.r),
                          ),
                        ),
                        onPressed: () {
                          _controller.nextPage(
                            duration: const Duration(milliseconds: 320),
                            curve: Curves.easeOutCubic,
                          );
                        },
                        child: Text(
                          'Next',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 16.sp,
                          ),
                        ),
                      ),
                    )
                  else
                    SizedBox(
                      width: double.infinity,
                      height: 52.h,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: AppColors.primary,
                          foregroundColor: AppColors.onPrimary,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(14.r),
                          ),
                        ),
                        onPressed: () => _finish(context),
                        child: Text(
                          'Get Started',
                          style: TextStyle(
                            fontWeight: FontWeight.w800,
                            fontSize: 16.sp,
                          ),
                        ),
                      ),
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

class _PageDots extends StatelessWidget {
  final int activeIndex;
  final bool isDark;

  const _PageDots({
    required this.activeIndex,
    required this.isDark,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(3, (i) {
        final active = i == activeIndex;
        return AnimatedContainer(
          duration: const Duration(milliseconds: 220),
          margin: EdgeInsets.symmetric(horizontal: 4.w),
          width: active ? 22.w : 8.w,
          height: 8.h,
          decoration: BoxDecoration(
            color: active
                ? AppColors.primary
                : (isDark ? AppColors.outlineDark : AppColors.outlineLight)
                    .withValues(alpha: 0.55),
            borderRadius: BorderRadius.circular(999),
          ),
        );
      }),
    );
  }
}

class _WelcomePage extends StatelessWidget {
  final bool isDark;

  const _WelcomePage({required this.isDark});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 28.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 120.w,
            height: 120.w,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [AppColors.primary, AppColors.secondary],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              boxShadow: [
                BoxShadow(
                  color: AppColors.primary.withValues(alpha: 0.35),
                  blurRadius: 28,
                  offset: const Offset(0, 14),
                ),
              ],
            ),
            child: Icon(Icons.restaurant_rounded, size: 58.sp, color: AppColors.onPrimary),
          ),
          SizedBox(height: 36.h),
          Text(
            'QuickBite',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 34.sp,
              fontWeight: FontWeight.w900,
              letterSpacing: -0.8,
              color: isDark ? AppColors.onBackgroundDark : AppColors.onBackgroundLight,
            ),
          ),
          SizedBox(height: 12.h),
          Text(
            'Great food delivered fast — tailored to your taste.',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 16.sp,
              height: 1.45,
              fontWeight: FontWeight.w500,
              color:
                  isDark ? AppColors.onSurfaceDark.withValues(alpha: 0.75) : AppColors.onSurfaceLight,
            ),
          ),
        ],
      ),
    );
  }
}

class _AddressPage extends StatelessWidget {
  final bool isDark;
  final TextEditingController addressController;
  final VoidCallback onUseLocation;

  const _AddressPage({
    required this.isDark,
    required this.addressController,
    required this.onUseLocation,
  });

  @override
  Widget build(BuildContext context) {
    final border =
        isDark ? AppColors.outlineDark.withValues(alpha: 0.5) : AppColors.outlineLight;
    final fill =
        isDark ? AppColors.surfaceVariantDark.withValues(alpha: 0.6) : AppColors.surfaceLight;

    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Where should we deliver?',
            style: TextStyle(
              fontSize: 24.sp,
              fontWeight: FontWeight.w900,
              color: isDark ? AppColors.onBackgroundDark : AppColors.onBackgroundLight,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Add your delivery address so we can show the best restaurants near you.',
            style: TextStyle(
              fontSize: 15.sp,
              height: 1.4,
              color:
                  isDark ? AppColors.onSurfaceDark.withValues(alpha: 0.72) : AppColors.onSurfaceLight,
            ),
          ),
          SizedBox(height: 28.h),
          TextField(
            controller: addressController,
            minLines: 2,
            maxLines: 4,
            decoration: InputDecoration(
              hintText: 'Street, apt, landmark…',
              filled: true,
              fillColor: fill,
              contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14.r),
                borderSide: BorderSide(color: border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(14.r),
                borderSide: const BorderSide(color: AppColors.primary, width: 1.5),
              ),
            ),
          ),
          SizedBox(height: 14.h),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              style: OutlinedButton.styleFrom(
                foregroundColor: AppColors.primary,
                side: BorderSide(color: AppColors.primary.withValues(alpha: 0.45)),
                padding: EdgeInsets.symmetric(vertical: 14.h),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14.r),
                ),
              ),
              onPressed: onUseLocation,
              icon: const Icon(Icons.my_location_rounded),
              label: Text(
                'Use current location',
                style: TextStyle(fontWeight: FontWeight.w700, fontSize: 15.sp),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _CuisinePage extends StatelessWidget {
  final bool isDark;
  final List<String> options;
  final Set<String> selected;
  final ValueChanged<String> onToggle;

  const _CuisinePage({
    required this.isDark,
    required this.options,
    required this.selected,
    required this.onToggle,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: EdgeInsets.fromLTRB(24.w, 8.h, 24.w, 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'What are you craving?',
            style: TextStyle(
              fontSize: 24.sp,
              fontWeight: FontWeight.w900,
              color: isDark ? AppColors.onBackgroundDark : AppColors.onBackgroundLight,
            ),
          ),
          SizedBox(height: 8.h),
          Text(
            'Pick a few favorites — we will personalize your picks.',
            style: TextStyle(
              fontSize: 15.sp,
              height: 1.4,
              color:
                  isDark ? AppColors.onSurfaceDark.withValues(alpha: 0.72) : AppColors.onSurfaceLight,
            ),
          ),
          SizedBox(height: 20.h),
          LayoutBuilder(
            builder: (context, constraints) {
              return Wrap(
                spacing: 10.w,
                runSpacing: 10.h,
                children: options.map((c) {
                  final on = selected.contains(c);
                  return FilterChip(
                    label: Text(
                      c,
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 14.sp,
                      ),
                    ),
                    selected: on,
                    selectedColor: AppColors.primary.withValues(alpha: 0.2),
                    checkmarkColor: AppColors.primary,
                    labelStyle: TextStyle(
                      color: on
                          ? AppColors.primary
                          : (isDark
                              ? AppColors.onSurfaceDark
                              : AppColors.onSurfaceLight),
                    ),
                    side: BorderSide(
                      color: on
                          ? AppColors.primary
                          : (isDark
                              ? AppColors.outlineDark
                              : AppColors.outlineLight),
                    ),
                    onSelected: (_) => onToggle(c),
                  );
                }).toList(),
              );
            },
          ),
        ],
      ),
    );
  }
}
