import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quickbite/core/extensions/context_extensions.dart';
import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/features/cart/providers/cart_provider.dart';

class PromoCodeInput extends ConsumerStatefulWidget {
  const PromoCodeInput({super.key});

  @override
  ConsumerState<PromoCodeInput> createState() => _PromoCodeInputState();
}

class _PromoCodeInputState extends ConsumerState<PromoCodeInput> {
  final _controller = TextEditingController();
  final _focusNode = FocusNode();

  bool _submitting = false;
  bool? _lastSuccess;
  String? _feedback;

  @override
  void dispose() {
    _controller.dispose();
    _focusNode.dispose();
    super.dispose();
  }

  Future<void> _apply() async {
    final code = _controller.text.trim();
    if (code.isEmpty) return;

    setState(() {
      _submitting = true;
      _feedback = null;
      _lastSuccess = null;
    });

    final ok = await ref.read(cartProvider.notifier).applyPromoCode(code);

    if (!mounted) return;
    setState(() {
      _submitting = false;
      _lastSuccess = ok;
      _feedback = ok ? null : 'That code is not valid for this order.';
      if (ok) {
        _controller.clear();
        _focusNode.unfocus();
      }
    });

    if (ok && mounted) {
      context.showAppSnackBar('Promo applied');
    }
  }

  Future<void> _remove() async {
    setState(() {
      _lastSuccess = null;
      _feedback = null;
    });
    await ref.read(cartProvider.notifier).removePromoCode();
  }

  @override
  Widget build(BuildContext context) {
    final cart = ref.watch(cartProvider);
    final applied = cart.appliedPromoCode;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final borderColor =
        isDark ? AppColors.outlineDark : AppColors.outlineLight;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Promo code',
          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
              ),
        ),
        SizedBox(height: 10.h),
        if (applied != null && applied.isNotEmpty) ...[
          Container(
            padding: EdgeInsets.symmetric(horizontal: 14.w, vertical: 12.h),
            decoration: BoxDecoration(
              color: isDark
                  ? AppColors.surfaceVariantDark
                  : AppColors.surfaceVariantLight,
              borderRadius: BorderRadius.circular(14.r),
              border: Border.all(
                color: AppColors.success.withValues(alpha: 0.45),
              ),
            ),
            child: Row(
              children: [
                Icon(Icons.check_circle, color: AppColors.success, size: 22.sp),
                SizedBox(width: 10.w),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Discount applied',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: AppColors.success,
                              fontWeight: FontWeight.w600,
                            ),
                      ),
                      SizedBox(height: 2.h),
                      Text(
                        applied,
                        style: Theme.of(context).textTheme.titleSmall?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                      ),
                    ],
                  ),
                ),
                IconButton(
                  onPressed: _remove,
                  tooltip: 'Remove promo',
                  icon: const Icon(Icons.close),
                ),
              ],
            ),
          ),
        ] else ...[
          Row(
            children: [
              Expanded(
                child: TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  textCapitalization: TextCapitalization.characters,
                  textInputAction: TextInputAction.done,
                  onSubmitted: (_) => _apply(),
                  decoration: InputDecoration(
                    hintText: 'Enter code',
                    filled: true,
                    contentPadding: EdgeInsets.symmetric(
                      horizontal: 14.w,
                      vertical: 14.h,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14.r),
                      borderSide: BorderSide(color: borderColor),
                    ),
                    enabledBorder: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(14.r),
                      borderSide: BorderSide(color: borderColor),
                    ),
                  ),
                ),
              ),
              SizedBox(width: 10.w),
              FilledButton(
                onPressed: _submitting ? null : _apply,
                style: FilledButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  foregroundColor: AppColors.onPrimary,
                  padding: EdgeInsets.symmetric(horizontal: 18.w, vertical: 14.h),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(14.r),
                  ),
                ),
                child: _submitting
                    ? SizedBox(
                        width: 18.w,
                        height: 18.w,
                        child: const CircularProgressIndicator(
                          strokeWidth: 2,
                          color: AppColors.onPrimary,
                        ),
                      )
                    : Text('Apply', style: TextStyle(fontSize: 14.sp)),
              ),
            ],
          ),
          if (_lastSuccess == true) ...[
            SizedBox(height: 8.h),
            Row(
              children: [
                Icon(Icons.check_circle, color: AppColors.success, size: 18.sp),
                SizedBox(width: 6.w),
                Text(
                  'Discount applied',
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: AppColors.success,
                        fontWeight: FontWeight.w600,
                      ),
                ),
              ],
            ),
          ],
          if (_feedback != null) ...[
            SizedBox(height: 8.h),
            Text(
              _feedback!,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: AppColors.error,
                    fontWeight: FontWeight.w500,
                  ),
            ),
          ],
        ],
      ],
    );
  }
}
