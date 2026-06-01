import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import 'package:quickbite/core/theme/app_colors.dart';
import 'package:quickbite/features/cart/providers/cart_provider.dart';

class AppBottomNav extends ConsumerWidget {
  final StatefulNavigationShell navigationShell;

  const AppBottomNav({super.key, required this.navigationShell});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cartCount = ref.watch(cartProvider.select((c) => c.items.length));

    return NavigationBar(
      selectedIndex: navigationShell.currentIndex,
      onDestinationSelected: (index) => navigationShell.goBranch(
        index,
        initialLocation: index == navigationShell.currentIndex,
      ),
      destinations: [
        const NavigationDestination(
          icon: Icon(Icons.home_outlined),
          selectedIcon: Icon(Icons.home),
          label: 'Home',
        ),
        const NavigationDestination(
          icon: Icon(Icons.receipt_long_outlined),
          selectedIcon: Icon(Icons.receipt_long),
          label: 'Orders',
        ),
        const NavigationDestination(
          icon: Icon(Icons.favorite_outline),
          selectedIcon: Icon(Icons.favorite),
          label: 'Favorites',
        ),
        NavigationDestination(
          icon: _CartDestinationIcon(count: cartCount, selected: false),
          selectedIcon: _CartDestinationIcon(count: cartCount, selected: true),
          label: 'Cart',
        ),
        const NavigationDestination(
          icon: Icon(Icons.person_outline),
          selectedIcon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    );
  }
}

class _CartDestinationIcon extends StatelessWidget {
  final int count;
  final bool selected;

  const _CartDestinationIcon({
    required this.count,
    required this.selected,
  });

  @override
  Widget build(BuildContext context) {
    final icon = Icon(
      selected ? Icons.shopping_cart : Icons.shopping_cart_outlined,
    );

    if (count <= 0) {
      return icon;
    }

    return LayoutBuilder(
      builder: (_, constraints) => _BadgeBounceShell(
        count: count,
        child: Badge(
          backgroundColor: AppColors.primary,
          textColor: AppColors.onPrimary,
          label: Text(
            '$count',
            style: TextStyle(fontSize: 11.sp, fontWeight: FontWeight.w800),
          ),
          child: SizedBox.square(
            dimension: constraints.hasBoundedHeight
                ? constraints.maxHeight
                : kMinInteractiveDimension,
            child: Center(child: icon),
          ),
        ),
      ),
    );
  }
}

class _BadgeBounceShell extends StatefulWidget {
  final int count;
  final Widget child;

  const _BadgeBounceShell({required this.count, required this.child});

  @override
  State<_BadgeBounceShell> createState() => _BadgeBounceShellState();
}

class _BadgeBounceShellState extends State<_BadgeBounceShell> {
  bool _pulse = false;

  @override
  void didUpdateWidget(covariant _BadgeBounceShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.count != oldWidget.count && widget.count > 0) {
      setState(() => _pulse = true);
      Future<void>.delayed(const Duration(milliseconds: 260), () {
        if (mounted) setState(() => _pulse = false);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: _pulse ? 1.14 : 1.0,
      duration: const Duration(milliseconds: 240),
      curve: Curves.elasticOut,
      child: widget.child,
    );
  }
}
