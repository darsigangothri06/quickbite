import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:uuid/uuid.dart';

import 'package:quickbite/core/extensions/context_extensions.dart';
import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/core/utils/validators.dart';
import 'package:quickbite/core/widgets/empty_state_widget.dart';
import 'package:quickbite/core/widgets/page_wrapper.dart';
import 'package:quickbite/data/models/address.dart';
import 'package:quickbite/features/profile/providers/addresses_provider.dart';

class SavedAddressesScreen extends ConsumerWidget {
  const SavedAddressesScreen({super.key});

  static const _uuid = Uuid();

  Future<void> _openAddressSheet(
    BuildContext context,
    WidgetRef ref, {
    Address? existing,
  }) async {
    final labelCtrl = TextEditingController(text: existing?.label ?? '');
    final streetCtrl = TextEditingController(text: existing?.street ?? '');
    final cityCtrl = TextEditingController(text: existing?.city ?? '');
    final zipCtrl = TextEditingController(text: existing?.zipCode ?? '');
    final formKey = GlobalKey<FormState>();
    var isDefault = existing?.isDefault ?? false;

    final isDark = Theme.of(context).brightness == Brightness.dark;

    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: isDark ? AppColors.surfaceDark : AppColors.surfaceLight,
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
                      Center(
                        child: Container(
                          width: 40.w,
                          height: 4.h,
                          decoration: BoxDecoration(
                            color: AppColors.outlineLight,
                            borderRadius: BorderRadius.circular(2.r),
                          ),
                        ),
                      ),
                      SizedBox(height: 16.h),
                      Text(
                        existing == null ? 'Add address' : 'Edit address',
                        style: Theme.of(ctx).textTheme.titleLarge?.copyWith(
                              fontWeight: FontWeight.bold,
                            ),
                      ),
                      SizedBox(height: 20.h),
                      TextFormField(
                        controller: labelCtrl,
                        decoration: _inputDeco('Label (e.g. Home)'),
                        validator: (v) => Validators.notEmpty(v, 'Label'),
                      ),
                      SizedBox(height: 12.h),
                      TextFormField(
                        controller: streetCtrl,
                        decoration: _inputDeco('Street'),
                        validator: (v) => Validators.notEmpty(v, 'Street'),
                      ),
                      SizedBox(height: 12.h),
                      TextFormField(
                        controller: cityCtrl,
                        decoration: _inputDeco('City'),
                        validator: (v) => Validators.notEmpty(v, 'City'),
                      ),
                      SizedBox(height: 12.h),
                      TextFormField(
                        controller: zipCtrl,
                        decoration: _inputDeco('ZIP code'),
                        validator: (v) => Validators.notEmpty(v, 'ZIP'),
                      ),
                      SwitchListTile.adaptive(
                        contentPadding: EdgeInsets.zero,
                        title: const Text('Default address'),
                        value: isDefault,
                        activeThumbColor: AppColors.primary,
                        onChanged: (v) =>
                            setSheetState(() => isDefault = v),
                      ),
                      SizedBox(height: 16.h),
                      FilledButton(
                        onPressed: () async {
                          if (!(formKey.currentState?.validate() ?? false)) {
                            return;
                          }
                          final id = existing?.id ?? _uuid.v4();
                          final address = Address(
                            id: id,
                            label: labelCtrl.text.trim(),
                            street: streetCtrl.text.trim(),
                            city: cityCtrl.text.trim(),
                            zipCode: zipCtrl.text.trim(),
                            latitude: existing?.latitude ?? 0,
                            longitude: existing?.longitude ?? 0,
                            isDefault: isDefault,
                          );

                          final notifier =
                              ref.read(addressesProvider.notifier);
                          if (existing == null) {
                            await notifier.add(address);
                          } else {
                            await notifier.updateAddress(address);
                          }

                          if (context.mounted) {
                            Navigator.pop(ctx);
                            context.showAppSnackBar('Address saved');
                          }
                        },
                        child: const Text('Save'),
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

  static InputDecoration _inputDeco(String label) {
    return InputDecoration(
      labelText: label,
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(12.r),
      ),
    );
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final async = ref.watch(addressesProvider);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Saved addresses'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _openAddressSheet(context, ref),
        backgroundColor: AppColors.primary,
        foregroundColor: AppColors.onPrimary,
        child: const Icon(Icons.add_rounded),
      ),
      body: PageWrapper(
        pageId: 'profile_addresses',
        child: async.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(child: Text('Error: $e')),
          data: (addresses) {
            if (addresses.isEmpty) {
              return EmptyStateWidget(
                icon: Icons.location_off_outlined,
                title: 'No addresses yet',
                subtitle: 'Add a delivery address to get started.',
                actionLabel: 'Add address',
                onAction: () => _openAddressSheet(context, ref),
              );
            }
            return ListView.separated(
              padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 88.h),
              itemCount: addresses.length,
              separatorBuilder: (_, __) => SizedBox(height: 10.h),
              itemBuilder: (_, i) {
                final a = addresses[i];
                return Card(
                  elevation: 0,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? AppColors.surfaceVariantDark
                      : AppColors.surfaceVariantLight,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                    side: BorderSide(
                      color:
                          Theme.of(context).brightness == Brightness.dark
                              ? AppColors.outlineDark
                              : AppColors.outlineLight,
                    ),
                  ),
                  child: Padding(
                    padding: EdgeInsets.all(14.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Expanded(
                              child: Text(
                                a.label,
                                style: context.textTheme.titleSmall?.copyWith(
                                  fontWeight: FontWeight.w700,
                                ),
                              ),
                            ),
                            if (a.isDefault)
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: 8.w,
                                  vertical: 4.h,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.secondary
                                      .withValues(alpha: 0.18),
                                  borderRadius: BorderRadius.circular(8.r),
                                ),
                                child: Text(
                                  'Default',
                                  style: context.textTheme.labelSmall?.copyWith(
                                    color: AppColors.secondary,
                                    fontWeight: FontWeight.w700,
                                  ),
                                ),
                              ),
                            IconButton(
                              icon: const Icon(Icons.edit_outlined),
                              onPressed: () => _openAddressSheet(
                                context,
                                ref,
                                existing: a,
                              ),
                              tooltip: 'Edit',
                            ),
                            IconButton(
                              icon: Icon(
                                Icons.delete_outline_rounded,
                                color: context.colors.error,
                              ),
                              onPressed: () async {
                                final ok = await showDialog<bool>(
                                  context: context,
                                  builder: (ctx) => AlertDialog(
                                    title: const Text('Delete address'),
                                    content: Text(
                                      'Remove "${a.label}" from saved addresses?',
                                    ),
                                    actions: [
                                      TextButton(
                                        onPressed: () =>
                                            Navigator.pop(ctx, false),
                                        child: const Text('Cancel'),
                                      ),
                                      FilledButton(
                                        style: FilledButton.styleFrom(
                                          backgroundColor:
                                              context.colors.error,
                                        ),
                                        onPressed: () =>
                                            Navigator.pop(ctx, true),
                                        child: const Text('Delete'),
                                      ),
                                    ],
                                  ),
                                );
                                if (ok == true && context.mounted) {
                                  await ref
                                      .read(addressesProvider.notifier)
                                      .delete(a.id);
                                  if (context.mounted) {
                                    context.showAppSnackBar('Address removed');
                                  }
                                }
                              },
                              tooltip: 'Delete',
                            ),
                          ],
                        ),
                        SizedBox(height: 6.h),
                        Text(
                          a.street,
                          style: context.textTheme.bodyMedium,
                        ),
                        Text(
                          '${a.city}, ${a.zipCode}',
                          style: context.textTheme.bodyMedium?.copyWith(
                            color: context.colors.onSurface
                                .withValues(alpha: 0.7),
                          ),
                        ),
                        if (!a.isDefault) ...[
                          SizedBox(height: 10.h),
                          Align(
                            alignment: Alignment.centerRight,
                            child: TextButton(
                              onPressed: () => ref
                                  .read(addressesProvider.notifier)
                                  .setDefault(a.id),
                              child: const Text('Set as default'),
                            ),
                          ),
                        ],
                      ],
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
}
