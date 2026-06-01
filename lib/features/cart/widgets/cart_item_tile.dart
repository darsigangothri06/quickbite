import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/core/utils/currency_formatter.dart';
import 'package:quickbite/data/models/cart_item.dart';

class CartItemTile extends StatelessWidget {
  const CartItemTile({
    super.key,
    required this.item,
    required this.onQuantityChanged,
    required this.onDismissed,
  });

  final CartItem item;
  final ValueChanged<int> onQuantityChanged;
  final VoidCallback onDismissed;

  @override
  Widget build(BuildContext context) {
    final scheme = Theme.of(context).colorScheme;
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final surface = isDark
        ? AppColors.surfaceVariantDark
        : AppColors.surfaceVariantLight;

    final customizationSummary = item.selectedCustomizations.isEmpty
        ? null
        : item.selectedCustomizations.map((c) => c.name).join(', ');

    return Dismissible(
      key: ValueKey('dismiss_${item.id}'),
      direction: DismissDirection.endToStart,
      background: DecoratedBox(
        decoration: BoxDecoration(
          color: AppColors.error,
          borderRadius: BorderRadius.circular(16.r),
        ),
        child: Align(
          alignment: Alignment.centerRight,
          child: Padding(
            padding: EdgeInsets.only(right: 20.w),
            child: Icon(Icons.delete_outline, color: Colors.white, size: 28.sp),
          ),
        ),
      ),
      onDismissed: (_) => onDismissed(),
      child: Material(
        color: surface,
        borderRadius: BorderRadius.circular(16.r),
        elevation: isDark ? 0 : 0.8,
        shadowColor: Colors.black26,
        child: Padding(
          padding: EdgeInsets.all(12.w),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _ItemImage(imageUrl: item.menuItem.imageUrl),
              SizedBox(width: 12.w),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      item.menuItem.name,
                      style: Theme.of(context).textTheme.titleSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: isDark
                                ? AppColors.onSurfaceDark
                                : AppColors.onSurfaceLight,
                          ),
                    ),
                    if (customizationSummary != null &&
                        customizationSummary.isNotEmpty) ...[
                      SizedBox(height: 4.h),
                      Text(
                        customizationSummary,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color: scheme.outline,
                            ),
                      ),
                    ],
                    if (item.specialInstructions != null &&
                        item.specialInstructions!.trim().isNotEmpty) ...[
                      SizedBox(height: 6.h),
                      Text(
                        'Note: ${item.specialInstructions}',
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                              color:
                                  AppColors.secondary,
                              fontStyle: FontStyle.italic,
                            ),
                      ),
                    ],
                    SizedBox(height: 12.h),
                    Row(
                      children: [
                        _QtyButton(
                          icon: Icons.remove,
                          onPressed: item.quantity > 1
                              ? () =>
                                  onQuantityChanged(item.quantity - 1)
                              : () => onQuantityChanged(0),
                        ),
                        Padding(
                          padding: EdgeInsets.symmetric(horizontal: 12.w),
                          child: Text(
                            '${item.quantity}',
                            style: Theme.of(context)
                                .textTheme
                                .titleMedium
                                ?.copyWith(fontWeight: FontWeight.w700),
                          ),
                        ),
                        _QtyButton(
                          icon: Icons.add,
                          onPressed: () =>
                              onQuantityChanged(item.quantity + 1),
                        ),
                        const Spacer(),
                        Text(
                          CurrencyFormatter.format(item.lineTotal),
                          style:
                              Theme.of(context).textTheme.titleSmall?.copyWith(
                                    fontWeight: FontWeight.w700,
                                  ),
                        ),
                      ],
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
}

class _ItemImage extends StatelessWidget {
  const _ItemImage({required this.imageUrl});

  final String imageUrl;

  @override
  Widget build(BuildContext context) {
    final radius = BorderRadius.circular(12.r);
    final size = 72.r;
    return ClipRRect(
      borderRadius: radius,
      child: SizedBox(
        width: size,
        height: size,
        child: _QuickbiteImage(uri: imageUrl),
      ),
    );
  }
}

class _QuickbiteImage extends StatelessWidget {
  const _QuickbiteImage({required this.uri});

  final String uri;

  @override
  Widget build(BuildContext context) {
    if (uri.startsWith('assets/')) {
      return Image.asset(
        uri,
        fit: BoxFit.cover,
        errorBuilder: (_, __, ___) => const _BrokenImagePlaceholder(),
      );
    }
    return Image.network(
      uri,
      fit: BoxFit.cover,
      errorBuilder: (_, __, ___) => const _BrokenImagePlaceholder(),
    );
  }
}

class _BrokenImagePlaceholder extends StatelessWidget {
  const _BrokenImagePlaceholder();

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      child: Icon(
        Icons.fastfood_outlined,
        color: Theme.of(context).colorScheme.outline,
      ),
    );
  }
}

class _QtyButton extends StatelessWidget {
  const _QtyButton({
    required this.icon,
    required this.onPressed,
  });

  final IconData icon;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(10.r),
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(10.r),
        child: SizedBox(
          width: 36.r,
          height: 36.r,
          child: Icon(icon, size: 20.sp),
        ),
      ),
    );
  }
}
