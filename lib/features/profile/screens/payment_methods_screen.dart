import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import 'package:quickbite/core/extensions/context_extensions.dart';
import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/core/utils/validators.dart';
import 'package:quickbite/core/widgets/page_wrapper.dart';
import 'package:quickbite/data/models/payment_method.dart';
import 'package:quickbite/data/models/payment_method_type.dart';
import 'package:quickbite/features/profile/providers/payment_methods_provider.dart';

class PaymentMethodsScreen extends ConsumerWidget {
  const PaymentMethodsScreen({super.key});

  static const _uuid = Uuid();

  IconData _iconFor(PaymentMethodType t) {
    switch (t) {
      case PaymentMethodType.card:
        return Icons.credit_card_rounded;
      case PaymentMethodType.wallet:
        return Icons.account_balance_wallet_rounded;
      case PaymentMethodType.cashOnDelivery:
        return Icons.money_rounded;
    }
  }

  Future<void> _showAddSheet(BuildContext context, WidgetRef ref) async {
    var type = PaymentMethodType.card;
    final labelCtrl = TextEditingController(text: 'Digital Wallet');
    final last4Ctrl = TextEditingController();
    final formKey = GlobalKey<FormState>();
    final isDark = Theme.of(context).brightness == Brightness.dark;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor:
          isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (ctx) {
        return Padding(
          padding: EdgeInsets.only(
            left: 20.w,
            right: 20.w,
            top: 16.h,
            bottom: MediaQuery.viewInsetsOf(ctx).bottom + 24.h,
          ),
          child: StatefulBuilder(
            builder: (context, setSheetState) {
              return Form(
                key: formKey,
                child: SingleChildScrollView(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        'Add payment method',
                        style:
                            Theme.of(ctx).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                ),
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        'Type',
                        style: Theme.of(ctx).textTheme.labelLarge,
                      ),
                      SizedBox(height: 8.h),
                      Wrap(
                        spacing: 8.w,
                        children:
                            PaymentMethodType.values.map((paymentType) {
                          final selected = type == paymentType;
                          return ChoiceChip(
                            selected: selected,
                            label: Text(_typeLabel(paymentType)),
                            selectedColor:
                                AppColors.primary.withValues(alpha: 0.28),
                            onSelected: (_) {
                              setSheetState(() => type = paymentType);
                            },
                          );
                        }).toList(),
                      ),
                      SizedBox(height: 16.h),
                      if (type == PaymentMethodType.card) ...[
                        TextFormField(
                          controller: last4Ctrl,
                          keyboardType: TextInputType.number,
                          maxLength: 4,
                          decoration: InputDecoration(
                            labelText: 'Last 4 digits',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                          ),
                          validator: (v) => Validators.notEmpty(v, 'Last 4'),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          'Label will appear as Visa *1234',
                          style: Theme.of(ctx).textTheme.bodySmall?.copyWith(
                                color: Theme.of(ctx)
                                    .colorScheme
                                    .onSurface
                                    .withValues(alpha: 0.55),
                              ),
                        ),
                      ],
                      if (type == PaymentMethodType.wallet) ...[
                        TextFormField(
                          controller: labelCtrl,
                          decoration: InputDecoration(
                            labelText: 'Display label',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12.r),
                            ),
                          ),
                          validator: (v) =>
                              Validators.notEmpty(v, 'Label'),
                        ),
                      ],
                      if (type == PaymentMethodType.cashOnDelivery)
                        Padding(
                          padding: EdgeInsets.only(bottom: 12.h),
                          child: Text(
                            'Pay with cash when your order arrives.',
                            style: Theme.of(ctx).textTheme.bodyMedium?.copyWith(
                                  color: Theme.of(ctx)
                                      .colorScheme
                                      .onSurface
                                      .withValues(alpha: 0.7),
                                ),
                          ),
                        ),
                      SizedBox(height: 16.h),
                      FilledButton(
                        onPressed: () async {
                          if (type != PaymentMethodType.cashOnDelivery) {
                            if (!(formKey.currentState?.validate() ?? false)) {
                              return;
                            }
                          }
                          if (type == PaymentMethodType.card &&
                              last4Ctrl.text.trim().length != 4) {
                            if (context.mounted) {
                              context.showAppSnackBar(
                                'Enter exactly 4 digits',
                                isError: true,
                              );
                            }
                            return;
                          }

                          final last4Digits = last4Ctrl.text.trim();
                          final method = switch (type) {
                            PaymentMethodType.card => PaymentMethod(
                                id: _uuid.v4(),
                                type: PaymentMethodType.card,
                                last4: last4Digits,
                                label: 'Visa *$last4Digits',
                              ),
                            PaymentMethodType.wallet => PaymentMethod(
                                id: _uuid.v4(),
                                type: PaymentMethodType.wallet,
                                label: labelCtrl.text.trim(),
                              ),
                            PaymentMethodType.cashOnDelivery => PaymentMethod(
                                id: _uuid.v4(),
                                type: PaymentMethodType.cashOnDelivery,
                                label: 'Cash on Delivery',
                              ),
                          };

                          await ref
                              .read(paymentMethodsProvider.notifier)
                              .add(method);
                          if (context.mounted) {
                            Navigator.pop(ctx);
                            context.showAppSnackBar('Payment method added');
                          }
                        },
                        child: const Text('Add'),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }

  String _typeLabel(PaymentMethodType t) {
    switch (t) {
      case PaymentMethodType.card:
        return 'Card';
      case PaymentMethodType.wallet:
        return 'Wallet';
      case PaymentMethodType.cashOnDelivery:
        return 'Cash on delivery';
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final methodsAsync = ref.watch(paymentMethodsProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Payment methods'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddSheet(context, ref),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        child: const Icon(Icons.add_rounded),
      ),
      body: PageWrapper(
        pageId: 'profile_payments',
        child: methodsAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('Error: $e')),
          data: (methods) {
            return ListView.separated(
              padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 88.h),
              itemCount: methods.length,
              separatorBuilder: (_, __) => SizedBox(height: 8.h),
              itemBuilder: (_, i) {
                final m = methods[i];
                return Card(
                  elevation: 0,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? AppColors.surfaceVariantDark
                      : AppColors.surfaceVariantLight,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    side: BorderSide(
                      color: Theme.of(context).brightness == Brightness.dark
                          ? AppColors.outlineDark
                          : AppColors.outlineLight,
                    ),
                  ),
                  child: ListTile(
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
                    leading: CircleAvatar(
                      backgroundColor:
                          AppColors.primary.withValues(alpha: 0.15),
                      child: Icon(
                        _iconFor(m.type),
                        color: AppColors.primary,
                        size: 22.sp,
                      ),
                    ),
                    title: Text(
                      m.label,
                      style: context.textTheme.titleSmall?.copyWith(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    subtitle: m.last4 != null
                        ? Text('•••• ${m.last4}')
                        : Text(_subtitleForType(m.type)),
                    trailing: IconButton(
                      icon: Icon(
                        Icons.remove_circle_outline_rounded,
                        color: context.colors.error,
                      ),
                      onPressed: () async {
                        final ok = await showDialog<bool>(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            title: const Text('Remove method'),
                            content: Text('Remove "${m.label}"?'),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(ctx, false),
                                child: const Text('Cancel'),
                              ),
                              FilledButton(
                                style: FilledButton.styleFrom(
                                  backgroundColor: context.colors.error,
                                ),
                                onPressed: () => Navigator.pop(ctx, true),
                                child: const Text('Remove'),
                              ),
                            ],
                          ),
                        );
                        if (ok == true && context.mounted) {
                          await ref
                              .read(paymentMethodsProvider.notifier)
                              .remove(m.id);
                          if (context.mounted) {
                            context.showAppSnackBar('Removed');
                          }
                        }
                      },
                    ),
                  ),
                );
              },
            );
          },
        ),
      ),
    );
  }

  String _subtitleForType(PaymentMethodType t) {
    switch (t) {
      case PaymentMethodType.card:
        return 'Debit or credit card';
      case PaymentMethodType.wallet:
        return 'Stored balance / wallet';
      case PaymentMethodType.cashOnDelivery:
        return 'Pay on delivery';
    }
  }
}
