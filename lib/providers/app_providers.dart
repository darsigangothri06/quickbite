import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:quickbite/data/local/hive_storage.dart';
import 'package:quickbite/data/repositories/cart_repository.dart';
import 'package:quickbite/data/repositories/favorites_repository.dart';
import 'package:quickbite/data/repositories/menu_repository.dart';
import 'package:quickbite/data/repositories/notification_repository.dart';
import 'package:quickbite/data/repositories/order_repository.dart';
import 'package:quickbite/data/repositories/promo_repository.dart';
import 'package:quickbite/data/repositories/restaurant_repository.dart';
import 'package:quickbite/data/repositories/review_repository.dart';
import 'package:quickbite/data/repositories/sync_repository.dart';
import 'package:quickbite/data/repositories/user_repository.dart';
import 'package:quickbite/network/connectivity_monitor.dart';
import 'package:quickbite/network/in_memory_api_client.dart';
import 'package:quickbite/network/in_memory_data_store.dart';
import 'package:quickbite/services/notification_service.dart';
import 'package:quickbite/services/sync_daemon.dart';
import 'package:quickbite/services/telemetry_service.dart';

// Infrastructure
final hiveStorageProvider = Provider<HiveStorage>((ref) => HiveStorage());

final dataStoreProvider = Provider<InMemoryDataStore>((ref) {
  final store = InMemoryDataStore();
  ref.onDispose(store.dispose);
  return store;
});

final connectivityMonitorProvider = Provider<ConnectivityMonitor>((ref) {
  final monitor = ConnectivityMonitor();
  ref.onDispose(monitor.dispose);
  return monitor;
});

final apiClientProvider = Provider<InMemoryApiClient>((ref) {
  return InMemoryApiClient(
    ref.read(dataStoreProvider),
    ref.read(connectivityMonitorProvider),
  );
});

// Repositories
final restaurantRepositoryProvider = Provider<RestaurantRepository>((ref) {
  return RestaurantRepository(
    ref.read(apiClientProvider),
    ref.read(hiveStorageProvider),
  );
});

final menuRepositoryProvider = Provider<MenuRepository>((ref) {
  return MenuRepository(
    ref.read(apiClientProvider),
    ref.read(hiveStorageProvider),
  );
});

final cartRepositoryProvider = Provider<CartRepository>((ref) {
  return CartRepository(ref.read(hiveStorageProvider));
});

final orderRepositoryProvider = Provider<OrderRepository>((ref) {
  return OrderRepository(
    ref.read(apiClientProvider),
    ref.read(hiveStorageProvider),
  );
});

final userRepositoryProvider = Provider<UserRepository>((ref) {
  return UserRepository(ref.read(hiveStorageProvider));
});

final favoritesRepositoryProvider = Provider<FavoritesRepository>((ref) {
  return FavoritesRepository(ref.read(hiveStorageProvider));
});

final promoRepositoryProvider = Provider<PromoRepository>((ref) {
  return PromoRepository(ref.read(apiClientProvider));
});

final notificationRepositoryProvider = Provider<NotificationRepository>((ref) {
  return NotificationRepository(ref.read(hiveStorageProvider));
});

final reviewRepositoryProvider = Provider<ReviewRepository>((ref) {
  return ReviewRepository(ref.read(hiveStorageProvider));
});

final syncRepositoryProvider = Provider<SyncRepository>((ref) {
  return SyncRepository(ref.read(hiveStorageProvider));
});

// Services
final telemetryServiceProvider = Provider<TelemetryService>((ref) {
  return TelemetryService();
});

final notificationServiceProvider = Provider<NotificationService>((ref) {
  return NotificationService(
    FlutterLocalNotificationsPlugin(),
    ref.read(notificationRepositoryProvider),
  );
});

final syncDaemonProvider = Provider<SyncDaemon>((ref) {
  final daemon = SyncDaemon(
    ref.read(syncRepositoryProvider),
    ref.read(apiClientProvider),
    ref.read(connectivityMonitorProvider),
  );
  daemon.start();
  ref.onDispose(daemon.dispose);
  return daemon;
});
