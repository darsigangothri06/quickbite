import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:quickbite/core/extensions/context_extensions.dart';
import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/core/utils/currency_formatter.dart';
import 'package:quickbite/data/models/customization_choice.dart';
import 'package:quickbite/data/models/customization_option.dart';
import 'package:quickbite/data/models/customization_type.dart';
import 'package:quickbite/data/models/menu_item.dart';
import 'package:quickbite/features/cart/providers/cart_provider.dart';

class MenuItemDetailSheet extends ConsumerStatefulWidget {
  final MenuItem item;
  final String restaurantId;

  const MenuItemDetailSheet({
    super.key,
    required this.item,
    required this.restaurantId,
  });

  static Future<void> show(
    BuildContext context,
    MenuItem item,
    String restaurantId,
  ) {
    return showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (ctx) =>
          MenuItemDetailSheet(item: item, restaurantId: restaurantId),
    );
  }

  @override
  ConsumerState<MenuItemDetailSheet> createState() =>
      _MenuItemDetailSheetState();
}

class _MenuItemDetailSheetState extends ConsumerState<MenuItemDetailSheet> {
  late final Map<String, String> _singleSelections;
  late final Map<String, Set<String>> _multiSelections;
  late final TextEditingController _instructionsController;
  int _quantity = 1;

  bool get _usesAsset =>
      !(widget.item.imageUrl.startsWith('http://') ||
          widget.item.imageUrl.startsWith('https://'));

  List<CustomizationChoice> _selectedCustomizationChoices() {
    final choices = <CustomizationChoice>[];
    for (final opt in widget.item.customizationOptions) {
      switch (opt.type) {
        case CustomizationType.single:
          final cid = _singleSelections[opt.id];
          if (cid == null) break;
          for (final c in opt.choices) {
            if (c.id == cid) choices.add(c);
          }
          break;
        case CustomizationType.multi:
          final ids = _multiSelections[opt.id] ?? {};
          for (final cid in ids) {
            for (final c in opt.choices) {
              if (c.id == cid) choices.add(c);
            }
          }
          break;
      }
    }
    return choices;
  }

  Future<void> _onAddToCart(BuildContext scaffoldContext) async {
    final choices = _selectedCustomizationChoices();
    final instructionsRaw = _instructionsController.text.trim();
    final notifier = ref.read(cartProvider.notifier);

    Future<bool> tryAdd() {
      return notifier.addItem(
        widget.item,
        choices,
        instructionsRaw.isEmpty ? null : instructionsRaw,
        widget.restaurantId,
        quantity: _quantity,
      );
    }

    var ok = await tryAdd();

    String errMsg() => ref.read(cartProvider).errorMessage ?? '';

    if (!ok &&
        scaffoldContext.mounted &&
        errMsg().contains('different restaurant')) {
      notifier.clearError();
      final clear = await showDialog<bool>(
        context: scaffoldContext,
        builder: (ctx) => AlertDialog(
          title: const Text('Start a new cart?'),
          content: const Text(
            'Your cart has items from another restaurant. Clear your cart '
            'and add this item?',
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(ctx).pop(false),
              child: const Text('Cancel'),
            ),
            FilledButton(
              style: FilledButton.styleFrom(
                backgroundColor: AppColors.primary,
                foregroundColor: AppColors.onPrimary,
              ),
              onPressed: () => Navigator.of(ctx).pop(true),
              child: const Text('Clear cart'),
            ),
          ],
        ),
      );
      if (clear == true && scaffoldContext.mounted) {
        await notifier.clear();
        ok = await tryAdd();
      } else if (scaffoldContext.mounted) {
        notifier.clearError();
      }
    }

    if (!ok && scaffoldContext.mounted) {
      final err = ref.read(cartProvider).errorMessage ?? '';
      if (err.isNotEmpty) {
        scaffoldContext.showAppSnackBar(err, isError: true);
        notifier.clearError();
      }
      return;
    }

    if (!scaffoldContext.mounted) return;
    final messenger = ScaffoldMessenger.of(scaffoldContext);
    Navigator.of(scaffoldContext).pop();
    if (ok) {
      messenger.showSnackBar(
        SnackBar(
          behavior: SnackBarBehavior.floating,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12.r)),
          content: const Text('Added to cart'),
        ),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    _singleSelections = {};
    _multiSelections = {};

    for (final opt in widget.item.customizationOptions) {
      switch (opt.type) {
        case CustomizationType.single:
          final CustomizationChoice def = opt.choices.firstWhere(
            (c) => c.isDefault,
            orElse: () => opt.choices.first,
          );
          _singleSelections[opt.id] = def.id;
          break;
        case CustomizationType.multi:
          final defaults = opt.choices.where((c) => c.isDefault).map((c) => c.id).toSet();
          _multiSelections[opt.id] = defaults;
          break;
      }
    }

