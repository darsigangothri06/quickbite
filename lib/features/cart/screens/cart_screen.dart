import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:quickbite/core/extensions/context_extensions.dart';
import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/core/widgets/empty_state_widget.dart';
import 'package:quickbite/core/widgets/page_wrapper.dart';
import 'package:quickbite/features/cart/providers/cart_provider.dart';
import 'package:quickbite/features/cart/widgets/cart_item_tile.dart';
import 'package:quickbite/features/cart/widgets/price_summary.dart';
import 'package:quickbite/features/cart/widgets/promo_code_input.dart';

class CartScreen extends ConsumerStatefulWidget {
  const CartScreen({super.key});

  @override
  ConsumerState<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends ConsumerState<CartScreen> {
  bool _handledError = false;

  Future<void> _removeLineAndSnack(String cartItemId) async {
    await ref.read(cartProvider.notifier).removeItem(cartItemId);
    if (mounted) context.showAppSnackBar('Removed from cart');
  }

  Future<void> _onQuantityChanged(String cartItemId, int qty) async {
    if (qty <= 0) {
      await _removeLineAndSnack(cartItemId);
      return;
    }
    await ref.read(cartProvider.notifier).updateQuantity(cartItemId, qty);
  }

  @override
  Widget build(BuildContext context) {
    final cart = ref.watch(cartProvider);
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final bg = isDark ? AppColors.surfaceDark : AppColors.surfaceLight;

    ref.listen(cartProvider.select((c) => c.errorMessage), (previous, next) {
      if (!_handledError && next != null && next.isNotEmpty) {
        _handledError = true;
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!context.mounted) return;
          showDialog<void>(
            context: context,
            builder: (ctx) => AlertDialog(
              title: const Text('Cannot add item'),
              content: Text(next),
              actions: [
                TextButton(
                  onPressed: () {
                    ref.read(cartProvider.notifier).clearError();
                    _handledError = false;
                    Navigator.of(ctx).pop();
                  },
                  child: const Text('OK'),
                ),
              ],
            ),
          );
        });
      }
      if (next == null || next.isEmpty) {
        _handledError = false;
      }
    });

    return Scaffold(
      backgroundColor: bg,
      appBar: AppBar(
        title: const Text('Cart'),
        backgroundColor: bg,
        surfaceTintColor: Colors.transparent,
      ),
      body: PageWrapper(
        pageId: 'cart',
        child: cart.items.isEmpty
            ? EmptyStateWidget(
                icon: Icons.shopping_cart_outlined,
                title: 'Your cart is empty',
                subtitle: 'Browse restaurants and add something delicious.',
                actionLabel: 'Browse restaurants',
                onAction: () => context.go('/home'),
              )
            : ColoredBox(
                color: bg,
                child: CustomScrollView(
                  slivers: [
                    SliverToBoxAdapter(
                      child: Consumer(
                        builder: (context, ref, _) {
                          final nameAsync =
                              ref.watch(cartRestaurantNameProvider);
                          return nameAsync.when(
                            data: (name) {
                              if (name == null) return const SizedBox.shrink();
                              return Padding(
                                padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 4.h),
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      name,
                                      style: Theme.of(context)
                                          .textTheme
                                          .titleMedium
                                          ?.copyWith(
                                            fontWeight: FontWeight.w700,
                                            color: isDark
                                                ? AppColors.onBackgroundDark
                                                : AppColors.onBackgroundLight,
                                          ),
                                    ),
                                    SizedBox(height: 4.h),
                                    Text(
                                      'Your order',
                                      style: Theme.of(context)
                                          .textTheme
                                          .bodySmall
                                          ?.copyWith(
                                            color: scheme.outline,
                                          ),
                                    ),
                                  ],
                                ),
                              );
                            },
                            loading: () => Padding(
                              padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 4.h),
                              child: SizedBox(
                                height: 20.h,
                                child: Align(
                                  alignment: Alignment.centerLeft,
                                  child: SizedBox(
                                    width: 140.w,
                                    height: 14.h,
                                    child: DecoratedBox(
                                      decoration: BoxDecoration(
                                        color: scheme.surfaceContainerHighest,
                                        borderRadius: BorderRadius.circular(6),
                                      ),
                                    ),
                                  ),
                                ),
                              ),
                            ),
                            error: (_, __) => const SizedBox.shrink(),
                          );
                        },
                      ),
                    ),
                    SliverPadding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      sliver: SliverList.separated(
                        itemCount: cart.items.length,
                        separatorBuilder: (_, __) => SizedBox(height: 12.h),
                        itemBuilder: (context, index) {
                          final item = cart.items[index];
                          return CartItemTile(
                            key: ValueKey(item.id),
                            item: item,
                            onQuantityChanged: (qty) =>
                                _onQuantityChanged(item.id, qty),
                            onDismissed: () => _removeLineAndSnack(item.id),
                          );
                        },
                      ),
                    ),
                    SliverToBoxAdapter(child: SizedBox(height: 24.h)),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: const PromoCodeInput(),
                      ),
                    ),
                    SliverToBoxAdapter(child: SizedBox(height: 20.h)),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: PriceSummary(cart: cart),
                      ),
                    ),
                    SliverToBoxAdapter(child: SizedBox(height: 100.h)),
                  ],
                ),
              ),
      ),
      bottomNavigationBar: cart.items.isEmpty
          ? null
          : SafeArea(
              child: Padding(
                padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 16.h),
                child: FilledButton(
                  onPressed: () => context.push('/cart/checkout'),
                  style: FilledButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    foregroundColor: AppColors.onPrimary,
                    padding: EdgeInsets.symmetric(vertical: 16.h),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14.r),
                    ),
                  ),
                  child: Text(
                    'Proceed to Checkout',
                    style: TextStyle(
                      fontSize: 16.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ),
            ),
    );
  }
}
