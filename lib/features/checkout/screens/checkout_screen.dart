import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/core/utils/currency_formatter.dart';
import 'package:quickbite/core/widgets/page_wrapper.dart';
import 'package:quickbite/core/widgets/shimmer_placeholder.dart';
import 'package:quickbite/data/models/payment_method_type.dart';
import 'package:quickbite/data/models/address.dart';
import 'package:quickbite/features/cart/providers/cart_provider.dart';
import 'package:quickbite/features/cart/widgets/price_summary.dart';
import 'package:quickbite/features/checkout/providers/checkout_provider.dart';

class CheckoutScreen extends ConsumerStatefulWidget {
  const CheckoutScreen({super.key});

  @override
  ConsumerState<CheckoutScreen> createState() => _CheckoutScreenState();
}

class _CheckoutScreenState extends ConsumerState<CheckoutScreen> {
  late final TextEditingController _instructionsController;

  @override
  void initState() {
    super.initState();
    _instructionsController = TextEditingController();
  }

  @override
  void dispose() {
    _instructionsController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final cart = ref.watch(cartProvider);
    final checkoutAsync = ref.watch(checkoutProvider);
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final surface = isDark ? AppColors.surfaceDark : AppColors.surfaceLight;

    return Scaffold(
      backgroundColor: surface,
      appBar: AppBar(
        title: const Text('Checkout'),
        backgroundColor: surface,
        surfaceTintColor: Colors.transparent,
      ),
      body: Stack(
        children: [
          PageWrapper(
            pageId: 'checkout',
            child: checkoutAsync.when(
              loading: () => ShimmerPlaceholder.list(itemCount: 6),
              error: (_, __) => Center(
                child: Text(
                  'Could not load checkout.',
                  style: Theme.of(context).textTheme.bodyLarge,
                ),
              ),
              data: (data) {
                if (_instructionsController.text.isEmpty &&
                    (data.deliveryInstructions?.isNotEmpty ?? false)) {
                  _instructionsController.text = data.deliveryInstructions!;
                }
                return CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 0),
                        child: _AddressCard(
                          selected: data.selectedAddress,
                          addresses: data.addresses,
                          onSelect: (a) =>
                              ref.read(checkoutProvider.notifier).selectAddress(a),
                          onAddTap: () => context.push('/profile/addresses'),
                        ),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(16.w, 16.h, 16.w, 0),
                        child: Text(
                          'Delivery instructions',
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 0),
                        child: TextField(
                          controller: _instructionsController,
                          onChanged: (v) => ref
                              .read(checkoutProvider.notifier)
                              .setDeliveryInstructions(v),
                          maxLines: 3,
                          decoration: InputDecoration(
                            hintText:
                                'Building code, gate instructions, etc. (optional)',
                            filled: true,
                            fillColor: isDark
                                ? AppColors.surfaceVariantDark
                                : AppColors.surfaceVariantLight,
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.r),
                              borderSide: BorderSide.none,
                            ),
                          ),
                        ),
                      ),
                    ),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.fromLTRB(16.w, 20.h, 16.w, 8.h),
                        child: Text(
                          'Payment',
                          style: Theme.of(context).textTheme.titleSmall?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                        ),
                      ),
                    ),
                    SliverList.separated(
                      itemCount: data.paymentMethods.length,
                      separatorBuilder: (_, __) => SizedBox(height: 8.h),
                      itemBuilder: (context, index) {
                        final pm = data.paymentMethods[index];
                        final selectedId = data.selectedPaymentMethod?.id;
                        final selected = selectedId == pm.id;
                        return Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: Material(
                            color: isDark
                                ? AppColors.surfaceVariantDark
                                : AppColors.surfaceVariantLight,
                            borderRadius: BorderRadius.circular(12.r),
                            child: InkWell(
                              borderRadius: BorderRadius.circular(12.r),
                              onTap: () => ref
                                  .read(checkoutProvider.notifier)
                                  .selectPaymentMethod(pm),
                              child: Padding(
                                padding: EdgeInsets.fromLTRB(
                                  12.w,
                                  14.h,
                                  12.w,
                                  14.h,
                                ),
                                child: Row(
                                  children: [
                                    Icon(
                                      selected
                                          ? Icons.radio_button_checked
                                          : Icons.radio_button_off,
                                      color: selected
                                          ? AppColors.primary
                                          : Colors.grey.shade400,
                                      size: 22.sp,
                                    ),
                                    SizedBox(width: 12.w),
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          Text(
                                            pm.label,
                                            style: Theme.of(context)
                                                .textTheme
                                                .titleSmall,
                                          ),
                                          SizedBox(height: 2.h),
                                          Text(
                                            _paymentSubtitle(pm.type),
                                            style: Theme.of(context)
                                                .textTheme
                                                .bodySmall
                                                ?.copyWith(
                                                  color:
                                                      Theme.of(context)
                                                          .colorScheme
                                                          .outline,
                                                ),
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
                      },
                    ),
                    SliverToBoxAdapter(child: SizedBox(height: 20.h)),
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: PriceSummary(cart: cart),
                      ),
                    ),
                    SliverToBoxAdapter(child: SizedBox(height: 120.h)),
                  ],
                );
              },
            ),
          ),
          if (checkoutAsync.valueOrNull?.isPlacing == true)
            ColoredBox(
              color: Colors.black38,
              child: Center(
                child: Card(
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(16.r),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(24.w),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const CircularProgressIndicator(
                          color: AppColors.primary,
                        ),
                        SizedBox(height: 16.h),
                        Text(
                          'Placing your order…',
                          style: Theme.of(context).textTheme.titleSmall,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
        ],
      ),
      bottomNavigationBar: checkoutAsync.maybeWhen(
        data: (data) {
          final canSubmit = cart.items.isNotEmpty &&
              data.selectedAddress != null &&
              data.selectedPaymentMethod != null;
          return SafeArea(
            child: Padding(
              padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 16.h),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        'Total',
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        CurrencyFormatter.format(cart.total),
                        style: Theme.of(context).textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: AppColors.primary,
                            ),
                      ),
                    ],
                  ),
                  SizedBox(height: 12.h),
                  FilledButton(
                    onPressed: !canSubmit || data.isPlacing
                        ? null
                        : () async {
                            final messenger = ScaffoldMessenger.of(context);
                            final ok =
                                await ref.read(checkoutProvider.notifier).placeOrder(
                                      onMessage: (m) {
                                        messenger.showSnackBar(
                                          SnackBar(content: Text(m)),
                                        );
                                      },
                                    );
                            if (!ok && mounted) {
                              messenger.showSnackBar(
                                const SnackBar(content: Text('Please try again.')),
                              );
                            }
                          },
                    style: FilledButton.styleFrom(
                      backgroundColor: AppColors.primary,
                      foregroundColor: AppColors.onPrimary,
                      padding: EdgeInsets.symmetric(vertical: 16.h),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14.r),
                      ),
                      disabledBackgroundColor:
                          Theme.of(context).colorScheme.surfaceContainerHighest,
                    ),
                    child: Text(
                      'Place order',
                      style: TextStyle(
                        fontSize: 16.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
        orElse: () => const SizedBox.shrink(),
      ),
    );
  }

  static String _paymentSubtitle(PaymentMethodType type) => switch (type) {
        PaymentMethodType.card => 'Debit or credit card',
        PaymentMethodType.wallet => 'Use stored balance',
        PaymentMethodType.cashOnDelivery => 'Pay when your order arrives',
      };
}

