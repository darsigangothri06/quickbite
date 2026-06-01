import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:quickbite/core/extensions/context_extensions.dart';
import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/core/utils/validators.dart';
import 'package:quickbite/core/widgets/page_wrapper.dart';
import 'package:quickbite/features/profile/providers/profile_provider.dart';
import 'package:quickbite/features/profile/widgets/profile_menu_item.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  Future<void> _editField(
    BuildContext context,
    WidgetRef ref, {
    required String title,
    required String initial,
    required String? Function(String?) validator,
    required Future<void> Function(String value) onSave,
  }) async {
    final controller = TextEditingController(text: initial);
    final formKey = GlobalKey<FormState>();

    final ok = await showDialog<bool>(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(title),
        content: Form(
          key: formKey,
          child: TextFormField(
            controller: controller,
            autofocus: true,
            keyboardType: title == 'Email'
                ? TextInputType.emailAddress
                : title == 'Phone'
                    ? TextInputType.phone
                    : TextInputType.name,
            validator: (v) => validator(v),
            decoration: InputDecoration(
              hintText: title,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(12.r),
              ),
            ),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(ctx, false),
            child: const Text('Cancel'),
          ),
          FilledButton(
            onPressed: () {
              if (formKey.currentState?.validate() ?? false) {
                Navigator.pop(ctx, true);
              }
            },
            child: const Text('Save'),
          ),
        ],
      ),
    );

    if (ok == true && context.mounted) {
      try {
        await onSave(controller.text.trim());
        if (context.mounted) {
          context.showAppSnackBar('$title updated');
        }
      } catch (e) {
        if (context.mounted) {
          context.showAppSnackBar('Could not save', isError: true);
        }
      }
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final profileAsync = ref.watch(profileProvider);
    final isDark = context.isDarkMode;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Profile'),
        centerTitle: false,
      ),
      body: PageWrapper(
        pageId: 'profile',
        child: profileAsync.when(
          loading: () => const Center(child: CircularProgressIndicator()),
          error: (e, _) => Center(
            child: Padding(
              padding: EdgeInsets.all(24.w),
              child: Text(
                'Something went wrong',
                style: context.textTheme.bodyLarge,
              ),
            ),
          ),
          data: (profile) => ListView(
            padding: EdgeInsets.fromLTRB(16.w, 8.h, 16.w, 24.h),
            children: [
              Center(
                child: CircleAvatar(
                  radius: 48.r,
                  backgroundColor:
                      AppColors.primary.withValues(alpha: 0.2),
                  child: Text(
                    profile.name.isNotEmpty
                        ? profile.name[0].toUpperCase()
                        : '?',
                    style: TextStyle(
                      fontSize: 36.sp,
                      fontWeight: FontWeight.bold,
                      color: AppColors.primary,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 24.h),
              _InfoTile(
                label: 'Name',
                value: profile.name,
                icon: Icons.badge_outlined,
                onTap: () => _editField(
                  context,
                  ref,
                  title: 'Name',
                  initial: profile.name,
                  validator: (v) => Validators.notEmpty(v, 'Name'),
                  onSave: (value) =>
                      ref.read(profileProvider.notifier).updateName(value),
                ),
              ),
              Divider(
                height: 1,
                color: isDark
                    ? AppColors.outlineDark
                    : AppColors.outlineLight,
              ),
              _InfoTile(
                label: 'Email',
                value: profile.email,
                icon: Icons.email_outlined,
                onTap: () => _editField(
                  context,
                  ref,
                  title: 'Email',
                  initial: profile.email,
                  validator: Validators.email,
                  onSave: (value) =>
                      ref.read(profileProvider.notifier).updateEmail(value),
                ),
              ),
              Divider(
                height: 1,
                color: isDark
                    ? AppColors.outlineDark
                    : AppColors.outlineLight,
              ),
              _InfoTile(
                label: 'Phone',
                value: profile.phone,
                icon: Icons.phone_outlined,
                onTap: () => _editField(
                  context,
                  ref,
                  title: 'Phone',
                  initial: profile.phone,
                  validator: Validators.phone,
                  onSave: (value) =>
                      ref.read(profileProvider.notifier).updatePhone(value),
                ),
              ),
              SizedBox(height: 24.h),
              Text(
                'Settings',
                style: context.textTheme.titleSmall?.copyWith(
                  fontSize: 13.sp,
                  fontWeight: FontWeight.w600,
                  color: context.colors.onSurface.withValues(alpha: 0.55),
                ),
              ),
              SizedBox(height: 8.h),
              Card(
                elevation: 0,
                color: isDark
                    ? AppColors.surfaceVariantDark
                    : AppColors.surfaceVariantLight,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(12.r),
                  side: BorderSide(
                    color: isDark
                        ? AppColors.outlineDark
                        : AppColors.outlineLight,
                  ),
                ),
                child: Column(
                  children: [
                    ProfileMenuItem(
                      icon: Icons.location_on_outlined,
                      title: 'Saved Addresses',
                      onTap: () => context.push('/profile/addresses'),
                    ),
                    _menuDivider(context),
                    ProfileMenuItem(
                      icon: Icons.payment_rounded,
                      title: 'Payment Methods',
                      onTap: () => context.push('/profile/payments'),
                    ),
                    _menuDivider(context),
                    ProfileMenuItem(
                      icon: Icons.notifications_outlined,
                      title: 'Notification Settings',
                      onTap: () =>
                          context.push('/profile/notifications-settings'),
                    ),
                    _menuDivider(context),
                    ProfileMenuItem(
                      icon: Icons.palette_outlined,
                      title: 'Theme',
                      subtitle: 'Light, dark, or system',
                      onTap: () => context.push('/profile/theme'),
                    ),
                    _menuDivider(context),
                    ProfileMenuItem(
                      icon: Icons.info_outline_rounded,
                      title: 'About QuickBite',
                      onTap: () => showAboutDialog(
                        context: context,
                        applicationName: 'QuickBite',
                        applicationVersion: '1.0.0',
                        applicationLegalese: '© QuickBite',
                        children: [
                          SizedBox(height: 16.h),
                          Text(
                            'Order great food faster. Demo app built with Flutter.',
                            style: context.textTheme.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                    _menuDivider(context),
                    ProfileMenuItem(
                      icon: Icons.logout_rounded,
                      title: 'Logout',
                      trailing: const SizedBox.shrink(),
                      onTap: () async {
                        final leave = await showDialog<bool>(
                          context: context,
                          builder: (ctx) => AlertDialog(
                            title: const Text('Log out'),
                            content: const Text(
                              'You will need to sign in again to place orders.',
                            ),
                            actions: [
                              TextButton(
                                onPressed: () => Navigator.pop(ctx, false),
                                child: const Text('Cancel'),
                              ),
                              FilledButton(
                                onPressed: () => Navigator.pop(ctx, true),
                                child: const Text('Log out'),
                              ),
                            ],
                          ),
                        );
                        if (leave == true && context.mounted) {
                          context.showAppSnackBar('Logged out');
                        }
                      },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _menuDivider(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Divider(
      height: 1,
      indent: 56.w,
      color: isDark ? AppColors.outlineDark : AppColors.outlineLight,
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({
    required this.label,
    required this.value,
    required this.icon,
    required this.onTap,
  });

  final String label;
  final String value;
  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return InkWell(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 14.h),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primary, size: 22.sp),
            SizedBox(width: 14.w),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    label,
                    style: theme.textTheme.labelSmall?.copyWith(
                      fontSize: 11.sp,
                      letterSpacing: 0.5,
                      color: (isDark
                              ? AppColors.onSurfaceDark
                              : AppColors.onSurfaceLight)
                          .withValues(alpha: 0.55),
                    ),
                  ),
                  SizedBox(height: 4.h),
                  Text(
                    value,
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontSize: 15.sp,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.edit_outlined,
              size: 18.sp,
              color: (isDark
                      ? AppColors.onSurfaceDark
                      : AppColors.onSurfaceLight)
                  .withValues(alpha: 0.35),
            ),
          ],
        ),
      ),
    );
  }
}
