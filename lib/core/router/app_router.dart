import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:quickbite/core/constants/hive_boxes.dart';
import 'package:quickbite/core/widgets/app_bottom_nav.dart';
import 'package:quickbite/features/cart/screens/cart_screen.dart';
import 'package:quickbite/features/checkout/screens/checkout_screen.dart';
import 'package:quickbite/features/checkout/screens/order_confirmation_screen.dart';
import 'package:quickbite/features/favorites/screens/favorites_screen.dart';
import 'package:quickbite/features/home/screens/home_screen.dart';
import 'package:quickbite/features/notifications/screens/notifications_screen.dart';
import 'package:quickbite/features/onboarding/screens/onboarding_screen.dart';
import 'package:quickbite/features/order_tracking/screens/order_tracking_screen.dart';
import 'package:quickbite/features/orders/screens/order_history_screen.dart';
import 'package:quickbite/features/profile/screens/notification_settings_screen.dart';
import 'package:quickbite/features/profile/screens/payment_methods_screen.dart';
import 'package:quickbite/features/profile/screens/profile_screen.dart';
import 'package:quickbite/features/profile/screens/saved_addresses_screen.dart';
import 'package:quickbite/features/profile/screens/theme_settings_screen.dart';
import 'package:quickbite/features/restaurant/screens/restaurant_detail_screen.dart';
import 'package:quickbite/features/search/screens/search_screen.dart';

CustomTransitionPage<void> _fadeSlide(GoRouterState state, Widget child) {
  return CustomTransitionPage<void>(
    key: state.pageKey,
    child: child,
    transitionsBuilder: (context, animation, secondaryAnimation, child) {
      final curved = CurvedAnimation(
        parent: animation,
        curve: Curves.easeOutCubic,
      );
      return FadeTransition(
        opacity: curved,
        child: SlideTransition(
          position: Tween<Offset>(
            begin: const Offset(0.04, 0.015),
            end: Offset.zero,
          ).animate(curved),
          child: child,
        ),
      );
    },
  );
}

final appRouter = GoRouter(
  initialLocation: '/home',
  redirect: (context, state) {
    final settingsBox = Hive.box<dynamic>(HiveBoxes.settings);
    final completed =
        settingsBox.get('onboardingComplete', defaultValue: false) as bool;
    final isOnboarding = state.matchedLocation == '/onboarding';

    if (!completed && !isOnboarding) return '/onboarding';
    if (completed && isOnboarding) return '/home';
    return null;
  },
  routes: [
    GoRoute(
      path: '/',
      redirect: (_, __) => '/home',
    ),
    GoRoute(
      path: '/onboarding',
      name: 'onboarding',
      builder: (_, __) => const OnboardingScreen(),
    ),
    StatefulShellRoute.indexedStack(
      builder: (_, state, navigationShell) => _MainShell(
        navigationShell: navigationShell,
      ),
      branches: [
        // Tab 0: Home
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/home',
              name: 'home',
              builder: (_, __) => const HomeScreen(),
              routes: [
                GoRoute(
                  path: 'restaurant/:id',
                  name: 'restaurantDetail',
                  pageBuilder: (_, state) => _fadeSlide(
                    state,
                    RestaurantDetailScreen(
                      restaurantId: state.pathParameters['id']!,
                    ),
                  ),
                ),
                GoRoute(
                  path: 'search',
                  name: 'search',
                  pageBuilder: (_, state) => _fadeSlide(
                    state,
                    const SearchScreen(),
                  ),
                ),
              ],
            ),
          ],
        ),
        // Tab 1: Orders
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/orders',
              name: 'orders',
              builder: (_, __) => const OrderHistoryScreen(),
              routes: [
                GoRoute(
                  path: 'track/:id',
                  name: 'orderTracking',
                  pageBuilder: (_, state) => _fadeSlide(
                    state,
                    OrderTrackingScreen(
                      orderId: state.pathParameters['id']!,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
        // Tab 2: Favorites
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/favorites',
              name: 'favorites',
              builder: (_, __) => const FavoritesScreen(),
            ),
          ],
        ),
        // Tab 3: Cart
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/cart',
              name: 'cart',
              builder: (_, __) => const CartScreen(),
              routes: [
                GoRoute(
                  path: 'checkout',
                  name: 'checkout',
                  pageBuilder: (_, state) => _fadeSlide(
                    state,
                    const CheckoutScreen(),
                  ),
                ),
                GoRoute(
                  path: 'confirmation/:id',
                  name: 'orderConfirmation',
                  builder: (_, state) => OrderConfirmationScreen(
                    orderId: state.pathParameters['id']!,
                  ),
                ),
              ],
            ),
          ],
        ),
        // Tab 4: Profile
        StatefulShellBranch(
          routes: [
            GoRoute(
              path: '/profile',
              name: 'profile',
              builder: (_, __) => const ProfileScreen(),
              routes: [
                GoRoute(
                  path: 'addresses',
                  name: 'addresses',
                  builder: (_, __) => const SavedAddressesScreen(),
                ),
                GoRoute(
                  path: 'payments',
                  name: 'payments',
                  builder: (_, __) => const PaymentMethodsScreen(),
                ),
                GoRoute(
                  path: 'notifications-settings',
                  name: 'notificationSettings',
                  builder: (_, __) => const NotificationSettingsScreen(),
                ),
                GoRoute(
                  path: 'theme',
                  name: 'themeSettings',
                  builder: (_, __) => const ThemeSettingsScreen(),
                ),
              ],
            ),
          ],
        ),
      ],
    ),
    GoRoute(
      path: '/notifications',
      name: 'notifications',
      builder: (_, __) => const NotificationsScreen(),
    ),
  ],
);

class _MainShell extends StatelessWidget {
  final StatefulNavigationShell navigationShell;

  const _MainShell({required this.navigationShell});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: navigationShell,
      bottomNavigationBar: AppBottomNav(
        navigationShell: navigationShell,
      ),
    );
  }
}
