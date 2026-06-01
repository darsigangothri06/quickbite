import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/core/widgets/page_wrapper.dart';
import 'package:quickbite/features/profile/providers/theme_provider.dart';

class ThemeSettingsScreen extends ConsumerWidget {
  const ThemeSettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final mode = ref.watch(themeProvider);

    Future<void> select(ThemeMode next) =>
        ref.read(themeProvider.notifier).setTheme(next);

    final borderColor = Theme.of(context).brightness == Brightness.dark
        ? AppColors.outlineDark
        : AppColors.outlineLight;
    final cardColor = Theme.of(context).brightness == Brightness.dark
        ? AppColors.surfaceVariantDark
        : AppColors.surfaceVariantLight;

    Widget tile({
      required ThemeMode value,
      required String title,
      String? subtitle,
    }) {
      final selected = mode == value;
      return ListTile(
        title: Text(title),
        subtitle: subtitle != null
            ? Text(
                subtitle,
                style: Theme.of(context).textTheme.bodySmall,
              )
            : null,
        trailing: Icon(
          selected ? Icons.check_circle_rounded : Icons.circle_outlined,
          color:
              selected ? AppColors.primary : borderColor.withValues(alpha: 0.7),
          size: 24.sp,
        ),
        onTap: () => select(value),
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: const Text('Theme'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_rounded),
          onPressed: () => context.pop(),
        ),
      ),
      body: PageWrapper(
        pageId: 'profile_theme',
        child: ListView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          children: [
            Text(
              'Appearance',
              style: Theme.of(context).textTheme.labelLarge?.copyWith(
                    fontWeight: FontWeight.w700,
                    color: Theme.of(context)
                        .colorScheme
                        .onSurface
                        .withValues(alpha: 0.55),
                  ),
            ),
            SizedBox(height: 8.h),
            Card(
              elevation: 0,
              color: cardColor,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12.r),
                side: BorderSide(color: borderColor),
              ),
              child: Column(
                children: [
                  tile(value: ThemeMode.light, title: 'Light'),
                  Divider(height: 1, color: borderColor),
                  tile(value: ThemeMode.dark, title: 'Dark'),
                  Divider(height: 1, color: borderColor),
                  tile(
                    value: ThemeMode.system,
                    title: 'System default',
                    subtitle: 'Match your device setting',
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