    _instructionsController = TextEditingController();
  }

  @override
  void dispose() {
    _instructionsController.dispose();
    super.dispose();
  }

  double get _unitPrice {
    var total = widget.item.price;
    for (final opt in widget.item.customizationOptions) {
      switch (opt.type) {
        case CustomizationType.single:
          final cid = _singleSelections[opt.id];
          if (cid == null) continue;
          for (final c in opt.choices) {
            if (c.id == cid) total += c.priceAdjustment;
          }
          break;
        case CustomizationType.multi:
          final set = _multiSelections[opt.id] ?? {};
          for (final cid in set) {
            for (final c in opt.choices) {
              if (c.id == cid) total += c.priceAdjustment;
            }
          }
          break;
      }
    }
    return total;
  }

  double get _lineTotal => _unitPrice * _quantity;

  void _onToggleMulti(String optionId, String choiceId, bool? selected) {
    setState(() {
      final set = _multiSelections.putIfAbsent(optionId, () => <String>{});
      if (selected == true) {
        set.add(choiceId);
      } else {
        set.remove(choiceId);
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final surface = isDark ? AppColors.surfaceDark : AppColors.surfaceLight;
    final onSurface =
        isDark ? AppColors.onSurfaceDark : AppColors.onSurfaceLight;
    final subtle = onSurface.withValues(alpha: 0.62);
    final radius = BorderRadius.vertical(top: Radius.circular(24.r));
    final bottomInset = MediaQuery.viewPaddingOf(context).bottom;

    return Padding(
      padding: EdgeInsets.only(
        bottom: MediaQuery.viewInsetsOf(context).bottom,
      ),
      child: Container(
        decoration: BoxDecoration(
          color: surface,
          borderRadius: radius,
          boxShadow: [
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.12),
              blurRadius: 24,
              offset: const Offset(0, -4),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: radius,
          child: DraggableScrollableSheet(
            expand: false,
            initialChildSize: 0.88,
            minChildSize: 0.45,
            maxChildSize: 0.95,
            builder: (context, scrollController) {
              return Column(
                children: [
                  SizedBox(height: 10.h),
                  Container(
                    width: 40.w,
                    height: 4.h,
                    decoration: BoxDecoration(
                      color: subtle.withValues(alpha: 0.35),
                      borderRadius: BorderRadius.circular(999.r),
                    ),
                  ),
                  Expanded(
                    child: ListView(
                      controller: scrollController,
                      padding: EdgeInsets.fromLTRB(
                        20.w,
                        12.h,
                        20.w,
                        8.h,
                      ),
                      children: [
                        ClipRRect(
                          borderRadius: BorderRadius.circular(18.r),
                          child: AspectRatio(
                            aspectRatio: 16 / 9,
                            child: _SheetItemImage(
                              imageUrl: widget.item.imageUrl,
                              useAsset: _usesAsset,
                            ),
                          ),
                        ),
                        SizedBox(height: 16.h),
                        Text(
                          widget.item.name,
                          style: context.textTheme.headlineSmall?.copyWith(
                            fontSize: 22.sp,
                            fontWeight: FontWeight.w900,
                            height: 1.15,
                          ),
                        ),
                        SizedBox(height: 8.h),
                        Text(
                          widget.item.description,
                          style: context.textTheme.bodyLarge?.copyWith(
                            fontSize: 15.sp,
                            height: 1.45,
                            color: subtle,
                          ),
                        ),
                        SizedBox(height: 20.h),
                        if (widget.item.customizationOptions.isNotEmpty) ...[
                          Text(
                            'Customize',
                            style: context.textTheme.titleMedium?.copyWith(
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          SizedBox(height: 12.h),
                          ...widget.item.customizationOptions.map(
                            (opt) => _buildOptionBlock(context, opt, subtle),
                          ),
                          SizedBox(height: 8.h),
                        ],
                        Text(
                          'Special instructions',
                          style: context.textTheme.titleMedium?.copyWith(
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        SizedBox(height: 10.h),
                        TextField(
                          controller: _instructionsController,
                          maxLines: 3,
                          decoration: const InputDecoration(
                            hintText:
                                'Allergies, spice level, substitutions…',
                          ),
                        ),
                        SizedBox(height: 20.h),
                        Row(
                          children: [
                            Text(
                              'Quantity',
                              style: context.textTheme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w800,
                              ),
                            ),
                            const Spacer(),
                            _QuantityControl(
                              quantity: _quantity,
                              onChanged: (v) => setState(() => _quantity = v),
                            ),
                          ],
                        ),
                        SizedBox(height: 96.h + bottomInset),
                      ],
                    ),
                  ),
                  Container(
                    padding: EdgeInsets.fromLTRB(
                      20.w,
                      12.h,
                      20.w,
                      12.h + bottomInset,
                    ),
                    decoration: BoxDecoration(
                      color: surface,
                      border: Border(
                        top: BorderSide(
                          color: isDark
                              ? AppColors.outlineDark.withValues(alpha: 0.5)
                              : AppColors.outlineLight,
                        ),
                      ),
                    ),
                    child: SafeArea(
                      top: false,
                      child: SizedBox(
                        width: double.infinity,
                        height: 52.h,
                        child: FilledButton(
                          onPressed: () => _onAddToCart(context),
                          child: Text(
                            'Add to cart · ${CurrencyFormatter.format(_lineTotal)}',
                            style: context.textTheme.titleSmall?.copyWith(
                              color: AppColors.onPrimary,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildOptionBlock(
    BuildContext context,
    CustomizationOption opt,
    Color subtle,
  ) {
    return Padding(
      padding: EdgeInsets.only(bottom: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  opt.name,
                  style: context.textTheme.titleSmall?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: 8.h),
          switch (opt.type) {
            CustomizationType.single => RadioGroup<String>(
                groupValue: _singleSelections[opt.id] ?? '',
                onChanged: (v) {
                  if (v != null) setState(() => _singleSelections[opt.id] = v);
                },
                child: Column(
                  children: opt.choices.map((c) {
                    return RadioListTile<String>(
                      contentPadding: EdgeInsets.zero,
                      value: c.id,
                      title: _ChoiceTitle(choice: c, subtle: subtle),
                    );
                  }).toList(),
                ),
              ),
            CustomizationType.multi => Column(
                children: opt.choices.map((c) {
                  final set = _multiSelections[opt.id] ?? {};
                  final checked = set.contains(c.id);
                  return CheckboxListTile(
                    contentPadding: EdgeInsets.zero,
                    value: checked,
                    onChanged: (v) =>
                        _onToggleMulti(opt.id, c.id, v ?? false),
                    title: _ChoiceTitle(choice: c, subtle: subtle),
                    controlAffinity: ListTileControlAffinity.leading,
                  );
                }).toList(),
              ),
          },
        ],
      ),
    );
  }
}

class _ChoiceTitle extends StatelessWidget {
  final CustomizationChoice choice;
  final Color subtle;

  const _ChoiceTitle({required this.choice, required this.subtle});

  @override
  Widget build(BuildContext context) {
    final extra = choice.priceAdjustment == 0
        ? ''
        : ' (${choice.priceAdjustment > 0 ? '+' : ''}'
            '${CurrencyFormatter.format(choice.priceAdjustment)})';

    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: choice.name,
            style: context.textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
          if (extra.isNotEmpty)
            TextSpan(
              text: extra,
              style: context.textTheme.bodyMedium?.copyWith(
                color: subtle,
                fontWeight: FontWeight.w600,
              ),
            ),
        ],
      ),
    );
  }
}

class _QuantityControl extends StatelessWidget {
  final int quantity;
  final ValueChanged<int> onChanged;

  const _QuantityControl({
    required this.quantity,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final canDecrement = quantity > 1;
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(
          color: Theme.of(context).brightness == Brightness.dark
              ? AppColors.outlineDark
              : AppColors.outlineLight,
        ),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          IconButton(
            visualDensity: VisualDensity.compact,
            icon: const Icon(Icons.remove_rounded),
            onPressed: canDecrement
                ? () => onChanged(quantity - 1)
                : null,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Text(
              '$quantity',
              style: context.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.w800,
              ),
            ),
          ),
          IconButton(
            visualDensity: VisualDensity.compact,
            icon: const Icon(Icons.add_rounded),
            onPressed: () => onChanged(quantity + 1),
          ),
        ],
      ),
    );
  }
}

class _SheetItemImage extends StatelessWidget {
  final String imageUrl;
  final bool useAsset;

  const _SheetItemImage({
    required this.imageUrl,
    required this.useAsset,
  });

  Widget _fallback() {
    final gradient = LinearGradient(
      begin: Alignment.topLeft,
      end: Alignment.bottomRight,
      colors: [
        AppColors.primary.withValues(alpha: 0.88),
        AppColors.secondary.withValues(alpha: 0.88),
      ],
    );
    return DecoratedBox(
      decoration: BoxDecoration(gradient: gradient),
      child: Center(
        child: Icon(
          Icons.restaurant_rounded,
          size: 48.sp,
          color: AppColors.onPrimary.withValues(alpha: 0.95),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (useAsset) {
      return Image.asset(
        imageUrl,
        fit: BoxFit.cover,
        width: double.infinity,
        height: double.infinity,
        errorBuilder: (_, __, ___) => _fallback(),
      );
    }

    return Image.network(
      imageUrl,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (_, __, ___) => _fallback(),
      loadingBuilder: (context, child, loadingProgress) {
        if (loadingProgress == null) return child;
        return _fallback();
      },
    );
  }
}