class _AddressCard extends StatelessWidget {
  const _AddressCard({
    required this.selected,
    required this.addresses,
    required this.onSelect,
    required this.onAddTap,
  });

  final Address? selected;
  final List<Address> addresses;
  final void Function(Address a) onSelect;
  final VoidCallback onAddTap;

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;

    final child = Material(
      color: isDark
          ? AppColors.surfaceVariantDark
          : AppColors.surfaceVariantLight,
      borderRadius: BorderRadius.circular(14.r),
      child: InkWell(
        borderRadius: BorderRadius.circular(14.r),
        onTap:
            addresses.isEmpty ? onAddTap : () => _showPicker(context),
        child: Padding(
          padding: EdgeInsets.all(16.w),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Icon(
                Icons.location_on_outlined,
                color: AppColors.primary,
                size: 26.sp,
              ),
              SizedBox(width: 12.w),
              Expanded(
                child: selected == null
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Add delivery address',
                            style:
                                Theme.of(context).textTheme.titleSmall?.copyWith(
                                      fontWeight: FontWeight.w600,
                                    ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            'Tap to choose from saved addresses',
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            selected!.label,
                            style: Theme.of(context)
                                .textTheme
                                .titleSmall
                                ?.copyWith(fontWeight: FontWeight.w600),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            '${selected!.street}, ${selected!.city} ${selected!.zipCode}',
                            style: Theme.of(context).textTheme.bodyMedium,
                          ),
                        ],
                      ),
              ),
              Icon(Icons.chevron_right, size: 22.sp),
            ],
          ),
        ),
      ),
    );

    return child;
  }

  Future<void> _showPicker(BuildContext context) async {
    if (addresses.isEmpty) return;
    await showModalBottomSheet<void>(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
      ),
      builder: (ctx) => SafeArea(
        child: ListView.builder(
          padding: EdgeInsets.only(bottom: 16.h),
          itemCount: addresses.length,
          itemBuilder: (context, i) {
            final a = addresses[i];
            final isSel = selected?.id == a.id;
            return ListTile(
              leading: Icon(
                isSel ? Icons.radio_button_checked : Icons.radio_button_off,
                color: AppColors.primary,
              ),
              title: Text(a.label),
              subtitle: Text('${a.street}, ${a.city}'),
              onTap: () {
                onSelect(a);
                Navigator.pop(ctx);
              },
            );
          },
        ),
      ),
    );
  }
}
