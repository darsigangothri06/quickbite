import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/core/utils/currency_formatter.dart';
import 'package:quickbite/data/models/cart.dart';

class PriceSummary extends StatefulWidget {
  const PriceSummary({super.key, required this.cart});

  final Cart cart;

  @override
  State<PriceSummary> createState() => _PriceSummaryState();
}

class _PriceSummaryState extends State<PriceSummary> {
  late double _animatedTotalAnchor;

  @override
  void initState() {
    super.initState();
    _animatedTotalAnchor = widget.cart.total;
  }

  @override
  void didUpdateWidget(covariant PriceSummary oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.cart.total != oldWidget.cart.total) {
      _animatedTotalAnchor = oldWidget.cart.total;
    }
  }

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final labelColor =
        isDark ? AppColors.onSurfaceDark : AppColors.onSurfaceLight;
    final cart = widget.cart;

    return Container(
      padding: EdgeInsets.all(18.w),
      decoration: BoxDecoration(
        color: isDark
            ? AppColors.surfaceVariantDark
            : AppColors.surfaceVariantLight,
        borderRadius: BorderRadius.circular(18.r),
        border: Border.all(
          color: isDark ? AppColors.outlineDark : AppColors.outlineLight,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _SummaryRow(
            label: 'Subtotal',
            value: CurrencyFormatter.format(cart.subtotal),
            labelColor: labelColor,
          ),
          SizedBox(height: 10.h),
          _SummaryRow(
            label: 'Delivery Fee',
            value: CurrencyFormatter.format(cart.deliveryFee),
            labelColor: labelColor,
          ),
          SizedBox(height: 10.h),
          _SummaryRow(
            label: 'Tax',
            value: CurrencyFormatter.format(cart.tax),
            labelColor: labelColor,
          ),
          if (cart.promoDiscount > 0) ...[
            SizedBox(height: 10.h),
            _SummaryRow(
              label: 'Promo Discount',
              value: '-${CurrencyFormatter.format(cart.promoDiscount)}',
              labelColor: AppColors.success,
              valueColor: AppColors.success,
            ),
          ],
          Padding(
            padding: EdgeInsets.symmetric(vertical: 14.h),
            child: Divider(
              height: 1,
              color: isDark ? AppColors.outlineDark : AppColors.outlineLight,
            ),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total',
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                      color: labelColor,
                    ),
              ),
              TweenAnimationBuilder<double>(
                tween: Tween<double>(
                  begin: _animatedTotalAnchor,
                  end: cart.total,
                ),
                duration: const Duration(milliseconds: 280),
                curve: Curves.easeOutCubic,
                onEnd: () {
                  if (!mounted) return;
                  setState(() {
                    _animatedTotalAnchor = widget.cart.total;
                  });
                },
                builder: (context, value, child) {
                  return AnimatedDefaultTextStyle(
                    duration: const Duration(milliseconds: 180),
                    style: TextStyle(
                      fontSize: 22.sp,
                      fontWeight: FontWeight.w800,
                      color: isDark
                          ? AppColors.onBackgroundDark
                          : AppColors.onBackgroundLight,
                    ),
                    child: Text(CurrencyFormatter.format(value)),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _SummaryRow extends StatelessWidget {
  const _SummaryRow({
    required this.label,
    required this.value,
    required this.labelColor,
    this.valueColor,
  });

  final String label;
  final String value;
  final Color labelColor;
  final Color? valueColor;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: labelColor,
              ),
        ),
        AnimatedDefaultTextStyle(
          duration: const Duration(milliseconds: 220),
          style: Theme.of(context).textTheme.bodyMedium!.copyWith(
                fontWeight: FontWeight.w600,
                color: valueColor ?? labelColor,
              ),
          child: Text(value),
        ),
      ],
    );
  }
}
